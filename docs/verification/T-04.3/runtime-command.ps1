param([Parameter(Mandatory=$true)][ValidateSet('Download','Extract','Smoke')][string]$Phase)
$ErrorActionPreference='Stop'
$root=[IO.Path]::GetFullPath($PWD.Path)
$tools=Join-Path $root '.tools'
$target=Join-Path $tools 'node-24.19.0'
$archive=Join-Path $tools 'downloads\node-v24.19.0-win-x64.zip'
$partial=$archive+'.partial'
$source='https://nodejs.org/dist/v24.19.0/node-v24.19.0-win-x64.zip'
$expected='57f71ab3652e797d84acddc79c81cc9ff1c6ddb2a1974cdb83f00fee9bff4c73'
$receipt=Join-Path $root 'docs\verification\T-04.3\extraction-files-001.json'
$smoke=Join-Path $tools 'smoke\node-24.19.0'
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

$node=Join-Path $target 'node-v24.19.0-win-x64\node.exe'
$npm=Join-Path $target 'node-v24.19.0-win-x64\node_modules\npm\bin\npm-cli.js'
foreach($path in @($tools,$target,$archive,$partial,$receipt,$smoke,$node,$npm)){Check-ContainedPath $path}
Require-Condition (-not(Test-Path -LiteralPath $partial)) 'Unreconciled partial; preserve and stop'
Require-Condition (-not(Test-Path -LiteralPath $smoke)) 'Smoke target exists; reconcile before any action'
if($Phase-eq 'Download'){
Require-Condition (-not(Test-Path -LiteralPath $target) -and -not(Test-Path -LiteralPath $receipt)) 'Existing runtime/receipt; reconcile before download'
$reused=Test-Path -LiteralPath $archive
if(-not $reused){
New-Item -ItemType Directory -Force (Split-Path $archive -Parent)|Out-Null
Check-ContainedPath $partial
Invoke-WebRequest -Uri $source -OutFile $partial -TimeoutSec 120
Require-Condition ((Get-FileHash -LiteralPath $partial).Hash.ToLower()-eq $expected) 'Downloaded SHA mismatch; preserve partial'
Move-Item -LiteralPath $partial -Destination $archive
}
Verify-Archive
@{phase=$Phase;result='PASS';archive_sha256=$expected;source=$source;reused_verified_archive=$reused}|ConvertTo-Json
exit 0
}
Verify-Archive
if($Phase-eq 'Extract'){
Require-Condition (-not(Test-Path -LiteralPath $target) -and -not(Test-Path -LiteralPath $receipt)) 'Existing target/receipt; no reinstallation'
$zip=[IO.Compression.ZipFile]::OpenRead($archive)
try{$entries=@(Get-ArchiveEntries $zip)}finally{$zip.Dispose()}
[IO.Compression.ZipFile]::ExtractToDirectory($archive,$target)
$hashes=@(Verify-RuntimeAgainstArchive)
Require-Condition ((Get-FileHash -LiteralPath $node).Hash.ToLower()-eq '3602f2bb1a10f2cbab4c36886218a33c1ab3db87290e73b033c46c77147d0237') 'Official node.exe pin mismatch'
@{archive_sha256=$expected;runtime_path=$target;files=$hashes}|ConvertTo-Json -Depth 20|Set-Content -LiteralPath $receipt -Encoding utf8
@{phase=$Phase;result='PASS';verified_file_count=$hashes.Count;extraction_receipt_sha256=(Get-FileHash $receipt).Hash.ToLower()}|ConvertTo-Json
exit 0
}
Require-Condition (Test-Path -LiteralPath $receipt -PathType Leaf) 'Extraction receipt absent'
$prior=Get-Content -LiteralPath $receipt -Raw|ConvertFrom-Json
Require-Condition ($prior.archive_sha256-eq $expected -and $prior.runtime_path-eq $target) 'Receipt provenance mismatch'
$hashes=@(Verify-RuntimeAgainstArchive)
Compare-FileRecords $prior.files $hashes
Require-Condition ((Get-FileHash -LiteralPath $node).Hash.ToLower()-eq '3602f2bb1a10f2cbab4c36886218a33c1ab3db87290e73b033c46c77147d0237') 'node.exe pin mismatch'
# Only this short-lived command process environment is changed.
foreach($item in @(Get-ChildItem Env:)){if($item.Name -match '^(?i:npm_config_|NODE_)'){Remove-Item -LiteralPath "Env:$($item.Name)"}}
$env:NODE_DISABLE_COMPILE_CACHE='1'
New-Item -ItemType Directory -Path $smoke|Out-Null
$userConfig=Join-Path $smoke 'user.npmrc';$globalConfig=Join-Path $smoke 'global.npmrc'
[IO.File]::WriteAllText($userConfig,'');[IO.File]::WriteAllText($globalConfig,'')
$env:NPM_CONFIG_USERCONFIG=$userConfig;$env:NPM_CONFIG_GLOBALCONFIG=$globalConfig
$env:NPM_CONFIG_CACHE=Join-Path $smoke 'cache';$env:NPM_CONFIG_PREFIX=Join-Path $smoke 'prefix'
$env:NPM_CONFIG_UPDATE_NOTIFIER='false';$env:NPM_CONFIG_AUDIT='false';$env:NPM_CONFIG_FUND='false';$env:NPM_CONFIG_OFFLINE='true'
$env:PATH=(Split-Path $node -Parent)+[IO.Path]::PathSeparator+$env:PATH
Push-Location $smoke
try{
$probe='const assert=require("node:assert/strict");assert.equal(process.version,"v24.19.0");assert.equal(process.arch,"x64");assert.equal(require("node:crypto").createHash("sha256").update("abc").digest("hex"),"ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");console.log(JSON.stringify({version:process.version,arch:process.arch,executable:process.execPath,openssl:process.versions.openssl}));'
$runtimeText=& $node -e $probe 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0) "Node smoke failed: $runtimeText"
$npmText=& $node $npm --version 2>&1|Out-String
Require-Condition ($LASTEXITCODE-eq 0 -and $npmText.Trim()-eq '11.17.0') "npm smoke failed: $npmText"
}finally{Pop-Location}
@{phase=$Phase;result='PASS';runtime=($runtimeText|ConvertFrom-Json);npm_version=$npmText.Trim();archive_sha256=$expected;verified_runtime_file_count=$hashes.Count;extraction_receipt_sha256=(Get-FileHash $receipt).Hash.ToLower();side_effects=@('Isolated runtime executed after full provenance check','Smoke directory/config only; process-local environment','No app restore/global install/system config changes');limits=@('Runtime only; app build compatibility not verified')}|ConvertTo-Json -Depth 20
