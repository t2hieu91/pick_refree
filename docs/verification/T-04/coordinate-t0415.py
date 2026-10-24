"""Exact T-04.15 candidate-audit coordinator; no other task execution."""
import argparse,copy,hashlib,json,os,re
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree')
def sha(b):return hashlib.sha256(b).hexdigest()
def enc(v):return (json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode()
def safe(root,p):
 assert p.is_absolute() and p.is_relative_to(root) and '..' not in p.parts
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes&0x400

def create(root,p,b):
 safe(root,p)
 with p.open('xb') as f:f.write(b);f.flush();os.fsync(f.fileno())
def load(root,p):safe(root,p);return json.loads(p.read_bytes())
def check_history(s,b):
 assert b.endswith(b'\n'),'Incomplete audit tail'
 e=[json.loads(v) for v in b.splitlines()]
 assert [v['state_revision'] for v in e]==list(range(1,s['state_revision']+1))
 assert all(v['previous_state_revision']==v['state_revision']-1 for v in e)
 assert len({v['event_id'] for v in e})==len(e) and e[-1]==s['last_transition']
def check_cas(s,b,revision,digest):
 assert s['state_revision']==revision and sha(b)==digest,'Stale snapshot'
def check_descriptor(d):
 assert re.fullmatch(r'T-04\.(?:1[2-9]|20)',d['task_id'])
 k=d['task_id'];assert d['attempt_id']==k+'-A01'
 assert d['manifest_ref']==f'contracts/task-manifests/{k}.json'
 assert d['manifest_review_ref']==f'docs/verification/{k}/manifest-review-001.json'
 assert isinstance(d['claim_from_revision'],int) and d['claim_from_revision']>=163
 assert d['output_refs'] and all(v.startswith(f'docs/verification/{k}/') and '..' not in Path(v).parts and not Path(v).is_absolute() for v in d['output_refs'])
 assert all(re.fullmatch('[0-9a-f]{64}',d[n]) for n in ('claim_state_sha256','parent_before_sha256','parent_after_sha256'))

def dag(tasks):
 active=set();done=set()
 def visit(k):
  assert k in tasks and k not in active
  if k in done:return
  active.add(k)
  for dep in tasks[k]['depends_on']:visit(dep)
  active.remove(k);done.add(k)
 for k in tasks:visit(k)

def atomic_commit(root,before,history,new,event,handoff):
 sp=root/'docs/task-status.json';hp=root/'docs/task-history.jsonl';hand=root/'docs/handoff.md';tmp=root/f'docs/.task-status-t04-r{new["state_revision"]}.tmp'
 for p in (sp,hp,hand,tmp):safe(root,p)
 assert sp.read_bytes()==before and hp.read_bytes()==history
 data=enc(new);create(root,tmp,data)
 assert sp.read_bytes()==before and hp.read_bytes()==history
 os.replace(tmp,sp);assert sp.read_bytes()==data,'Readback failed; no audit append'
 with hp.open('ab') as f:f.write((json.dumps(event,ensure_ascii=False,separators=(',',':'))+'\n').encode());f.flush();os.fsync(f.fileno())
 with hand.open('wb') as f:f.write(handoff.encode());f.flush();os.fsync(f.fileno())
 return data

def main():
 parser=argparse.ArgumentParser();parser.add_argument('task_id');parser.add_argument('action',choices=['claim','finish']);a=parser.parse_args();claim=a.action=='claim';assert a.task_id=='T-04.15'
 assert Path.cwd()==ROOT and a.task_id=='T-04.15'
 k=a.task_id;ev=ROOT/f'docs/verification/{k}';cp=ROOT/f'docs/checkpoints/{k}'
 d=load(ROOT,ev/'unit.json');check_descriptor(d);assert d['task_id']==k
 review=load(ROOT,ev/'coordination-review-001.json');assert review['result']=='APPROVED_T04_UNIT_COORDINATION_ONLY' and review['task_id']==k
 for pin in review['fingerprints']:safe(ROOT,ROOT/pin['path']);assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 assert review['unit_sha256']==sha((ev/'unit.json').read_bytes())
 manifest_path=ROOT/d['manifest_ref'];m=load(ROOT,manifest_path);assert m['task_id']==k and m['parent_task_id']=='T-04' and m['definition_revision']==1 and not m['open_gates']
 approval=load(ROOT,ROOT/d['manifest_review_ref']);assert approval['result']==d['manifest_approval_result'] and approval['task_id']==k
 for pin in approval['fingerprints']:safe(ROOT,ROOT/pin['path']);assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
 sp=ROOT/'docs/task-status.json';hp=ROOT/'docs/task-history.jsonl';mp=ROOT/'contracts/task-manifests/T-04.json'
 for path in (sp,hp,mp,ROOT/'docs/handoff.md'):safe(ROOT,path)
 before_bytes=sp.read_bytes();history=hp.read_bytes();s=json.loads(before_bytes);before=copy.deepcopy(s)
 check_history(s,history)
 expected_state=d['claim_state_sha256'] if claim else load(ROOT,ev/'claim-result.json')['state_sha256']
 check_cas(s,before_bytes,d['claim_from_revision']+(0 if claim else 1),expected_state)
 active=s['run_control']['active_task_id'];active_cp=ROOT/s['checkpoint_index']['active_checkpoint_ref'];safe(ROOT,active_cp);assert sha(active_cp.read_bytes())==s['tasks'][active]['checkpoint_sha256']
 hand=(ROOT/'docs/handoff.md').read_text(encoding='utf-8');assert f'generated_from_state_revision: {s["state_revision"]}' in hand and f'last_transition_id: {s["last_transition"]["event_id"]}' in hand
 for v in s['source_documents'].values():safe(ROOT,ROOT/v['path']);assert sha((ROOT/v['path']).read_bytes())==v['sha256']
 assert all(s['tasks'][v]['status']=='VERIFIED' and s['tasks'][v]['definition_revision']==2 for v in ('T-04.7','T-04.10'))
 assert all(s['tasks'][dep]['status']=='VERIFIED' for dep in m['depends_on'])
 old_parent=mp.read_bytes();assert sha(old_parent)==d['parent_before_sha256' if claim else 'parent_after_sha256']
 parent=json.loads(old_parent);now=datetime.now(timezone.utc).isoformat().replace('+00:00','Z');rev=s['state_revision']+1
 if claim:
  assert k not in s['tasks'] and k not in parent['subtask_ids'] and not cp.exists()
  parent['revision']+=1;parent['subtask_ids'].append(k);parent['coordinator_only'] += [d['manifest_ref'],f'docs/verification/{k}/*',f'docs/checkpoints/{k}/*.json']
  new_parent=enc(parent);assert sha(new_parent)==d['parent_after_sha256']
  definition=f"{k} | {','.join(m['depends_on'])} | {m['title']} | T04 only/no update or upgrade"
  t={'definition_revision':1,'definition_sha256':sha(definition.encode()),'definition_text':definition,'depends_on':m['depends_on'],'parent_task_id':'T-04','required_verification_revision':1,'manifest_ref':d['manifest_ref'],'manifest_fingerprint':sha(manifest_path.read_bytes()),'approval_ref':d['manifest_review_ref'],'approved_scope':m['allowed_files']+m.get('allowed_delete',[]),'decision_refs':m['authority_refs'],'dependency_evidence_refs':m['input_files'],'attempts':1,'attempt_id':d['attempt_id'],'started_at_utc':now,'status':'IN_PROGRESS','implementation_state':'NOT_STARTED','verification_state':'NOT_RUN','owner_run_id':f'RUN-{k}-20261024','command_in_flight':None,'evidence_refs':[d['manifest_review_ref']],'blockers':[],'impact_change_refs':[m['impact_ref']]}
  s['tasks'][k]=t;s['tasks']['T-04']['subtask_ids'].append(k);s['tasks']['T-04']['manifest_fingerprint']=sha(new_parent)
  reason='Claim exact independently reviewed '+m['title'];status='IN_PROGRESS';run_state='IN_PROGRESS';next_action=d['execute_next_action']
 else:
  t=s['tasks'][k];out=load(ROOT,ev/'output-review-001.json')
  assert out['result']=='APPROVED_T04_UNIT_OUTPUT_ONLY' and out['task_id']==k and out['attempt_id']==d['attempt_id'] and out['manifest_sha256']==sha(manifest_path.read_bytes())
  assert {v['path'] for v in out['output_fingerprints']}==set(d['output_refs'])
  for pin in out['output_fingerprints']:safe(ROOT,ROOT/pin['path']);assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
  assert t['status']=='IN_PROGRESS' and t['attempt_id']==d['attempt_id'] and t['manifest_fingerprint']==sha(manifest_path.read_bytes())
  reason='Independent current output review completed: '+m['title'];status='VERIFIED';run_state='CHECKPOINTED';next_action=d['finish_next_action']
  t.update(implementation_state='IMPLEMENTED',verification_state='PASSED',verified_revision=1,reviewer_ref=f'docs/verification/{k}/output-review-001.json')
  t['evidence_refs']+=d['output_refs']+[f'docs/verification/{k}/output-review-001.json']
 cp_ref=f'docs/checkpoints/{k}/'+('claim-001.json' if claim else 'result-002.json')
 checkpoint={'task_id':k,'attempt_id':d['attempt_id'],'definition_revision':1,'saved_at_utc':now,'status':status,'last_completed_step':reason,'next_safe_action':next_action,'command_in_flight':None,'evidence_refs':t['evidence_refs']}
 cp_bytes=enc(checkpoint);t.update(status=status,updated_at_utc=now,checkpoint_ref=cp_ref,checkpoint_sha256=sha(cp_bytes),last_completed_step=reason,next_safe_action=next_action,owner_run_id=t['owner_run_id'] if claim else None)
 s['tasks']['T-04'].update(status='IN_PROGRESS',updated_at_utc=now,next_safe_action=next_action)
 s['run_control'].update(active_task_id=k,next_candidate_task_id=None,run_id=f'RUN-{k}-20261024',owner_run_id=t['owner_run_id'],run_state=run_state,stop_latch=False,stop_reason=None,pending_questions=[],resume_condition=next_action,autorun_authorized=claim,authorization_ref='docs/decisions/AUTH-T0415-OFFLINE-AUDIT-20261024.md',authorized_scope=['T-04.15 offline candidate wheel audit ONLY; no download/install/update/upgrade; stop and ask on issue handling failure; no next task'])
 s.update(state_revision=rev,updated_at_utc=now,checkpoint_index={'active_checkpoint_ref':cp_ref,'last_saved_task_checkpoint_ref':cp_ref})
 event={'event_id':f'EVT-T04-ONLY-20261024-{rev}','event_type':f'{k}_{a.action.upper()}','previous_state_revision':rev-1,'state_revision':rev,'occurred_at_utc':now,'actor':'coordinator','run_id':s['run_control']['run_id'],'task_id':k,'attempt_id':d['attempt_id'],'reason':reason,'changes':{'run_control':copy.deepcopy(s['run_control']),'tasks':{'T-04':copy.deepcopy(s['tasks']['T-04']),k:copy.deepcopy(t)},'checkpoint_index':copy.deepcopy(s['checkpoint_index'])},'evidence_refs':t['evidence_refs']}
 s['last_transition']=event;dag(s['tasks']);assert json.loads(enc(s))==s
 for key,value in before['tasks'].items():
  if key not in ('T-04',k):assert s['tasks'][key]==value
 assert s['run_control']['unresolved_project_decision_ids']==before['run_control']['unresolved_project_decision_ids'] and s['source_documents']==before['source_documents'] and s['task_field_defaults']==before['task_field_defaults']
 if claim:
  safe(ROOT,cp);cp.mkdir();create(ROOT,cp/'parent-manifest-before.json',old_parent)
 create(ROOT,ROOT/cp_ref,cp_bytes);create(ROOT,cp/f'state-before-r{rev-1}.json',before_bytes)
 assert sp.read_bytes()==before_bytes and hp.read_bytes()==history
 if claim:
  assert mp.read_bytes()==old_parent
  safe(ROOT,mp)
  with mp.open('wb') as f:f.write(new_parent);f.flush();os.fsync(f.fileno())
  assert mp.read_bytes()==new_parent
 handoff=f'# Bàn giao\n- generated_from_state_revision: {rev}\n- last_transition_id: {event["event_id"]}\n- Scope: T-04 ONLY; no update/upgrade; no T-05 or other root task.\n- Active: {k} {status}; parent incomplete; current .7/.10 definition2 accepted; original failed attempts preserved.\n- Checkpoint: {cp_ref}\n- Last completed: {reason}\n- Next safe action: {next_action}\n'
 data=atomic_commit(ROOT,before_bytes,history,s,event,handoff)
 result={'action':a.action,'state_revision':rev,'task_id':k,'task_status':status,'parent_verified':False,'state_sha256':sha(data)}
 create(ROOT,ev/('claim-result.json' if claim else 'state-result.json'),enc(result));print(json.dumps(result))
if __name__=='__main__':main()
