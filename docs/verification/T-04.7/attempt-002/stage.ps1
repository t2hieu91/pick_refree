$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
if($PWD.Path-ne $root){throw 'Unexpected workspace'}
$base=Join-Path $root '.tools/pg-first-start-002'
$ev=Join-Path $root 'docs/verification/T-04.7/attempt-002'
function NewJson($name,$value){$b=[Text.UTF8Encoding]::new($false).GetBytes(($value|ConvertTo-Json -Depth 12)+[char]10);$f=[IO.File]::Open((Join-Path $ev $name),[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b,0,$b.Length);$f.Flush($true)}finally{$f.Dispose()}}
foreach($p in @('D:\','D:\Projects',$root,(Join-Path $root '.tools'),(Join-Path $root 'docs'),(Join-Path $root 'docs/verification'),(Join-Path $root 'docs/verification/T-04.7'),$ev)){$i=Get-Item -LiteralPath $p -Force;if(-not $i.PSIsContainer -or ($i.Attributes-band [IO.FileAttributes]::ReparsePoint)){throw 'Unsafe directory'}}
if(Test-Path $base){throw 'Staging base already exists; reconcile previous side effects'}
if(Test-Path (Join-Path $root 'docs/postgres-staging.json')){throw 'Staging projection already exists'}
foreach($name in @('launch-start.json','launch-return.json','launch-pending.json','launch-completed.json','launch-error.json','host-before.json','host-after.json','extract-start.json','native-process.json','native-exit.json','extract-pending.json','extract-failure.json','extracted-files.json','extract-result.json')){if(Test-Path (Join-Path $ev $name)){throw 'Existing runtime receipt; reconcile before launch'}}
$exe='C:\WINDOWS\System32\WindowsPowerShell\v1.0\powershell.exe'
if((Get-FileHash $exe).Hash-ne '60C9B29843624DD8AF6B6A7B26147753BE6AEEF65098B9A503CC50850AFE410F'){throw 'System PowerShell changed'}
$childPath=Join-Path $ev 'stage-child.ps1'
if((Get-FileHash $childPath).Hash-ne 'F5CEC8A4E555E735DF875D85AAF3E7554173EBA30E0B6EB93FAD4CE4CDFE8D22'){throw 'Child payload changed'}
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes([IO.File]::ReadAllText($childPath)))
NewJson 'launch-start.json' @{task_id='T-04.7';utc=[DateTime]::UtcNow.ToString('o');child_script_sha256='f5cec8a4e555e735df875d85aaf3e7554173eba30e0b6eb93fad4ce4cdfe8d22';next_safe_action='Observe single elevated extraction; never retry unknown effects'}
[IO.Directory]::CreateDirectory($base)|Out-Null
foreach($name in @('temp','logs')){[IO.Directory]::CreateDirectory((Join-Path $base $name))|Out-Null}
try{
 $process=Start-Process -FilePath $exe -Verb RunAs -ArgumentList @('-NoProfile','-NonInteractive','-EncodedCommand',$encoded) -WindowStyle Normal -WorkingDirectory $root -PassThru
 NewJson 'launch-return.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o')}
 if(-not $process.WaitForExit(1200000)){NewJson 'launch-pending.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o');reason='Child still active; reconcile, no repeat'};exit 3}
 $process.Refresh();NewJson 'launch-completed.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o');exit_code=$process.ExitCode}
 if($null-eq $process.ExitCode -or $process.ExitCode-ne 0){throw 'Elevated staging child failed; inspect captured receipts'}
 $result=Get-Content (Join-Path $ev 'extract-result.json') -Raw|ConvertFrom-Json
 if($result.child_pid-ne $process.Id -or $result.result-ne 'PASS' -or $result.native_exit_code-ne 0 -or -not $result.host_state_unchanged){throw 'Staging result not proven'}
 Write-Output 'Temporary official installer extraction completed; no cluster/server/service deployment.'
}catch{NewJson 'launch-error.json' @{utc=[DateTime]::UtcNow.ToString('o');error_type=$_.Exception.GetType().FullName;message=$_.Exception.Message;next_safe_action='Stop; inspect existing child/native PIDs/receipts; no retry'};throw}