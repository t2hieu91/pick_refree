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

Need ((Resolve-Path -LiteralPath $src).Path-ceq 'C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree') 'Delete root differs from explicit user path'
Need ((Resolve-Path -LiteralPath $dst).Path-ceq 'D:\Projects\pick_refree') 'Destination root mismatch'
Need (-not([IO.File]::GetAttributes($src)-band [IO.FileAttributes]::ReparsePoint)) 'Delete root is a link'
Need (-not([IO.File]::GetAttributes($dst)-band [IO.FileAttributes]::ReparsePoint)) 'Destination root is a link'
Need ((HashFile (Join-Path $evidence 'preflight-inventory-002.json'))-eq 'c96780a07285b479fcb258d06444ad531249e85a10b26003eabf55f32348d507') 'Inventory drift'
$copy=Get-Content (Join-Path $evidence 'copy-result.json') -Raw|ConvertFrom-Json
Need ($copy.result-eq 'PASS' -and $copy.source_files-eq 4517 -and $copy.destination_git_and_unique_preserved) 'Copy verification missing'
Need (Test-Path -LiteralPath (Join-Path $evidence 'final-review-001.md')) 'Independent final review missing'
$s=Get-Content (Join-Path $dst 'docs/task-status.json') -Raw|ConvertFrom-Json
Need ($s.state_revision-eq 90 -and $s.run_control.run_state-eq 'CHECKPOINTED' -and $s.tasks.'T-04.2'.verification_state-eq 'STALE' -and $s.tasks.'T-04.3'.verification_state-eq 'STALE') 'Relocation state not ready'
$writer=[IO.File]::Open((Join-Path $evidence 'relocation-writer.lock'),[IO.FileMode]::Open,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
$sourceLock=$null;$destinationLock=$null
try{
$sourceLock=[IO.File]::Open((Join-Path $src 'docs\.coordinator.lock'),[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::Read)
$destinationLock=[IO.File]::Open((Join-Path $dst 'docs\.coordinator.lock'),[IO.FileMode]::Open,[IO.FileAccess]::Read,[IO.FileShare]::Read)
$sourceCheck=ValidateTree $src $inventory.source $true
$metadata=@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')
foreach($f in $inventory.source.files){
if($f.path-in $metadata){$target=Join-Path (Join-Path $evidence 'source-before-relocation') ([IO.Path]::GetFileName($f.path))}else{$target=SafePath $dst $f.path}
Need ((HashFile $target)-eq $f.sha256) "Imported source content not preserved: $($f.path)"
}
foreach($d in $inventory.source.directories){Need ([IO.Directory]::Exists((SafePath $dst $d))) "Directory missing $d"}
$conflicts=@{};foreach($c in $inventory.conflicts){$conflicts[$c.path]=$true;Need ((HashFile (SafePath (Join-Path $evidence 'destination-before') $c.path))-eq $c.destination_sha) 'Original D conflict not archived'}
foreach($f in $inventory.destination.files){if(-not $conflicts.ContainsKey($f.path)){Need ((HashFile (SafePath $dst $f.path))-eq $f.sha256) "Original D Git/unique bytes changed $($f.path)"}}
$matches=@(Get-CimInstance Win32_Process | Where-Object{
$_.ProcessId-ne $PID -and (($_.ExecutablePath -and $_.ExecutablePath.StartsWith($src+'\',[StringComparison]::OrdinalIgnoreCase)) -or ($_.CommandLine -and $_.CommandLine.IndexOf($src,[StringComparison]::OrdinalIgnoreCase)-ge 0))
}|ForEach-Object{@{pid=$_.ProcessId;name=$_.Name}})
WriteNewJSON (Join-Path $evidence 'process-predelete.json') @{utc=[DateTime]::UtcNow.ToString('o');probe_pid=$PID;source_matching_processes=$matches}
Need ($matches.Count-eq 0) 'Process still uses original source; preserve and stop'
WriteNewJSON (Join-Path $evidence 'predelete-verified.json') @{result='PASS';utc=[DateTime]::UtcNow.ToString('o');source_exact_tree=$sourceCheck;all4517_source_files_preserved=$true;directories_preserved=$true;destination_git_unique_preserved=$true;source_process_count=0;delete_target=$src}
$sourceLock.Dispose();$sourceLock=$null
# Final exact absolute root check in the same PowerShell process as the recursive removal.
Need ((Resolve-Path -LiteralPath $src).Path-ceq 'C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree') 'Final delete target mismatch'
Need (-not([IO.File]::GetAttributes($src)-band [IO.FileAttributes]::ReparsePoint)) 'Final delete target changed to reparse point'
Remove-Item -LiteralPath 'C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree' -Recurse -Force -ErrorAction Stop
Need (-not(Test-Path -LiteralPath $src)) 'Original source still exists'
$result=@{result='PASS';utc=[DateTime]::UtcNow.ToString('o');deleted_exact_path=$src;canonical_workspace=$dst;source_absent=$true;source_files_preserved_at_D=4517;copy_and_predelete_receipts=@('copy-result.json','predelete-verified.json')}
WriteNewJSON (Join-Path $evidence 'delete-result.json') $result
$result|ConvertTo-Json -Depth 10
}finally{if($sourceLock){$sourceLock.Dispose()};if($destinationLock){$destinationLock.Dispose()};$writer.Dispose()}
