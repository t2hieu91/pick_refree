"""Single reviewed, metadata-only T-04.7 current acceptance; never run an installer."""
import copy, hashlib, json, runpy
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(r'D:\Projects\pick_refree')
COMMON = ROOT/'docs/verification/T-04/coordinate-unit.py'
assert hashlib.sha256(COMMON.read_bytes()).hexdigest() == '76cd1630a296274dd35c2209fc9259b867e45217a61b33d8952f43682e15826d'
H = runpy.run_path(str(COMMON), run_name='acceptance_helpers_only')
sha, enc, safe, create, load = (H[k] for k in ('sha','enc','safe','create','load'))

def main():
    assert Path.cwd() == ROOT
    ev = 'docs/verification/T-04.7/accept-current-001/'
    mr = 'contracts/task-manifests/T-04.7-accept-current-001.json'
    rr = ev+'acceptance-review-001.json'
    review = load(ROOT, ROOT/rr)
    assert review['result'] == 'APPROVED_T047_CURRENT_ACCEPTANCE_ONLY'
    assert review['task_id'] == 'T-04.7' and review['definition_revision'] == 2
    manifest = load(ROOT, ROOT/mr)
    required = {mr, 'docs/verification/T-04/coordinate-t047-accept.py', str(COMMON.relative_to(ROOT)).replace('\\','/'), manifest['impact_ref'], *manifest['authority_refs'], *manifest['input_files'], 'plan.md', 'requirement.md', 'contracts/task-manifests/T-04.7.json', 'contracts/task-manifests/T-04.json'}
    pins = {p['path']:p['sha256'] for p in review['fingerprints']}
    assert required <= pins.keys()
    for p,digest in pins.items():
        safe(ROOT, ROOT/p)
        assert sha((ROOT/p).read_bytes()) == digest, p
    sp, hp, hand = (ROOT/p for p in ('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md'))
    for p in (sp,hp,hand): safe(ROOT,p)
    before_bytes, history = sp.read_bytes(), hp.read_bytes()
    s = json.loads(before_bytes); before = copy.deepcopy(s)
    H['check_cas'](s,before_bytes,169,'60e8b4343838c13d4390b142db4f6cbcd9179b6420fa116b0e11926feba1351b')
    H['check_history'](s,history)
    assert review['state_revision'] == 169 and review['state_sha256'] == sha(before_bytes)
    text = hand.read_text(encoding='utf-8')
    assert 'generated_from_state_revision: 169' in text and f'last_transition_id: {s["last_transition"]["event_id"]}' in text
    active = s['run_control']['active_task_id']; active_cp = ROOT/s['checkpoint_index']['active_checkpoint_ref']
    safe(ROOT,active_cp); assert sha(active_cp.read_bytes()) == s['tasks'][active]['checkpoint_sha256']
    for v in s['source_documents'].values():
        safe(ROOT,ROOT/v['path']); assert sha((ROOT/v['path']).read_bytes()) == v['sha256']
    t = s['tasks']['T-04.7']; old_task = copy.deepcopy(t)
    assert t['status'] == 'FAILED' and t['definition_revision'] == 1 and t['attempt_id'] == 'T-04.7-A03'
    assert not any('T-04.7' in v['depends_on'] for v in s['tasks'].values())
    assert manifest['definition_revision'] == 2 and manifest['open_gates'] == [] and manifest['allowed_files'] == []
    assert all(s['tasks'][dep]['status'] == 'VERIFIED' for dep in manifest['depends_on'])
    old_manifest = (ROOT/t['manifest_ref']).read_bytes()
    assert sha(old_manifest) == t['manifest_fingerprint']
    parent_bytes = (ROOT/'contracts/task-manifests/T-04.json').read_bytes()
    now = datetime.now(timezone.utc).isoformat().replace('+00:00','Z')
    next_action = 'Status-only acceptance complete; require explicit new user instruction before any other task or runtime action'
    cp_ref = 'docs/checkpoints/T-04.7/current-acceptance-006.json'
    archives = {'state':'docs/checkpoints/T-04.7/accept-state-before-r169.json','task':'docs/checkpoints/T-04.7/accept-prior-task.json','manifest':'docs/checkpoints/T-04.7/accept-prior-manifest.json'}
    for key in list(t):
        if key.startswith('candidate_'): del t[key]
    t['historical_input_fingerprints'] = t.pop('input_fingerprints',[])
    t.update(definition_revision=2,required_verification_revision=2,verified_revision=2,
        definition_text=manifest['objective'],definition_sha256=sha(manifest['objective'].encode()),
        depends_on=manifest['depends_on'],manifest_ref=mr,manifest_fingerprint=sha((ROOT/mr).read_bytes()),
        approval_ref=rr,reviewer_ref=rr,approved_scope=[],dependency_evidence_refs=manifest['input_files'],
        attempt_id='T-04.7-A04',attempts=4,attempt_kind='METADATA_ACCEPTANCE_ONLY_NO_INSTALLER_EXECUTION',
        prior_execution={'definition_revision':1,'attempt_id':'T-04.7-A03','status':'FAILED','native_exit':'UNKNOWN','archive_refs':archives},
        status='VERIFIED',implementation_state='IMPLEMENTED',verification_state='PASSED',owner_run_id=None,
        command_in_flight=None,blockers=[],updated_at_utc=now,last_completed_step='Independent review accepts current artifact outcome; historical A03 FAILED/native UNKNOWN retained',
        next_safe_action=next_action,checkpoint_ref=cp_ref,
        side_effects=['Metadata acceptance only; no runtime effects; historical A03 FAILED/native UNKNOWN retained'],
        changed_files=['Current acceptance metadata only; prior execution details retained in immutable task archive'],
        input_fingerprints=review['fingerprints'])
    t['decision_refs'] = list(dict.fromkeys(t['decision_refs']+manifest['authority_refs']))
    t['impact_change_refs'].append(manifest['impact_ref'])
    t['evidence_refs'] = list(dict.fromkeys(t['evidence_refs']+manifest['input_files']+[rr]+list(archives.values())))
    cp = {'task_id':'T-04.7','attempt_id':t['attempt_id'],'definition_revision':2,'saved_at_utc':now,'status':'VERIFIED','acceptance_kind':t['attempt_kind'],'historical_native_exit':'UNKNOWN','historical_attempt_status':'FAILED','archive_refs':archives,'last_completed_step':t['last_completed_step'],'next_safe_action':next_action,'command_in_flight':None,'evidence_refs':t['evidence_refs']}
    cp_bytes=enc(cp);t['checkpoint_sha256']=sha(cp_bytes)
    s['tasks']['T-04'].update(status='IN_PROGRESS',updated_at_utc=now,next_safe_action=next_action)
    s['run_control'].update(active_task_id='T-04.7',next_candidate_task_id=None,run_id='RUN-T047-ACCEPT-20261024',owner_run_id=None,run_state='CHECKPOINTED',autorun_authorized=False,stop_latch=False,stop_reason=None,pending_questions=[],resume_condition=next_action,authorization_ref=manifest['authority_refs'][0],authorized_scope=['T-04.7 current acceptance metadata only; no other task/runtime; T-04.10 unchanged; no update/upgrade'])
    s.update(state_revision=170,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
    event={'event_id':'EVT-T04-ONLY-20261024-170','event_type':'T-04.7_CURRENT_ACCEPTANCE','previous_state_revision':169,'state_revision':170,'occurred_at_utc':now,'actor':'coordinator','run_id':s['run_control']['run_id'],'task_id':'T-04.7','attempt_id':t['attempt_id'],'reason':t['last_completed_step'],'changes':{'run_control':copy.deepcopy(s['run_control']),'tasks':{'T-04':copy.deepcopy(s['tasks']['T-04']),'T-04.7':copy.deepcopy(t)},'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':t['evidence_refs']}
    s['last_transition']=event;H['dag'](s['tasks']);assert json.loads(enc(s))==s
    for key,value in before['tasks'].items():
        if key not in ('T-04','T-04.7'): assert s['tasks'][key]==value
    for key,value in before.items():
        if key not in ('tasks','run_control','state_revision','updated_at_utc','checkpoint_index','last_transition'): assert s[key]==value
    assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
    for p in [*archives.values(),cp_ref,ev+'state-result.json','docs/.task-status-t04-r170.tmp']:
        safe(ROOT,ROOT/p);assert not (ROOT/p).exists()
    create(ROOT,ROOT/archives['state'],before_bytes);create(ROOT,ROOT/archives['task'],enc(old_task));create(ROOT,ROOT/archives['manifest'],old_manifest);create(ROOT,ROOT/cp_ref,cp_bytes)
    assert (ROOT/'contracts/task-manifests/T-04.json').read_bytes()==parent_bytes
    handoff=f'# Bàn giao\n- generated_from_state_revision: 170\n- last_transition_id: {event["event_id"]}\n- Scope: T-04.7 current acceptance metadata only; no further execution/update/upgrade.\n- Active: T-04.7 VERIFIED definition2; A03 definition1 FAILED/native UNKNOWN preserved.\n- T-04.10 unchanged; parent T-04 IN_PROGRESS.\n- Checkpoint: {cp_ref}\n- Next safe action: {next_action}\n'
    data=H['atomic_commit'](ROOT,before_bytes,history,s,event,handoff)
    H['check_history'](json.loads(sp.read_bytes()),hp.read_bytes())
    assert sp.read_bytes()==data and hand.read_text(encoding='utf-8')==handoff
    result={'state_revision':170,'task_id':'T-04.7','status':'VERIFIED','definition_revision':2,'historical_A03_status':'FAILED','historical_native_exit':'UNKNOWN','T-04.10_unchanged':True,'parent_verified':False,'runtime_executed':False,'state_sha256':sha(data)}
    create(ROOT,ROOT/(ev+'state-result.json'),enc(result));print(json.dumps(result))

if __name__=='__main__':main()
