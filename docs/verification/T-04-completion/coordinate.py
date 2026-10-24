"""Reviewed T04-only coordinator. Caller holds existing FileShare.None lock."""
import copy
import hashlib
import json
import runpy
import sys
from datetime import datetime, timezone
from pathlib import Path

ROOT=Path(r'D:\Projects\pick_refree')
BASE=ROOT/'docs/verification/T-04-completion'
COMMON=ROOT/'docs/verification/T-04/coordinate-unit.py'
assert hashlib.sha256(COMMON.read_bytes()).hexdigest()=='76cd1630a296274dd35c2209fc9259b867e45217a61b33d8952f43682e15826d'
H=runpy.run_path(str(COMMON),run_name='completion_metadata_helpers_only')
sha,enc,safe,create,load=(H[n] for n in ('sha','enc','safe','create','load'))
KEYS=['T-04.'+str(i) for i in range(16,21)]
AUTH='docs/decisions/AUTH-T04-COMPLETE-MANUAL-20261024.md'
MANIFEST='contracts/task-manifests/T-04-completion-20261024.json'


def pins(receipt):
    for p in receipt['fingerprints']:
        path=ROOT/p['path']
        if path.is_relative_to(ROOT):safe(ROOT,path)
        assert sha(path.read_bytes())==p['sha256'],p['path']


