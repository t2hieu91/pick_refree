$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$base='D:\PickRefereeData\PostgreSQL18';$data=Join-Path $base 'data';$private=Join-Path $base 'secrets'
function Ordinary([string]$path){
 $full=[IO.Path]::GetFullPath($path);$probe=[IO.Path]::GetPathRoot($full)
 foreach($part in $full.Substring($probe.Length).Split('\')){if(-not $part){continue};$probe=Join-Path $probe $part;if(Test-Path -LiteralPath $probe){if((Get-Item -LiteralPath $probe -Force).Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Reparse ancestor'}}}
}
function AclInfo([string]$path){
 Ordinary $path
 $e=Get-Item -LiteralPath $path -Force
 if($e.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Reparse path'}
 $a=Get-Acl -LiteralPath $path
 return @{path=$path;owner=$a.GetOwner([Security.Principal.SecurityIdentifier]).Value;protected=$a.AreAccessRulesProtected;rules=@($a.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier])|ForEach-Object{@{sid=$_.IdentityReference.Value;rights=[int]$_.FileSystemRights;type=[string]$_.AccessControlType;inherited=$_.IsInherited;inheritance=[int]$_.InheritanceFlags;propagation=[int]$_.PropagationFlags}})}
}
$me=[Security.Principal.WindowsIdentity]::GetCurrent().User.Value
$allowed=@($me,'S-1-5-18','S-1-5-32-544','S-1-5-20','S-1-3-0')
$all=[Collections.Generic.List[object]]::new();$queue=[Collections.Generic.Queue[string]]::new();Ordinary $data;$queue.Enqueue($data)
while($queue.Count){$dir=$queue.Dequeue();Ordinary $dir;$all.Add((Get-Item -LiteralPath $dir -Force));foreach($e in Get-ChildItem -LiteralPath $dir -Force){Ordinary $e.FullName;if($e.PSIsContainer){$queue.Enqueue($e.FullName)}else{$all.Add($e)}}}
$count=0;$missing=0;$extra=0;$denies=0;$protected=0
foreach($e in $all){
 $a=AclInfo $e.FullName;$count++;if($a.protected){$protected++}
 if(@($a.rules|Where-Object{$_.type-eq 'Deny'}).Count){$denies++}
 if(@($a.rules|Where-Object{$_.sid-notin $allowed}).Count){$extra++}
 if(-not @($a.rules|Where-Object{$_.sid-eq 'S-1-5-20' -and $_.type-eq 'Allow' -and -not ($_.propagation-band 2) -and (($_.rights-band 2032127)-eq 2032127)}).Count){$missing++}
}
Ordinary $private
$privateInfo=@(Get-ChildItem -LiteralPath $private -Force|ForEach-Object{@{name=$_.Name;bytes=$_.Length;acl=(AclInfo $_.FullName)}})
$expectedServiceCommand='"C:\Program Files\PostgreSQL\18\bin\pg_ctl.exe" runservice -N "postgresql-x64-18" -D "D:\PickRefereeData\PostgreSQL18\data" -w'
$services=@(Get-CimInstance Win32_Service -Filter "Name LIKE '%postgres%'"|ForEach-Object{@{name=$_.Name;state=$_.State;account_is_networkservice=($_.StartName-eq 'NT AUTHORITY\NetworkService');command_matches_expected=($_.PathName-eq $expectedServiceCommand);pid=$_.ProcessId;start_mode=$_.StartMode}})
$processes=@(Get-CimInstance Win32_Process -Filter "Name='postgres.exe' OR Name='pg_ctl.exe' OR Name='initdb.exe'"|Select-Object Name,ProcessId,ParentProcessId,ExecutablePath,CreationDate)
$listeners=@(Get-NetTCPConnection -State Listen -LocalPort 5432|Select-Object LocalAddress,LocalPort,OwningProcess)
$owned=@(Get-CimInstance Win32_Process -Filter "Name='python.exe' OR Name='powershell.exe' OR Name='pwsh.exe'"|Where-Object{$_.CommandLine-and ($_.CommandLine.Contains('attempt-002\runner.py') -or $_.CommandLine.Contains('attempt-002/runner.py'))}|Select-Object ProcessId,Name)
$roots=@();foreach($p in @('D:\PickRefereeData',$base,$data,$private,(Join-Path $base 'preparation'))){$roots+=AclInfo $p}
$logCandidates=@((Join-Path $base 'preparation\manual-install.log'),(Join-Path ([Environment]::GetFolderPath('LocalApplicationData')) 'Temp\install-postgresql.log'),'C:\Windows\Temp\install-postgresql.log')
$logs=@();foreach($p in $logCandidates){if(Test-Path -LiteralPath $p -PathType Leaf){$null=Ordinary $p;$i=Get-Item -LiteralPath $p;if($i.Length-gt 32MB){throw 'Log too large for bounded inspection'};$body=[IO.File]::ReadAllText($p);$marker='Switching to upgrade mode with cluster:';$logs+=@{path=$p;bytes=$i.Length;sha256=(Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash.ToLower();upgrade_marker_count=([regex]::Matches($body,[regex]::Escape($marker))).Count;exact_data_marker_count=([regex]::Matches($body,[regex]::Escape($marker+' '+$data))).Count;initcluster_mentions=([regex]::Matches($body,'(?i)initcluster')).Count};$body=$null}}
@{utc=[DateTime]::UtcNow.ToString('o');current_user_sid=$me;services=$services;processes=$processes;listeners=$listeners;old_owned_runners=$owned;roots=$roots;private_files=$privateInfo;data_acl_summary=@{entries=$count;missing_service_full=$missing;unexpected_principal=$extra;deny_entries=$denies;protected_entries=$protected};policies=@(Get-ExecutionPolicy -List|ForEach-Object{@{scope=[string]$_.Scope;policy=[string]$_.ExecutionPolicy}});installer_logs=$logs;no_acl_or_system_mutation=$true}|ConvertTo-Json -Depth 10 -Compress
