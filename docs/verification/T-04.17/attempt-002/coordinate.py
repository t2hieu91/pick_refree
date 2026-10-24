"""Single metadata recovery claim176->177, caller holds coordinator lock."""
import copy
import hashlib
import json
import runpy
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree')
EV=ROOT/'docs/verification/T-04.17/attempt-002'
BASE=ROOT/'docs/verification/T-04-completion'

def main():
    review=json.loads((EV/'recovery-review.json').read_bytes())
    assert review['result']=='APPROVED_T0417_VITE_TYPES_RECOVERY'
    for p in review['fingerprints']:assert hashlib.sha256((ROOT/p['path']).read_bytes()).hexdigest()==p['sha256'],p['path']
    helpers=runpy.run_path(str(BASE/'coordinate.py'),run_name='recovery_helpers_only')
    sha,enc,create,safe=(helpers[k] for k in ('sha','enc','create','safe'));H=helpers['H']
    sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl'
    data=sp.read_bytes();history=hp.read_bytes();s=json.loads(data);before=copy.deepcopy(s)
    H['check_cas'](s,data,176,'c624279733cbc55c9751002090f826b2f0aa82679a547c16f87dbadb573bb5bc');H['check_history'](s,history)
    t=s['tasks']['T-04.17'];assert t['status']=='IN_PROGRESS' and t['attempt_id']=='T-04.17-A01'
    assert s['run_control']['active_task_id']=='T-04.17'
    assert sha((ROOT/t['checkpoint_ref']).read_bytes())==t['checkpoint_sha256']
    hand=(ROOT/'docs/handoff.md').read_text(encoding='utf-8')
    assert 'generated_from_state_revision: 176' in hand and s['last_transition']['event_id'] in hand
    for p in s['source_documents'].values():assert sha((ROOT/p['path']).read_bytes())==p['sha256']
    assert sha((ROOT/'contracts/task-manifests/T-04.json').read_bytes())==s['tasks']['T-04']['manifest_fingerprint']
    prior=json.loads((BASE/'last-state.json').read_bytes());assert prior['state_sha256']==sha(data) and prior['state_revision']==176
    now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z')
    create(ROOT,EV/'before-state.json',data);create(ROOT,EV/'before-task.json',enc(t))
    manifest='contracts/task-manifests/T-04.17-recovery-001.json'
    t.update(attempt_id='T-04.17-A02',attempts=2,manifest_ref=manifest,manifest_fingerprint=sha((ROOT/manifest).read_bytes()),
        approved_scope=json.loads((ROOT/manifest).read_bytes())['allowed_files'],
        approval_ref='docs/verification/T-04.17/attempt-002/recovery-review.json',updated_at_utc=now,
        historical_attempts=[{'attempt_id':'T-04.17-A01','npm_restore_exit':0,'typescript_exit':1,'error':'TS2882','failure_ref':'docs/verification/T-04.17/failure.json'}],
        next_safe_action='Apply reviewed existing Vite ambienttypes fix and resume TypeScript/Vite/SSR only; no restore/download')
    t['decision_refs']+=['docs/decisions/AUTH-T0417-VITE-TYPES-20261024.md']
    t['impact_change_refs']+=['docs/changes/CHG-T0417-VITE-TYPES-20261024-01.md']
    t['evidence_refs']+=['docs/verification/T-04.17/failure.json',t['approval_ref']]
    cp_ref='docs/checkpoints/T-04-completion/recovery177.json'
    cp=enc({'task_id':'T-04.17','attempt_id':t['attempt_id'],'definition_revision':1,'state_revision':177,'status':'IN_PROGRESS',
        'saved_at_utc':now,'command_in_flight':None,'next_safe_action':t['next_safe_action'],'evidence_refs':t['evidence_refs']})
    t.update(checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp))
    s['tasks']['T-04'].update(updated_at_utc=now,next_safe_action=t['next_safe_action'])
    s['run_control'].update(authorization_ref='docs/decisions/AUTH-T0417-VITE-TYPES-20261024.md',resume_condition=t['next_safe_action'])
    s.update(state_revision=177,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
    event={'event_id':'EVT-T04-COMPLETE-20261024-177','event_type':'T0417_RECOVERY_CLAIM','previous_state_revision':176,'state_revision':177,
        'occurred_at_utc':now,'actor':'coordinator','run_id':s['run_control']['run_id'],'task_id':'T-04.17','attempt_id':t['attempt_id'],
        'reason':'User-authorized existing Vite types correction; preserve first TS failure and successful offline restore',
        'changes':{'tasks':{k:copy.deepcopy(s['tasks'][k]) for k in ('T-04','T-04.17')},'run_control':copy.deepcopy(s['run_control']),'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':t['evidence_refs']}
    s['last_transition']=event;H['dag'](s['tasks'])
    for k,value in before['tasks'].items():
        if k not in ('T-04','T-04.17'):assert s['tasks'][k]==value
    assert s['source_documents']==before['source_documents'] and s['task_field_defaults']==before['task_field_defaults']
    assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
    create(ROOT,ROOT/cp_ref,cp)
    hand=f'# Handoff\n- generated_from_state_revision: 177\n- last_transition_id: {event["event_id"]}\n- Active: T-04.17 A02 IN_PROGRESS; originalA01 TS2882 preserved.\n- Scope: reviewed Vite types fix, no restore/download/Android/checker.\n- Checkpoint: {cp_ref}\n- Next: {t["next_safe_action"]}\n'
    committed=H['atomic_commit'](ROOT,data,history,s,event,hand);H['check_history'](s,hp.read_bytes())
    result={'action':'recovery','task_id':'T-04.17','state_revision':177,'state_sha256':sha(committed),'task_status':'IN_PROGRESS'}
    create(ROOT,BASE/'state-r177.json',enc(result));safe(ROOT,BASE/'last-state.json');(BASE/'last-state.json').write_bytes(enc(result))
    create(ROOT,EV/'recovery-state.json',enc(result));print(json.dumps(result))

if __name__=='__main__':main()
