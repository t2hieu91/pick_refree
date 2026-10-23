$ErrorActionPreference='Stop'
function Need($ok,$why){if(-not $ok){throw $why}}
function FH($p){$f=[IO.File]::OpenRead($p);try{[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($f)).ToLower()}finally{$f.Dispose()}}
$dir='docs/verification/T-04.4/recovery-002'
$m=Get-Content contracts/task-manifests/T-04.4-recovery-002.json -Raw|ConvertFrom-Json
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$r=Get-Content "$dir/result.json" -Raw|ConvertFrom-Json
$o=Get-Content docs/backend-lock-tool.json -Raw|ConvertFrom-Json
Need ($r.result-eq 'PASS' -and $r.runtime_files_verified-eq 3 -and $r.version-match '^uv 0\.13\.5(?:\s|$)') 'Recovery result/version'
$captures=@{}
foreach($name in @('version','lock-help','sync-help','python-find')){$n=Get-Content "$dir/$name.json" -Raw|ConvertFrom-Json;Need ($n.exit_code-eq 0) 'Actual native command failure';$captures[$name]=$n;Need ([DateTime]::Parse($r.utc)-ge [DateTime]::Parse($n.utc)) 'Result predates native'}
Need ($captures['lock-help'].raw_output-match '(?m)^\s*--check(?:\s|$)') 'Lock canonical check'
Need ($captures['sync-help'].raw_output-match '(?m)^\s*--locked(?:\s|$)' -and $captures['sync-help'].raw_output-match '(?m)^\s*--frozen(?:\s|$)') 'Sync lock/frozen flags'
Need ($r.selected_python-eq 'D:\Projects\pick_refree\.tools\python-3.14.9\python.exe' -and $captures['python-find'].raw_output.Trim()-eq $r.selected_python) 'Interpreter selection'
Need ($r.executable-eq 'D:\Projects\pick_refree\.tools\uv-0.13.5\uv.exe' -and $o.executable-eq $r.executable -and $o.selected_python-eq $r.selected_python -and $o.version-eq $r.version -and $o.observed_at_utc-eq $r.utc) 'Current output projection'
Need ($o.tool-eq 'uv' -and $o.python_verified_revision-eq 2 -and $o.app_dependency_compatibility-eq 'NOT_CHECKED' -and -not $o.parent_task_complete -and $o.lock_help_check_flag -and $o.sync_help_locked_flag -and $o.sync_help_frozen_flag) 'Capability/limits'
Need ((FH docs/backend-lock-tool.json)-eq $r.output_sha256 -and $o.archive_sha256-eq $m.archive_sha256) 'Output/archive pin'
Need ((FH .tools/downloads/uv-0.13.5-x86_64-pc-windows-msvc.zip)-eq $m.archive_sha256) 'Archive drift'
$receipt=Get-Content docs/verification/T-04.4/extraction-files-001.json -Raw|ConvertFrom-Json
foreach($f in $receipt.files){Need ((FH (Join-Path .tools/uv-0.13.5 $f.path))-eq $f.sha256) 'Runtime drift'}
Need (@(Get-ChildItem .tools/uv-0.13.5 -Recurse -File -Force).Count-eq 3) 'Runtime extras'
foreach($p in Get-ChildItem .tools/uv-0.13.5 -Recurse -Force){Need (-not($p.Attributes-band [IO.FileAttributes]::ReparsePoint)) 'Runtime reparse'}
foreach($f in $m.inputs){Need ((FH $f.path)-eq $f.sha256) "Input drift $($f.path)"}
foreach($name in @('download','extract')){$old=Get-Content "docs/verification/T-04.4/phase-$name-001.json" -Raw|ConvertFrom-Json;Need ($old.exit_code-eq 0 -and $old.observed.result-eq 'PASS') 'Original install phases not PASS'}
$failure=Get-Content docs/verification/T-04.4/phase-smoke-failure-001.json -Raw|ConvertFrom-Json;Need ($failure.exit_code-eq 1) 'Old failure changed'
$b=Get-Content "$dir/baseline-002.json" -Raw|ConvertFrom-Json
function Graph($tasks){$done=@{};$active=@{};function Visit($id){Need ($null-ne $tasks.$id) 'Unknown dependency';Need (-not $active[$id]) 'Cycle';if($done[$id]){return};$active[$id]=$true;foreach($dep in $tasks.$id.depends_on){Visit $dep};$active[$id]=$false;$done[$id]=$true};foreach($t in $tasks.PSObject.Properties){Visit $t.Name}}
Graph $s.tasks
Need (@($s.tasks.PSObject.Properties|Where-Object{$_.Name-match '^T-\d\d$'}).Count-eq 63 -and @($s.tasks.PSObject.Properties).Count-eq 67) 'Task counts'
foreach($t in $b.task_definitions){Need ($s.tasks.($t.id).definition_sha256-eq $t.sha256 -and (($s.tasks.($t.id).depends_on)-join ',')-eq ($t.depends_on-join ',')) 'Task definition/dependency changed'}
foreach($bad in @('MISSING','T-04.3')){$fake=$s.tasks|ConvertTo-Json -Depth 80|ConvertFrom-Json;$fake.'T-04.3'.depends_on=@($bad);$rejected=$false;try{Graph $fake}catch{$rejected=$true};Need $rejected 'Graph negative case failed'}
foreach($f in $b.protected_existing_tools){Need ((FH $f.path)-eq $f.sha256) 'Existing installed tool changed'}
$allowed=@($m.allowed_files)+@($m.coordinator_only);$baselineMap=@{}
foreach($f in $b.files){$baselineMap[$f.path]=$f.sha256;$mutable=$false;foreach($g in $allowed){if($f.path-like $g){$mutable=$true}};if(-not $mutable){Need ((FH $f.path)-eq $f.sha256) "Protected file $($f.path)"}}
foreach($f in Get-ChildItem -Recurse -File -Force|Where-Object{$_.FullName-notlike ((Join-Path $PWD '.git')+'\*')}){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if(-not $baselineMap.ContainsKey($p)){$ok=$false;foreach($g in $allowed){if($p-like $g){$ok=$true}};Need $ok "Outside allowlist $p"}}
Need ((FH contracts/task-manifests/T-04.4-recovery-002.json)-eq $s.tasks.'T-04.4'.manifest_fingerprint) 'Manifest state pin'
$h=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Need ($h.Count-eq $s.state_revision -and $h[-1].event_id-eq $s.last_transition.event_id) 'History mismatch'
Need ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Torn audit'
Need ((Get-Content docs/handoff.md -Raw).Contains("generated_from_state_revision: $($s.state_revision)")) 'Handoff stale'
Need ((FH $s.checkpoint_index.active_checkpoint_ref)-eq $s.tasks.'T-04.4'.checkpoint_sha256 -and $s.run_control.active_task_id-eq 'T-04.4') 'Active checkpoint'
Need ($null-eq $s.tasks.'T-04.4'.command_in_flight -and -not $s.run_control.stop_latch) 'Command/latch outstanding'
Need ($s.tasks.'T-04'.status-ne 'VERIFIED' -and $s.tasks.'T-04.2'.status-eq 'VERIFIED' -and $s.tasks.'T-04.3'.status-eq 'VERIFIED') 'Other task state changed'
Need ($s.run_control.unresolved_project_decision_ids.Count-eq 15) 'OPEN drift'


@{result='PASS';task_id='T-04.4';verification_revision=1;checked_state_revision=$s.state_revision;runtime_files=3;output_sha256=(FH docs/backend-lock-tool.json);checks=@('Actual captured version/help/interpreter selection atD with canonical locking flags','Original successful download/extract and failedsmoke preserved','Protected Python/Node/tool/source files and scopedallowlist','Graph/history/checkpoint/OPEN consistent; parent/appcompat incomplete')}|ConvertTo-Json -Depth 15
