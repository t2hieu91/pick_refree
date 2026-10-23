$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
$dir=Join-Path $root 'docs/verification/T-04/uac-preflight-001'
$probeId='T04-UAC-20261023-001'
function NewReceipt($name,$data){
 $bytes=[Text.UTF8Encoding]::new($false).GetBytes(($data|ConvertTo-Json -Depth 8)+[char]10)
 $file=[IO.File]::Open((Join-Path $dir $name),[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
 try{$file.Write($bytes,0,$bytes.Length);$file.Flush($true)}finally{$file.Dispose()}
}
if($PWD.Path -ne $root){throw 'Unexpected workspace'}
foreach($path in @('D:\','D:\Projects',$root,(Join-Path $root 'docs'),(Join-Path $root 'docs/verification'),(Join-Path $root 'docs/verification/T-04'),$dir)){
 $item=Get-Item -LiteralPath $path -Force
 if(-not $item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)){throw 'Unexpected target directory type'}
}
$exe='C:\WINDOWS\System32\WindowsPowerShell\v1.0\powershell.exe'
if((Get-FileHash -LiteralPath $exe).Hash -ne '60C9B29843624DD8AF6B6A7B26147753BE6AEEF65098B9A503CC50850AFE410F'){throw 'System PowerShell fingerprint changed'}
$dest=Join-Path $dir 'uac-child-result.json'
if(Test-Path -LiteralPath $dest){throw 'UAC receipt already exists; reconcile instead of repeat'}
$child=@'
$ErrorActionPreference='Stop'
$target='D:\Projects\pick_refree\docs\verification\T-04\uac-preflight-001\uac-child-result.json'
$parent='D:\Projects\pick_refree\docs\verification\T-04\uac-preflight-001'
foreach($path in @('D:\','D:\Projects','D:\Projects\pick_refree','D:\Projects\pick_refree\docs','D:\Projects\pick_refree\docs\verification','D:\Projects\pick_refree\docs\verification\T-04',$parent)){
 $item=Get-Item -LiteralPath $path -Force
 if(-not $item.PSIsContainer -or ($item.Attributes -band [IO.FileAttributes]::ReparsePoint)){throw 'Unsafe receipt directory'}
}
$principal=New-Object Security.Principal.WindowsPrincipal([Security.Principal.WindowsIdentity]::GetCurrent())
$admin=$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)
$result=@{probe_id='T04-UAC-20261023-001';observed_at_utc=[DateTime]::UtcNow.ToString('o');administrator=$admin;process_id=$PID;operation='Token check and receipt only; no installer/config/service/database actions'}
$bytes=[Text.UTF8Encoding]::new($false).GetBytes(($result|ConvertTo-Json)+[char]10)
$file=[IO.File]::Open($target,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
try{$file.Write($bytes,0,$bytes.Length);$file.Flush($true)}finally{$file.Dispose()}
if(-not $admin){exit 5}
exit 0
'@
$encoded=[Convert]::ToBase64String([Text.Encoding]::Unicode.GetBytes($child))
$hasher=[Security.Cryptography.SHA256]::Create()
try{$payloadSha=([BitConverter]::ToString($hasher.ComputeHash([Text.Encoding]::Unicode.GetBytes($child)))).Replace('-','').ToLowerInvariant()}finally{$hasher.Dispose()}
NewReceipt 'launch-start.json' @{probe_id=$probeId;utc=[DateTime]::UtcNow.ToString('o');exe=$exe;child_payload_sha256=$payloadSha;next_safe_action='Observe UAC consent and child receipt; do not repeat launch while pending'}
try{
 $process=Start-Process -FilePath $exe -Verb RunAs -ArgumentList @('-NoProfile','-NonInteractive','-EncodedCommand',$encoded) -WindowStyle Hidden -PassThru
 NewReceipt 'launch-return.json' @{probe_id=$probeId;utc=[DateTime]::UtcNow.ToString('o');process_id=$process.Id;launch_returned=$true}
 $finished=$process.WaitForExit(30000)
 if(-not $finished){NewReceipt 'launch-pending.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o');next_safe_action='Reconcile existing process and result; never relaunch'};exit 3}
 $process.Refresh()
 NewReceipt 'launch-completed.json' @{process_id=$process.Id;utc=[DateTime]::UtcNow.ToString('o');exit_code=$process.ExitCode;receipt_exists=(Test-Path -LiteralPath $dest)}
 if($null -eq $process.ExitCode -or $process.ExitCode -ne 0){throw 'Elevated child did not exit successfully'}
 if(-not (Test-Path -LiteralPath $dest)){throw 'Elevated child returned without receipt'}
 $result=Get-Content -LiteralPath $dest -Raw|ConvertFrom-Json
 if($result.probe_id -ne $probeId -or $result.process_id -ne $process.Id -or $result.administrator -ne $true){throw 'Administrator capability not proven'}
 Write-Output 'Elevated token probe succeeded; no PostgreSQL installation performed.'
 exit 0
}catch{
 $code=$null
 if($_.Exception.NativeErrorCode){$code=$_.Exception.NativeErrorCode}
 elseif($_.Exception.InnerException.NativeErrorCode){$code=$_.Exception.InnerException.NativeErrorCode}
 NewReceipt 'launch-error.json' @{probe_id=$probeId;utc=[DateTime]::UtcNow.ToString('o');error_type=$_.Exception.GetType().FullName;native_error_code=$code;message=$_.Exception.Message;next_safe_action='Stop; reconcile error/process/receipt before any retry'}
 throw
}