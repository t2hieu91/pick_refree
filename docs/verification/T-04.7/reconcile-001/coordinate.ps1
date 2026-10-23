param([Parameter(Mandatory)][ValidateSet('Claim','Finish')][string]$Action)
$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
if($PWD.Path-ne $root){throw 'Wrong workspace'}
$utf8=[Text.UTF8Encoding]::new($false)
function ToMap($value){
 if($null-eq $value){return $null}
 if($value-is [pscustomobject]){$map=[ordered]@{};foreach($p in $value.PSObject.Properties){$map[$p.Name]=ToMap $p.Value};return $map}
 if($value-is [array]){return ,@($value|ForEach-Object{ToMap $_})}
 return $value
}
function ReadMap([string]$text){return ToMap ($text|ConvertFrom-Json)}
function NewImmutable([string]$path,[string]$text){
 $b=$utf8.GetBytes($text);$f=[IO.File]::Open($path,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
 try{$f.Write($b,0,$b.Length);$f.Flush($true)}finally{$f.Dispose()}
}
$lockPath=Join-Path $root 'docs/.coordinator.lock'
foreach($relative in @('docs','docs/.coordinator.lock','docs/task-status.json','docs/task-history.jsonl','docs/handoff.md','docs/checkpoints','docs/checkpoints/T-04.7','docs/verification','docs/verification/T-04.7','docs/verification/T-04.7/reconcile-001')){
 $full=Join-Path $root $relative
 $item=Get-Item -Force -LiteralPath $full
 if($item.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Reparse coordinator path'}
}
$writer=[IO.File]::Open($lockPath,[IO.FileMode]::Open,[IO.FileAccess]::ReadWrite,[IO.FileShare]::None)
try{
 $statePath=Join-Path $root 'docs/task-status.json';$historyPath=Join-Path $root 'docs/task-history.jsonl'
 $initialHash=(Get-FileHash -LiteralPath $statePath).Hash
 $state=ReadMap (Get-Content -Raw -LiteralPath $statePath)
 $historyText=[IO.File]::ReadAllText($historyPath)
 if(-not $historyText.EndsWith("`n")){throw 'History missing trailing newline'}
 $events=@($historyText.TrimEnd("`r","`n")-split "`n"|ForEach-Object{ReadMap $_})
 $last=$events[-1]
 if($last.state_revision-ne $state.state_revision -or $last.event_id-ne $state.last_transition.event_id){throw 'Snapshot/history mismatch'}
 if(($last|ConvertTo-Json -Depth 70 -Compress)-ne ($state.last_transition|ConvertTo-Json -Depth 70 -Compress)){throw 'Last event content differs'}
 $oldCheckpoint=$state.checkpoint_index.active_checkpoint_ref
 $oldTask=$state.tasks[$state.run_control.active_task_id]
 if((Get-FileHash -LiteralPath $oldCheckpoint).Hash-ne $oldTask.checkpoint_sha256){throw 'Active checkpoint hash differs'}
 foreach($source in $state.source_documents.Values){if((Get-FileHash -LiteralPath $source.path).Hash-ne $source.sha256){throw 'Protected source drift'}}
 if($Action-eq 'Claim'){
  if($state.state_revision-ne 147){throw 'Expected revision147 for fresh claim'}
  $review=ReadMap (Get-Content -Raw docs/verification/T-04.7/reconcile-001/manifest-review-002.json)
  # The exact independent approval is read and separately pinned by the coordinator before invocation.
  $approvalRef='docs/verification/T-04.7/reconcile-001/manifest-review-002.json'
  if($review.result-ne 'APPROVED_RECONCILIATION_EXECUTION_ONLY'){throw 'Missing exact approval'}
  foreach($pin in $review.fingerprints){if((Get-FileHash -LiteralPath $pin.path).Hash-ne $pin.sha256){throw 'Review fingerprint drift'}}
  $checkpointRef='docs/checkpoints/T-04.7/reconcile-001-claim.json'
  $status='IN_PROGRESS';$verification='NOT_RUN';$runState='IN_PROGRESS';$latch=$false
  $reason='User narrowed authorization to T-04; claim independently reviewed read-only reconciliation of stopped A03'
  $next='Run only independently approved observe.ps1; no A03 relaunch or native executable invocation'
  $evidence=@($approvalRef,'contracts/task-manifests/T-04.7-reconcile-001.json')
 }else{
  if($state.run_control.run_id-ne 'RUN-T04-ONLY-20261023-01'){throw 'Unexpected run owner'}
  $observation=ReadMap (Get-Content -Raw docs/verification/T-04.7/reconcile-001/observation.json)
  $outputReviewPath='docs/verification/T-04.7/reconcile-001/output-review-001.json'
  if(-not(Test-Path -LiteralPath $outputReviewPath)){throw 'Independent output review required'}
  $outputReview=ReadMap (Get-Content -Raw -LiteralPath $outputReviewPath)
  if($outputReview.result-ne 'APPROVED_RECONCILIATION_ONLY' -or $outputReview.observation_sha256-ne (Get-FileHash docs/verification/T-04.7/reconcile-001/observation.json).Hash.ToLowerInvariant()){throw 'Output review/hash mismatch'}
  $checkpointRef='docs/checkpoints/T-04.7/reconcile-002-result.json'
  $status='FAILED';$verification='FAILED';$runState='STOPPED_FAILURE';$latch=$true
  $reason='Reconcile A03 wrapper failure and unknown native exit; preserve evidence and stop before recovery scope'
  $next='Resolve recorded observation blockers and separately review any recovery; no retry or deployment'
  $evidence=@('docs/verification/T-04.7/reconcile-001/observation.json',$outputReviewPath)
 }
 $now=[DateTime]::UtcNow.ToString('o')
 $checkpoint=[ordered]@{task_id='T-04.7';attempt_id='T-04.7-A03';definition_revision=1;phase="RECONCILIATION_$Action";saved_at_utc=$now;status=$status;native_outcome='UNKNOWN';wrapper_exit_code=1;command_in_flight=$null;checks=$evidence;last_completed_step=$reason;next_safe_action=$next;changed_files=@('Reconciliation preparation/evidence and T-04-only authorization; original A03 preserved');side_effects=@('No installer retry or staged executable invocation');blockers=@()}
 if($Action-eq 'Finish'){$checkpoint['observation_result']=$observation.result;$checkpoint['host_state_equal']=$observation.host_state_equal;$checkpoint['related_processes']=$observation.related_processes}
 NewImmutable (Join-Path $root $checkpointRef) (($checkpoint|ConvertTo-Json -Depth 45)+"`n")
 $task=$state.tasks['T-04.7'];$task['status']=$status;$task['implementation_state']='FAILED';$task['verification_state']=$verification
 $task['command_in_flight']=$null;$task['owner_run_id']=$(if($Action-eq 'Claim'){'RUN-T04-ONLY-20261023-01'}else{$null})
 $task['updated_at_utc']=$now;$task['checkpoint_ref']=$checkpointRef;$task['checkpoint_sha256']=(Get-FileHash -LiteralPath $checkpointRef).Hash.ToLowerInvariant()
 $task['last_completed_step']=$reason;$task['next_safe_action']=$next
 $task['reconciliation_manifest_ref']='contracts/task-manifests/T-04.7-reconcile-001.json'
 $task['reconciliation_approval_ref']='docs/verification/T-04.7/reconcile-001/manifest-review-002.json'
 $task['evidence_refs']=@($task.evidence_refs)+$evidence
 $parent=$state.tasks['T-04'];$parent['next_safe_action']=$next;$parent['updated_at_utc']=$now
 if($Action-eq 'Finish'){$parent['status']='BLOCKED_DEPENDENCY';$parent['blockers']=@(@{blocker_id='T04-A03-UNKNOWN-NATIVE-EXIT';type='FAILED_CHILD';task_id='T-04.7';evidence_ref=$evidence[0];resolution='Separate recovery review required; do not infer native success'})}
 $run=$state.run_control;$run['authorized_scope']=@('T-04 only: reconcile A03; prepare/review remaining child manifests; execute eligible reviewed units; never select T-05 or another root task')
 $run['authorization_ref']='docs/decisions/AUTH-T04-20261023-ONLY.md';$run['run_id']='RUN-T04-ONLY-20261023-01';$run['owner_run_id']=$task.owner_run_id
 $run['active_task_id']='T-04.7';$run['next_candidate_task_id']=$null;$run['run_state']=$runState;$run['stop_latch']=$latch;$run['stop_reason']=$(if($latch){$reason}else{$null});$run['resume_condition']=$next;$run['pending_questions']=@()
 $state['checkpoint_index']=@{active_checkpoint_ref=$checkpointRef;last_saved_task_checkpoint_ref=$checkpointRef}
 $revision=[int]$state.state_revision+1
 $event=[ordered]@{event_id="EVT-T04-ONLY-20261023-$revision";event_type="T047_RECONCILIATION_$($Action.ToUpperInvariant())";previous_state_revision=$state.state_revision;state_revision=$revision;occurred_at_utc=$now;actor='coordinator';run_id=$run.run_id;task_id='T-04.7';attempt_id='T-04.7-A03';reason=$reason;changes=@{run_control=$run;tasks=@{'T-04.7'=$task;'T-04'=$parent};checkpoint_index=$state.checkpoint_index};evidence_refs=$evidence}
 $state['state_revision']=$revision;$state['updated_at_utc']=$now;$state['last_transition']=$event
 if((Get-FileHash -LiteralPath $statePath).Hash-ne $initialHash){throw 'CAS source changed'}
 $temp=Join-Path $root "docs/.task-status-t04-r$revision.tmp"
 NewImmutable $temp (($state|ConvertTo-Json -Depth 80)+"`n")
 $backup=Join-Path $root "docs/checkpoints/T-04.7/reconcile-state-before-r$($revision-1).json"
 if(Test-Path -LiteralPath $backup){throw 'Backup already exists'}
 $expectedHash=(Get-FileHash -LiteralPath $temp).Hash
 [IO.File]::Replace($temp,$statePath,$backup,$true)
 if((Get-FileHash -LiteralPath $statePath).Hash-ne $expectedHash){throw 'Atomic replace verification failed'}
 $committed=ReadMap (Get-Content -Raw -LiteralPath $statePath)
 if($committed.state_revision-ne $revision -or $committed.last_transition.event_id-ne $event.event_id){throw 'Committed state identity differs'}
 $historyBytes=$utf8.GetBytes(($committed.last_transition|ConvertTo-Json -Depth 80 -Compress)+"`n")
 $audit=[IO.File]::Open($historyPath,[IO.FileMode]::Append,[IO.FileAccess]::Write,[IO.FileShare]::Read)
 try{$audit.Write($historyBytes,0,$historyBytes.Length);$audit.Flush($true)}finally{$audit.Dispose()}
 $handoff="# Bàn giao`n- generated_from_state_revision: $revision`n- last_transition_id: $($event.event_id)`n- Scope: T-04 ONLY; no T-05 or other task selection.`n- Active task: T-04.7; status=$status; verification=$verification; run_state=$runState; stop_latch=$latch.`n- Checkpoint: $checkpointRef`n- Last completed: $reason`n- Next safe action: $next`n- Authority: docs/decisions/AUTH-T04-20261023-ONLY.md`n- Preserve A03 partial staging and receipts. Native exit UNKNOWN; wrapper exit 1. No OPEN changed.`n"
 [IO.File]::WriteAllText((Join-Path $root 'docs/handoff.md'),$handoff,$utf8)
 @{state_revision=$revision;event_id=$event.event_id;task_status=$status;run_state=$runState;checkpoint=$checkpointRef}|ConvertTo-Json -Compress
}finally{$writer.Dispose()}
