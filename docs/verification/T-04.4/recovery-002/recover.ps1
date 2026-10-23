$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree';if($PWD.Path-ne $root){throw 'Wrong workspace'}
$dir=Join-Path $root 'docs/verification/T-04.4/recovery-002'
$manifest=Get-Content contracts/task-manifests/T-04.4-recovery-002.json -Raw|ConvertFrom-Json
function Need($ok,$why){if(-not $ok){throw $why}}
function HashFile($p){$s=[IO.File]::OpenRead($p);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($s)).ToLower()}finally{$s.Dispose()}}
function Safe($p){$p=[IO.Path]::GetFullPath($p);Need ($p-eq $root -or $p.StartsWith($root+'\',[StringComparison]::OrdinalIgnoreCase)) 'Path escape';$q=$p;while($q){if([IO.File]::Exists($q)-or [IO.Directory]::Exists($q)){Need (-not([IO.File]::GetAttributes($q)-band [IO.FileAttributes]::ReparsePoint)) 'Reparse path'};if($q-eq $root){break};$q=[IO.Path]::GetDirectoryName($q)};return $p}
function NewJSON($p,$o){$p=Safe $p;$b=[Text.UTF8Encoding]::new($false).GetBytes(($o|ConvertTo-Json -Depth 25)+[char]10);$f=[IO.File]::Open($p,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b);$f.Flush($true)}finally{$f.Dispose()}}

foreach($f in $manifest.inputs){Need ((HashFile $f.path)-eq $f.sha256) "Input drift $($f.path)"}
$runtime=Safe (Join-Path $root '.tools/uv-0.13.5')
$uv=Safe (Join-Path $runtime 'uv.exe')
$python=Safe (Join-Path $root '.tools/python-3.14.9/python.exe')
$receipt=Get-Content docs/verification/T-04.4/extraction-files-001.json -Raw|ConvertFrom-Json
Need ((HashFile '.tools/downloads/uv-0.13.5-x86_64-pc-windows-msvc.zip')-eq $manifest.archive_sha256) 'Archive drift'
$expected=@{}
foreach($f in $receipt.files){$p=Safe (Join-Path $runtime $f.path);Need ((HashFile $p)-eq $f.sha256) 'Runtime drift';$expected[$f.path.Replace('\','/')]=$true}
$q=[Collections.Generic.Queue[string]]::new();$q.Enqueue($runtime);$count=0
while($q.Count){foreach($p in [IO.Directory]::EnumerateFileSystemEntries($q.Dequeue())){Safe $p|Out-Null;if([IO.Directory]::Exists($p)){$q.Enqueue($p)}else{$count++;Need $expected.ContainsKey([IO.Path]::GetRelativePath($runtime,$p).Replace('\','/')) 'Unexpected uv file'}}}
Need ($count-eq 3) 'Runtime file count'
Need (@(Get-ChildItem -LiteralPath (Safe (Join-Path $root '.tools/smoke/uv-0.13.5')) -Recurse -File -Force).Count-eq 0) 'Old failed-smoke unexpected files'
$smoke=Safe (Join-Path $root '.tools/smoke/uv-0.13.5-recovery-002')
Need (-not(Test-Path -LiteralPath $smoke) -and -not(Test-Path docs/backend-lock-tool.json) -and -not(Test-Path (Join-Path $dir 'result.json'))) 'Recovery effects already exist; reconcile rather than repeat'
[IO.Directory]::CreateDirectory($smoke)|Out-Null
foreach($e in @(Get-ChildItem Env:)){if($e.Name-match '^(?i:UV_|PYTHON|VIRTUAL_ENV$|__PYVENV_LAUNCHER__$)'){Remove-Item -LiteralPath "Env:$($e.Name)"}}
$env:TEMP=Join-Path $smoke 'temp';$env:TMP=$env:TEMP;[IO.Directory]::CreateDirectory($env:TEMP)|Out-Null
$env:UV_NO_CONFIG='1';$env:UV_OFFLINE='1';$env:UV_NO_ENV_FILE='1';$env:UV_NO_PROGRESS='1';$env:UV_PYTHON_DOWNLOADS='never';$env:UV_PYTHON_PREFERENCE='only-system'
$env:PYTHONDONTWRITEBYTECODE='1'
$env:UV_CACHE_DIR=Join-Path $smoke 'cache';$env:UV_TOOL_DIR=Join-Path $smoke 'tools';$env:UV_TOOL_BIN_DIR=Join-Path $smoke 'bin';$env:UV_PYTHON_INSTALL_DIR=Join-Path $smoke 'python';$env:UV_PROJECT_ENVIRONMENT=Join-Path $smoke 'venv'
function ProbeUV($name,[string[]]$UvArguments){
$raw=& $uv @UvArguments 2>&1|Out-String;$nativeExit=$LASTEXITCODE
NewJSON (Join-Path $dir "$name.json") @{command=$name;arguments=$UvArguments;exit_code=$nativeExit;raw_output=$raw;utc=[DateTime]::UtcNow.ToString('o')}
Need ($nativeExit-eq 0) "uv $name failed (see captured receipt): $raw"
return $raw
}
Push-Location $smoke
try{
$version=(ProbeUV 'version' @('--no-config','--offline','--version')).Trim()
Need ($version-match '^uv 0\.13\.5(?:\s|$)') 'Version differs'
$lockHelp=ProbeUV 'lock-help' @('--no-config','--offline','lock','--help')
Need ($lockHelp-match '(?m)^\s*--check(?:\s|$)') 'Canonical lock --check unavailable'
$syncHelp=ProbeUV 'sync-help' @('--no-config','--offline','sync','--help')
Need ($syncHelp-match '(?m)^\s*--locked(?:\s|$)' -and $syncHelp-match '(?m)^\s*--frozen(?:\s|$)') 'Sync lock/frozen capabilities unavailable'
$found=(ProbeUV 'python-find' @('--no-config','--offline','--no-python-downloads','python','find',$python)).Trim()
Need ([IO.Path]::GetFullPath($found)-eq $python) 'Selected Python differs'
}finally{Pop-Location}
$at=[DateTime]::UtcNow.ToString('o')
$out=@{schema_version=1;task_id='T-04.4';observed_status='TOOL_SMOKE_PASSED';observed_at_utc=$at;tool='uv';version=$version;executable=$uv;runtime_path=$runtime;selected_python=$found;python_runtime_ref='docs/python-runtime.json';python_verified_revision=2;archive_sha256=$manifest.archive_sha256;runtime_file_count=3;lock_help_check_flag=$true;sync_help_locked_flag=$true;sync_help_frozen_flag=$true;app_dependency_compatibility='NOT_CHECKED';parent_task_complete=$false;historical_failure_ref='docs/verification/T-04.4/phase-smoke-failure-001.json';recovery_evidence_ref='docs/verification/T-04.4/recovery-002/result.json';limits=@('Tool version/help and existing interpreter selection only','No actual backend lock/sync/package compatibility yet')}
NewJSON (Join-Path $root 'docs/backend-lock-tool.json') $out
$result=@{result='PASS';utc=$at;runtime_files_verified=3;version=$version;executable=$uv;selected_python=$found;lock_help_check_flag=$true;sync_help_locked_flag=$true;sync_help_frozen_flag=$true;output_sha256=(HashFile 'docs/backend-lock-tool.json');side_effects=@('Existing uv queried offline only after full provenance','New isolated recovery cwd/temp/cache and factual output','No install/extract/selfupdate/actual lock/sync/app restore; oldfailure preserved')}
NewJSON (Join-Path $dir 'result.json') $result
$result|ConvertTo-Json -Depth 20
