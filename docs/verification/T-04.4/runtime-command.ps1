param([Parameter(Mandatory=$true)][ValidateSet('Download','Extract','Smoke')][string]$Phase)
$ErrorActionPreference='Stop'
$root=[IO.Path]::GetFullPath($PWD.Path)
$tools=Join-Path $root '.tools'
$target=Join-Path $tools 'uv-0.13.5'
$archive=Join-Path $tools 'downloads\uv-0.13.5-x86_64-pc-windows-msvc.zip'
$partial=$archive+'.partial'
$source='https://github.com/astral-sh/uv/releases/download/0.13.5/uv-x86_64-pc-windows-msvc.zip'
$expected='a38b8d1902b7cfbc76b423ba1bb456f623f42064cdc72628b6075b89afd1019a'
$receipt=Join-Path $root 'docs\verification\T-04.4\extraction-files-001.json'
$smoke=Join-Path $tools 'smoke\uv-0.13.5'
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

$uv=Join-Path $target 'uv.exe'
$python=Join-Path $tools 'python-3.14.9\python.exe'
foreach($path in @($tools,$target,$archive,$partial,$receipt,$smoke,$uv,$python)){Check-ContainedPath $path}
Require-Condition (-not(Test-Path -LiteralPath $partial)) 'Unreconciled partial; preserve and stop'
Require-Condition (-not(Test-Path -LiteralPath $smoke)) 'Existing smoke effects; reconcile before action'
if($Phase-eq 'Download'){
Require-Condition (-not(Test-Path -LiteralPath $target) -and -not(Test-Path -LiteralPath $receipt)) 'Existing runtime/receipt; no reinstall'
$reused=Test-Path -LiteralPath $archive
if(-not $reused){
New-Item -ItemType Directory -Force (Split-Path $archive -Parent)|Out-Null
Check-ContainedPath $partial
Invoke-WebRequest -Uri $source -OutFile $partial -TimeoutSec 120
Require-Condition ((Get-FileHash -LiteralPath $partial).Hash.ToLower()-eq $expected) 'Downloaded hash mismatch; preserve partial'
Move-Item -LiteralPath $partial -Destination $archive
}
Verify-Archive
@{phase=$Phase;result='PASS';archive_sha256=$expected;source=$source;reused_verified_archive=$reused}|ConvertTo-Json
exit 0
}
Verify-Archive
if($Phase-eq 'Extract'){
Require-Condition (-not(Test-Path -LiteralPath $target) -and -not(Test-Path -LiteralPath $receipt)) 'Existing target/receipt; reconcile'
$zip=[IO.Compression.ZipFile]::OpenRead($archive)
try{$entries=@(Get-ArchiveEntries $zip)}finally{$zip.Dispose()}
[IO.Compression.ZipFile]::ExtractToDirectory($archive,$target)
$hashes=@(Verify-RuntimeAgainstArchive)
Require-Condition (Test-Path -LiteralPath $uv -PathType Leaf) 'uv.exe missing'
@{archive_sha256=$expected;runtime_path=$target;files=$hashes}|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $receipt -Encoding utf8
@{phase=$Phase;result='PASS';archive_sha256=$expected;verified_file_count=$hashes.Count;extraction_receipt_sha256=(Get-FileHash $receipt).Hash.ToLower()}|ConvertTo-Json
exit 0
}
Require-Condition (Test-Path -LiteralPath $receipt -PathType Leaf) 'Receipt missing'
$prior=Get-Content -LiteralPath $receipt -Raw|ConvertFrom-Json
Require-Condition ($prior.archive_sha256-eq $expected -and $prior.runtime_path-eq $target) 'Receipt provenance'
$hashes=@(Verify-RuntimeAgainstArchive)
Compare-FileRecords $prior.files $hashes
Require-Condition ((Get-FileHash -LiteralPath $python).Hash.ToLower()-eq 'e67f33a86fc64a07798a136af126f38a8e0d3c0a25787c635fb1678c2b66b12a') 'Verified Python executable drift'
foreach($item in @(Get-ChildItem Env:)){if($item.Name -match '^(?i:UV_|PYTHON|VIRTUAL_ENV$)'){Remove-Item -LiteralPath "Env:$($item.Name)"}}
New-Item -ItemType Directory -Path $smoke|Out-Null
$env:TEMP=Join-Path $smoke 'temp';$env:TMP=$env:TEMP
New-Item -ItemType Directory -Path $env:TEMP|Out-Null
$env:UV_NO_CONFIG='1';$env:UV_OFFLINE='1';$env:UV_NO_ENV_FILE='1';$env:UV_PYTHON_DOWNLOADS='never';$env:UV_PYTHON_PREFERENCE='only-system'
$env:UV_CACHE_DIR=Join-Path $smoke 'cache';$env:UV_TOOL_DIR=Join-Path $smoke 'tools';$env:UV_TOOL_BIN_DIR=Join-Path $smoke 'bin';$env:UV_PYTHON_INSTALL_DIR=Join-Path $smoke 'python';$env:UV_PROJECT_ENVIRONMENT=Join-Path $smoke 'venv'
Push-Location $smoke
try{
$version=& $uv --no-config --offline --version 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0 -and $version.Trim()-match '^uv 0\.13\.5(?:\s|$)') "uv version failed: $version"
$lockHelp=& $uv --no-config --offline lock --help 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0 -and $lockHelp.Contains('--locked')) 'uv lock help failed or --locked capability absent'
$found=& $uv --no-config --offline --no-python-downloads python find $python 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0 -and [IO.Path]::GetFullPath($found.Trim())-eq $python) "Verified Python selection failed: $found"
}finally{Pop-Location}
@{phase=$Phase;result='PASS';runtime=@{version=$version.Trim();executable=$uv};selected_python=$found.Trim();archive_sha256=$expected;verified_runtime_file_count=$hashes.Count;extraction_receipt_sha256=(Get-FileHash $receipt).Hash.ToLower();lock_help_locked_flag=$true;side_effects=@('Verified isolated uv executed offline/no-config with scoped process-local storage','No backend dependencies/venv/lock/sync/install/self-update/managed Python download');limits=@('Tool and interpreter selection only; app lock/dependency compatibility untested')}|ConvertTo-Json -Depth 20
