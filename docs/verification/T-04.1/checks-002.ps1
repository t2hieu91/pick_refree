$ErrorActionPreference='Stop'
function Assert($v,$why){if(-not $v){throw $why}}
function HashScopedText([string]$text){[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($text))).ToLower()}
function ValidateGraph($tasks){
$seen=@{};$active=@{}
function Visit($id){Assert ($null-ne $tasks.$id) "Unknown dependency $id";Assert (-not $active[$id]) "Cycle at $id";if($seen[$id]){return};$active[$id]=$true;foreach($d in $tasks.$id.depends_on){Visit $d};$active[$id]=$false;$seen[$id]=$true}
foreach($prop in $tasks.PSObject.Properties){$id=$prop.Name;$t=$prop.Value;Visit $id;if($t.parent_task_id){Assert ($null-ne $tasks.($t.parent_task_id)) "Unknown parent $id";Assert ($tasks.($t.parent_task_id).subtask_ids-contains $id) "Parent backlink $id"};foreach($c in $t.subtask_ids){Assert ($null-ne $tasks.$c -and $tasks.$c.parent_task_id-eq $id) "Child backlink $id"}}
}
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$m=Get-Content contracts/task-manifests/T-04.1.json -Raw|ConvertFrom-Json
$e=Get-Content docs/verification/T-04.1/discovery-run-001.json -Raw|ConvertFrom-Json
$o=Get-Content docs/toolchain-discovery.json -Raw|ConvertFrom-Json
Assert ($e.exit_code-eq 0 -and ($o|ConvertTo-Json -Depth 60 -Compress)-eq ($e.observed|ConvertTo-Json -Depth 60 -Compress)) 'Actual observation/projection mismatch'
Assert ($null-eq $o.system.error -and $o.system.total_ram_bytes-gt 0) 'Mandatory host system observation'
Assert ($o.limits-contains 'No exact-version selection or package installation approved by this discovery') 'Compatibility limit lost'
$metadata=@($o.node_npm.metadata)+@($o.android_sdk.metadata)+@($o.studio_jbr.jbr_release)+@($o.flutter_cache.metadata)
Assert (@($metadata|Where-Object status -eq 'ERROR').Count-eq 0) 'Metadata parse error'
foreach($f in $m.inputs){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Input $($f.path)"}
Assert ((Get-FileHash $s.tasks.'T-04.1'.manifest_ref).Hash.ToLower()-eq $s.tasks.'T-04.1'.manifest_fingerprint) 'Child manifest drift'
Assert ((HashScopedText $m.definition_text)-eq $m.definition_sha256 -and $m.definition_sha256-eq $s.tasks.'T-04.1'.definition_sha256) 'Child definition'
$roots=@($s.tasks.PSObject.Properties.Name|Where-Object{$_-match '^T-[0-9]{2}$'})
Assert ($roots.Count-eq 63) 'Root count'
$rows=@(Get-Content plan.md|Where-Object{$_-match '^\| T-\d{2} \|'})
Assert ($rows.Count-eq 63) 'Root definition count'
foreach($row in $rows){$id=($row-split '\|')[1].Trim();Assert ((HashScopedText $row)-eq $s.tasks.$id.definition_sha256) "Root row $id";$deps=@([regex]::Matches(($row-split '\|')[2],'T-\d{2}')|ForEach-Object{$_.Value});Assert (($deps-join ',')-eq ($s.tasks.$id.depends_on-join ',')) "Root deps $id";if($id-notin @('T-01','T-02','T-03','T-04')){Assert ($s.tasks.$id.status-eq 'NOT_STARTED') "Unexpected root status $id"}}
ValidateGraph $s.tasks
$unknown=$s.tasks|ConvertTo-Json -Depth 60|ConvertFrom-Json
$unknown.'T-04.1'.depends_on=@('MISSING-ID');$rejected=$false;try{ValidateGraph $unknown}catch{$rejected=$true};Assert $rejected 'Unknown dependency negative case not rejected'
$cyclic=$s.tasks|ConvertTo-Json -Depth 60|ConvertFrom-Json
$cyclic.'T-04.1'.depends_on=@('T-04.1');$rejected=$false;try{ValidateGraph $cyclic}catch{$rejected=$true};Assert $rejected 'Cycle negative case not rejected'
foreach($field in @('schema_version','project_id','state_revision','updated_at_utc','source_documents','run_control','task_field_defaults','tasks','checkpoint_index','last_transition')){Assert ($s.PSObject.Properties.Name-contains $field) "Snapshot field $field"}
foreach($p in $s.tasks.PSObject.Properties){$effective=@{};foreach($f in $s.task_field_defaults.PSObject.Properties){$effective[$f.Name]=$f.Value};foreach($f in $p.Value.PSObject.Properties){$effective[$f.Name]=$f.Value};foreach($key in @('status','definition_revision','definition_sha256','depends_on','implementation_state','attempts','manifest_ref','approval_ref','required_verification_revision','verified_revision','checkpoint_ref','checkpoint_sha256','verification_state','evidence_refs','blockers')){Assert ($effective.ContainsKey($key)) "Effective field $($p.Name).$key"}}
Assert ($s.tasks.'T-04'.status-ne 'VERIFIED' -and $null-eq $s.tasks.'T-04'.verified_revision) 'Parent incorrectly verified'
Assert ($s.tasks.'T-04.1'.registered_after_observation -and $null-eq $s.tasks.'T-04.1'.started_at_utc) 'Recovery order falsified'
Assert ((Get-FileHash docs/verification/T-04.1/metadata-incident-001.json).Hash.ToLower()-eq 'decb365d59dea70003659fe0ccb1eb8632e7d710158fcfa50e513af35d325239') 'Incident changed'
Assert ((Get-FileHash docs/verification/T-04.1/discovery-run-001.json).Hash.ToLower()-eq 'b96e6674a18fb001faf26c9a436fe727632f9004a03d6e42bb559f12782d60c9') 'Raw observation changed'
Assert (Test-Path docs/verification/T-04.1/metadata-recovery-review-001.md) 'Recovery approval absent'
$baseline=Get-Content docs/verification/T-04.1/file-baseline.json -Raw|ConvertFrom-Json
Assert ($baseline.timing.StartsWith('POST_OBSERVATION')) 'False pre-command baseline'
$mutable=@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')
foreach($f in $baseline.files){Assert (Test-Path $f.path) "Baseline removed $($f.path)";if($f.path-notin $mutable){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Protected file drift $($f.path)"}}
$allowed=@($m.allowed_files)+@($m.coordinator_only)
foreach($f in Get-ChildItem -Recurse -File){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if($baseline.files.path-notcontains $p){$ok=$false;foreach($g in $allowed){if($p-like $g){$ok=$true}};Assert $ok "Outside allowlist $p"}}
foreach($id in @('T-01','T-02','T-03')){Assert ($s.tasks.$id.status-eq 'VERIFIED') "Dependency status $id";foreach($f in $s.tasks.$id.output_fingerprints){Assert ((Get-FileHash $f.path).Hash.ToLower()-eq $f.sha256) "Dependency output $id"}}
$hist=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Assert ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Audit tail'
Assert ($hist.Count-eq $s.state_revision -and @($hist.event_id|Select-Object -Unique).Count-eq $hist.Count) 'Audit count/unique'
for($i=0;$i-lt $hist.Count;$i++){Assert ($hist[$i].state_revision-eq $i+1 -and $hist[$i].previous_state_revision-eq $i) 'Audit order'}
Assert (($hist[-1]|ConvertTo-Json -Depth 80 -Compress)-eq ($s.last_transition|ConvertTo-Json -Depth 80 -Compress)) 'Audit last event'
$ho=Get-Content docs/handoff.md -Raw
Assert ($ho.Contains("generated_from_state_revision: $($s.state_revision)") -and $ho.Contains($s.last_transition.event_id)) 'Handoff stale'
$cp=Get-Content $s.checkpoint_index.active_checkpoint_ref -Raw|ConvertFrom-Json
Assert ($cp.task_id-eq 'T-04.1' -and $cp.attempt_id-eq 'T-04.1-A01' -and $cp.definition_revision-eq 1) 'Checkpoint identity'
Assert ((Get-FileHash $s.checkpoint_index.active_checkpoint_ref).Hash.ToLower()-eq $s.tasks.'T-04.1'.checkpoint_sha256) 'Checkpoint hash'
[ordered]@{result='PASS';task_id='T-04.1';checked_state_revision=$s.state_revision;root_count=$roots.Count;effective_task_count=@($s.tasks.PSObject.Properties).Count;checks=@('Exact captured output projection, mandatory host system and parsed metadata','Root63 hashes/dependencies unchanged; declared child graph and effective defaults','Negative in-memory unknown dependency and cycle rejected','Incident/result preserved, honest post-observation registration/baseline','Protected-file/allowlist/current dependency fingerprints','Audit/snapshot/handoff/checkpoint coherent; parent not VERIFIED');outputs=@{path='docs/toolchain-discovery.json';sha256=(Get-FileHash docs/toolchain-discovery.json).Hash.ToLower()};environment=@{powershell=$PSVersionTable.PSVersion.ToString();dotnet=[Environment]::Version.ToString()};limits=@('Metadata discovery only, no version selection/compatibility or installation','Administrative recovery does not erase prior protocol violation','No T-06 automated enforcement claim')}|ConvertTo-Json -Depth 30
