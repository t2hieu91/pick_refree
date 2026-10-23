"""Exactly T-04.10-A02 claim158/result159. Parent holds exclusive existing lock."""
import argparse,copy,hashlib,json,os
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.10/attempt-002';CP=ROOT/'docs/checkpoints/T-04.10'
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
 review=load(EV/'coordination-review-001.json');assert review['result']=='APPROVED_T0410_A02_COORDINATION_ONLY'
 for pin in review['fingerprints']:assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl';mp=ROOT/'contracts/task-manifests/T-04.json'
 for p in (sp,hp,mp,ROOT/'docs/handoff.md'):safe(p)
 assert sha(mp.read_bytes())==review['parent_before_sha256' if claim else 'parent_after_sha256']
 old_bytes=sp.read_bytes();old_history=hp.read_bytes();s=json.loads(old_bytes);before=copy.deepcopy(s)
 assert s['state_revision']==(157 if claim else 158)
 events=[json.loads(v) for v in old_history.splitlines()]
 assert old_history.endswith(b'\n') and events[-1]==s['last_transition']
 assert [e['state_revision'] for e in events]==list(range(1,s['state_revision']+1))
 assert len({e['event_id'] for e in events})==len(events)
 active=s['run_control']['active_task_id'];assert sha((ROOT/s['checkpoint_index']['active_checkpoint_ref']).read_bytes())==s['tasks'][active]['checkpoint_sha256']
 assert f'generated_from_state_revision: {s["state_revision"]}' in (ROOT/'docs/handoff.md').read_text(encoding='utf-8')
 for v in s['source_documents'].values():assert sha((ROOT/v['path']).read_bytes())==v['sha256']
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_PRECLUSTER_A02_EXECUTION_ONLY'
 for pin in approval['fingerprints']:assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 observation_review=load(ROOT/'docs/verification/T-04.7/reconcile-001/output-review-001.json')
 assert observation_review['result']=='APPROVED_RECONCILIATION_ONLY'
 assert observation_review['observation_sha256']==sha((ROOT/'docs/verification/T-04.7/reconcile-001/observation.json').read_bytes())
 assert all(s['tasks'][k]['status']=='VERIFIED' for k in ('T-04.6','T-04.8','T-04.9')) and s['tasks']['T-04.7']['status']=='FAILED'
 manifest=load(ROOT/'contracts/task-manifests/T-04.10-attempt-002.json')
 now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z');rev=s['state_revision']+1
 if claim:
  t=s['tasks']['T-04.10'];assert t['status']=='FAILED' and t['attempt_id']=='T-04.10-A01' and t['attempts']==1
  assert sha(old_bytes)=='4f7d5f10f972a073faf55942e22ca52ef66f6a9bd3b419a1647a47b71581cf9a'
  original_manifest_bytes=mp.read_bytes();parent=json.loads(original_manifest_bytes)
  assert parent['revision']==10
  parent['revision']=11
  parent['coordinator_only']+=['contracts/task-manifests/T-04.10-attempt-002.json','docs/changes/CHG-T04-LOCALE-RECOVERY-20261023-01.md','docs/verification/T-04.10/attempt-002/*']
  new_parent_bytes=enc(parent)
  assert sha(new_parent_bytes)==review['parent_after_sha256']
  t.update(manifest_ref='contracts/task-manifests/T-04.10-attempt-002.json',manifest_fingerprint=sha((ROOT/'contracts/task-manifests/T-04.10-attempt-002.json').read_bytes()),approval_ref='docs/verification/T-04.10/attempt-002/manifest-review-001.json',approved_scope=manifest['allowed_files'],attempts=2,attempt_id='T-04.10-A02',started_at_utc=now,status='IN_PROGRESS',implementation_state='NOT_STARTED',verification_state='NOT_RUN',owner_run_id='RUN-T04-ONLY-20261023-06',command_in_flight=None,blockers=[])
  t['evidence_refs']+=['docs/verification/T-04.10/attempt-002/manifest-review-001.json']
  t['impact_change_refs'].append('docs/changes/CHG-T04-LOCALE-RECOVERY-20261023-01.md')
  s['tasks']['T-04']['manifest_fingerprint']=sha(new_parent_bytes)
  reason='Claim exact reviewed A02 against independently EMPTY existing data and unchanged protected secret; preserve A01 and failed .7'
  next_action='Run exact pinned runner.py once with external write scope explicitly reviewed; no listening server/service/full installer'
  cp_ref='docs/checkpoints/T-04.10/claim-a02-004.json';status='IN_PROGRESS';run_state='IN_PROGRESS';latch=False
 else:
  t=s['tasks']['T-04.10'];assessment=load(EV/'preparation-result.json');out=load(EV/'output-review-001.json')
  assert out['result']=='APPROVED_PRECLUSTER_A02_OUTPUT_ONLY' and out['preparation_result_sha256']==sha((EV/'preparation-result.json').read_bytes())
  assert assessment['result']=='PREPARED_CLUSTER_NOT_STARTED_NOT_INSTALLED' and not assessment['listening_server_started'] and not assessment['service_installed'] and not assessment['full_installer_run'] and not assessment['original_T047_verified']
  assert t['attempt_id']=='T-04.10-A02' and assessment['attempt_id']=='T-04.10-A02'
  assert assessment['existing_secret_compared_in_memory'] and assessment['cipher_sha256']=='7a31654ab1840bf75cc88e852d28645a05e08f2dd9fa66daaa0d3fe35629e0e9'
  assert assessment['initdb_returncode']==0 and assessment['dpapi_roundtrip'] and assessment['plaintext_pwfile_removed'] and assessment['effective_config']=={'listen_addresses':'127.0.0.1,::1','port':'5432','timezone':'UTC','password_encryption':'scram-sha-256'}
  reason='Durable prepared cluster T-04.10 independently VERIFIED; listening server/full GUI installation and parent still incomplete'
  next_action='Prepare exact official GUI installer unit; require actual existing-cluster log/path/config proof before final Install; no standalone server'
  cp_ref='docs/checkpoints/T-04.10/result-a02-005.json';status='VERIFIED';run_state='CHECKPOINTED';latch=False
  t.update(verified_revision=1,reviewer_ref='docs/verification/T-04.10/attempt-002/output-review-001.json',implementation_state='IMPLEMENTED',verification_state='PASSED')
  t['evidence_refs']+=['docs/verification/T-04.10/attempt-002/preparation-result.json','docs/verification/T-04.10/attempt-002/output-review-001.json']
 cp={'task_id':'T-04.10','attempt_id':'T-04.10-A02','definition_revision':1,'saved_at_utc':now,'status':status,'last_completed_step':reason,'next_safe_action':next_action,'command_in_flight':None,'checks':t['evidence_refs'],'side_effects':['Existing protected secret verified in memory; only verified empty data initialized and data ACLs applied; A02 private logs added; exact plaintext removed on success; no listening server/service/full installer']}
 cp_bytes=enc(cp);t.update(status=status,updated_at_utc=now,checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp_bytes),last_completed_step=reason,next_safe_action=next_action,owner_run_id=t['owner_run_id'] if claim else None)
 s['tasks']['T-04'].update(status='IN_PROGRESS',updated_at_utc=now,next_safe_action=next_action)
 s['run_control'].update(active_task_id='T-04.10',next_candidate_task_id=None,run_id='RUN-T04-ONLY-20261023-06',owner_run_id=t['owner_run_id'],run_state=run_state,stop_latch=latch,stop_reason=None,pending_questions=[],resume_condition=next_action)
 s.update(state_revision=rev,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
 event={'event_id':f'EVT-T04-ONLY-20261023-{rev}','event_type':f'T0410_{a.action.upper()}','previous_state_revision':rev-1,'state_revision':rev,'occurred_at_utc':now,'actor':'coordinator','run_id':s['run_control']['run_id'],'task_id':'T-04.10','attempt_id':t['attempt_id'],'reason':reason,'changes':{'run_control':copy.deepcopy(s['run_control']),'tasks':{'T-04':copy.deepcopy(s['tasks']['T-04']),'T-04.10':copy.deepcopy(t)},'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':t['evidence_refs']}
 s['last_transition']=event
 dag(s['tasks']);assert json.loads(enc(s))==s
 for k,v in before['tasks'].items():
  if k not in ('T-04','T-04.10'):assert s['tasks'][k]==v
 assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
 assert s['source_documents']==before['source_documents'] and s['task_field_defaults']==before['task_field_defaults']
 if claim:
  create(CP/'parent-manifest-before-r10.json',original_manifest_bytes)
 create(ROOT/cp_ref,cp_bytes);create(CP/f'state-before-r{rev-1}.json',old_bytes)
 temp=ROOT/f'docs/.task-status-t04-r{rev}.tmp';new_bytes=enc(s);create(temp,new_bytes)
 assert sp.read_bytes()==old_bytes and hp.read_bytes()==old_history
 if claim:
  assert mp.read_bytes()==original_manifest_bytes
  with mp.open('wb') as f:f.write(new_parent_bytes);f.flush();os.fsync(f.fileno())
  assert mp.read_bytes()==new_parent_bytes
 os.replace(temp,sp);assert sp.read_bytes()==new_bytes
 with hp.open('ab') as f:f.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode('utf-8'));f.flush();os.fsync(f.fileno())
 handoff=f'# Bàn giao\n- generated_from_state_revision: {rev}\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY; no T-05 or other root task.\n- Active: T-04.10 {status}; parent incomplete; original T-04.7 FAILED/native UNKNOWN preserved.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n'
 with (ROOT/'docs/handoff.md').open('wb') as f:f.write(handoff.encode('utf-8'));f.flush();os.fsync(f.fileno())
 result={'action':a.action,'state_revision':rev,'task_status':status,'parent_verified':False,'state_sha256':sha(new_bytes)}
 create(EV/('claim-result.json' if claim else 'state-result.json'),enc(result));print(json.dumps(result))
if __name__=='__main__':main()
