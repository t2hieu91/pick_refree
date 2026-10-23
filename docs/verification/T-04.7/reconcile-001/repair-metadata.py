"""One incident repair only. Caller holds docs/.coordinator.lock FileShare.None."""
import argparse
import copy
import hashlib
import json
import os
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(r'D:\Projects\pick_refree')
EV = ROOT / 'docs/verification/T-04.7/reconcile-001'
BASE = ROOT / 'docs/checkpoints/T-04.7/reconcile-state-before-r147.json'
STATE = ROOT / 'docs/task-status.json'
HISTORY = ROOT / 'docs/task-history.jsonl'
BASE_HASH = '0dcaf9ee69ba64bfa512f8c4a3bbd1cb5fd2315af1e7affa148d329c83aade8a'
BAD_HASH = 'c2d21846a9bb42964f7654429ec68a84420a01f1de859ec055fd3f51919aa82f'
HISTORY_HASH = 'bba9f133b29563cf0ac583c850749acf3d6ad9c704d9bca7934c680dc2597b7b'

def digest(data):
    return hashlib.sha256(data).hexdigest()

def safe(path):
    path = Path(path)
    assert path.is_absolute() and path.is_relative_to(ROOT), 'outside workspace'
    for part in reversed((path, *path.parents)):
        if part.exists():
            assert not (part.lstat().st_file_attributes & 0x400), 'reparse ancestor'

def encode(value):
    return (json.dumps(value, ensure_ascii=False, indent=2) + '\n').encode('utf-8')

def write_new(path, data):
    safe(path)
    with path.open('xb') as stream:
        stream.write(data)
        stream.flush()
        os.fsync(stream.fileno())

def validate_graph(tasks):
    active, done = set(), set()
    def visit(task_id):
        assert isinstance(task_id, str) and task_id in tasks
        if task_id in done:
            return
        assert task_id not in active, 'cycle'
        active.add(task_id)
        for dep in tasks[task_id]['depends_on']:
            visit(dep)
        active.remove(task_id)
        done.add(task_id)
    for task_id in tasks:
        visit(task_id)

