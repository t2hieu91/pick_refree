$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
$base=Join-Path $root '.tools/pg-first-start-003'
$stage=Join-Path $base 'stage'
$ev=Join-Path $root 'docs/verification/T-04.7/attempt-003'
$installer=Join-Path $root '.tools/downloads/postgresql-18.6-5-windows-x64.exe'
function NewJson($name,$value){$b=[Text.UTF8Encoding]::new($false).GetBytes(($value|ConvertTo-Json -Depth 30)+[char]10);$f=[IO.File]::Open((Join-Path $ev $name),[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b,0,$b.Length);$f.Flush($true)}finally{$f.Dispose()}}
function SafeDir($path){$i=Get-Item -LiteralPath $path -Force;if(-not $i.PSIsContainer -or ($i.Attributes-band [IO.FileAttributes]::ReparsePoint)){throw 'Nonordinary target directory'}}
function Canon($value){
 if($null-eq $value){return $null}
 if($value-is [Collections.IDictionary]){$o=[ordered]@{};foreach($k in @($value.Keys|Sort-Object)){$o[[string]$k]=Canon $value[$k]};return $o}
 if($value-is [pscustomobject]){$o=[ordered]@{};foreach($p in @($value.PSObject.Properties|Sort-Object Name)){$o[$p.Name]=Canon $p.Value};return $o}
 if($value-is [array]){return ,@($value|ForEach-Object{Canon $_})}
 return $value
}
function HashText($text){$sha=[Security.Cryptography.SHA256]::Create();try{return ([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text)))).Replace('-','').ToLowerInvariant()}finally{$sha.Dispose()}}
function HostSnapshot {
 $discovery=& (Join-Path $root 'docs/verification/T-04.5/discovery.ps1')|ConvertFrom-Json
 $vc=@();foreach($p in @('HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64','HKLM:\SOFTWARE\WOW6432Node\Microsoft\VisualStudio\14.0\VC\Runtimes\x64')){if(Test-Path $p){$v=Get-ItemProperty $p;$vc+=@{path=$p;installed=$v.Installed;version=$v.Version;major=$v.Major;minor=$v.Minor;bld=$v.Bld;rbld=$v.Rbld}}else{$vc+=@{path=$p;exists=$false}}}
 $accounts=@(Get-CimInstance Win32_UserAccount -Filter 'LocalAccount=True'|Select-Object -ExpandProperty SID|Sort-Object)
 $selected=[ordered]@{registered_installations=$discovery.registered_installations;installed_apps=$discovery.installed_apps;matching_services=$discovery.matching_services;listeners_5432=$discovery.listeners_5432;known_locations=$discovery.known_locations;path_tools=$discovery.path_tools;vc_runtime=$vc;local_account_count=$accounts.Count;local_account_sid_sha256=(HashText ($accounts -join [char]10))}
 return @{selected=$selected;canonical_sha256=(HashText ((Canon $selected)|ConvertTo-Json -Depth 30 -Compress));discovery=$discovery}
}
$evidenceSafe=$false
try {
foreach($p in @('D:\','D:\Projects',$root,(Join-Path $root '.tools'),$base,(Join-Path $base 'temp'),(Join-Path $base 'logs'),(Join-Path $root 'docs'),(Join-Path $root 'docs/verification'),(Join-Path $root 'docs/verification/T-04.7'),$ev)){SafeDir $p}
$evidenceSafe=$true
Set-Location -LiteralPath $root
if((Get-FileHash (Join-Path $root 'docs/verification/T-04.5/discovery.ps1')).Hash-ne 'BC6C816762875489180957ADB2C668A34A05CD98D081A6A11A88027BB3140A0F'){throw 'Discovery script fingerprint changed'}
$principal=New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent());if(-not $principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)){throw 'Elevated staging token required'}
$policyRows=@(Get-ExecutionPolicy -List);$policyScopes=[ordered]@{};foreach($row in $policyRows){$policyScopes[[string]$row.Scope]=[string]$row.ExecutionPolicy};$effectivePolicy=[string](Get-ExecutionPolicy)
NewJson 'child-start.json' @{task_id='T-04.7';attempt_id='T-04.7-A03';utc=[DateTime]::UtcNow.ToString('o');child_pid=$PID;administrator=$true;effective_execution_policy=$effectivePolicy;execution_policy_scopes=$policyScopes;next_safe_action='Continue this one reviewed child only'}
if($effectivePolicy-ne 'Bypass' -or $policyScopes.Process-ne 'Bypass' -or $policyScopes.MachinePolicy-ne 'Undefined' -or $policyScopes.UserPolicy-ne 'Undefined' -or $policyScopes.CurrentUser-ne 'Undefined' -or $policyScopes.LocalMachine-ne 'Undefined'){throw 'Unexpected execution policy scope/effective value; stop before discovery or installer'}
if(Test-Path $stage){throw 'Stage already exists; reconcile, do not retry'}
if(Test-Path (Join-Path $root 'docs/postgres-staging.json')){throw 'Staging projection exists before extraction; reconcile'}
if((Get-FileHash $installer).Hash-ne '227E2BC08091B4C2B8338C7D61B11D057F895711480B006F90BFCFCD2410A58A'){throw 'Installer changed'}
$sig=Get-AuthenticodeSignature $installer
if($sig.Status-ne 'Valid' -or $sig.SignerCertificate.Thumbprint-ne '7BEDD1269FCCF7A5D95F18274750B79893C06C70'){throw 'Installer trust changed'}
if((Get-PSDrive D).Free-lt 4GB){throw 'Insufficient staging/temp space'}
$env:TEMP=Join-Path $base 'temp';$env:TMP=$env:TEMP
$before=HostSnapshot
NewJson 'host-before.json' $before
if(@($before.discovery.registered_installations).Count -or @($before.discovery.installed_apps).Count -or @($before.discovery.matching_services).Count -or @($before.discovery.listeners_5432).Count -or @($before.discovery.skipped_paths).Count){throw 'Existing/conflicting PG state or incomplete discovery'}
$old=@(Get-CimInstance Win32_Process -Filter "Name='postgres.exe' OR Name='pg_ctl.exe' OR Name LIKE 'postgresql%exe'")
if($old.Count){throw 'Existing PG/installer process; reconcile'}
try{
 $stdout=Join-Path $base 'logs/extract.stdout.txt';$stderr=Join-Path $base 'logs/extract.stderr.txt'
 foreach($p in @($stdout,$stderr)){if(Test-Path $p){throw 'Native receipt exists'}}
 $args=@('--mode','unattended','--unattendedmodeui','none','--extract-only','1','--install_runtimes','0','--create_shortcuts','0','--prefix',$stage)
 NewJson 'extract-start.json' @{task_id='T-04.7';utc=[DateTime]::UtcNow.ToString('o');child_pid=$PID;installer_sha256='227e2bc08091b4c2b8338c7d61b11d057f895711480b006f90bfcfcd2410a58a';arguments=$args;temp=$env:TEMP;stage=$stage}
 $native=Start-Process -FilePath $installer -ArgumentList $args -WindowStyle Hidden -PassThru -RedirectStandardOutput $stdout -RedirectStandardError $stderr
 NewJson 'native-process.json' @{pid=$native.Id;utc=[DateTime]::UtcNow.ToString('o');next_safe_action='Observe existing extraction, never relaunch'}
 if(-not $native.WaitForExit(900000)){NewJson 'extract-pending.json' @{pid=$native.Id;utc=[DateTime]::UtcNow.ToString('o');reason='Extraction timeout; process may still run; do not retry'};exit 3}
 $native.Refresh()
 NewJson 'native-exit.json' @{pid=$native.Id;utc=[DateTime]::UtcNow.ToString('o');exit_code=$native.ExitCode}
 if($null-eq $native.ExitCode -or $native.ExitCode-ne 0){throw 'Native extraction failed'}
 SafeDir $stage
 $queue=New-Object 'Collections.Generic.Queue[string]';$queue.Enqueue($stage)
 $fileList=New-Object 'Collections.Generic.List[IO.FileInfo]'
 while($queue.Count-gt 0){
  $current=$queue.Dequeue();SafeDir $current
  foreach($entry in @(Get-ChildItem -LiteralPath $current -Force)){
   if($entry.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Extracted link rejected before traversal/hash'}
   if($entry.PSIsContainer){$queue.Enqueue($entry.FullName)}else{$fileList.Add($entry)}
  }
 }
 $files=@($fileList.ToArray())
 $inventory=@($files|Sort-Object FullName|ForEach-Object{@{path=$_.FullName.Substring($stage.Length+1);bytes=$_.Length;sha256=(Get-FileHash $_.FullName).Hash.ToLowerInvariant()}})
 NewJson 'extracted-files.json' $inventory
 $post=HostSnapshot
 NewJson 'host-after.json' $post
 if($before.canonical_sha256-ne $post.canonical_sha256){throw 'Relevant PG/runtime/account host state changed during staging'}
 $scriptCandidates=@($files|Where-Object{$_.Name-eq 'initcluster.ps1'})
 $binCandidates=@($files|Where-Object{$_.Name-eq 'postgres.exe'})
 if($scriptCandidates.Count-ne 1 -or $binCandidates.Count-ne 1){throw 'Unexpected extracted layout; inspect without guessing'}
 $binary=@();foreach($name in @('postgres.exe','initdb.exe','pg_ctl.exe','psql.exe','pg_dump.exe','pg_restore.exe')){$p=Join-Path $binCandidates[0].DirectoryName $name;if(-not(Test-Path $p -PathType Leaf)){throw 'Expected staging binary absent'};$f=Get-Item $p;$binary+=@{path=$p;sha256=(Get-FileHash $p).Hash.ToLowerInvariant();file_version=$f.VersionInfo.FileVersion;product_version=$f.VersionInfo.ProductVersion}}
 $report=@{task_id='T-04.7';observed_at_utc=[DateTime]::UtcNow.ToString('o');attempt_id='T-04.7-A03';status='EXTRACTED_TEMP_TOOLS_NOT_DEPLOYED';stage_path=$stage;native_exit_code=$native.ExitCode;file_count=$files.Count;total_bytes=($files|Measure-Object Length -Sum).Sum;file_inventory_sha256=(Get-FileHash (Join-Path $ev 'extracted-files.json')).Hash.ToLowerInvariant();bundled_initcluster_path=$scriptCandidates[0].FullName;bundled_initcluster_sha256=(Get-FileHash $scriptCandidates[0].FullName).Hash.ToLowerInvariant();binaries=$binary;host_state_unchanged=$true;host_state_sha256=$post.canonical_sha256;limitations=@('No separately invoked PG tools/initdb/server by this unit; vendor extraction internal behavior is not asserted absent','No cluster/initdb/server/service/database action','Final normal GUI installation remains separate NOT_READY unit')}
 $projection=Join-Path $root 'docs/postgres-staging.json';if(Test-Path $projection){throw 'Projection exists'}
 $b=[Text.UTF8Encoding]::new($false).GetBytes(($report|ConvertTo-Json -Depth 20)+[char]10);$f=[IO.File]::Open($projection,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b,0,$b.Length);$f.Flush($true)}finally{$f.Dispose()}
 NewJson 'extract-result.json' @{result='PASS';task_id='T-04.7';child_pid=$PID;utc=[DateTime]::UtcNow.ToString('o');native_exit_code=0;projection_sha256=(Get-FileHash $projection).Hash.ToLowerInvariant();host_state_unchanged=$true}
}catch{NewJson 'extract-failure.json' @{utc=[DateTime]::UtcNow.ToString('o');error_type=$_.Exception.GetType().FullName;message=$_.Exception.Message;stage_exists=(Test-Path $stage);next_safe_action='Stop and reconcile native PID/receipts/state; never relaunch or delete partial staging'};throw}
}catch{
 if($evidenceSafe){try{NewJson 'child-failure.json' @{task_id='T-04.7';attempt_id='T-04.7-A03';utc=[DateTime]::UtcNow.ToString('o');child_pid=$PID;error_type=$_.Exception.GetType().FullName;message=$_.Exception.Message;stage_exists=(Test-Path $stage);next_safe_action='Stop and reconcile receipts/processes/state; never relaunch this attempt'}}catch{}}
 throw
}