def main(action,key):
    assert Path.cwd()==ROOT and action in ('register','claim','finish','root')
    approval=load(ROOT,BASE/'preparation-review.json')
    assert approval['result']=='APPROVED_T04_OFFLINE_COMPLETION_SOURCES'
    pins(approval)
    sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl';mp=ROOT/'contracts/task-manifests/T-04.json'
    before_bytes=sp.read_bytes();history=hp.read_bytes();s=json.loads(before_bytes);before=copy.deepcopy(s)
    H['check_history'](s,history)
    descriptor=load(ROOT,BASE/'coordination-review.json')
    assert descriptor['result']=='APPROVED_T04_COMPLETION_COORDINATION'
    pins(descriptor)
    if action=='register':
        H['check_cas'](s,before_bytes,172,'d1269604c8c0e1bb18d9e3d06eae0f47169fee808e608a58efec14f3108d3e5c')
        assert key=='T-04'
    else:
        previous=load(ROOT,BASE/'last-state.json')
        H['check_cas'](s,before_bytes,previous['state_revision'],previous['state_sha256'])
    active=s['run_control']['active_task_id'];cp=ROOT/s['checkpoint_index']['active_checkpoint_ref'];safe(ROOT,cp)
    assert sha(cp.read_bytes())==s['tasks'][active]['checkpoint_sha256']
    hand=(ROOT/'docs/handoff.md').read_text(encoding='utf-8')
    assert f'generated_from_state_revision: {s["state_revision"]}' in hand and f'last_transition_id: {s["last_transition"]["event_id"]}' in hand
    for p in s['source_documents'].values():assert sha((ROOT/p['path']).read_bytes())==p['sha256']
    assert all(s['tasks'][v]['status']=='VERIFIED' and s['tasks'][v]['definition_revision']==2 for v in ('T-04.7','T-04.10'))
    rev=s['state_revision']+1;now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z')
    old_parent=mp.read_bytes();new_parent=None;changed={'T-04'}
    assert sha(old_parent)==s['tasks']['T-04']['manifest_fingerprint']
    evidence=['docs/verification/T-04-completion/preparation-review.json','docs/verification/T-04-completion/coordination-review.json',AUTH]
    if action=='register':
        assert not any(k in s['tasks'] for k in KEYS)
        assert sha(old_parent)==s['tasks']['T-04']['manifest_fingerprint']
        assert s['tasks']['T-04.15']['status']=='IN_PROGRESS'
        create(ROOT,ROOT/'docs/checkpoints/T-04-completion/retired-task.json',enc(s['tasks']['T-04.15']))
        create(ROOT,ROOT/'docs/checkpoints/T-04-completion/parent-manifest-before.json',old_parent)
        create(ROOT,ROOT/'docs/checkpoints/T-04-completion/retired-manifest.json',(ROOT/s['tasks']['T-04.15']['manifest_ref']).read_bytes())
        retired=s['tasks']['T-04.15'];retired.update(status='CANCELLED',implementation_state='FAILED',verification_state='FAILED',
            owner_run_id=None,command_in_flight=None,cancelled_reason='User skipped custom installation checker; failure retained; native compatibility replaced by .16/.17',
            replacement_task_ids=['T-04.16','T-04.17'],updated_at_utc=now,next_safe_action='Do not run or repair the retired checker')
        retired['evidence_refs']+=['docs/verification/T-04.15/failure.json',AUTH]
        retired_cp_ref='docs/checkpoints/T-04-completion/retired-cancelled.json'
        retired_cp=enc({'task_id':'T-04.15','attempt_id':retired['attempt_id'],'definition_revision':1,
            'status':'CANCELLED','saved_at_utc':now,'reason':retired['cancelled_reason'],
            'historical_verification_state':'FAILED','evidence_refs':retired['evidence_refs'],
            'command_in_flight':None,'next_safe_action':'Never rerun or repair the retired checker'})
        create(ROOT,ROOT/retired_cp_ref,retired_cp)
        retired.update(checkpoint_ref=retired_cp_ref,checkpoint_sha256=sha(retired_cp))
        changed.add('T-04.15')
        parent=json.loads(old_parent);parent['revision']+=1;parent['definition_revision']=2
        parent['definition_sha256']=sha(load(ROOT,ROOT/MANIFEST)['title'].encode())
        parent['subtask_ids']+=KEYS;parent['retired_subtask_ids']=['T-04.15']
        parent['required_subtask_ids']=[k for k in parent['subtask_ids'] if k!='T-04.15']
        parent['waivers']=load(ROOT,ROOT/MANIFEST)['waivers'];parent['completion_manifest_ref']=MANIFEST
        parent['unmanifested_remaining_work']=[]
        new_parent=enc(parent)
        root=s['tasks']['T-04'];root.update(definition_revision=2,required_verification_revision=2,
            definition_text=load(ROOT,ROOT/MANIFEST)['title'],definition_sha256=parent['definition_sha256'],
            manifest_fingerprint=sha(new_parent),approval_ref='docs/verification/T-04-completion/preparation-review.json',
            subtask_ids=parent['subtask_ids'],required_subtask_ids=parent['required_subtask_ids'],
            retired_subtask_ids=['T-04.15'],waivers=parent['waivers'],owner_run_id=None,blockers=[])
        root['decision_refs']+= [AUTH];root['impact_change_refs']+=['docs/changes/CHG-T04-COMPLETE-MANUAL-20261024-01.md']
        for k in KEYS:
            m=load(ROOT,ROOT/f'contracts/task-manifests/{k}.json');text=m['objective']
            s['tasks'][k]={'definition_revision':1,'required_verification_revision':1,'definition_text':text,'definition_sha256':sha(text.encode()),
                'parent_task_id':'T-04','depends_on':m['depends_on'],'manifest_ref':f'contracts/task-manifests/{k}.json',
                'manifest_fingerprint':sha((ROOT/f'contracts/task-manifests/{k}.json').read_bytes()),
                'approval_ref':'docs/verification/T-04-completion/preparation-review.json','approved_scope':m['allowed_files'],
                'decision_refs':[AUTH],'impact_change_refs':[m['impact_ref']],'attempts':0,'status':'NOT_STARTED',
                'implementation_state':'NOT_STARTED','verification_state':'NOT_RUN','owner_run_id':None,'command_in_flight':None,'evidence_refs':[],'blockers':[]}
            changed.add(k)
        reason='Register reviewed T04 completion scope; user retired checker and skipped Android verification'
    elif action in ('claim','finish'):
        assert key in KEYS
        t=s['tasks'][key];changed.add(key)
        assert sha((ROOT/t['manifest_ref']).read_bytes())==t['manifest_fingerprint']
        assert all(s['tasks'][dep]['status']=='VERIFIED' for dep in t['depends_on'])
        if action=='claim':
            assert t['status']=='NOT_STARTED'
            assert all(s['tasks'][prev]['status']=='VERIFIED' for prev in KEYS[:KEYS.index(key)])
            t.update(status='IN_PROGRESS',attempts=1,attempt_id=key+'-A01',started_at_utc=now,owner_run_id='RUN-T04-COMPLETE-20261024')
            reason='Claim exact reviewed completion child '+key
        else:
            assert t['status']=='IN_PROGRESS' and s['run_control']['active_task_id']==key
            out=load(ROOT,ROOT/f'docs/verification/{key}/output-review.json')
            assert out['result']=='APPROVED_T04_COMPLETION_OUTPUT' and out['task_id']==key
            assert out['manifest_sha256']==t['manifest_fingerprint']
            assert any(p['path']==f'docs/verification/{key}/result.json' for p in out['output_fingerprints'])
            for p in out['output_fingerprints']:assert sha((ROOT/p['path']).read_bytes())==p['sha256']
            assert load(ROOT,ROOT/f'docs/verification/{key}/result.json')['status']=='PASSED'
            t.update(status='VERIFIED',implementation_state='IMPLEMENTED',verification_state='PASSED',verified_revision=1,
                reviewer_ref=f'docs/verification/{key}/output-review.json',owner_run_id=None)
            t['evidence_refs']=[f'docs/verification/{key}/result.json',t['reviewer_ref']]
            evidence+=t['evidence_refs'];reason='Independent focused output review accepted '+key
    else:
        assert key=='T-04' and all(s['tasks'][k]['status']=='VERIFIED' for k in s['tasks']['T-04']['required_subtask_ids'])
        out=load(ROOT,BASE/'root-review.json');assert out['result']=='APPROVED_T04_CURRENT_ROOT_ACCEPTANCE'
        assert out['state_revision']==s['state_revision'] and out['state_sha256']==sha(before_bytes)
        for p in out['output_fingerprints']:assert sha((ROOT/p['path']).read_bytes())==p['sha256']
        s['tasks']['T-04'].update(status='VERIFIED',implementation_state='IMPLEMENTED',verification_state='PASSED',verified_revision=2,
            reviewer_ref='docs/verification/T-04-completion/root-review.json',owner_run_id=None)
        evidence+=['docs/verification/T-04-completion/root-review.json','docs/toolchain.lock.md']
        reason='Independent T04 definition2 root acceptance; Android verification skipped and checker retired by explicit user instruction'
    next_action='Continue only current reviewed T04 completion scope; stop/ask on failure or download need'
    if action=='root':next_action='T-04 complete under explicit user exceptions; do not start T-05 without user instruction'
    s['tasks']['T-04'].update(updated_at_utc=now,last_completed_step=reason,next_safe_action=next_action,owner_run_id=None)
    if key!='T-04':s['tasks'][key].update(updated_at_utc=now,last_completed_step=reason,next_safe_action=next_action)
    cp_ref=f'docs/checkpoints/T-04-completion/r{rev}-{action}.json'
    checkpoint={'task_id':key,'definition_revision':s['tasks'][key]['definition_revision'],'state_revision':rev,'status':s['tasks'][key]['status'],
        'saved_at_utc':now,'last_completed_step':reason,'next_safe_action':next_action,'command_in_flight':None,'evidence_refs':evidence}
    checkpoint_bytes=enc(checkpoint);s['tasks'][key].update(checkpoint_ref=cp_ref,checkpoint_sha256=sha(checkpoint_bytes))
    s['run_control'].update(active_task_id=key,next_candidate_task_id=None,owner_run_id=None,run_id='RUN-T04-COMPLETE-20261024',
        run_state='COMPLETED' if action=='root' else ('IN_PROGRESS' if action=='claim' else 'CHECKPOINTED'),
        stop_latch=False,stop_reason=None,pending_questions=[],autorun_authorized=action!='root',authorization_ref=AUTH,
        authorized_scope=['T04 completion .16-.20 ONLY; no download/update/upgrade/T05; skip custom checker and Android; stop/ask on issue failure'],resume_condition=next_action)
    s.update(state_revision=rev,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
    event={'event_id':f'EVT-T04-COMPLETE-20261024-{rev}','event_type':'T04_COMPLETION_'+action.upper(),'previous_state_revision':rev-1,
        'state_revision':rev,'occurred_at_utc':now,'actor':'coordinator','run_id':s['run_control']['run_id'],'task_id':key,
        'reason':reason,'changes':{'tasks':{k:copy.deepcopy(s['tasks'][k]) for k in changed},'run_control':copy.deepcopy(s['run_control']),
        'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':evidence}
    s['last_transition']=event;H['dag'](s['tasks']);assert json.loads(enc(s))==s
    for k,t in before['tasks'].items():
        if k not in changed:assert s['tasks'][k]==t
    for field in ('source_documents','task_field_defaults'):assert s[field]==before[field]
    assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
    create(ROOT,ROOT/f'docs/checkpoints/T-04-completion/state-before-r{rev-1}.json',before_bytes)
    create(ROOT,ROOT/cp_ref,checkpoint_bytes)
    assert sp.read_bytes()==before_bytes and hp.read_bytes()==history
    if new_parent is not None:
        assert mp.read_bytes()==old_parent
        mp.write_bytes(new_parent);assert mp.read_bytes()==new_parent
    handoff=f'# Handoff\n- generated_from_state_revision: {rev}\n- last_transition_id: {event["event_id"]}\n- Scope: T04 ONLY; no downloads/upgrades/T05.\n- Active: {key} {s["tasks"][key]["status"]}.\n- User exceptions: custom checker retired, Androidverification skipped; historical failures preserved.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n'
    data=H['atomic_commit'](ROOT,before_bytes,history,s,event,handoff)
    H['check_history'](json.loads(sp.read_bytes()),hp.read_bytes())
    result={'action':action,'task_id':key,'state_revision':rev,'state_sha256':sha(data),'task_status':s['tasks'][key]['status']}
    create(ROOT,BASE/f'state-r{rev}.json',enc(result))
    last=BASE/'last-state.json'
    if last.exists():safe(ROOT,last);last.write_bytes(enc(result))
    else:create(ROOT,last,enc(result))
    print(json.dumps(result))


if __name__=='__main__':main(sys.argv[1],sys.argv[2])
