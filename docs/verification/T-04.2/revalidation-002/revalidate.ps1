$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree';if($PWD.Path-ne $root){throw 'Wrong workspace'}
$old='C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree'
$dir=Join-Path $root 'docs/verification/T-04.2/revalidation-002'
$manifest=Get-Content (Join-Path $root 'contracts/task-manifests/T-04.2-revalidation-002.json') -Raw|ConvertFrom-Json
function Need($ok,$why){if(-not $ok){throw $why}}
function HashFile($p){$s=[IO.File]::OpenRead($p);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($s)).ToLower()}finally{$s.Dispose()}}
function Safe($p){$p=[IO.Path]::GetFullPath($p);Need ($p-eq $root -or $p.StartsWith($root+'\',[StringComparison]::OrdinalIgnoreCase)) 'Path escape';$q=$p;while($q){if([IO.File]::Exists($q)-or [IO.Directory]::Exists($q)){Need (-not([IO.File]::GetAttributes($q)-band [IO.FileAttributes]::ReparsePoint)) 'Reparse path'};if($q-eq $root){break};$q=[IO.Path]::GetDirectoryName($q)};return $p}
function NewJSON($p,$o){$p=Safe $p;$b=[Text.UTF8Encoding]::new($false).GetBytes(($o|ConvertTo-Json -Depth 25)+[char]10);$f=[IO.File]::Open($p,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b);$f.Flush($true)}finally{$f.Dispose()}}
foreach($f in $manifest.inputs){Need ((HashFile $f.path)-eq $f.sha256) "Input drift $($f.path)"}
foreach($f in $manifest.reference_files){Need ((HashFile (Safe (Join-Path $root $f.path)))-eq $f.sha256) "Reference drift $($f.path)"}
Safe (Join-Path $root '.tools/smoke/python-3.14.9-venv/Scripts/python.exe')|Out-Null
$runtime=Safe (Join-Path $root '.tools/python-3.14.9')
$venv=Safe (Join-Path $root '.tools/smoke/python-3.14.9-venv')
$receipt=Get-Content docs/verification/T-04.2/extraction-files-001.json -Raw|ConvertFrom-Json
Need ((HashFile '.tools/downloads/python-3.14.9-amd64.zip')-eq $manifest.archive_sha256) 'Archive changed'
$expected=@{}
foreach($f in $receipt.files){$p=Safe (Join-Path $runtime $f.path);Need ((HashFile $p)-eq $f.sha256) "Runtime drift $($f.path)";$expected[$f.path.Replace('\','/')]=$true}
$q=[Collections.Generic.Queue[string]]::new();$q.Enqueue($runtime);$count=0
while($q.Count){foreach($p in [IO.Directory]::EnumerateFileSystemEntries($q.Dequeue())){Safe $p|Out-Null;if([IO.Directory]::Exists($p)){$q.Enqueue($p)}else{$count++;Need $expected.ContainsKey([IO.Path]::GetRelativePath($runtime,$p).Replace('\','/')) 'Extra runtime file'}}}
Need ($count-eq 2206) 'Runtime count differs'
$backup=Safe (Join-Path $dir 'before')
Need (-not(Test-Path -LiteralPath $backup)) 'Recovery already began; inspect receipts/effects, do not repeat'
# Preserve all five exact original files before the first reference edit.
foreach($rel in @($manifest.reference_files.path)+@('docs/python-runtime.json')){
$src=Safe (Join-Path $root $rel);$dst=Safe (Join-Path $backup $rel)
[IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($dst))|Out-Null
[IO.File]::Copy($src,$dst,$false);Need ((HashFile $dst)-eq (HashFile $src)) 'Backup differs'
}
$edits=@()
foreach($f in $manifest.reference_files){
$p=Safe (Join-Path $root $f.path);$b=[IO.File]::ReadAllBytes($p);$text=[Text.UTF8Encoding]::new($false,$true).GetString($b)
Need ([regex]::Matches($text,[regex]::Escape($old)).Count-eq $f.occurrences) 'Reference occurrence mismatch'
$changed=$text.Replace($old,$root);[IO.File]::WriteAllBytes($p,[Text.Encoding]::UTF8.GetBytes($changed))
Need (-not $changed.Contains($old)) 'Old reference remains'
$edits+=@{path=$f.path;before_sha256=$f.sha256;after_sha256=(HashFile $p);replaced=$f.occurrences}
}
NewJSON (Join-Path $dir 'reference-repair-result.json') @{result='PASS';edits=$edits;runtime_files_verified=$count;archive_sha256=$manifest.archive_sha256;utc=[DateTime]::UtcNow.ToString('o')}
foreach($e in @(Get-ChildItem Env:)){if($e.Name-match '^(?i:PYTHON|__PYVENV_LAUNCHER__$)'){Remove-Item -LiteralPath "Env:$($e.Name)"}}
$probe='import sys,json,platform,ssl,sqlite3,venv,ensurepip; assert sys.version_info[:3]==(3,14,9); assert sys.maxsize>2**32; print(json.dumps({"version":platform.python_version(),"executable":sys.executable,"prefix":sys.prefix,"base_prefix":sys.base_prefix,"bits":64,"ssl":ssl.OPENSSL_VERSION,"sqlite":sqlite3.sqlite_version,"bundled_pip":ensurepip.version()}))'
$baseText=& (Join-Path $runtime 'python.exe') -I -B -c $probe 2>&1|Out-String
$baseExit=$LASTEXITCODE
NewJSON (Join-Path $dir 'base-smoke.json') @{exit_code=$baseExit;raw_output=$baseText;utc=[DateTime]::UtcNow.ToString('o')}
Need ($baseExit-eq 0) "Base smoke failed: $baseText"
$base=$baseText|ConvertFrom-Json
Need ($base.executable-eq (Join-Path $runtime 'python.exe') -and $base.prefix-eq $runtime -and $base.base_prefix-eq $runtime) 'Base Python path mismatch'
$venvText=& (Join-Path $venv 'Scripts/python.exe') -I -B -c $probe 2>&1|Out-String
$venvExit=$LASTEXITCODE
NewJSON (Join-Path $dir 'venv-smoke.json') @{exit_code=$venvExit;raw_output=$venvText;utc=[DateTime]::UtcNow.ToString('o')}
Need ($venvExit-eq 0) "Venv smoke failed: $venvText"
$observedVenv=$venvText|ConvertFrom-Json
Need ($observedVenv.executable-eq (Join-Path $venv 'Scripts/python.exe') -and $observedVenv.prefix-eq $venv -and $observedVenv.base_prefix-eq $runtime) 'Venv not using relocated runtime'
$out=Get-Content (Join-Path $backup 'docs/python-runtime.json') -Raw|ConvertFrom-Json
$out.runtime_path=$runtime;$out.observed_runtime=$base;$out.observed_venv=$observedVenv
$out|Add-Member -NotePropertyName relocation_revalidation_ref -NotePropertyValue 'docs/verification/T-04.2/revalidation-002/result.json'
$out|Add-Member -NotePropertyName verification_revision -NotePropertyValue 2
$out|ConvertTo-Json -Depth 25|Set-Content docs/python-runtime.json -Encoding utf8
$result=@{result='PASS';task_id='T-04.2';verification_revision=2;utc=[DateTime]::UtcNow.ToString('o');runtime_files_verified=$count;base=$base;venv=$observedVenv;reference_edits=$edits;output_sha256=(HashFile 'docs/python-runtime.json');side_effects=@('Four exact smoke reference files repaired; current output projected','No installation/venv regeneration/dependencies/system config or historical evidence changes');backend_dependency_compatibility='NOT_CHECKED'}
NewJSON (Join-Path $dir 'result.json') $result
$result|ConvertTo-Json -Depth 25
