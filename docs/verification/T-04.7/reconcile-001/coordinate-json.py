"""Narrow JSON-safe reconciliation claims. Fixed parent must hold exclusive lock."""
import argparse
import copy
import hashlib
import json
import os
from datetime import datetime, timezone
from pathlib import Path

ROOT=Path(r'D:\Projects\pick_refree')
EV=ROOT/'docs/verification/T-04.7/reconcile-001'
STATE=ROOT/'docs/task-status.json'
HISTORY=ROOT/'docs/task-history.jsonl'
def sha(data): return hashlib.sha256(data).hexdigest()
def data(value): return (json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
def safe(path):
    assert path.is_absolute() and path.is_relative_to(ROOT)
    for p in reversed((path,*path.parents)):
        if p.exists(): assert not p.lstat().st_file_attributes & 0x400, 'reparse path'
def create(path,content):
    safe(path)
    with path.open('xb') as f: f.write(content);f.flush();os.fsync(f.fileno())
def check_graph(tasks):
    done=set();active=set()
    def visit(key):
        assert isinstance(key,str) and key in tasks
        if key in done:return
        assert key not in active
        active.add(key)
        for dep in tasks[key]['depends_on']:visit(dep)
        active.remove(key);done.add(key)
    for key in tasks:visit(key)
def validate(state,base):
    assert set(state['tasks'])==set(base['tasks'])
    check_graph(state['tasks'])
    for key in base['tasks']:
        assert state['tasks'][key]['depends_on']==base['tasks'][key]['depends_on']
        if key not in ('T-04','T-04.7'):assert state['tasks'][key]==base['tasks'][key]
    assert state['source_documents']==base['source_documents']
    assert state['task_field_defaults']==base['task_field_defaults']
    assert state['run_control']['unresolved_project_decision_ids']==base['run_control']['unresolved_project_decision_ids']
    assert json.loads(data(state))==state
def main():
    p=argparse.ArgumentParser();p.add_argument('action',choices=['claim','finish']);args=p.parse_args()
    assert Path.cwd()==ROOT
    for path in (STATE,HISTORY,EV,ROOT/'docs/handoff.md',ROOT/'docs/checkpoints/T-04.7'):safe(path)
    review=json.loads((EV/'execution-review-003.json').read_bytes())
    assert review['result']=='APPROVED_RECONCILIATION_EXECUTION_ONLY'
    for pin in review['fingerprints']:
        path=ROOT/pin['path'];safe(path);assert sha(path.read_bytes())==pin['sha256']
    source_bytes=STATE.read_bytes();history_bytes=HISTORY.read_bytes()
    state=json.loads(source_bytes);base=json.loads((ROOT/'docs/checkpoints/T-04.7/reconcile-state-before-r147.json').read_bytes())
    assert sha((ROOT/'docs/checkpoints/T-04.7/reconcile-state-before-r147.json').read_bytes())=='0dcaf9ee69ba64bfa512f8c4a3bbd1cb5fd2315af1e7affa148d329c83aade8a'
    validate(state,base)
    events=[json.loads(line) for line in history_bytes.splitlines()]
    assert history_bytes.endswith(b'\n') and [e['state_revision'] for e in events]==list(range(1,state['state_revision']+1))
    assert len({e['event_id'] for e in events})==len(events) and events[-1]==state['last_transition']
    assert sha((ROOT/state['checkpoint_index']['active_checkpoint_ref']).read_bytes())==state['tasks']['T-04.7']['checkpoint_sha256']
    assert f'generated_from_state_revision: {state["state_revision"]}' in (ROOT/'docs/handoff.md').read_text(encoding='utf-8')
    for source in state['source_documents'].values():assert sha((ROOT/source['path']).read_bytes())==source['sha256']
    claiming=args.action=='claim'
    assert state['state_revision']==(149 if claiming else 150)
    if claiming:
        repaired=json.loads((EV/'metadata-repair-output-review-001.json').read_bytes())
        assert repaired['result']=='APPROVED_METADATA_REPAIR_OUTPUT_ONLY' and repaired['state_sha256']==sha(source_bytes)
        status='IN_PROGRESS';run_state='IN_PROGRESS';latch=False
        next_action='Run exact reviewed observe-002 source once through host read-only command; no native action'
        reason='Fresh JSON-safe claim after independently approved incident repair'
        cp_ref='docs/checkpoints/T-04.7/reconcile-004-claim.json'
        refs=['docs/verification/T-04.7/reconcile-001/execution-review-003.json']
    else:
        observed=json.loads((EV/'observation.json').read_bytes())
        output_review=json.loads((EV/'output-review-001.json').read_bytes())
        assert output_review['result']=='APPROVED_RECONCILIATION_ONLY'
        assert output_review['observation_sha256']==sha((EV/'observation.json').read_bytes())
        status='FAILED';run_state='STOPPED_FAILURE';latch=True
        next_action='Prepare/review distinct recovery assessment from preserved stage; never infer original native exit or rerun A03'
        reason='A03 wrapper FAILED/native UNKNOWN reconciled; historical failure retained and observation independently reviewed'
        cp_ref='docs/checkpoints/T-04.7/reconcile-005-result.json'
        refs=['docs/verification/T-04.7/reconcile-001/observation.json','docs/verification/T-04.7/reconcile-001/output-review-001.json']
    now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z')
    revision=state['state_revision']+1
    cp={'task_id':'T-04.7','attempt_id':'T-04.7-A03','definition_revision':1,'saved_at_utc':now,'status':status,'last_completed_step':reason,'next_safe_action':next_action,'command_in_flight':None,'checks':refs,'side_effects':['No installer/native/database/server action'],'native_outcome':'UNKNOWN','wrapper_exit_code':1}
    if not claiming:cp['observation_result']=observed['result']
    cp_bytes=data(cp)
    task=state['tasks']['T-04.7']
    task.update(status=status,implementation_state='FAILED',verification_state='NOT_RUN' if claiming else 'FAILED',owner_run_id='RUN-T04-ONLY-20261023-02' if claiming else None,command_in_flight=None,updated_at_utc=now,checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp_bytes),last_completed_step=reason,next_safe_action=next_action,reconciliation_manifest_ref='contracts/task-manifests/T-04.7-reconcile-002.json',reconciliation_approval_ref='docs/verification/T-04.7/reconcile-001/execution-review-003.json')
    task['evidence_refs']+=refs
    parent=state['tasks']['T-04'];parent.update(status='IN_PROGRESS' if claiming else 'BLOCKED_DEPENDENCY',updated_at_utc=now,next_safe_action=next_action)
    if not claiming:parent['blockers']=[{'blocker_id':'T04-A03-NATIVE-EXIT-UNKNOWN','type':'FAILED_CHILD','task_id':'T-04.7','evidence_ref':refs[0]}]
    run=state['run_control'];run.update(run_id='RUN-T04-ONLY-20261023-02',owner_run_id=task['owner_run_id'],run_state=run_state,stop_latch=latch,stop_reason=reason if latch else None,resume_condition=next_action,pending_questions=[])
    state.update(state_revision=revision,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
    event={'event_id':f'EVT-T04-ONLY-20261023-{revision}','event_type':f'JSON_SAFE_RECONCILIATION_{args.action.upper()}','previous_state_revision':revision-1,'state_revision':revision,'occurred_at_utc':now,'actor':'coordinator','run_id':run['run_id'],'task_id':'T-04.7','attempt_id':'T-04.7-A03','reason':reason,'changes':{'run_control':copy.deepcopy(run),'tasks':{'T-04':copy.deepcopy(parent),'T-04.7':copy.deepcopy(task)},'checkpoint_index':copy.deepcopy(state['checkpoint_index'])},'evidence_refs':refs}
    state['last_transition']=event
    validate(state,base)
    create(ROOT/cp_ref,cp_bytes)
    create(ROOT/f'docs/checkpoints/T-04.7/reconcile-state-before-r{revision-1}.json',source_bytes)
    tmp=ROOT/f'docs/.task-status-t04-r{revision}.tmp';new_bytes=data(state);create(tmp,new_bytes)
    assert STATE.read_bytes()==source_bytes and HISTORY.read_bytes()==history_bytes,'CAS'
    os.replace(tmp,STATE)
    assert STATE.read_bytes()==new_bytes and json.loads(STATE.read_bytes())==state
    with HISTORY.open('ab') as f:f.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode('utf-8'));f.flush();os.fsync(f.fileno())
    handoff=f'# Bàn giao\n- generated_from_state_revision: {revision}\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY; no T-05 or other root task execution.\n- Active task: T-04.7 {status}; wrapper FAILED/native UNKNOWN.\n- Run: {run_state}; stop_latch={latch}.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n- Original A03 and malformed148 incident retained. No OPEN changed.\n'
    with (ROOT/'docs/handoff.md').open('wb') as f:f.write(handoff.encode('utf-8'));f.flush();os.fsync(f.fileno())
    result={'action':args.action,'state_revision':revision,'state_sha256':sha(new_bytes),'task_status':status,'metadata_checks':'PASS','no_verified_advancement':True}
    create(EV/('claim-result.json' if claiming else 'final-result.json'),data(result))
    print(json.dumps(result))
if __name__=='__main__':main()
