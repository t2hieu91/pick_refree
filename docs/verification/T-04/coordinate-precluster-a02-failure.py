"""Persist observed A02 failure158->159 after user manual install; preserve current external state only; parent holds exclusive lock."""
import copy,json,os,runpy
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.10/attempt-002'
import hashlib
sha=lambda b:hashlib.sha256(b).hexdigest()
helper=ROOT/'docs/verification/T-04/coordinate-precluster.py'
assert sha(helper.read_bytes())=='51877a0ebdc4478cd3477fad11cf782527d432e0f7430c8533451046ed99d57f'
shared=runpy.run_path(str(helper));safe,create,enc,dag=map(shared.get,('safe','create','enc','dag'))
def main():
 assert Path.cwd()==ROOT
 approval=json.loads((EV/'failure-coordination-review-002.json').read_bytes())
 assert approval['result']=='APPROVED_PRECLUSTER_A02_FAILURE_TRANSITION_ONLY'
 for pin in approval['fingerprints']:assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl'
 old=sp.read_bytes();history=hp.read_bytes();s=json.loads(old);before=copy.deepcopy(s)
 assert s['state_revision']==158 and sha(old)=='7796e2e55e617e02b0e1a53fa19a37c1464534ec6896328421cbf029be368293'
 events=[json.loads(v) for v in history.splitlines()]
 assert history.endswith(b'\n') and events[-1]==s['last_transition'] and [e['state_revision'] for e in events]==list(range(1,159))
 t=s['tasks']['T-04.10'];assert t['status']=='IN_PROGRESS'
 assert sha((ROOT/s['checkpoint_index']['active_checkpoint_ref']).read_bytes())==t['checkpoint_sha256']
 failure=json.loads((EV/'failure.json').read_bytes());review=json.loads((EV/'failure-review-002.json').read_bytes())
 assert failure['phase']=='DATA_ACL' and not failure['owned_process_pending'] and review['result']=='CONFIRMED_A02_DATA_ACL_FAILURE_ONLY'
 assert review['failure_sha256']==sha((EV/'failure.json').read_bytes())
 init=json.loads((EV/'native-exit-005.json').read_bytes());acl=json.loads((EV/'native-exit-006.json').read_bytes())
 assert init['phase']=='INITDB' and init['returncode']==0 and acl['phase']=='DATA_ACL' and acl['returncode']==1
 now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z');cp_ref='docs/checkpoints/T-04.10/failure-a02-006.json'
 reason='A02 initdb exit0 then DATA_ACL helper exit1; user subsequently installed manually; preserve both historical failure and current external installation'
 next_action='Prepare/review read-only postmanual assessment; no old runner/initdb/installer/ACL retry; no update/upgrade; T04 only'
 refs=['docs/verification/T-04.10/attempt-002/failure.json','docs/verification/T-04.10/attempt-002/failure-review-002.json','docs/verification/T-04.10/attempt-002/native-exit-005.json','docs/verification/T-04.10/attempt-002/native-exit-006.json','docs/decisions/AUTH-T04-RESUME-NO-UPGRADE-20261023.md']
 cp={'task_id':'T-04.10','attempt_id':'T-04.10-A02','definition_revision':1,'saved_at_utc':now,'phase':'A02_FAILED_DATA_ACL','status':'FAILED','command_in_flight':None,'last_completed_step':reason,'next_safe_action':next_action,'evidence_refs':refs,'side_effects':['A02 cluster initialized; later external manual installation observed by user request. No runtime effect from this metadata transition. Private plaintext still needs separate reviewed cleanup.'],'native_exits':{'initdb':init,'acl_helper':acl}}
 cp_bytes=enc(cp)
 t.update(status='FAILED',implementation_state='FAILED',verification_state='FAILED',updated_at_utc=now,owner_run_id=None,command_in_flight=None,checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp_bytes),last_completed_step=reason,next_safe_action=next_action,blockers=[{'blocker_id':'A02-DATA-ACL-HELPER-FAILURE','type':'IMPLEMENTATION_FAILURE','evidence_ref':refs[1]}])
 t['evidence_refs']+=refs
 parent=s['tasks']['T-04'];parent.update(status='BLOCKED_DEPENDENCY',updated_at_utc=now,next_safe_action=next_action)
 run=s['run_control'];run.update(run_state='STOPPED_FAILURE',stop_latch=True,owner_run_id=None,stop_reason=reason,resume_condition=next_action,pending_questions=[])
 s.update(state_revision=159,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
 event={'event_id':'EVT-T04-ONLY-20261023-159','event_type':'PRECLUSTER_A02_DATA_ACL_FAILED','previous_state_revision':158,'state_revision':159,'occurred_at_utc':now,'actor':'coordinator','run_id':run['run_id'],'task_id':'T-04.10','attempt_id':'T-04.10-A02','reason':reason,'changes':{'tasks':{'T-04':copy.deepcopy(parent),'T-04.10':copy.deepcopy(t)},'run_control':copy.deepcopy(run),'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':refs}
 s['last_transition']=event;dag(s['tasks']);assert json.loads(enc(s))==s
 for key,value in before['tasks'].items():
  if key not in ('T-04','T-04.10'):assert s['tasks'][key]==value
 assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
 for path in (sp,hp,ROOT/'docs/handoff.md'):safe(path)
 create(ROOT/cp_ref,cp_bytes);create(ROOT/'docs/checkpoints/T-04.10/state-before-r158-failure.json',old)
 tmp=ROOT/'docs/.task-status-t04-r159.tmp';new=enc(s);create(tmp,new)
 assert sp.read_bytes()==old and hp.read_bytes()==history
 os.replace(tmp,sp);assert sp.read_bytes()==new
 with hp.open('ab') as f:f.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode());f.flush();os.fsync(f.fileno())
 text=f'# Bàn giao\n- generated_from_state_revision: 159\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY; no T-05 or other root task.\n- Active: T-04.10-A02 FAILED; parent BLOCKED_DEPENDENCY; STOPPED_FAILURE; latch=true.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n- Preserve current manual installation and original private artifacts; no runtime mutation, reset, retry, update or upgrade.\n'
 with (ROOT/'docs/handoff.md').open('wb') as f:f.write(text.encode());f.flush();os.fsync(f.fileno())
 result={'state_revision':159,'status':'FAILED','state_sha256':sha(new),'no_verified_advancement':True}
 create(EV/'failure-state-result-002.json',enc(result));print(json.dumps(result))
if __name__=='__main__':main()
