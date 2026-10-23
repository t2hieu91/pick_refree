param([Parameter(Mandatory=$true)][ValidateSet('Download','Extract','Smoke')][string]$Phase)
$ErrorActionPreference='Stop'
$root=[IO.Path]::GetFullPath($PWD.Path)
$tools=Join-Path $root '.tools'
$target=Join-Path $tools 'python-3.14.9'
$archive=Join-Path $tools 'downloads\python-3.14.9-amd64.zip'
$partial=$archive+'.partial'
$source='https://www.python.org/ftp/python/3.14.9/python-3.14.9-amd64.zip'
$expected='874d01bac04b470c6e1422dfccb9e182b9efe90c6a8adc5fc50d66bf84c40191'
$manifest=Join-Path $root 'docs\verification\T-04.2\windows-3.14.9.json'
$receipt=Join-Path $root 'docs\verification\T-04.2\extraction-files-001.json'
$smoke=Join-Path $tools 'smoke\python-3.14.9-venv'
function Require-Condition($condition,$message){if(-not $condition){throw $message}}
function Check-ContainedPath([string]$path){
$probe=[IO.Path]::GetFullPath($path)
Require-Condition ($probe-eq $root -or $probe.StartsWith($root+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) "Path outside workspace: $path"
while($probe){
if(Test-Path -LiteralPath $probe){Require-Condition (-not ((Get-Item -LiteralPath $probe -Force).Attributes -band [IO.FileAttributes]::ReparsePoint)) "Reparse point refused: $probe"}
if($probe-eq $root){break}
$parent=[IO.Directory]::GetParent($probe);Require-Condition ($null-ne $parent) 'Path ancestry did not reach workspace';$probe=$parent.FullName
}}
function Verify-Archive(){Require-Condition (Test-Path -LiteralPath $archive -PathType Leaf) 'Archive missing';Require-Condition ((Get-FileHash -LiteralPath $archive).Hash.ToLower()-eq $expected) 'Archive SHA mismatch'}
function Compare-FileRecords($saved,$actual){
Require-Condition (@($saved).Count-eq @($actual).Count) 'Extraction file count changed'
$map=@{}
foreach($file in $saved){$key=([string]$file.path).ToLowerInvariant();Require-Condition (-not $map.ContainsKey($key)) 'Duplicate saved runtime path';$map[$key]=[string]$file.sha256}
$seen=@{}
foreach($file in $actual){$key=([string]$file.path).ToLowerInvariant();Require-Condition (-not $seen.ContainsKey($key)) 'Duplicate actual runtime path';$seen[$key]=$true;Require-Condition ($map.ContainsKey($key) -and $map[$key]-eq [string]$file.sha256) 'Extraction file set/hash changed'}
}
function Get-ArchiveEntries($zip){
$names=@{};$result=@();$prefix=$target+[IO.Path]::DirectorySeparatorChar
foreach($entry in $zip.Entries){
$dest=[IO.Path]::GetFullPath((Join-Path $target $entry.FullName))
Require-Condition ($dest.StartsWith($prefix,[StringComparison]::OrdinalIgnoreCase)) 'Archive entry escapes target'
Require-Condition ((($entry.ExternalAttributes -shr 16)-band 61440)-ne 40960) 'Archive symlink entry refused'
Check-ContainedPath $dest
if(-not $entry.FullName.EndsWith('/')){
$key=$dest.ToLowerInvariant();Require-Condition (-not $names.ContainsKey($key)) 'Duplicate archive file path';$names[$key]=$true
$result+=@{entry=$entry;destination=$dest;relative=[IO.Path]::GetRelativePath($target,$dest)}
}}
Require-Condition ($result.Count-gt 0) 'Empty archive'
return $result
}
function Verify-RuntimeAgainstArchive(){
Verify-Archive
$zip=[IO.Compression.ZipFile]::OpenRead($archive)
try{
$entries=@(Get-ArchiveEntries $zip);$hashes=@()
foreach($item in $entries){
Require-Condition (Test-Path -LiteralPath $item.destination -PathType Leaf) "Runtime file missing: $($item.relative)"
$stream=$item.entry.Open();$sha=[Security.Cryptography.SHA256]::Create()
try{$wanted=[Convert]::ToHexString($sha.ComputeHash($stream)).ToLower()}finally{$stream.Dispose();$sha.Dispose()}
Require-Condition ((Get-FileHash -LiteralPath $item.destination).Hash.ToLower()-eq $wanted) "Runtime file differs from official archive: $($item.relative)"
$hashes+=@{path=$item.relative;sha256=$wanted}
}
$queue=[Collections.Generic.Queue[string]]::new();$queue.Enqueue($target);$count=0
while($queue.Count){$dir=$queue.Dequeue();foreach($item in Get-ChildItem -LiteralPath $dir -Force){Check-ContainedPath $item.FullName;if($item.PSIsContainer){$queue.Enqueue($item.FullName)}else{$count++}}}
Require-Condition ($count-eq $entries.Count) 'Unexpected runtime files'
return $hashes
}finally{$zip.Dispose()}
}
foreach($path in @($tools,$target,$archive,$partial,$manifest,$receipt,$smoke)){Check-ContainedPath $path}
Require-Condition (-not(Test-Path -LiteralPath $partial)) 'Unreconciled partial download exists; preserve and stop'
Require-Condition (-not(Test-Path -LiteralPath $smoke)) 'Smoke venv already exists; reconcile prior effects before any action'
if($Phase-eq 'Download'){
Require-Condition (-not(Test-Path -LiteralPath $target) -and -not(Test-Path -LiteralPath $receipt)) 'Existing runtime/extraction receipt requires reconciliation before download'
if(-not(Test-Path -LiteralPath $manifest)){Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.14.9/windows-3.14.9.json' -OutFile $manifest -TimeoutSec 60}
$index=Get-Content -LiteralPath $manifest -Raw|ConvertFrom-Json
$entry=@($index.versions|Where-Object id -eq 'pythoncore-3.14-64')
Require-Condition ($entry.Count-eq 1 -and $entry[0].'sort-version'-eq '3.14.9' -and $entry[0].url-eq $source -and $entry[0].hash.sha256-eq $expected) 'Official metadata differs from pin'
$reused=Test-Path -LiteralPath $archive
if(-not $reused){
New-Item -ItemType Directory -Force (Split-Path $archive -Parent)|Out-Null
Check-ContainedPath $partial
Invoke-WebRequest -Uri $source -OutFile $partial -TimeoutSec 120
Require-Condition ((Get-FileHash -LiteralPath $partial).Hash.ToLower()-eq $expected) 'Downloaded hash mismatch; preserve partial'
Move-Item -LiteralPath $partial -Destination $archive
}
Verify-Archive
[ordered]@{phase=$Phase;result='PASS';reused_verified_archive=$reused;archive_path=$archive;archive_sha256=$expected;official_manifest_sha256=(Get-FileHash $manifest).Hash.ToLower();side_effects=@('Allowlisted manifest/archive writes only; no extract/execution/system changes')}|ConvertTo-Json -Depth 15
exit 0
}
Verify-Archive
if($Phase-eq 'Extract'){
Require-Condition (-not(Test-Path -LiteralPath $target) -and -not(Test-Path -LiteralPath $receipt)) 'Runtime/receipt exists; inspect prior result rather than reinstall'
$zip=[IO.Compression.ZipFile]::OpenRead($archive)
try{$entries=@(Get-ArchiveEntries $zip)}finally{$zip.Dispose()}
[IO.Compression.ZipFile]::ExtractToDirectory($archive,$target)
$hashes=@(Verify-RuntimeAgainstArchive)
Require-Condition (Test-Path -LiteralPath (Join-Path $target 'python.exe') -PathType Leaf) 'python.exe missing'
@{archive_sha256=$expected;runtime_path=$target;files=$hashes}|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $receipt -Encoding utf8
[ordered]@{phase=$Phase;result='PASS';runtime_path=$target;verified_file_count=$hashes.Count;archive_sha256=$expected;extraction_receipt_sha256=(Get-FileHash $receipt).Hash.ToLower();side_effects=@('Extracted into previously absent workspace target; all files matched verified archive','No executable/PATH/registry/existing install changes')}|ConvertTo-Json -Depth 15
exit 0
}
Require-Condition (Test-Path -LiteralPath $target -PathType Container) 'Runtime target missing'
Require-Condition (Test-Path -LiteralPath $receipt -PathType Leaf) 'Extraction receipt missing'
$prior=Get-Content -LiteralPath $receipt -Raw|ConvertFrom-Json
Require-Condition ($prior.archive_sha256-eq $expected -and $prior.runtime_path-eq $target) 'Extraction receipt provenance mismatch'
$hashes=@(Verify-RuntimeAgainstArchive)
Compare-FileRecords $prior.files $hashes
$python=Join-Path $target 'python.exe'
$probe=@'
import sys, json, platform, ssl, sqlite3, venv, ensurepip
assert sys.version_info[:3] == (3, 14, 9), sys.version
assert sys.maxsize > 2**32
print(json.dumps({"version": platform.python_version(), "executable": sys.executable, "bits": 64, "ssl": ssl.OPENSSL_VERSION, "sqlite": sqlite3.sqlite_version, "bundled_pip": ensurepip.version()}))
'@
$runtimeText=& $python -I -B -c $probe 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0) "Runtime smoke failed: $runtimeText"
$runtime=$runtimeText|ConvertFrom-Json
New-Item -ItemType Directory -Force (Split-Path $smoke -Parent)|Out-Null
Check-ContainedPath $smoke
& $python -I -B -m venv --without-pip $smoke
Require-Condition ($LASTEXITCODE-eq 0) 'Venv creation failed; preserve partial'
$venvPython=Join-Path $smoke 'Scripts\python.exe'
Check-ContainedPath $venvPython
$venvText=& $venvPython -I -B -c 'import sys,json; assert sys.prefix != sys.base_prefix; assert sys.version_info[:3] == (3,14,9); print(json.dumps({"version":sys.version,"prefix":sys.prefix,"base_prefix":sys.base_prefix}))' 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0) "Venv smoke failed: $venvText"
[ordered]@{phase=$Phase;result='PASS';runtime=$runtime;venv=($venvText|ConvertFrom-Json);archive_sha256=$expected;verified_runtime_file_count=$hashes.Count;extraction_receipt_sha256=(Get-FileHash $receipt).Hash.ToLower();side_effects=@('Executed verified isolated interpreter only after full archive file comparison/reparse guards','Created local --without-pip smoke venv only','No global/PATH/registry changes, app dependencies, DB migration/seed or license action');limits=@('Runtime smoke only; backend wheel/lock compatibility remains later work')}|ConvertTo-Json -Depth 20
