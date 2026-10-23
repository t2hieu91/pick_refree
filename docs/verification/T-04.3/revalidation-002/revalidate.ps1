$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree';if($PWD.Path-ne $root){throw 'Wrong workspace'}
$dir=Join-Path $root 'docs/verification/T-04.3/revalidation-002'
$manifest=Get-Content contracts/task-manifests/T-04.3-revalidation-002.json -Raw|ConvertFrom-Json
function Need($ok,$why){if(-not $ok){throw $why}}
function HashFile($p){$s=[IO.File]::OpenRead($p);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($s)).ToLower()}finally{$s.Dispose()}}
function Safe($p){$p=[IO.Path]::GetFullPath($p);Need ($p-eq $root -or $p.StartsWith($root+'\',[StringComparison]::OrdinalIgnoreCase)) 'Path escape';$q=$p;while($q){if([IO.File]::Exists($q)-or [IO.Directory]::Exists($q)){Need (-not([IO.File]::GetAttributes($q)-band [IO.FileAttributes]::ReparsePoint)) 'Reparse path'};if($q-eq $root){break};$q=[IO.Path]::GetDirectoryName($q)};return $p}
function NewJSON($p,$o){$p=Safe $p;$b=[Text.UTF8Encoding]::new($false).GetBytes(($o|ConvertTo-Json -Depth 25)+[char]10);$f=[IO.File]::Open($p,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b);$f.Flush($true)}finally{$f.Dispose()}}

foreach($f in $manifest.inputs){Need ((HashFile $f.path)-eq $f.sha256) "Input drift $($f.path)"}
$runtime=Safe (Join-Path $root '.tools/node-24.19.0')
$node=Safe (Join-Path $runtime 'node-v24.19.0-win-x64/node.exe')
$npm=Safe (Join-Path $runtime 'node-v24.19.0-win-x64/node_modules/npm/bin/npm-cli.js')
$receipt=Get-Content docs/verification/T-04.3/extraction-files-001.json -Raw|ConvertFrom-Json
Need ((HashFile '.tools/downloads/node-v24.19.0-win-x64.zip')-eq $manifest.archive_sha256) 'Archive pin'
$expected=@{}
foreach($f in $receipt.files){$p=Safe (Join-Path $runtime $f.path);Need ((HashFile $p)-eq $f.sha256) 'Runtime drift';$expected[$f.path.Replace('\','/')]=$true}
$q=[Collections.Generic.Queue[string]]::new();$q.Enqueue($runtime);$count=0
while($q.Count){foreach($p in [IO.Directory]::EnumerateFileSystemEntries($q.Dequeue())){Safe $p|Out-Null;if([IO.Directory]::Exists($p)){$q.Enqueue($p)}else{$count++;Need $expected.ContainsKey([IO.Path]::GetRelativePath($runtime,$p).Replace('\','/')) 'Unexpected file'}}}
Need ($count-eq 1989 -and (HashFile $node)-eq $manifest.node_sha256) 'Filecount/exe pin'
$smoke=Safe (Join-Path $root '.tools/smoke/node-24.19.0-revalidation-002')
Need (-not(Test-Path -LiteralPath $smoke) -and -not(Test-Path (Join-Path $dir 'before-node-runtime.json'))) 'Prior recovery effects; reconcile rather than repeat'
[IO.File]::Copy((Join-Path $root 'docs/node-runtime.json'),(Join-Path $dir 'before-node-runtime.json'),$false)
[IO.Directory]::CreateDirectory($smoke)|Out-Null
foreach($e in @(Get-ChildItem Env:)){if($e.Name-match '^(?i:NODE_|npm_config_)'){Remove-Item -LiteralPath "Env:$($e.Name)"}}
$env:NODE_DISABLE_COMPILE_CACHE='1'
$env:TEMP=Join-Path $smoke 'temp';$env:TMP=$env:TEMP;[IO.Directory]::CreateDirectory($env:TEMP)|Out-Null
$env:NPM_CONFIG_USERCONFIG=Join-Path $smoke 'user.npmrc';$env:NPM_CONFIG_GLOBALCONFIG=Join-Path $smoke 'global.npmrc'
[IO.File]::WriteAllText($env:NPM_CONFIG_USERCONFIG,'');[IO.File]::WriteAllText($env:NPM_CONFIG_GLOBALCONFIG,'')
$env:NPM_CONFIG_CACHE=Join-Path $smoke 'cache';$env:NPM_CONFIG_PREFIX=Join-Path $smoke 'prefix'
$env:NPM_CONFIG_OFFLINE='true';$env:NPM_CONFIG_UPDATE_NOTIFIER='false';$env:NPM_CONFIG_AUDIT='false';$env:NPM_CONFIG_FUND='false'
$env:PATH=(Split-Path $node -Parent)+[IO.Path]::PathSeparator+$env:PATH
Push-Location $smoke
try{
$probe='const a=require("node:assert/strict");a.equal(process.version,"v24.19.0");a.equal(process.arch,"x64");a.equal(require("node:crypto").createHash("sha256").update("abc").digest("hex"),"ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad");console.log(JSON.stringify({version:process.version,arch:process.arch,executable:process.execPath,openssl:process.versions.openssl}));'
$nodeText=& $node -e $probe 2>&1|Out-String;$nodeExit=$LASTEXITCODE
NewJSON (Join-Path $dir 'node-smoke.json') @{exit_code=$nodeExit;raw_output=$nodeText;utc=[DateTime]::UtcNow.ToString('o')}
Need ($nodeExit-eq 0) "Node failed: $nodeText"
$observed=$nodeText|ConvertFrom-Json;Need ($observed.executable-eq $node) 'Native executable mismatch'
$npmText=& $node $npm --version 2>&1|Out-String;$npmExit=$LASTEXITCODE
NewJSON (Join-Path $dir 'npm-smoke.json') @{exit_code=$npmExit;raw_output=$npmText;utc=[DateTime]::UtcNow.ToString('o')}
Need ($npmExit-eq 0 -and $npmText.Trim()-eq '11.17.0') "npm failed: $npmText"
}finally{Pop-Location}
$out=Get-Content (Join-Path $dir 'before-node-runtime.json') -Raw|ConvertFrom-Json
$observedAt=[DateTime]::UtcNow.ToString('o')
$out.observed_at_utc=$observedAt
$out.runtime_path=$runtime;$out.observed_runtime=$observed;$out.npm_version=$npmText.Trim()
$out|Add-Member -NotePropertyName verification_revision -NotePropertyValue 2
$out|Add-Member -NotePropertyName relocation_revalidation_ref -NotePropertyValue 'docs/verification/T-04.3/revalidation-002/result.json'
$out|ConvertTo-Json -Depth 25|Set-Content docs/node-runtime.json -Encoding utf8
$result=@{result='PASS';verification_revision=2;runtime_files_verified=$count;runtime=$observed;npm_version=$npmText.Trim();output_sha256=(HashFile 'docs/node-runtime.json');app_dependency_compatibility='NOT_CHECKED';utc=$observedAt;side_effects=@('Existing runtime executed only after full provenance checks','New isolated smoke config/cache/temp and current output only','No install/download/extract/apprestore/registry/PATH global or oldphase actions')}
NewJSON (Join-Path $dir 'result.json') $result;$result|ConvertTo-Json -Depth 20
