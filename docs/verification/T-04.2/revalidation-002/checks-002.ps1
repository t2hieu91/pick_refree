$ErrorActionPreference='Stop'
function Need($ok,$why){if(-not $ok){throw $why}}
function FH($p){$f=[IO.File]::OpenRead($p);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($f)).ToLower()}finally{$f.Dispose()}}
$dir='docs/verification/T-04.2/revalidation-002'
$m=Get-Content contracts/task-manifests/T-04.2-revalidation-002.json -Raw|ConvertFrom-Json
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$r=Get-Content "$dir/result.json" -Raw|ConvertFrom-Json
$o=Get-Content docs/python-runtime.json -Raw|ConvertFrom-Json
Need ($r.result-eq 'PASS' -and $r.verification_revision-eq 2 -and $r.runtime_files_verified-eq 2206) 'Runtime result'
foreach($name in @('base','venv')){$native=Get-Content "$dir/$name-smoke.json" -Raw|ConvertFrom-Json;Need ($native.exit_code-eq 0) 'Native failure';$actual=$native.raw_output|ConvertFrom-Json;Need ($actual.version-eq '3.14.9' -and $actual.bits-eq 64) 'Native version';foreach($key in @('executable','prefix','base_prefix','version')){Need ($actual.$key-eq $r.$name.$key) 'Native projection'}}
$root='D:\Projects\pick_refree';$old='C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree'
Need ($r.base.executable-eq "$root\.tools\python-3.14.9\python.exe" -and $r.venv.executable-eq "$root\.tools\smoke\python-3.14.9-venv\Scripts\python.exe" -and $r.venv.prefix-eq "$root\.tools\smoke\python-3.14.9-venv" -and $r.venv.base_prefix-eq "$root\.tools\python-3.14.9") 'Native newroot/prefix'
Need ($o.runtime_path-eq "$root\.tools\python-3.14.9" -and $o.verification_revision-eq 2 -and $o.backend_dependency_compatibility-eq 'NOT_CHECKED' -and -not $o.parent_task_complete) 'Output limits'
foreach($key in @('executable','prefix','base_prefix','version')){Need ($o.observed_runtime.$key-eq $r.base.$key -and $o.observed_venv.$key-eq $r.venv.$key) 'Output native projection'}
Need ((FH docs/python-runtime.json)-eq $r.output_sha256) 'Output changed'
foreach($f in $m.reference_files){
$before=[Text.Encoding]::UTF8.GetString([IO.File]::ReadAllBytes((Join-Path "$dir/before" $f.path)))
Need ((FH (Join-Path "$dir/before" $f.path))-eq $f.sha256) 'Original reference backup'
$expected=[Text.Encoding]::UTF8.GetBytes($before.Replace($old,$root))
$want=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($expected)).ToLower()
Need ((FH $f.path)-eq $want) 'Reference patch not exact'
}
$receipt=Get-Content docs/verification/T-04.2/extraction-files-001.json -Raw|ConvertFrom-Json
Need ((FH .tools/downloads/python-3.14.9-amd64.zip)-eq $m.archive_sha256) 'Archive pin'
foreach($f in $receipt.files){Need ((FH (Join-Path .tools/python-3.14.9 $f.path))-eq $f.sha256) 'Runtime file drift'}
$q=[Collections.Generic.Queue[string]]::new();$q.Enqueue((Join-Path $PWD '.tools/python-3.14.9'));$n=0
while($q.Count){foreach($p in [IO.Directory]::EnumerateFileSystemEntries($q.Dequeue())){Need (-not([IO.File]::GetAttributes($p)-band [IO.FileAttributes]::ReparsePoint)) 'Runtime reparse';if([IO.Directory]::Exists($p)){$q.Enqueue($p)}else{$n++}}}
Need ($n-eq 2206) 'Runtime extras'
foreach($f in $m.inputs){if($f.path-ne 'docs/python-runtime.json'){Need ((FH $f.path)-eq $f.sha256) 'Input drift'}else{Need ((FH "$dir/before/docs/python-runtime.json")-eq $f.sha256) 'Prior output backup'}}
$b=Get-Content "$dir/baseline-002.json" -Raw|ConvertFrom-Json
function Graph($tasks){$done=@{};$active=@{};function Visit($id){Need ($null-ne $tasks.$id) 'Unknown dependency';Need (-not $active[$id]) 'Cycle';if($done[$id]){return};$active[$id]=$true;foreach($dep in $tasks.$id.depends_on){Visit $dep};$active[$id]=$false;$done[$id]=$true};foreach($t in $tasks.PSObject.Properties){Visit $t.Name}}
Graph $s.tasks
Need (@($s.tasks.PSObject.Properties|Where-Object{$_.Name-match '^T-\d\d$'}).Count-eq 63 -and @($s.tasks.PSObject.Properties).Count-eq 67) 'Task counts'
foreach($t in $b.task_definitions){Need ($s.tasks.($t.id).definition_sha256-eq $t.sha256 -and (($s.tasks.($t.id).depends_on)-join ',')-eq ($t.depends_on-join ',')) 'Task definition/dependency changed'}
foreach($bad in @('MISSING','T-04.2')){$fake=$s.tasks|ConvertTo-Json -Depth 80|ConvertFrom-Json;$fake.'T-04.2'.depends_on=@($bad);$rejected=$false;try{Graph $fake}catch{$rejected=$true};Need $rejected 'Graph negative case failed'}
foreach($f in $b.protected_existing_tools){Need ((FH $f.path)-eq $f.sha256) 'Existing installed tool changed'}
$allowed=@($m.allowed_files)+@($m.coordinator_only);$baselineMap=@{}
foreach($f in $b.files){$baselineMap[$f.path]=$f.sha256;$mutable=$false;foreach($g in $allowed){if($f.path-like $g){$mutable=$true}};if(-not $mutable){Need ((FH $f.path)-eq $f.sha256) "Protected file $($f.path)"}}
foreach($f in Get-ChildItem -Recurse -File -Force|Where-Object{$_.FullName-notlike ((Join-Path $PWD '.git')+'\*')}){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if(-not $baselineMap.ContainsKey($p)){$ok=$false;foreach($g in $allowed){if($p-like $g){$ok=$true}};Need $ok "Outside allowlist $p"}}
Need ((FH contracts/task-manifests/T-04.2-revalidation-002.json)-eq $s.tasks.'T-04.2'.manifest_fingerprint) 'Manifest state pin'
$h=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Need ($h.Count-eq $s.state_revision -and $h[-1].event_id-eq $s.last_transition.event_id) 'History mismatch'
Need ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Torn audit'
Need ((Get-Content docs/handoff.md -Raw).Contains("generated_from_state_revision: $($s.state_revision)")) 'Handoff stale'
Need ((FH $s.checkpoint_index.active_checkpoint_ref)-eq $s.tasks.'T-04.2'.checkpoint_sha256 -and $s.run_control.active_task_id-eq 'T-04.2') 'Active checkpoint'
Need ($null-eq $s.tasks.'T-04.2'.command_in_flight -and -not $s.run_control.stop_latch) 'Command/latch outstanding'
Need ($s.tasks.'T-04'.status-ne 'VERIFIED' -and $s.tasks.'T-04.3'.verification_state-eq 'STALE' -and $s.tasks.'T-04.4'.verification_state-eq 'FAILED') 'Other task state changed'
Need ($s.run_control.unresolved_project_decision_ids.Count-eq 15) 'OPEN drift'
@{result='PASS';task_id='T-04.2';verification_revision=2;checked_state_revision=$s.state_revision;runtime_files=$n;output_sha256=(FH docs/python-runtime.json);checks=@('Existing runtime/venv actual smoke at D, exact reference patch and original backups','Protected user/system/project files and approved allowlist','Historical evidence unchanged; no parent/backend compatibility claim','State/history/checkpoint/handoff and unresolvedOPEN consistent')}|ConvertTo-Json -Depth 15
