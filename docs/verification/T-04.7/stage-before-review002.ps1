$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
if($PWD.Path-ne $root){throw 'Unexpected workspace'}
$base=Join-Path $root '.tools/pg-first-start-001'
$ev=Join-Path $root 'docs/verification/T-04.7'
function NewJson($name,$value){$b=[Text.UTF8Encoding]::new($false).GetBytes(($value|ConvertTo-Json -Depth 12)+[char]10);$f=[IO.File]::Open((Join-Path $ev $name),[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b,0,$b.Length);$f.Flush($true)}finally{$f.Dispose()}}
foreach($p in @('D:\','D:\Projects',$root,(Join-Path $root '.tools'),(Join-Path $root 'docs'),(Join-Path $root 'docs/verification'),$ev)){$i=Get-Item -LiteralPath $p -Force;if(-not $i.PSIsContainer -or ($i.Attributes-band [IO.FileAttributes]::ReparsePoint)){throw 'Unsafe directory'}}
if(Test-Path $base){throw 'Staging base already exists; reconcile previous side effects'}
$exe='C:\WINDOWS\System32\WindowsPowerShell\v1.0\powershell.exe'
if((Get-FileHash $exe).Hash-ne '60C9B29843624DD8AF6B6A7B26147753BE6AEEF65098B9A503CC50850AFE410F'){throw 'System PowerShell changed'}
$childPath=Join-Path $ev 'stage-child.ps1'
if((Get-FileHash $childPath).Hash-ne 'E2A630438C14A4407BDAB0BFF6DA2F1AA582F25BD24261FD79C9367ED74FA0DA'){throw 'Child payload changed'}
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes([IO.File]::ReadAllText($childPath)))
NewJson 'launch-start.json' @{task_id='T-04.7';utc=[DateTime]::UtcNow.ToString('o');child_script_sha256='e2a630438c14a4407bdab0bff6da2f1aa582f25bd24261fd79c9367ed74fa0da';next_safe_action='Observe single elevated extraction; never retry unknown effects'}
[IO.Directory]::CreateDirectory($base)|Out-Null
foreach($name in @('temp','logs')){[IO.Directory]::CreateDirectory((Join-Path $base $name))|Out-Null}
try{
 $process=Start-Process -FilePath $exe -Verb RunAs -ArgumentList @('-NoProfile','-NonInteractive','-EncodedCommand',$encoded) -WindowStyle Hidden -WorkingDirectory $root -PassThru
 NewJson 'launch-return.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o')}
 if(-not $process.WaitForExit(1200000)){NewJson 'launch-pending.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o');reason='Child still active; reconcile, no repeat'};exit 3}
 $process.Refresh();NewJson 'launch-completed.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o');exit_code=$process.ExitCode}
 if($null-eq $process.ExitCode -or $process.ExitCode-ne 0){throw 'Elevated staging child failed; inspect captured receipts'}
 $result=Get-Content (Join-Path $ev 'extract-result.json') -Raw|ConvertFrom-Json
 if($result.child_pid-ne $process.Id -or $result.result-ne 'PASS' -or $result.native_exit_code-ne 0 -or -not $result.host_state_unchanged){throw 'Staging result not proven'}
 Write-Output 'Temporary official installer extraction completed; no cluster/server/service deployment.'
}catch{NewJson 'launch-error.json' @{utc=[DateTime]::UtcNow.ToString('o');error_type=$_.Exception.GetType().FullName;message=$_.Exception.Message;next_safe_action='Stop; inspect existing child/native PIDs/receipts; no retry'};throw}