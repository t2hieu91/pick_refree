$ErrorActionPreference='Stop'
function Assert($ok,$message){if(-not $ok){throw $message}}
function HashText([string]$v){[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($v))).ToLower()}
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$manifest=Get-Content contracts/task-manifests/T-01.json -Raw|ConvertFrom-Json
$ledger=Get-Content docs/decisions/ledger.json -Raw|ConvertFrom-Json
$hist=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Assert ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Audit tail incomplete'
Assert ($hist.Count-eq $s.state_revision) 'Audit count'
for($i=0;$i-lt $hist.Count;$i++){Assert ($hist[$i].state_revision-eq $i+1 -and $hist[$i].previous_state_revision-eq $i) 'Audit revisions'}
Assert (@($hist.event_id|Select-Object -Unique).Count-eq $hist.Count) 'Duplicate event'
Assert (($hist[-1]|ConvertTo-Json -Depth 60 -Compress)-eq ($s.last_transition|ConvertTo-Json -Depth 60 -Compress)) 'Last event differs'
$handoff=Get-Content docs/handoff.md -Raw
Assert ($handoff.Contains("generated_from_state_revision: $($s.state_revision)") -and $handoff.Contains($s.last_transition.event_id)) 'Handoff stale'
Assert (@($s.tasks.PSObject.Properties).Count-eq 63) 'Task count'
Assert ($s.schema_version-eq 1 -and $s.task_field_defaults.status-eq $null -and $s.task_field_defaults.verified_revision-eq $null) 'State schema/defaults'
$rows=@(Get-Content plan.md|Where-Object{$_-match '^\| T-\d{2} \|'})
Assert ($rows.Count-eq 63) 'Plan count'
foreach($row in $rows){$id=($row-split '\|')[1].Trim();Assert ((HashText $row)-eq $s.tasks.$id.definition_sha256) "Row hash $id";$deps=@([regex]::Matches(($row-split '\|')[2],'T-\d{2}')|ForEach-Object{$_.Value});Assert (($deps-join ',')-eq ($s.tasks.$id.depends_on-join ',')) "Dependency $id";if($id-ne 'T-01'){Assert ($s.tasks.$id.status-eq 'NOT_STARTED') "Unexpected promotion $id"}}
$seen=@{};$active=@{}
function Visit($id){Assert (-not $active[$id]) 'Dependency cycle';if($seen[$id]){return};Assert ($null-ne $s.tasks.$id) 'Unknown dependency';$active[$id]=$true;foreach($d in $s.tasks.$id.depends_on){Visit $d};$active[$id]=$false;$seen[$id]=$true}
foreach($id in $s.tasks.PSObject.Properties.Name){Visit $id}
foreach($input in $manifest.inputs){Assert ((Get-FileHash $input.path).Hash.ToLower()-eq $input.sha256) "Input changed $($input.path)"}
Assert ((Get-FileHash contracts/task-manifests/T-01.json).Hash.ToLower()-eq $s.tasks.'T-01'.manifest_fingerprint) 'Manifest differs from approved claim'
Assert ($null-ne $s.tasks.'T-01'.approval_ref -and (Test-Path $s.tasks.'T-01'.approval_ref)) 'Missing approval'
$cp=Get-Content $s.checkpoint_index.active_checkpoint_ref -Raw|ConvertFrom-Json
Assert ((Get-FileHash $s.checkpoint_index.active_checkpoint_ref).Hash.ToLower()-eq $s.tasks.'T-01'.checkpoint_sha256) 'Checkpoint hash'
Assert ($cp.task_id-eq 'T-01' -and $cp.attempt_id-eq $s.tasks.'T-01'.attempt_id -and $cp.definition_revision-eq $s.tasks.'T-01'.definition_revision) 'Checkpoint identity'
$req=Get-Content requirement.md;$idx=Get-Content docs/requirement-index.md -Raw
$headings=@($req|Where-Object{$_-match '^#{2,3} '})
foreach($heading in $headings){$title=$heading-replace '^#{2,3} ','';Assert ($idx.Contains("[$title]")) "Missing section $title"}
$definitionIds=@();foreach($line in $req){if($line-match '^(?:-\s+)?\*\*([A-Z]+-\d{2})\b|^\|\s*([A-Z]+-\d{2})\s*\|'){$definitionIds+= $(if($Matches[1]){$Matches[1]}else{$Matches[2]})}}
$indexIds=@([regex]::Matches($idx,'(?m)^\| ([A-Z]+-\d{2}) \|')|ForEach-Object{$_.Groups[1].Value})
Assert (($definitionIds-join ',')-eq ($indexIds-join ',')) 'Index definition coverage'
$anchors=@($headings|ForEach-Object{[regex]::Replace(($_-replace '^#{2,3} ','').ToLower(),'[^\p{L}\p{M}\p{N}_\-\s]','').Replace(' ','-')})
foreach($link in [regex]::Matches($idx,'\]\(([^)]+)\)')){$target=$link.Groups[1].Value;if($target.StartsWith('../requirement.md#')){Assert ($anchors-contains $target.Split('#')[1]) "Bad anchor $target"}else{Assert (Test-Path (Join-Path 'docs' $target)) "Bad link $target"}}
Assert ($ledger.decisions.Count-eq 16) 'OPEN count'
for($n=1;$n-le 16;$n++){$id='OPEN-{0:00}'-f $n;$d=$ledger.decisions[$n-1];Assert ($d.decision_id-eq $id -and $d.status-eq 'OPEN' -and $null-eq $d.approved_value -and $null-eq $d.approved_by -and $null-eq $d.approved_at_utc -and $null-eq $d.confirmation_source) "Illicit decision $id";$row=@($req|Where-Object{$_-match "^\| $id \|"})[0]-split '\|';Assert ($d.question-eq $row[2].Trim() -and $d.impact-eq $row[3].Trim()) "Decision source drift $id"}
Assert (($s.run_control.unresolved_project_decision_ids-join ',')-eq ($ledger.decisions.decision_id-join ',')) 'Unresolved list drift'
$base=Get-Content docs/checkpoints/T-01/preparation-001.json -Raw|ConvertFrom-Json
$mutable=@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')
foreach($f in $base.baseline_files){Assert (Test-Path $f.path) "Removed baseline file $($f.path)";if($mutable-notcontains $f.path){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Protected baseline changed $($f.path)"}}
$allowed=@($manifest.allowed_files)+@($manifest.coordinator_only)
$new=@()
foreach($f in Get-ChildItem -Recurse -File){$path=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if($base.baseline_files.path-notcontains $path){$ok=$false;foreach($glob in $allowed){if($path-like $glob){$ok=$true}};Assert $ok "Outside allowlist $path";$new+=$path}}
[ordered]@{result='PASS';task_id='T-01';state_revision=$s.state_revision;environment=@{os=[Environment]::OSVersion.VersionString;powershell=$PSVersionTable.PSVersion.ToString();dotnet=[Environment]::Version.ToString()};task_count=63;source_sections=$headings.Count;source_id_declarations=$definitionIds.Count;open_count=16;checks=@('JSON/JSONL, audit order/unique events/full tail/last event','63 IDs, definition fingerprints/dependencies/DAG, other tasks unpromoted','Manifest approval claim fingerprint, source hashes, active checkpoint identity/hash','Index section/definition-ID coverage and links','16 exact source OPEN questions remain unapproved; unresolved IDs preserved','Baseline files and scoped new-path allowlist');outputs=@(Get-FileHash docs/requirement-index.md,docs/decisions/ledger.json|Select-Object Path,Hash);new_files=$new;not_applicable=@('Application runtime/build/unit tests: no app source','T-06 automated fault/concurrency enforcement not implemented')}|ConvertTo-Json -Depth 30
