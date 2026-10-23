$ErrorActionPreference='Stop'
function Need($ok,$why){if(-not $ok){throw $why}}
function FH($p){$f=[IO.File]::OpenRead($p);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($f)).ToLower()}finally{$f.Dispose()}}
$m=Get-Content contracts/task-manifests/T-04.5.json -Raw|ConvertFrom-Json
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$o=Get-Content docs/pg-installation-discovery.json -Raw|ConvertFrom-Json
$run=Get-Content docs/verification/T-04.5/discovery-result.json -Raw|ConvertFrom-Json
Need ($run.exit_code-eq 0 -and $o.lookup_status-eq 'COMPLETED') 'Actual host lookup failed'
Need ($o.task_id-eq 'T-04.5' -and $o.registry_coverage.Count-eq 4 -and $o.uninstall_coverage.Count-eq 3 -and $o.known_locations.Count-eq 5 -and $o.path_tools.Count-eq 5) 'Missing scope coverage'
Need ($o.context.workspace-eq 'D:\Projects\pick_refree') 'Wrong workspace'
foreach($v in $o.matching_services){Need ($v.PSObject.Properties.Name-notcontains 'PathName' -and $v.PSObject.Properties.Name-notcontains 'command_line') 'Service arguments emitted'}
foreach($f in $m.inputs){Need ((FH $f.path)-eq $f.sha256) 'Input changed'}
Need ((FH contracts/task-manifests/T-04.5.json)-eq $s.tasks.'T-04.5'.manifest_fingerprint -and (FH contracts/task-manifests/T-04.json)-eq $s.tasks.'T-04'.manifest_fingerprint) 'Manifest/state drift'
$b=Get-Content docs/verification/T-04.5/baseline.json -Raw|ConvertFrom-Json
foreach($f in $b.protected_existing_tools){Need ((FH $f.path)-eq $f.sha256) 'External tool changed'}
$allowed=@($m.allowed_files)+@($m.coordinator_only);$map=@{}
foreach($f in $b.files){$map[$f.path]=$f.sha256;$mutable=$false;foreach($g in $allowed){if($f.path-like $g){$mutable=$true}};if(-not $mutable){Need ((FH $f.path)-eq $f.sha256) "Protected $($f.path)"}}
foreach($f in Get-ChildItem -Recurse -File -Force|Where-Object{$_.FullName-notlike ((Join-Path $PWD '.git')+'\*')}){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if(-not $map.ContainsKey($p)){$ok=$false;foreach($g in $allowed){if($p-like $g){$ok=$true}};Need $ok "Outside allowlist $p"}}
function Graph($tasks){$done=@{};$active=@{};function Visit($id){Need ($null-ne $tasks.$id) 'Unknown dependency';Need (-not $active[$id]) 'Cycle';if($done[$id]){return};$active[$id]=$true;foreach($dep in $tasks.$id.depends_on){Visit $dep};$active[$id]=$false;$done[$id]=$true};foreach($t in $tasks.PSObject.Properties){Visit $t.Name}}
Graph $s.tasks
foreach($bad in @('MISSING','T-04.5')){$fake=$s.tasks|ConvertTo-Json -Depth 80|ConvertFrom-Json;$fake.'T-04.5'.depends_on=@($bad);$reject=$false;try{Graph $fake}catch{$reject=$true};Need $reject 'Graph negativecase'}
Need (@($s.tasks.PSObject.Properties|Where-Object{$_.Name-match '^T-\d\d$'}).Count-eq 63 -and @($s.tasks.PSObject.Properties).Count-eq 68) 'Task count'
foreach($t in $b.task_definitions){Need ($s.tasks.($t.id).definition_sha256-eq $t.sha256 -and ($s.tasks.($t.id).depends_on-join ',')-eq ($t.depends_on-join ',')) 'Existing task definition changed'}
Need ($s.tasks.'T-04'.subtask_ids-contains 'T-04.5' -and $s.tasks.'T-04.5'.parent_task_id-eq 'T-04') 'Parent backlink'
foreach($id in @('T-01','T-02','T-03','T-04.1','T-04.2','T-04.3','T-04.4')){Need ($s.tasks.$id.status-eq 'VERIFIED' -and $s.tasks.$id.verified_revision-ge $s.tasks.$id.required_verification_revision) 'Prior task no longer current';foreach($f in $s.tasks.$id.output_fingerprints){Need ((FH $f.path)-eq $f.sha256) 'Prior output changed'}}
$h=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Need ($h.Count-eq $s.state_revision -and $h[-1].event_id-eq $s.last_transition.event_id) 'History mismatch'
Need ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Torn audit'
Need ((Get-Content docs/handoff.md -Raw).Contains("generated_from_state_revision: $($s.state_revision)")) 'Handoff stale'
Need ((FH $s.checkpoint_index.active_checkpoint_ref)-eq $s.tasks.'T-04.5'.checkpoint_sha256 -and $s.run_control.active_task_id-eq 'T-04.5') 'Checkpoint'
Need ($null-eq $s.tasks.'T-04.5'.command_in_flight -and -not $s.run_control.stop_latch -and $s.tasks.'T-04'.status-ne 'VERIFIED') 'In-flight/parent/latch'
Need ($s.run_control.unresolved_project_decision_ids.Count-eq 15) 'OPEN drift'
@{result='PASS';task_id='T-04.5';checked_state_revision=$s.state_revision;effective_task_count=68;output_sha256=(FH docs/pg-installation-discovery.json);checks=@('Actual hostexit0 and selectedscope coverage','Read-only output without full serviceargs','Protected source/tool/allowlist and existing child outputs','Root63effective68graph/audit/checkpoint/15OPEN consistent');limits=$o.limits}|ConvertTo-Json -Depth 15
