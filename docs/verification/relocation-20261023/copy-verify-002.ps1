param([ValidateSet('Copy','Verify')][string]$Phase='Verify')
$ErrorActionPreference='Stop'
$src='C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree'
$dst='D:\Projects\pick_refree'
$evidence=Join-Path $dst 'docs\verification\relocation-20261023'
$inventory=Get-Content -LiteralPath (Join-Path $evidence 'preflight-inventory-002.json') -Raw|ConvertFrom-Json
function Need($ok,$message){if(-not $ok){throw $message}}
function HashFile($path){$s=[IO.File]::OpenRead($path);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($s)).ToLower()}finally{$s.Dispose()}}
function SafePath($root,$relative){
Need (-not [IO.Path]::IsPathRooted($relative)) 'Rooted relative path'
$p=[IO.Path]::GetFullPath((Join-Path $root $relative))
Need ($p.StartsWith($root+'\',[StringComparison]::OrdinalIgnoreCase)) 'Path outside exact root'
$probe=$p
while($probe){if([IO.File]::Exists($probe)-or [IO.Directory]::Exists($probe)){Need (-not([IO.File]::GetAttributes($probe)-band [IO.FileAttributes]::ReparsePoint)) "Reparse point $probe"}
if($probe-eq $root){break};$probe=[IO.Path]::GetDirectoryName($probe)}
return $p
}
function WriteNewJSON($path,$obj){$bytes=[Text.UTF8Encoding]::new($false).GetBytes(($obj|ConvertTo-Json -Depth 15)+[char]10);$fs=[IO.File]::Open($path,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$fs.Write($bytes);$fs.Flush($true)}finally{$fs.Dispose()}}
function ValidateTree($root,$expected,$exact){
$seen=@{};$dirs=@{};$q=[Collections.Generic.Queue[string]]::new();$q.Enqueue($root)
while($q.Count){$dir=$q.Dequeue();foreach($p in [IO.Directory]::EnumerateFileSystemEntries($dir)){
Need (-not([IO.File]::GetAttributes($p)-band [IO.FileAttributes]::ReparsePoint)) "Reparse point $p"
$rel=[IO.Path]::GetRelativePath($root,$p).Replace('\','/')
if([IO.Directory]::Exists($p)){$dirs[$rel]=$true;$q.Enqueue($p)}else{$seen[$rel]=$true}
}}
foreach($d in $expected.directories){Need $dirs.ContainsKey($d) "Missing directory $d"}
foreach($f in $expected.files){Need $seen.ContainsKey($f.path) "Missing file $($f.path)";Need ((HashFile (SafePath $root $f.path))-eq $f.sha256) "File changed $($f.path)"}
if($exact){Need ($seen.Count-eq $expected.files.Count -and $dirs.Count-eq $expected.directories.Count) 'Exact source tree set changed'}
return @{file_count=$seen.Count;directory_count=$dirs.Count;expected_files=$expected.files.Count}
}
Need ((Resolve-Path -LiteralPath $src).Path-eq $src -and (Resolve-Path -LiteralPath $dst).Path-eq $dst) 'Unexpected resolved roots'
foreach($root in @($src,$dst)){Need (-not([IO.File]::GetAttributes($root)-band [IO.FileAttributes]::ReparsePoint)) 'Root reparse point'}
Need (-not(Test-Path -LiteralPath (Join-Path $src '.git'))) 'Unexpected source Git'
Need ($inventory.source.root-eq $src -and $inventory.destination.root-eq $dst) 'Inventory root mismatch'
$writer=[IO.File]::Open((Join-Path $evidence 'relocation-writer.lock'),[IO.FileMode]::OpenOrCreate,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
$sourceLock=$null
$destinationLock=$null
try{
Need ((HashFile (Join-Path $evidence 'preflight-inventory-002.json'))-eq 'c96780a07285b479fcb258d06444ad531249e85a10b26003eabf55f32348d507') 'Inventory fingerprint drift'
$destinationLock=[IO.File]::Open((Join-Path $dst 'docs\.coordinator.lock'),[IO.FileMode]::OpenOrCreate,[IO.FileAccess]::Read,[IO.FileShare]::Read)
$sourceLock=[IO.File]::Open((Join-Path $src 'docs\.coordinator.lock'),[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::Read)
$before=ValidateTree $src $inventory.source $true
if($Phase-eq 'Copy'){
Need (-not(Test-Path -LiteralPath (Join-Path $evidence 'copy-result.json'))) 'Prior copy receipt exists; reconcile rather than repeat'
$backup=Join-Path $evidence 'destination-before'
Need (-not(Test-Path -LiteralPath $backup)) 'Prior backup exists; reconcile partial copy'
# Every original destination byte is checked before overwriting any conflict.
$null=ValidateTree $dst $inventory.destination $false
[IO.Directory]::CreateDirectory($backup)|Out-Null
foreach($f in $inventory.conflicts){$old=SafePath $dst $f.path;$save=SafePath $backup $f.path;[IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($save))|Out-Null;[IO.File]::Copy($old,$save,$false);Need ((HashFile $save)-eq $f.destination_sha) 'Backup hash mismatch'}
WriteNewJSON (Join-Path $evidence 'copy-start.json') @{phase='COPY_STARTED';utc=[DateTime]::UtcNow.ToString('o');source_files=$before.expected_files;conflicts_backed_up=$inventory.conflicts}
foreach($d in $inventory.source.directories){[IO.Directory]::CreateDirectory((SafePath $dst $d))|Out-Null}
$metadata=@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')
$conflictMap=@{};foreach($c in $inventory.conflicts){$conflictMap[$c.path]=$true}
$copied=0;$identical=0
foreach($f in $inventory.source.files){
if($f.path-in $metadata){continue}
$from=SafePath $src $f.path;$to=SafePath $dst $f.path
if([IO.File]::Exists($to)){if((HashFile $to)-eq $f.sha256){$identical++;continue};Need $conflictMap.ContainsKey($f.path) 'Unexpected differing destination file'}
[IO.Directory]::CreateDirectory([IO.Path]::GetDirectoryName($to))|Out-Null
[IO.File]::Copy($from,$to,$conflictMap.ContainsKey($f.path));$copied++
}
# Explicit relocation of the newer branch, not history replay or task re-execution.
foreach($rel in $metadata){
$from=SafePath $src $rel;$stage=Join-Path $evidence ([IO.Path]::GetFileName($rel)+'.import')
[IO.File]::Copy($from,$stage,$false)
$to=SafePath $dst $rel
[IO.File]::Replace($stage,$to,(Join-Path $evidence ([IO.Path]::GetFileName($rel)+'.replace-backup')))
Need ((HashFile $to)-eq (HashFile $from)) 'Imported metadata readback mismatch'
}
$sourceAfter=ValidateTree $src $inventory.source $true
$destAfter=ValidateTree $dst $inventory.source $false
# Preserve every unique destination file and all Git bytes.
foreach($f in $inventory.destination.files){if(-not $conflictMap.ContainsKey($f.path)){Need ((HashFile (SafePath $dst $f.path))-eq $f.sha256) "Destination unique/Git/common file changed $($f.path)"}}
$result=@{result='PASS';phase='COPY';utc=[DateTime]::UtcNow.ToString('o');source=$src;destination=$dst;source_files=$inventory.source.files.Count;copied_nonmetadata=$copied;identical_nonmetadata=$identical;imported_metadata=3;source_exact_tree=$sourceAfter;destination_imported_tree=$destAfter;destination_git_and_unique_preserved=$true;conflicts_archived=$inventory.conflicts;source_deleted=$false}
WriteNewJSON (Join-Path $evidence 'copy-result.json') $result
$result|ConvertTo-Json -Depth 15
}else{
$result=@{result='PASS';phase='VERIFY';utc=[DateTime]::UtcNow.ToString('o');source=(ValidateTree $src $inventory.source $true);destination=(ValidateTree $dst $inventory.source $false)}
$result|ConvertTo-Json -Depth 10
}
}finally{if($sourceLock){$sourceLock.Dispose()};if($destinationLock){$destinationLock.Dispose()};$writer.Dispose()}
