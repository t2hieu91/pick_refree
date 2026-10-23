param([Parameter(Mandatory)][ValidateSet('Preflight','Create','ApplyData','Verify')][string]$Mode)
$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$workspace='D:\Projects\pick_refree'
$namespace='D:\PickRefereeData'
$base=Join-Path $namespace 'PostgreSQL18'
$data=Join-Path $base 'data'
$private=Join-Path $base 'secrets'
if($PWD.Path-ne $workspace){throw 'Wrong workspace'}
foreach($scope in Get-ExecutionPolicy -List){if([string]$scope.ExecutionPolicy-ne 'Undefined'){throw 'Configured policy; no source execution'}}
$identity=[Security.Principal.WindowsIdentity]::GetCurrent()
$principal=[Security.Principal.WindowsPrincipal]::new($identity)
if($principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)){throw 'Limited user token required for initdb preparation'}
$currentSid=$identity.User
if($currentSid.Value-in @('S-1-5-18','S-1-5-19','S-1-5-20')){throw 'Human user token required'}
$systemSid=[Security.Principal.SecurityIdentifier]::new('S-1-5-18')
$adminSid=[Security.Principal.SecurityIdentifier]::new('S-1-5-32-544')
$networkSid=[Security.Principal.SecurityIdentifier]::new('S-1-5-20')
function Ordinary([string]$path){
 $full=[IO.Path]::GetFullPath($path);$probe=[IO.Path]::GetPathRoot($full)
 foreach($part in $full.Substring($probe.Length).Split('\')){if(-not $part){continue};$probe=Join-Path $probe $part;if(Test-Path -LiteralPath $probe){$entry=Get-Item -LiteralPath $probe -Force;if($entry.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Reparse path'}}}
}
function NewSecurity([bool]$directory,[string]$networkRights){
 $security=if($directory){[Security.AccessControl.DirectorySecurity]::new()}else{[Security.AccessControl.FileSecurity]::new()}
 $security.SetAccessRuleProtection($true,$false)
 $security.SetOwner($currentSid)
 $inherit=if($directory){[Security.AccessControl.InheritanceFlags]'ContainerInherit,ObjectInherit'}else{[Security.AccessControl.InheritanceFlags]::None}
 foreach($sid in @($currentSid,$systemSid,$adminSid)){$security.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new($sid,[Security.AccessControl.FileSystemRights]::FullControl,$inherit,[Security.AccessControl.PropagationFlags]::None,[Security.AccessControl.AccessControlType]::Allow))}
 if($networkRights){$networkInherit=if($networkRights-eq 'FullControl'){$inherit}else{[Security.AccessControl.InheritanceFlags]::None};$security.AddAccessRule([Security.AccessControl.FileSystemAccessRule]::new($networkSid,[Security.AccessControl.FileSystemRights]$networkRights,$networkInherit,[Security.AccessControl.PropagationFlags]::None,[Security.AccessControl.AccessControlType]::Allow))}
 return $security
}
function CheckAcl([string]$path,[string]$networkRights,[bool]$protected){
 Ordinary $path
 $acl=Get-Acl -LiteralPath $path
 if($protected-and -not $acl.AreAccessRulesProtected){throw 'ACL inheritance not protected'}
 if($acl.GetOwner([Security.Principal.SecurityIdentifier]).Value-ne $currentSid.Value){throw 'Unexpected owner'}
 $rules=@($acl.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier]))
 foreach($rule in $rules){if($rule.PropagationFlags-band [Security.AccessControl.PropagationFlags]::InheritOnly){throw 'Inherit-only grant cannot establish object access'}}
 $isDirectory=(Get-Item -LiteralPath $path -Force).PSIsContainer
 $expected=NewSecurity $isDirectory $networkRights
 $expectedRules=@($expected.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier]))
 # FileSystemAccessRule normalizes Synchronize for Allow rules. Compare the full
 # normalized rights/identity/inheritance/propagation tuple, not a permissive subset.
 $actualKeys=@($rules|ForEach-Object{'{0}|{1}|{2}|{3}|{4}'-f $_.IdentityReference.Value,[int]$_.FileSystemRights,[string]$_.AccessControlType,[int]$_.InheritanceFlags,[int]$_.PropagationFlags}|Sort-Object)
 $expectedKeys=@($expectedRules|ForEach-Object{'{0}|{1}|{2}|{3}|{4}'-f $_.IdentityReference.Value,[int]$_.FileSystemRights,[string]$_.AccessControlType,[int]$_.InheritanceFlags,[int]$_.PropagationFlags}|Sort-Object)
 if(($actualKeys-join "`n")-ne ($expectedKeys-join "`n")){throw 'Exact normalized ACL rules differ'}
}
function Preflight {
 Ordinary $workspace;Ordinary $namespace
 if(Test-Path -LiteralPath $namespace){throw 'Durable namespace already exists; never reuse'}
 if(Test-Path -LiteralPath 'C:\Program Files\PostgreSQL\18'){throw 'Final install path already exists'}
 if((Get-PSDrive D).Free-lt 3GB){throw 'Insufficient durable free space'}
 $driveAcl=Get-Acl -LiteralPath 'D:\'
 $driveRules=@($driveAcl.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier]))
 if(@($driveRules|Where-Object AccessControlType -eq Deny).Count){throw 'D root has deny rule; traversal requires review'}
 $wanted=[int][Security.AccessControl.FileSystemRights]::ReadAndExecute
 $traverse=@($driveRules|Where-Object{$_.IdentityReference.Value-in @('S-1-1-0','S-1-5-11','S-1-5-32-545','S-1-5-20') -and -not ($_.PropagationFlags-band [Security.AccessControl.PropagationFlags]::InheritOnly) -and (([int]$_.FileSystemRights-band $wanted)-eq $wanted)})
 if(-not $traverse.Count){throw 'No static service-compatible D-root traversal ACL'}
 $discoveryPath=Join-Path $workspace 'docs/verification/T-04.5/discovery.ps1'
 if((Get-FileHash -LiteralPath $discoveryPath).Hash-ne 'bc6c816762875489180957adb2c668a34a05cd98d081a6a11a88027bb3140a0f'){throw 'Discovery source drift'}
 $discovery=& ([scriptblock]::Create([IO.File]::ReadAllText($discoveryPath)))|ConvertFrom-Json
 if(@($discovery.registered_installations).Count -or @($discovery.installed_apps).Count -or @($discovery.matching_services).Count -or @($discovery.listeners_5432).Count -or @($discovery.skipped_paths).Count){throw 'Host conflict/incomplete discovery'}
 $processes=@(Get-CimInstance Win32_Process -Filter "Name='postgres.exe' OR Name='pg_ctl.exe' OR Name='initdb.exe' OR Name LIKE 'postgresql%exe'")
 if($processes.Count){throw 'Existing PG/installer process'}
 return @{result='PREFLIGHT_PASS';administrator=$false;durable_namespace_absent=$true;static_ancestor_traversal=$true;no_pg_process_service_listener=$true}
}
switch($Mode){
 'Preflight' {Preflight|ConvertTo-Json -Compress}
 'Create' {
  $null=Preflight
  foreach($path in @($namespace,$base,$data,$private,(Join-Path $base 'preparation'))){
   if(Test-Path -LiteralPath $path){throw 'New directory exists'}
   Ordinary $path
   $network=if($path-eq $data){'FullControl'}elseif($path-in @($namespace,$base)){'ReadAndExecute'}else{''}
   [IO.DirectoryInfo]::new($path).Create((NewSecurity $true $network))
   CheckAcl $path $network $true
  }
  @{result='RESTRICTED_DIRECTORIES_CREATED';secrets_service_access=$false}|ConvertTo-Json -Compress
 }
 'ApplyData' {
  Ordinary $data;CheckAcl $private '' $true
  $queue=[Collections.Generic.Queue[string]]::new();$queue.Enqueue($data);$count=0
  while($queue.Count){$dir=$queue.Dequeue();Ordinary $dir;Set-Acl -LiteralPath $dir -AclObject (NewSecurity $true 'FullControl');CheckAcl $dir 'FullControl' $true;$count++
   foreach($entry in Get-ChildItem -LiteralPath $dir -Force){if($entry.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Data reparse entry'};if($entry.PSIsContainer){$queue.Enqueue($entry.FullName)}else{Set-Acl -LiteralPath $entry.FullName -AclObject (NewSecurity $false 'FullControl');CheckAcl $entry.FullName 'FullControl' $true;$count++}}
  }
  @{result='DATA_ACL_APPLIED';entries=$count;service_sid='S-1-5-20';data_full_control=$true}|ConvertTo-Json -Compress
 }
 'Verify' {
  CheckAcl $namespace 'ReadAndExecute' $true;CheckAcl $base 'ReadAndExecute' $true;CheckAcl $private '' $true;CheckAcl (Join-Path $base 'preparation') '' $true
  $queue=[Collections.Generic.Queue[string]]::new();$queue.Enqueue($data);$count=0
  while($queue.Count){$dir=$queue.Dequeue();CheckAcl $dir 'FullControl' $true;$count++;foreach($entry in Get-ChildItem -LiteralPath $dir -Force){if($entry.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Data reparse entry'};if($entry.PSIsContainer){$queue.Enqueue($entry.FullName)}else{CheckAcl $entry.FullName 'FullControl' $true;$count++}}}
  foreach($entry in Get-ChildItem -LiteralPath $private -Force){if($entry.PSIsContainer){throw 'Unexpected private subdirectory'};CheckAcl $entry.FullName '' $false}
  $listeners=@([Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()|Where-Object Port -eq 5432)
  if($listeners.Count){throw 'Unexpected TCP5432 listener'}
  @{result='ACL_AND_NO_LISTENER_VERIFIED';data_entries=$count;service_data_full_control=$true;secrets_service_access=$false;listener5432=$false;effective_service_token_access_not_executed=$true}|ConvertTo-Json -Compress
 }
}