def main():
    parser = argparse.ArgumentParser()
    parser.add_argument('--apply', action='store_true')
    args = parser.parse_args()
    assert Path.cwd() == ROOT
    for path in (BASE, STATE, HISTORY, ROOT/'docs/handoff.md', EV):
        safe(path)
    baseline_bytes, bad_bytes, history_bytes = BASE.read_bytes(), STATE.read_bytes(), HISTORY.read_bytes()
    assert digest(baseline_bytes) == BASE_HASH
    assert digest(bad_bytes) == BAD_HASH
    assert digest(history_bytes) == HISTORY_HASH
    assert history_bytes.endswith(b'\n')
    base = json.loads(baseline_bytes)
    bad = json.loads(bad_bytes)
    events = [json.loads(line) for line in history_bytes.splitlines()]
    assert base['state_revision'] == 147 and bad['state_revision'] == 148
    assert [e['state_revision'] for e in events] == list(range(1,149))
    assert len({e['event_id'] for e in events}) == len(events)
    assert all(e['previous_state_revision'] == e['state_revision']-1 for e in events)
    assert events[-2] == base['last_transition']
    # The coordinator's second ReadMap also damaged five newly added strings
    # when serializing the appended event. Assert exactly those known differences.
    expected_bad_event = copy.deepcopy(bad['last_transition'])
    refs = expected_bad_event['changes']['tasks']['T-04.7']['evidence_refs']
    for index in (19,20):
        assert isinstance(refs[index],str)
        refs[index] = {'Length':len(refs[index])}
    scope = expected_bad_event['changes']['run_control']['authorized_scope']
    scope[0] = {'Length':len(scope[0])}
    expected_bad_event['evidence_refs'] = [{'Length':len(v)} for v in expected_bad_event['evidence_refs']]
    assert events[-1] == expected_bad_event
    assert bad['tasks']['T-02']['depends_on'] == [{'Length': 4}], 'unexpected incident'
    checkpoint = ROOT / base['checkpoint_index']['active_checkpoint_ref']
    assert digest(checkpoint.read_bytes()) == base['tasks']['T-04.7']['checkpoint_sha256']
    for source in base['source_documents'].values():
        assert digest((ROOT/source['path']).read_bytes()) == source['sha256']
    assert json.loads(json.dumps(['T-01','OPEN-10','vi',None,1,True])) == ['T-01','OPEN-10','vi',None,1,True]
    repaired = copy.deepcopy(base)
    now = datetime.now(timezone.utc).isoformat().replace('+00:00','Z')
    checkpoint_ref = 'docs/checkpoints/T-04.7/reconcile-003-metadata-repair.json'
    next_action = 'Independent review of metadata repair, then separately claim exact read-only reconciliation; never reuse faulty coordinate.ps1'
    cp = {'task_id':'T-04.7','attempt_id':'T-04.7-A03','definition_revision':1,'saved_at_utc':now,'phase':'METADATA_REPAIRED','status':'INTERRUPTED','wrapper_exit_code':1,'native_outcome':'UNKNOWN','command_in_flight':None,'last_completed_step':'Reconstructed JSON types from pinned147 baseline; malformed148 preserved','next_safe_action':next_action,'checks':['JSON roundtrip/type/DAG/source/history/unchanged-other-tasks checks'],'side_effects':['Only coordinator metadata repaired; no observer/installer execution']}
    checkpoint_bytes = encode(cp)
    task = repaired['tasks']['T-04.7']
    task.update(status='INTERRUPTED', implementation_state='FAILED', verification_state='NOT_RUN', command_in_flight=None, owner_run_id=None, updated_at_utc=now, checkpoint_ref=checkpoint_ref, checkpoint_sha256=digest(checkpoint_bytes), last_completed_step=cp['last_completed_step'], next_safe_action=next_action)
    task['evidence_refs'] += ['docs/verification/T-04.7/reconcile-001/manifest-review-002.json','docs/verification/T-04.7/reconcile-001/metadata-repair-review-001.json','docs/checkpoints/T-04.7/reconcile-state-before-r148.json']
    task['reconciliation_manifest_ref']='contracts/task-manifests/T-04.7-reconcile-001.json'
    task['reconciliation_approval_ref']='docs/verification/T-04.7/reconcile-001/manifest-review-002.json'
    repaired['tasks']['T-04'].update(status='BLOCKED_DEPENDENCY',updated_at_utc=now,next_safe_action=next_action)
    run = repaired['run_control']
    run.update(authorized_scope=['T-04 only: reconcile A03, prepare/review children, execute eligible units; never T-05 or other root tasks'],authorization_ref='docs/decisions/AUTH-T04-20261023-ONLY.md',run_id='RUN-T04-ONLY-20261023-01',owner_run_id=None,active_task_id='T-04.7',next_candidate_task_id=None,run_state='CHECKPOINTED',stop_latch=True,stop_reason='Coordinator serialization incident repaired; independent review and new claim required',pending_questions=[],resume_condition=next_action)
    repaired.update(state_revision=149,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':checkpoint_ref,'last_saved_task_checkpoint_ref':checkpoint_ref})
    validate_graph(repaired['tasks'])
    assert set(repaired['tasks']) == set(base['tasks'])
    for task_id in base['tasks']:
        if task_id not in ('T-04','T-04.7'):
            assert repaired['tasks'][task_id] == base['tasks'][task_id]
        assert repaired['tasks'][task_id]['depends_on'] == base['tasks'][task_id]['depends_on']
        assert repaired['tasks'][task_id]['definition_sha256'] == base['tasks'][task_id]['definition_sha256']
    for field in ('source_documents','task_field_defaults'):
        assert repaired[field] == base[field]
    assert run['unresolved_project_decision_ids'] == base['run_control']['unresolved_project_decision_ids']
    patch = {key:copy.deepcopy(value) for key,value in repaired.items() if key != 'last_transition'}
    event = {'event_id':'EVT-T04-ONLY-20261023-149','event_type':'COORDINATOR_JSON_TYPE_REPAIR','previous_state_revision':148,'state_revision':149,'occurred_at_utc':now,'actor':'coordinator','run_id':run['run_id'],'task_id':'T-04.7','attempt_id':'T-04.7-A03','reason':'Preserve malformed148 and reconstruct authoritative types from pinned147; no VERIFIED advancement','corrects_event_id':events[-1]['event_id'],'baseline_sha256':BASE_HASH,'incident_snapshot_sha256':BAD_HASH,'changes':patch,'evidence_refs':['docs/checkpoints/T-04.7/reconcile-state-before-r148.json','docs/verification/T-04.7/reconcile-001/metadata-repair-review-001.json']}
    repaired['last_transition'] = event
    assert json.loads(encode(repaired)) == repaired
    result = {'mode':'APPLY' if args.apply else 'DRY_RUN','checks':'PASS','base_sha256':BASE_HASH,'incident_sha256':BAD_HASH,'history_sha256':digest(history_bytes),'corrected_revision':149,'other_tasks_equal147':True,'dag_valid':True,'no_verified_advancement':True}
    if not args.apply:
        write_new(EV/'repair-dry-run.json',encode(result))
        print(json.dumps(result))
        return
    review = json.loads((EV/'metadata-repair-review-001.json').read_bytes())
    assert review['result']=='APPROVED_METADATA_REPAIR_ONLY'
    assert review['script_sha256']==digest(Path(__file__).read_bytes())
    assert review['history_sha256']==digest(history_bytes)
    write_new(ROOT/'docs/checkpoints/T-04.7/reconcile-state-before-r148.json',bad_bytes)
    write_new(ROOT/checkpoint_ref,checkpoint_bytes)
    tmp = ROOT/'docs/.task-status-t04-r149.tmp'
    new_bytes = encode(repaired)
    write_new(tmp,new_bytes)
    assert digest(STATE.read_bytes())==BAD_HASH and HISTORY.read_bytes()==history_bytes, 'CAS'
    os.replace(tmp,STATE)
    assert STATE.read_bytes()==new_bytes and json.loads(STATE.read_bytes())==repaired
    with HISTORY.open('ab') as stream:
        stream.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode('utf-8'))
        stream.flush()
        os.fsync(stream.fileno())
    handoff=f'# Bàn giao\n- generated_from_state_revision: 149\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY. No T-05 or other task execution.\n- Active: T-04.7 INTERRUPTED; A03 wrapper FAILED, native UNKNOWN.\n- Run: CHECKPOINTED; stop_latch=true.\n- Checkpoint: {checkpoint_ref}\n- Next safe action: {next_action}\n- Incident148 retained;147 baseline restored semantically without rolling back revision/history.\n'
    with (ROOT/'docs/handoff.md').open('wb') as stream:
        stream.write(handoff.encode('utf-8')); stream.flush(); os.fsync(stream.fileno())
    result['committed_state_sha256']=digest(new_bytes)
    write_new(EV/'repair-result.json',encode(result))
    print(json.dumps(result))

if __name__=='__main__':
    main()
