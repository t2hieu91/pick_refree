param([Parameter(Mandatory=$true)][ValidateSet('Download','Extract','Smoke')][string]$Phase)
$ErrorActionPreference='Stop'
$root=[IO.Path]::GetFullPath($PWD.Path)
$tools=[IO.Path]::GetFullPath((Join-Path $root '.tools'))
$target=[IO.Path]::GetFullPath((Join-Path $tools 'python-3.14.9'))
$archive=Join-Path $tools 'downloads\python-3.14.9-amd64.zip'
$partial=$archive+'.partial'
$source='https://www.python.org/ftp/python/3.14.9/python-3.14.9-amd64.zip'
$expected='874d01bac04b470c6e1422dfccb9e182b9efe90c6a8adc5fc50d66bf84c40191'
$manifest='docs/verification/T-04.2/windows-3.14.9.json'
$smoke=[IO.Path]::GetFullPath((Join-Path $tools 'smoke\python-3.14.9-venv'))
function Require-Condition($condition,$message){if(-not $condition){throw $message}}
Require-Condition ($target.StartsWith($root+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) 'Target outside workspace'
Require-Condition ($tools.StartsWith($root+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) 'Tool root outside workspace'
if(Test-Path -LiteralPath $tools){Require-Condition (-not ((Get-Item -LiteralPath $tools).Attributes -band [IO.FileAttributes]::ReparsePoint)) 'Tool root is a reparse point'}
if($Phase-eq 'Download'){
Require-Condition (-not(Test-Path -LiteralPath $partial)) 'Unreconciled partial download exists; preserve and stop'
if(-not(Test-Path -LiteralPath $manifest)){Invoke-WebRequest -Uri 'https://www.python.org/ftp/python/3.14.9/windows-3.14.9.json' -OutFile $manifest -TimeoutSec 60}
$index=Get-Content -LiteralPath $manifest -Raw|ConvertFrom-Json
$entry=@($index.versions|Where-Object id -eq 'pythoncore-3.14-64')
Require-Condition ($entry.Count-eq 1 -and $entry[0].'sort-version'-eq '3.14.9' -and $entry[0].url-eq $source -and $entry[0].hash.sha256-eq $expected) 'Official source metadata differs from reviewed pin'
$reused=Test-Path -LiteralPath $archive
if(-not $reused){
New-Item -ItemType Directory -Force (Split-Path $archive -Parent)|Out-Null
Invoke-WebRequest -Uri $source -OutFile $partial -TimeoutSec 120
Require-Condition ((Get-FileHash -LiteralPath $partial).Hash.ToLower()-eq $expected) 'Downloaded archive hash mismatch; preserve partial and stop'
Move-Item -LiteralPath $partial -Destination $archive
}
Require-Condition ((Get-FileHash -LiteralPath $archive).Hash.ToLower()-eq $expected) 'Archive does not match reviewed SHA256'
[ordered]@{phase=$Phase;result='PASS';reused_verified_archive=$reused;archive_path=$archive;archive_sha256=$expected;official_manifest_sha256=(Get-FileHash -LiteralPath $manifest).Hash.ToLower();target_exists=(Test-Path -LiteralPath $target);side_effects=@('Official manifest/archive written only to allowlisted workspace paths','No extraction/executable/PATH/registry/installer action')}|ConvertTo-Json -Depth 15
exit 0
}
Require-Condition (Test-Path -LiteralPath $archive -PathType Leaf) 'Verified archive missing'
Require-Condition ((Get-FileHash -LiteralPath $archive).Hash.ToLower()-eq $expected) 'Archive hash mismatch'
if($Phase-eq 'Extract'){
Require-Condition (-not(Test-Path -LiteralPath $target)) 'Target exists; inspect prior result instead of reinstalling'
$zip=[IO.Compression.ZipFile]::OpenRead($archive)
try{
$prefix=$target+[IO.Path]::DirectorySeparatorChar
foreach($entry in $zip.Entries){
$dest=[IO.Path]::GetFullPath((Join-Path $target $entry.FullName))
Require-Condition ($dest.StartsWith($prefix,[StringComparison]::OrdinalIgnoreCase)) 'Archive entry escapes target'
Require-Condition ((($entry.ExternalAttributes -shr 16)-band 61440)-ne 40960) 'Archive symlink entry refused'
}
Require-Condition ($zip.Entries.Count-gt 0) 'Empty runtime archive'
}finally{$zip.Dispose()}
[IO.Compression.ZipFile]::ExtractToDirectory($archive,$target)
Require-Condition (Test-Path -LiteralPath (Join-Path $target 'python.exe') -PathType Leaf) 'Extracted python.exe missing'
[ordered]@{phase=$Phase;result='PASS';runtime_path=$target;python_executable_sha256=(Get-FileHash -LiteralPath (Join-Path $target 'python.exe')).Hash.ToLower();archive_sha256=$expected;side_effects=@('Extracted official full runtime into previously absent workspace target','No registry/PATH/global Python registration or existing install changes')}|ConvertTo-Json -Depth 15
exit 0
}
$python=Join-Path $target 'python.exe'
Require-Condition (Test-Path -LiteralPath $python -PathType Leaf) 'Runtime executable missing'
$probe=@'
import sys, json, platform, ssl, sqlite3, venv, ensurepip
assert sys.version_info[:3] == (3, 14, 9), sys.version
assert sys.maxsize > 2**32
print(json.dumps({"version": platform.python_version(), "executable": sys.executable, "bits": 64, "ssl": ssl.OPENSSL_VERSION, "sqlite": sqlite3.sqlite_version, "bundled_pip": ensurepip.version()}))
'@
$runtimeText=& $python -I -B -c $probe 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0) "Runtime import/version smoke failed: $runtimeText"
$runtime=$runtimeText|ConvertFrom-Json
Require-Condition (-not(Test-Path -LiteralPath $smoke)) 'Smoke venv already exists; inspect prior result instead of retry'
New-Item -ItemType Directory -Force (Split-Path $smoke -Parent)|Out-Null
& $python -I -B -m venv --without-pip $smoke
Require-Condition ($LASTEXITCODE-eq 0) 'Local venv creation failed; preserve partial environment'
$venvPython=Join-Path $smoke 'Scripts\python.exe'
$venvText=& $venvPython -I -B -c 'import sys,json; assert sys.prefix != sys.base_prefix; assert sys.version_info[:3] == (3,14,9); print(json.dumps({"version":sys.version,"prefix":sys.prefix,"base_prefix":sys.base_prefix}))' 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0) "Venv interpreter smoke failed: $venvText"
[ordered]@{phase=$Phase;result='PASS';runtime=$runtime;venv=($venvText|ConvertFrom-Json);archive_sha256=$expected;runtime_executable_sha256=(Get-FileHash -LiteralPath $python).Hash.ToLower();side_effects=@('Executed only verified isolated interpreter','Created one local --without-pip venv in exact allowlisted smoke path','No backend/app dependencies restored, no database migration/seed','No PATH/registry/global Python or existing3.13 changes');limits=@('Runtime smoke only; FastAPI/SQLAlchemy/driver wheel compatibility and backend lock tool remain later work')}|ConvertTo-Json -Depth 20
