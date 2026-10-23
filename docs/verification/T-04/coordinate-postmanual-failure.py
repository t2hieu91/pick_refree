"""Persist observed .11 A01 readonly helper policy failure160->161 only only; parent holds exclusive lock."""
import copy,json,os,runpy
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.11'
import hashlib
sha=lambda b:hashlib.sha256(b).hexdigest()
helper=ROOT/'docs/verification/T-04/coordinate-precluster.py'
assert sha(helper.read_bytes())=='51877a0ebdc4478cd3477fad11cf782527d432e0f7430c8533451046ed99d57f'
shared=runpy.run_path(str(helper));safe,create,enc,dag=map(shared.get,('safe','create','enc','dag'))
def main():
 assert Path.cwd()==ROOT
 approval=json.loads((EV/'failure-coordination-review-001.json').read_bytes())
 assert approval['result']=='APPROVED_POSTMANUAL_A01_FAILURE_TRANSITION_ONLY'
 for pin in approval['fingerprints']:assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl'
 old=sp.read_bytes();history=hp.read_bytes();s=json.loads(old);before=copy.deepcopy(s)
 assert s['state_revision']==160 and sha(old)=='276d63df04a3f87ec1d907d835533e29c8bff92e90dcb3daf0edee9f98bc2776'
 events=[json.loads(v) for v in history.splitlines()]
 assert history.endswith(b'\n') and events[-1]==s['last_transition'] and [e['state_revision'] for e in events]==list(range(1,161))
 t=s['tasks']['T-04.11'];assert t['status']=='IN_PROGRESS'
 assert sha((ROOT/s['checkpoint_index']['active_checkpoint_ref']).read_bytes())==t['checkpoint_sha256']
 failure=json.loads((EV/'failure.json').read_bytes());review=json.loads((EV/'failure-review-001.json').read_bytes())
 assert failure['error_type']=='AssertionError' and review['result']=='CONFIRMED_POSTMANUAL_A01_POLICY_FAILURE_ONLY'
 assert review['failure_sha256']==sha((EV/'failure.json').read_bytes())
 native=json.loads((EV/'native-exit-001.json').read_bytes());assert native['phase']=='HOST_READONLY' and native['returncode']==1
 now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z');cp_ref='docs/checkpoints/T-04.11/failure-003.json'
 reason='Readonly A01 host helper rejected by default WindowsPS5 script-file policy; original helper never executed; preserve current manual installation'
 next_action='Review exact A02 command-source invocation under allconfiguredUndefined guard; no policy change or blind old-runner retry/update/upgrade'
 refs=['docs/verification/T-04.11/failure.json','docs/verification/T-04.11/failure-review-001.json','docs/verification/T-04.11/native-exit-001.json','docs/changes/CHG-T04-POSTMANUAL-POLICY-20261023-01.md']
 cp={'task_id':'T-04.11','attempt_id':'T-04.11-A01','definition_revision':1,'saved_at_utc':now,'phase':'A01_FAILED_HOST_POLICY','status':'FAILED','command_in_flight':None,'last_completed_step':reason,'next_safe_action':next_action,'evidence_refs':refs,'side_effects':['Native fixedPS5 exit1 before helper execution; no SQL, no PG mutation. Current manual installation preserved.'],'native_exit':native}
 cp_bytes=enc(cp)
 t.update(status='FAILED',implementation_state='FAILED',verification_state='FAILED',updated_at_utc=now,owner_run_id=None,command_in_flight=None,checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp_bytes),last_completed_step=reason,next_safe_action=next_action,blockers=[{'blocker_id':'POSTMANUAL-PS5-FILE-POLICY','type':'IMPLEMENTATION_FAILURE','evidence_ref':refs[1]}])
 t['evidence_refs']+=refs
 parent=s['tasks']['T-04'];parent.update(status='BLOCKED_DEPENDENCY',updated_at_utc=now,next_safe_action=next_action)
 run=s['run_control'];run.update(run_state='STOPPED_FAILURE',stop_latch=True,owner_run_id=None,stop_reason=reason,resume_condition=next_action,pending_questions=[])
 s.update(state_revision=161,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
 event={'event_id':'EVT-T04-ONLY-20261023-161','event_type':'POSTMANUAL_A01_HOST_POLICY_FAILED','previous_state_revision':160,'state_revision':161,'occurred_at_utc':now,'actor':'coordinator','run_id':run['run_id'],'task_id':'T-04.11','attempt_id':'T-04.11-A01','reason':reason,'changes':{'tasks':{'T-04':copy.deepcopy(parent),'T-04.11':copy.deepcopy(t)},'run_control':copy.deepcopy(run),'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':refs}
 s['last_transition']=event;dag(s['tasks']);assert json.loads(enc(s))==s
 for key,value in before['tasks'].items():
  if key not in ('T-04','T-04.11'):assert s['tasks'][key]==value
 assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids']
 for path in (sp,hp,ROOT/'docs/handoff.md'):safe(path)
 create(ROOT/cp_ref,cp_bytes);create(ROOT/'docs/checkpoints/T-04.11/state-before-r160-failure.json',old)
 tmp=ROOT/'docs/.task-status-t04-r161.tmp';new=enc(s);create(tmp,new)
 assert sp.read_bytes()==old and hp.read_bytes()==history
 os.replace(tmp,sp);assert sp.read_bytes()==new
 with hp.open('ab') as f:f.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode());f.flush();os.fsync(f.fileno())
 text=f'# Bàn giao\n- generated_from_state_revision: 161\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY; no T-05 or other root task.\n- Active: T-04.11-A01 FAILED; parent BLOCKED_DEPENDENCY; STOPPED_FAILURE; latch=true.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n- Preserve current manual installation and original private artifacts; no runtime mutation, reset, retry, update or upgrade.\n'
 with (ROOT/'docs/handoff.md').open('wb') as f:f.write(text.encode());f.flush();os.fsync(f.fileno())
 result={'state_revision':161,'status':'FAILED','state_sha256':sha(new),'no_verified_advancement':True}
 create(EV/'failure-state-result-001.json',enc(result));print(json.dumps(result))
if __name__=='__main__':main()
