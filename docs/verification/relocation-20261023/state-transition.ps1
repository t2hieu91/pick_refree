param([ValidateSet('Imported','Deleted')][string]$Phase)
$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
if($PWD.Path-ne $root){throw 'Wrong workspace'}
$evidence=Join-Path $root 'docs/verification/relocation-20261023'
function Put($o,$fields){foreach($kv in $fields.GetEnumerator()){$o|Add-Member -NotePropertyName $kv.Key -NotePropertyValue $kv.Value -Force}}
function DurableNew($p,$o){$bytes=[Text.UTF8Encoding]::new($false).GetBytes(($o|ConvertTo-Json -Depth 90)+[char]10);$f=[IO.File]::Open($p,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($bytes);$f.Flush($true)}finally{$f.Dispose()}}
$lock=[IO.File]::Open((Join-Path $root 'docs/.coordinator.lock'),[IO.FileMode]::Open,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
try{
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$sha=(Get-FileHash docs/task-status.json).Hash
$historyText=[IO.File]::ReadAllText((Join-Path $root 'docs/task-history.jsonl'))
if(-not $historyText.EndsWith([string][char]10)){throw 'Torn history tail'}
$history=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
if($history.Count-ne $s.state_revision -or $history[-1].event_id-ne $s.last_transition.event_id){throw 'History mismatch'}
if($Phase-eq 'Imported'){
if($s.state_revision-ne 89){throw 'Unexpected imported revision'}
$r=Get-Content (Join-Path $evidence 'copy-result.json') -Raw|ConvertFrom-Json
if($r.result-ne 'PASS' -or $r.source_files-ne 4517 -or -not $r.destination_git_and_unique_preserved){throw 'Copy not verified'}
# Preserve original source branch metadata before creating the relocation transition.
$archive=Join-Path $evidence 'source-before-relocation'
if(Test-Path $archive){throw 'Source metadata archive already exists'}
New-Item -ItemType Directory -Path $archive|Out-Null
foreach($name in @('task-status.json','task-history.jsonl','handoff.md')){[IO.File]::Copy((Join-Path $root "docs/$name"),(Join-Path $archive $name),$false)}
foreach($id in @('T-04.2','T-04.3')){
$t=$s.tasks.$id
Put $t @{status='NEEDS_REVALIDATION';verification_state='STALE';required_verification_revision=2;owner_run_id=$null;updated_at_utc=[DateTime]::UtcNow.ToString('o');next_safe_action='Focused relocation revalidation at D before consumption: compare archive/runtime and actual executable paths; Python venv configuration still contains historical C path';resume_preconditions=@('Review CHG-RELOC-20261023-01 and relocation receipts','Revalidate changed workspace-dependent environment; do not reinstall or rerun completed phases')}
}
Put $s.tasks.'T-04' @{status='INTERRUPTED';owner_run_id=$null;updated_at_utc=[DateTime]::UtcNow.ToString('o')}
Put $s.tasks.'T-04.4' @{status='INTERRUPTED';owner_run_id=$null;command_in_flight=$null}
Put $s.run_control @{run_state='CHECKPOINTED';owner_run_id=$null;stop_latch=$false;stop_reason=$null;resume_condition='Relocation only; before P0 continuation, focus-revalidate path-dependent T-04.2/T-04.3 then review existing uv failed smoke diagnosis; do not rerun phases blindly'}
$name='relocation-001-imported';$type='WORKSPACE_RELOCATED';$reason='User requested D canonical workspace; imported exact newer branch, preserved old D metadata/Git and invalidated path-dependent verification only'
$done='4517 source files imported and SHA-verified at D; original D conflicts and source metadata archived; T04.2/3 marked STALE, T04.4 interrupted with FAILED smoke retained'
$next='Complete independent relocation/deletion review and fresh source/process checks before deleting exact C root; no P0 task execution'
$deleted=$false
}else{
if($s.state_revision-ne 90){throw 'Unexpected pre-delete-completion revision'}
$r=Get-Content (Join-Path $evidence 'delete-result.json') -Raw|ConvertFrom-Json
if($r.result-ne 'PASS' -or -not $r.source_absent -or (Test-Path -LiteralPath 'C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree')){throw 'Source deletion not verified'}
$name='relocation-002-complete';$type='WORKSPACE_SOURCE_REMOVED';$reason='Exact original C tree removed after full sync validation and independent approval'
$done='Canonical D workspace retains imported progress/Git/evidence; exact C source deleted and absence verified; path-dependent verification remains STALE and uv failed smoke preserved'
$next='Before resuming P0, read current state/checkpoint and relocation evidence, obtain scoped focused path revalidation for T04.2/3; then continue T04.4 known diagnosis without reinstall'
$deleted=$true
}
$now=[DateTime]::UtcNow.ToString('o');$oldRev=$s.state_revision;$rev=$oldRev+1
$cp=[ordered]@{task_id='T-04.4';attempt_id=$s.tasks.'T-04.4'.attempt_id;definition_revision=1;phase=$type;saved_at_utc=$now;last_completed_step=$done;next_safe_action=$next;old_workspace='C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree';canonical_workspace=$root;source_deleted=$deleted;changed_files=@('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md','docs/verification/relocation-20261023/*');checks=@('Imported bytes verified against source manifest; D Git and unique files unchanged','Source/D revision3 history-prefix proof preserved','Historical evidence unchanged; no install/migration/seed or P0 phases rerun');side_effects=@('Python smoke venv configuration and historic absolute executable paths need focused relocation revalidation');command_in_flight=$null;impact_ref='docs/changes/CHG-RELOC-20261023-01.md';review_ref=$(if($Phase-eq 'Imported'){'docs/verification/relocation-20261023/copy-review-003.md'}else{'docs/verification/relocation-20261023/final-review-001.md'})}
$cpRel="docs/checkpoints/T-04.4/$name.json";DurableNew (Join-Path $root $cpRel) $cp
Put $s.tasks.'T-04.4' @{checkpoint_ref=$cpRel;checkpoint_sha256=(Get-FileHash $cpRel).Hash.ToLower();last_completed_step=$done;next_safe_action=$next;updated_at_utc=$now}
$s.checkpoint_index.active_checkpoint_ref=$cpRel;$s.checkpoint_index.last_saved_task_checkpoint_ref=$cpRel
$s.state_revision=$rev;$s.updated_at_utc=$now
$ev=[ordered]@{event_id="EVT-RELOC-20261023-$rev";event_type=$type;previous_state_revision=$oldRev;state_revision=$rev;occurred_at_utc=$now;actor='coordinator';run_id=$s.run_control.run_id;task_id='T-04.4';attempt_id=$s.tasks.'T-04.4'.attempt_id;reason=$reason;changes=@{run_control=$s.run_control;tasks=@{'T-04'=$s.tasks.'T-04';'T-04.2'=$s.tasks.'T-04.2';'T-04.3'=$s.tasks.'T-04.3';'T-04.4'=$s.tasks.'T-04.4'};checkpoint_index=$s.checkpoint_index};evidence_refs=@($cpRel,'docs/verification/relocation-20261023/copy-result.json')}
$s.last_transition=$ev
$temp=Join-Path $root "docs/task-status.relocation-r$rev.next.json"
DurableNew $temp $s
$null=Get-Content $temp -Raw|ConvertFrom-Json
if((Get-FileHash docs/task-status.json).Hash-ne $sha){throw 'CAS failed'}
[IO.File]::Replace($temp,(Join-Path $root 'docs/task-status.json'),(Join-Path $evidence "state-before-r$rev.json"))
$read=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
if($read.state_revision-ne $rev -or $read.last_transition.event_id-ne $ev.event_id){throw 'Snapshot readback failed'}
$ev|ConvertTo-Json -Depth 90 -Compress|Add-Content docs/task-history.jsonl -Encoding utf8
@"
# Bàn giao
- generated_from_state_revision: $rev
- last_transition_id: $($ev.event_id)
- Canonical workspace: D:\Projects\pick_refree
- Former workspace: C:\Users\Trung Hieu\Documents\ChatGPT\pick_refree; source_deleted=$deleted.
- Active task: T-04.4; status=INTERRUPTED; verification_state=FAILED; run_state=CHECKPOINTED; stop_latch=false.
- T-04.2/T-04.3: NEEDS_REVALIDATION, verification_state=STALE, required_revision=2; previous verified_revision=1/evidence preserved. Historical C paths are not current environment evidence.
- T-01/T-02/T-03/T-04.1 unchanged; parent T-04 remains partial. All 15 unresolved OPENs unchanged.
- Checkpoint: $cpRel
- Last completed: $done
- Next safe action: $next
- No install/migration/seed or completed phases rerun. No app scaffold added.
- Detailed relocation proof/backups/review: docs/verification/relocation-20261023/.
"@|Set-Content docs/handoff.md -Encoding utf8
"Committed relocation revision $rev ($Phase)"
}finally{$lock.Dispose()}
