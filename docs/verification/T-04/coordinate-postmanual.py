"""Exactly T-04.11 read-only claim160/result161. Parent holds exclusive existing lock."""
import argparse,copy,hashlib,json,os
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.11';CP=ROOT/'docs/checkpoints/T-04.11'
def sha(b):return hashlib.sha256(b).hexdigest()
def enc(v):return (json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode('utf-8')
def safe(p):
 assert p.is_absolute() and p.is_relative_to(ROOT)
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes & 0x400
def create(p,b):
 safe(p)
 with p.open('xb') as f:f.write(b);f.flush();os.fsync(f.fileno())
def load(p):safe(p);return json.loads(p.read_bytes())
def dag(tasks):
 active=set();done=set()
 def visit(k):
  assert isinstance(k,str) and k in tasks
  if k in done:return
  assert k not in active;active.add(k)
  for d in tasks[k]['depends_on']:visit(d)
  active.remove(k);done.add(k)
 for k in tasks:visit(k)
def main():
 ap=argparse.ArgumentParser();ap.add_argument('action',choices=['claim','finish']);a=ap.parse_args();claim=a.action=='claim'
 assert Path.cwd()==ROOT
 review=load(EV/'coordination-review-001.json');assert review['result']=='APPROVED_T0411_COORDINATION_ONLY'
 for pin in review['fingerprints']:assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl';mp=ROOT/'contracts/task-manifests/T-04.json'
 for p in (sp,hp,mp,ROOT/'docs/handoff.md'):safe(p)
 assert sha(mp.read_bytes())==review['parent_before_sha256' if claim else 'parent_after_sha256']
 old_bytes=sp.read_bytes();old_history=hp.read_bytes();s=json.loads(old_bytes);before=copy.deepcopy(s)
 assert s['state_revision']==(159 if claim else 160)
 events=[json.loads(v) for v in old_history.splitlines()]
 assert old_history.endswith(b'\n') and events[-1]==s['last_transition']
 assert [e['state_revision'] for e in events]==list(range(1,s['state_revision']+1))
 assert len({e['event_id'] for e in events})==len(events)
 active=s['run_control']['active_task_id'];assert sha((ROOT/s['checkpoint_index']['active_checkpoint_ref']).read_bytes())==s['tasks'][active]['checkpoint_sha256']
 assert f'generated_from_state_revision: {s["state_revision"]}' in (ROOT/'docs/handoff.md').read_text(encoding='utf-8')
 for v in s['source_documents'].values():assert sha((ROOT/v['path']).read_bytes())==v['sha256']
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_READONLY_POSTMANUAL_ASSESSMENT_ONLY'
 for pin in approval['fingerprints']:assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 observation_review=load(ROOT/'docs/verification/T-04.7/reconcile-001/output-review-001.json')
 assert observation_review['result']=='APPROVED_RECONCILIATION_ONLY'
 assert observation_review['observation_sha256']==sha((ROOT/'docs/verification/T-04.7/reconcile-001/observation.json').read_bytes())
 assert all(s['tasks'][k]['status']=='VERIFIED' for k in ('T-04.6','T-04.8','T-04.9')) and s['tasks']['T-04.7']['status']=='FAILED' and s['tasks']['T-04.10']['status']=='FAILED'
 manifest=load(ROOT/'contracts/task-manifests/T-04.11.json')
 now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z');rev=s['state_revision']+1
 if claim:
  assert 'T-04.11' not in s['tasks'] and not CP.exists()
  original_manifest_bytes=mp.read_bytes();parent=json.loads(original_manifest_bytes)
  assert parent['revision']==11 and 'T-04.11' not in parent['subtask_ids']
  parent['revision']=12;parent['subtask_ids'].append('T-04.11')
  parent['coordinator_only']+=['contracts/task-manifests/T-04.11.json','docs/verification/T-04.11/*','docs/checkpoints/T-04.11/*.json']
  new_parent_bytes=enc(parent)
  assert sha(new_parent_bytes)==review['parent_after_sha256']
  definition='T-04.11 | T-04.6,T-04.8,T-04.9 | Read-only current manual PostgreSQL installation assessment | No repair/upgrade or historical acceptance | ENV-01/02/03/04/12'
  t={'definition_revision':1,'definition_sha256':sha(definition.encode()),'definition_text':definition,'depends_on':['T-04.6','T-04.8','T-04.9'],'parent_task_id':'T-04','required_verification_revision':1,'manifest_ref':'contracts/task-manifests/T-04.11.json','manifest_fingerprint':sha((ROOT/'contracts/task-manifests/T-04.11.json').read_bytes()),'approval_ref':'docs/verification/T-04.11/manifest-review-001.json','approved_scope':manifest['allowed_files'],'decision_refs':manifest['authority_refs'],'dependency_evidence_refs':manifest['dependency_evidence_refs'],'attempts':1,'attempt_id':'T-04.11-A01','started_at_utc':now,'status':'IN_PROGRESS','implementation_state':'NOT_STARTED','verification_state':'NOT_RUN','owner_run_id':'RUN-T04-ONLY-20261023-07','command_in_flight':None,'evidence_refs':['docs/verification/T-04.11/manifest-review-001.json'],'blockers':[],'impact_change_refs':['docs/changes/CHG-T04-POSTMANUAL-20261023-01.md']}
  s['tasks']['T-04.11']=t
  s['tasks']['T-04'].setdefault('subtask_ids',parent['subtask_ids'][:-1])
  if 'T-04.11' not in s['tasks']['T-04']['subtask_ids']:s['tasks']['T-04']['subtask_ids'].append('T-04.11')
  s['tasks']['T-04']['manifest_fingerprint']=sha(new_parent_bytes)
  reason='Claim exact reviewed read-only manual installation assessment; preserve failed .7/.10 and no-update scope'
  next_action='Run exact observe.py once; read-only host/SQL assessment; no external repair/update/upgrade'
  cp_ref='docs/checkpoints/T-04.11/claim-001.json';status='IN_PROGRESS';run_state='IN_PROGRESS';latch=False
 else:
  t=s['tasks']['T-04.11'];assessment=load(EV/'observation.json');out=load(EV/'output-review-001.json')
  assert out['result']=='APPROVED_READONLY_POSTMANUAL_OUTPUT_ONLY' and out['observation_sha256']==sha((EV/'observation.json').read_bytes())
  assert assessment['result']=='READONLY_POSTMANUAL_OBSERVATION_NOT_ACCEPTANCE' and not assessment['historical_first_start_loopback_proven'] and assessment['old_T047_A03_exit_still_unknown'] and assessment['old_T0410_A02_failed_preserved']
  assert t['status']=='IN_PROGRESS' and t['attempt_id']=='T-04.11-A01'
  reason='Read-only manual installation assessment independently VERIFIED; historical attempts remain failed, parent incomplete'
  next_action='Prepare/review next exact T04 unit: protected temporary-secret cleanup and installed Flutter/Android assessment; no update/upgrade'
  cp_ref='docs/checkpoints/T-04.11/result-002.json';status='VERIFIED';run_state='CHECKPOINTED';latch=False
  t.update(verified_revision=1,reviewer_ref='docs/verification/T-04.11/output-review-001.json',implementation_state='IMPLEMENTED',verification_state='PASSED')
  t['evidence_refs']+=['docs/verification/T-04.11/observation.json','docs/verification/T-04.11/output-review-001.json']
 cp={'task_id':'T-04.11','attempt_id':'T-04.11-A01','definition_revision':1,'saved_at_utc':now,'status':status,'last_completed_step':reason,'next_safe_action':next_action,'command_in_flight':None,'checks':t['evidence_refs'],'side_effects':['New read-only evidence only; no external state repair or update/upgrade']}
 cp_bytes=enc(cp);t.update(status=status,updated_at_utc=now,checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp_bytes),last_completed_step=reason,next_safe_action=next_action,owner_run_id=t['owner_run_id'] if claim else None)
 s['tasks']['T-04'].update(status='IN_PROGRESS',updated_at_utc=now,next_safe_action=next_action)
 s['run_control'].update(authorization_ref='docs/decisions/AUTH-T04-RESUME-NO-UPGRADE-20261023.md',authorized_scope=['T-04 ONLY; no update/upgrade of installed tools/packages/SDK/Windows; no T-05 or other root tasks'],active_task_id='T-04.11',next_candidate_task_id=None,run_id='RUN-T04-ONLY-20261023-07',owner_run_id=t['owner_run_id'],run_state=run_state,stop_latch=latch,stop_reason=None,pending_questions=[],resume_condition=next_action)
 s.update(state_revision=rev,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
 event={'event_id':f'EVT-T04-ONLY-20261023-{rev}','event_type':f'T0411_{a.action.upper()}','previous_state_revision':rev-1,'state_revision':rev,'occurred_at_utc':now,'actor':'coordinator','run_id':s['run_control']['run_id'],'task_id':'T-04.11','attempt_id':t['attempt_id'],'reason':reason,'changes':{'run_control':copy.deepcopy(s['run_control']),'tasks':{'T-04':copy.deepcopy(s['tasks']['T-04']),'T-04.11':copy.deepcopy(t)},'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':t['evidence_refs']}
 s['last_transition']=event
 dag(s['tasks']);assert json.loads(enc(s))==s
 for k,v in before['tasks'].items():
  if k not in ('T-04','T-04.11'):assert s['tasks'][k]==v
 assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
 assert s['source_documents']==before['source_documents'] and s['task_field_defaults']==before['task_field_defaults']
 if claim:
  CP.mkdir();create(CP/'parent-manifest-before-r11.json',original_manifest_bytes)
 create(ROOT/cp_ref,cp_bytes);create(CP/f'state-before-r{rev-1}.json',old_bytes)
 temp=ROOT/f'docs/.task-status-t04-r{rev}.tmp';new_bytes=enc(s);create(temp,new_bytes)
 assert sp.read_bytes()==old_bytes and hp.read_bytes()==old_history
 if claim:
  assert mp.read_bytes()==original_manifest_bytes
  with mp.open('wb') as f:f.write(new_parent_bytes);f.flush();os.fsync(f.fileno())
  assert mp.read_bytes()==new_parent_bytes
 os.replace(temp,sp);assert sp.read_bytes()==new_bytes
 with hp.open('ab') as f:f.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode('utf-8'));f.flush();os.fsync(f.fileno())
 handoff=f'# Bàn giao\n- generated_from_state_revision: {rev}\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY; no T-05 or other root task.\n- Active: T-04.11 {status}; parent incomplete; original T-04.7 FAILED/native UNKNOWN preserved.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n'
 with (ROOT/'docs/handoff.md').open('wb') as f:f.write(handoff.encode('utf-8'));f.flush();os.fsync(f.fileno())
 result={'action':a.action,'state_revision':rev,'task_status':status,'parent_verified':False,'state_sha256':sha(new_bytes)}
 create(EV/('claim-result.json' if claim else 'state-result.json'),enc(result));print(json.dumps(result))
if __name__=='__main__':main()
