$ErrorActionPreference='Stop'
function Assert($v,$why){if(-not $v){throw $why}}
function HashText([string]$v){[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($v))).ToLower()}
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$m=Get-Content contracts/task-manifests/T-02.json -Raw|ConvertFrom-Json
$b=Get-Content docs/verification/T-02/input-baseline.json -Raw|ConvertFrom-Json
$l=Get-Content docs/decisions/ledger.json -Raw|ConvertFrom-Json
$h=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Assert ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Audit tail'
Assert ($h.Count-eq $s.state_revision) 'Revision count'
for($i=0;$i-lt $h.Count;$i++){Assert ($h[$i].state_revision-eq $i+1 -and $h[$i].previous_state_revision-eq $i) 'Audit order'}
Assert (@($h.event_id|Select-Object -Unique).Count-eq $h.Count) 'Duplicate audit ID'
Assert (($h[-1]|ConvertTo-Json -Depth 80 -Compress)-eq ($s.last_transition|ConvertTo-Json -Depth 80 -Compress)) 'Last audit'
$ho=Get-Content docs/handoff.md -Raw
Assert ($ho.Contains("generated_from_state_revision: $($s.state_revision)") -and $ho.Contains($s.last_transition.event_id)) 'Handoff stale'
Assert (@($s.tasks.PSObject.Properties).Count-eq 63) 'Task count'
$rows=@(Get-Content plan.md|Where-Object{$_-match '^\| T-\d{2} \|'})
foreach($row in $rows){$id=($row-split '\|')[1].Trim();Assert ((HashText $row)-eq $s.tasks.$id.definition_sha256) "Row $id";$deps=@([regex]::Matches(($row-split '\|')[2],'T-\d{2}')|ForEach-Object{$_.Value});Assert (($deps-join ',')-eq ($s.tasks.$id.depends_on-join ',')) "Deps $id";if($id-notin @('T-01','T-02')){Assert ($s.tasks.$id.status-eq 'NOT_STARTED') "Unexpected task status $id"}}
$seen=@{};$active=@{}
function Visit($id){Assert (-not $active[$id]) 'Cycle';if($seen[$id]){return};Assert ($null-ne $s.tasks.$id) 'Unknown dependency';$active[$id]=$true;foreach($d in $s.tasks.$id.depends_on){Visit $d};$active[$id]=$false;$seen[$id]=$true}
foreach($id in $s.tasks.PSObject.Properties.Name){Visit $id}
foreach($f in $m.inputs){if($f.path-notin @('docs/decisions/ledger.json','docs/requirement-index.md')){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Input $($f.path)"}}
Assert ((Get-FileHash contracts/task-manifests/T-02.json).Hash.ToLower()-eq $s.tasks.'T-02'.manifest_fingerprint) 'Manifest hash'
Assert (Test-Path $s.tasks.'T-02'.approval_ref) 'Missing independent manifest approval'
$cp=Get-Content $s.checkpoint_index.active_checkpoint_ref -Raw|ConvertFrom-Json
Assert ((Get-FileHash $s.checkpoint_index.active_checkpoint_ref).Hash.ToLower()-eq $s.tasks.'T-02'.checkpoint_sha256) 'Checkpoint hash'
Assert ($cp.task_id-eq 'T-02' -and $cp.attempt_id-eq $s.tasks.'T-02'.attempt_id -and $cp.definition_revision-eq 1) 'Checkpoint identity'
Assert (-not $s.run_control.stop_latch) 'Latch incorrectly retained for resolved decision'
Assert ($l.decisions.Count-eq 16) 'Decision count'
for($n=0;$n-lt 16;$n++){
$d=$l.decisions[$n];$old=$b.ledger.decisions[$n]
Assert ($d.decision_id-eq $old.decision_id) 'ID order'
if($d.decision_id-ne 'OPEN-10'){Assert (($d|ConvertTo-Json -Depth 30 -Compress)-eq ($old|ConvertTo-Json -Depth 30 -Compress)) "Other OPEN altered $($d.decision_id)"}
else {
Assert ($d.status-eq 'APPROVED' -and $d.approved_by-eq 'human user' -and $d.confirmation_source-eq 'docs/decisions/DEC-OPEN10-20261022.md') 'Approval provenance'
Assert ($d.confirmation_date-eq '2026-10-22' -and $null-eq $d.approved_at_utc -and $d.confirmation_timestamp_precision-eq 'DATE_ONLY') 'Invented approval timestamp'
Assert ($d.question-eq $old.question -and $d.impact-eq $old.impact -and $d.source_ref-eq $old.source_ref -and $d.gate_ref-eq $old.gate_ref) 'Original question drift'
Assert ($d.approved_value.mobile-eq 'Flutter stable + bundled Dart; native Android first; Drift/SQLite; Riverpod') 'Mobile stack'
Assert ($d.approved_value.backend-eq 'Python/FastAPI modular monolith; SQLAlchemy/Alembic; PostgreSQL local') 'Backend stack'
Assert ($d.approved_value.web-eq 'React/TypeScript/Vite; Tailwind; shadcn/ui; TanStack Query; npm; Dashboard inside web-admin') 'Web stack'
Assert ($d.approved_value.runtime-eq 'Git monorepo; direct Windows/LAN; REST JSON + WebSocket Dashboard; Docker not required; no mandatory cloud') 'Runtime stack'
Assert ($d.approved_value.exact_versions-eq 'T-04 compatibility verification and exact version lock still required') 'Version gate lost'
}}
Assert (($l.source|ConvertTo-Json -Compress)-eq ($b.ledger.source|ConvertTo-Json -Compress)) 'Ledger source drift'
Assert (($l.clarifications|ConvertTo-Json -Compress)-eq ($b.ledger.clarifications|ConvertTo-Json -Compress)) 'Clarification drift'
$remaining=@($l.decisions|Where-Object status -eq 'OPEN'|ForEach-Object decision_id)
Assert ($remaining.Count-eq 15 -and ($remaining-join ',')-eq ($s.run_control.unresolved_project_decision_ids-join ',')) 'Unresolved list'
$index=[IO.File]::ReadAllText((Join-Path $PWD 'docs/requirement-index.md'))
$body=$index.Substring($index.IndexOf('## Source sections'))
Assert ((HashText $body)-eq $b.index_body_sha256) 'Index source mapping changed'
Assert ($index.Contains('current decision status is recorded in the linked ledger') -and -not $index.Contains('all 16 OPEN remain unapproved')) 'Index intro stale'
$base=Get-Content docs/checkpoints/T-02/resume-002-before-decision-record.json -Raw|ConvertFrom-Json
$mutable=@($m.allowed_files)+@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')
foreach($f in $base.baseline_files){Assert (Test-Path $f.path) "Removed file $($f.path)";if($f.path-notin $mutable){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Protected file changed $($f.path)"}}
$allowed=@($m.allowed_files)+@($m.coordinator_only)
foreach($f in Get-ChildItem -Recurse -File){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if($base.baseline_files.path-notcontains $p){$ok=$false;foreach($g in $allowed){if($p-like $g){$ok=$true}};Assert $ok "Out of allowlist $p"}}
Assert ($s.tasks.'T-01'.required_verification_revision-eq 2) 'T-01 revision not advanced for changed projection'
[ordered]@{result='PASS';task_id='T-02';checked_state_revision=$s.state_revision;task_count=63;approved_decisions=@('OPEN-10');unresolved_count=15;index_body_preserved=$true;environment=@{powershell=$PSVersionTable.PSVersion.ToString();dotnet=[Environment]::Version.ToString();os=[Environment]::OSVersion.VersionString};checks=@('Single confirmed decision delta with date-only approval provenance','Other 15 decision rows exactly preserved','Source index mapping body unchanged','63 IDs/row hashes/deps/DAG; other task states preserved','Manifest/source/decision/checkpoint fingerprints; history/handoff reconciliation','Baseline protected files and scoped allowlist');outputs=@('docs/decisions/ledger.json','docs/requirement-index.md','docs/decisions/DEC-OPEN10-20261022.md')|ForEach-Object{@{path=$_;sha256=(Get-FileHash $_).Hash.ToLower()}};limits=@('No application runtime checks; no application source changed','T-01 historical all-OPEN check retained and not applicable after confirmed OPEN-10 delta','T-06 automated fault/concurrency enforcement not implemented')}|ConvertTo-Json -Depth 30
