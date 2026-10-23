$ErrorActionPreference='Stop'
function Assert($v,$why){if(-not $v){throw $why}}
function HashText([string]$v){[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($v))).ToLower()}
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$m=Get-Content contracts/task-manifests/T-03.json -Raw|ConvertFrom-Json
$e=Get-Content docs/verification/T-03/inventory-run-002.json -Raw|ConvertFrom-Json
$j=Get-Content docs/windows-inventory.json -Raw|ConvertFrom-Json
Assert ($e.exit_code-eq 0 -and $e.execution_request.sandbox_permissions-eq 'require_escalated') 'Host execution result'
Assert ($null-eq $j.ports.probe_error -and $null-eq $j.android.pnp_probe_error -and $null-eq $j.permissions.probe_error) 'Mandatory observation error'
Assert (($j|ConvertTo-Json -Depth 50 -Compress)-eq ($e.observed|ConvertTo-Json -Depth 50 -Compress)) 'JSON differs from actual evidence'
Assert (($j.ports.requested-join ',')-eq '5432,8000,5173,8080,5037') 'Port scope'
Assert ($j.android.device_connection.StartsWith('NOT_VERIFIED')) 'False device verification'
Assert (($j.tools.name-join ',')-eq 'git,node,npm,python,python3,py,uv,psql,postgres,pg_dump,flutter,dart,java,adb,sdkmanager,winget') 'Exact reviewed tool coverage'
foreach($t in $j.tools){Assert ($t.status-in @('ON_PATH','NOT_ON_PATH')) 'Tool discovery status';if($t.version_probe.status-eq 'OBSERVED'){Assert ($t.version_probe.exit_code-eq 0) 'Version exit';Assert ([IO.Path]::GetExtension($t.version_probe.command_path)-notin @('.bat','.cmd')) 'Executed wrapper'};if($t.name-in @('flutter','npm','adb','sdkmanager','py','uv','winget')){Assert ($t.version_probe.status-ne 'OBSERVED') "Unexpected tool execution $($t.name)"}}
$report=Get-Content docs/windows-inventory.md -Raw
Assert ($report.Contains('inventory-run-002.json') -and $report.Contains('partial-inventory-001.md') -and $report.Contains('not a version lock') -and $report.Contains('Device connection remains NOT_VERIFIED')) 'Report provenance/limits'
foreach($f in $m.inputs){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Input changed $($f.path)"}
Assert ((Get-FileHash contracts/task-manifests/T-03.json).Hash.ToLower()-eq $s.tasks.'T-03'.manifest_fingerprint) 'Manifest fingerprint'
Assert ((Get-FileHash docs/verification/T-03/host-resume-impact-001.md).Hash.ToLower()-eq '1c88889de7478ad475446377e8c4e2b89b57623272ae847e802246bf786e563f') 'Host reviewed impact drift'
Assert (Test-Path $s.tasks.'T-03'.approval_ref) 'Missing approval'
$base=Get-Content docs/verification/T-03/file-baseline.json -Raw|ConvertFrom-Json
$mutable=@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')+@($m.allowed_files)
foreach($f in $base){Assert (Test-Path $f.path) "Baseline file removed $($f.path)";if($f.path-notin $mutable){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Protected baseline changed $($f.path)"}}
$allowed=@($m.allowed_files)+@($m.coordinator_only)
foreach($f in Get-ChildItem -Recurse -File){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if($base.path-notcontains $p){$ok=$false;foreach($g in $allowed){if($p-like $g){$ok=$true}};Assert $ok "Outside allowlist $p"}}
$old=Get-Content docs/verification/T-03/inventory-run-001.json -Raw|ConvertFrom-Json
$partial=Get-Content docs/verification/T-03/partial-inventory-001.json -Raw|ConvertFrom-Json
Assert (($old.observed|ConvertTo-Json -Depth 50 -Compress)-eq ($partial|ConvertTo-Json -Depth 50 -Compress)) 'Original sandbox observation lost'
Assert ($old.observed.ports.probe_error -and $old.observed.android.pnp_probe_error) 'Original failure concealed'
$h=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Assert ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Audit tail incomplete'
Assert ($h.Count-eq $s.state_revision -and @($h.event_id|Select-Object -Unique).Count-eq $h.Count) 'Audit revision/duplicate'
for($i=0;$i-lt $h.Count;$i++){Assert ($h[$i].state_revision-eq $i+1 -and $h[$i].previous_state_revision-eq $i) 'Audit sequence'}
Assert (($h[-1]|ConvertTo-Json -Depth 80 -Compress)-eq ($s.last_transition|ConvertTo-Json -Depth 80 -Compress)) 'Last transition'
$ho=Get-Content docs/handoff.md -Raw
Assert ($ho.Contains("generated_from_state_revision: $($s.state_revision)") -and $ho.Contains($s.last_transition.event_id)) 'Handoff stale'
$cp=Get-Content $s.checkpoint_index.active_checkpoint_ref -Raw|ConvertFrom-Json
Assert ($cp.task_id-eq 'T-03' -and $cp.attempt_id-eq 'T-03-A01' -and $cp.definition_revision-eq 1) 'Checkpoint identity'
Assert ((Get-FileHash $s.checkpoint_index.active_checkpoint_ref).Hash.ToLower()-eq $s.tasks.'T-03'.checkpoint_sha256) 'Checkpoint hash'
Assert (@($s.tasks.PSObject.Properties).Count-eq 63) 'Task count'
$rows=@(Get-Content plan.md|Where-Object{$_-match '^\| T-\d{2} \|'})
Assert ($rows.Count-eq 63) 'Definition count'
foreach($row in $rows){$id=($row-split '\|')[1].Trim();Assert ((HashText $row)-eq $s.tasks.$id.definition_sha256) "Row $id";$deps=@([regex]::Matches(($row-split '\|')[2],'T-\d{2}')|ForEach-Object{$_.Value});Assert (($deps-join ',')-eq ($s.tasks.$id.depends_on-join ',')) "Dependency $id";if($id-notin @('T-01','T-02','T-03')){Assert ($s.tasks.$id.status-eq 'NOT_STARTED') "Unexpected promotion $id"}}
$seen=@{};$active=@{}
function Visit($id){Assert (-not $active[$id]) 'Cycle';if($seen[$id]){return};Assert ($null-ne $s.tasks.$id) 'Unknown dependency';$active[$id]=$true;foreach($d in $s.tasks.$id.depends_on){Visit $d};$active[$id]=$false;$seen[$id]=$true}
foreach($id in $s.tasks.PSObject.Properties.Name){Visit $id}
Assert ($s.tasks.'T-01'.status-eq 'VERIFIED' -and $s.tasks.'T-01'.verified_revision-eq 2 -and $s.tasks.'T-02'.status-eq 'VERIFIED') 'Dependency evidence not current'
foreach($f in @($s.tasks.'T-01'.output_fingerprints)+@($s.tasks.'T-02'.output_fingerprints)){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) 'Dependency output drift'}
Assert (-not $s.run_control.stop_latch -and $s.run_control.unresolved_project_decision_ids.Count-eq 15) 'Run/decision drift'
[ordered]@{result='PASS';task_id='T-03';checked_state_revision=$s.state_revision;scope='Inventory evidence and metadata only';host_probe_errors=@{ports=$j.ports.probe_error;pnp=$j.android.pnp_probe_error};checks=@('Actual host exit0 and mandatory probes without access errors','Exact host JSON projection and separate original sandbox failure evidence','Reviewed manifest/command/input/host-impact fingerprints','Protected baseline/scoped new-file allowlist','63 task definitions/deps/DAG, T-01/T-02 current evidence','Audit/newline/history/snapshot/handoff/checkpoint identity and hash');environment=@{powershell=$PSVersionTable.PSVersion.ToString();dotnet=[Environment]::Version.ToString()};outputs=@('docs/windows-inventory.json','docs/windows-inventory.md')|ForEach-Object{@{path=$_;sha256=(Get-FileHash $_).Hash.ToLower()}};limits=@('Tool availability observation is not compatibility/build/device/LAN verification','No install or system mutation performed','T-06 automatic enforcement not implemented')}|ConvertTo-Json -Depth 30
