"""Synthetic metadata failure guards; never touches project ledger or external runtime."""
import copy,json,runpy,tempfile,unittest
from pathlib import Path
from unittest.mock import patch
H=runpy.run_path(str(Path(__file__).with_name('coordinate-unit.py')))
class Guards(unittest.TestCase):
 def descriptor(self):return {'task_id':'T-04.12','attempt_id':'T-04.12-A01','manifest_ref':'contracts/task-manifests/T-04.12.json','manifest_review_ref':'docs/verification/T-04.12/manifest-review-001.json','claim_from_revision':163,'output_refs':['docs/verification/T-04.12/result.json'],'claim_state_sha256':'a'*64,'parent_before_sha256':'b'*64,'parent_after_sha256':'c'*64}
 def baseline(self):
  event={'event_id':'e1','previous_state_revision':0,'state_revision':1};s={'state_revision':1,'last_transition':event};return s,(json.dumps(event)+'\n').encode()
 def test_valid_history(self):s,b=self.baseline();H['check_history'](s,b)
 def test_torn_history_rejected(self):
  s,b=self.baseline()
  with self.assertRaises(AssertionError):H['check_history'](s,b[:-1])
 def test_history_ahead_rejected(self):
  s,b=self.baseline();b+=(json.dumps({'event_id':'e2','previous_state_revision':1,'state_revision':2})+'\n').encode()
  with self.assertRaises(AssertionError):H['check_history'](s,b)
 def test_history_event_mismatch_rejected(self):
  s,b=self.baseline();s['last_transition']={'event_id':'other','previous_state_revision':0,'state_revision':1}
  with self.assertRaises(AssertionError):H['check_history'](s,b)
 def test_wrong_previous_revision_rejected(self):
  s,b=self.baseline();s['last_transition']['previous_state_revision']=9;b=(json.dumps(s['last_transition'])+'\n').encode()
  with self.assertRaises(AssertionError):H['check_history'](s,b)
 def test_stale_revision_or_hash_rejected(self):
  s,b=self.baseline();data=H['enc'](s)
  with self.assertRaises(AssertionError):H['check_cas'](s,data,2,H['sha'](data))
  with self.assertRaises(AssertionError):H['check_cas'](s,data,1,'0'*64)
 def test_scope_rejects_other_root_and_traversal(self):
  for key,value in [('task_id','T-05'),('task_id','T-04.999'),('manifest_ref','plan.md'),('output_refs',['docs/verification/T-04.12/../../task-status.json'])]:
   d=self.descriptor();d[key]=value
   with self.assertRaises(AssertionError):H['check_descriptor'](d)
  H['check_descriptor'](self.descriptor())
 def test_dag_cycle_rejected(self):
  with self.assertRaises(AssertionError):H['dag']({'a':{'depends_on':['b']},'b':{'depends_on':['a']}})
 def test_standard_json_preserves_values(self):
  v={'string':'abc','empty':[],'single':[None],'nullable':None,'bool':True,'number':3,'unicode':'\u0111\u01b0\u1eddng'};self.assertEqual(json.loads(H['enc'](v)),v)
 def test_atomic_commit_success(self):
  with tempfile.TemporaryDirectory(prefix='t04-metadata-test-',dir=Path(__file__).parent.parent/'T-04.12') as name:
   root=Path(name);(root/'docs').mkdir();s,b=self.baseline();old=H['enc'](s);(root/'docs/task-status.json').write_bytes(old);(root/'docs/task-history.jsonl').write_bytes(b);(root/'docs/handoff.md').write_text('old')
   event={'event_id':'e2','previous_state_revision':1,'state_revision':2};new={'state_revision':2,'last_transition':event};data=H['atomic_commit'](root,old,b,new,event,'new')
   self.assertEqual((root/'docs/task-status.json').read_bytes(),data);H['check_history'](new,(root/'docs/task-history.jsonl').read_bytes());self.assertEqual((root/'docs/handoff.md').read_text(),'new')
 def test_replace_failure_does_not_append_audit_or_handoff(self):
  with tempfile.TemporaryDirectory(prefix='t04-metadata-test-',dir=Path(__file__).parent.parent/'T-04.12') as name:
   root=Path(name);(root/'docs').mkdir();s,b=self.baseline();old=H['enc'](s);(root/'docs/task-status.json').write_bytes(old);(root/'docs/task-history.jsonl').write_bytes(b);(root/'docs/handoff.md').write_text('old');event={'event_id':'e2','previous_state_revision':1,'state_revision':2};new={'state_revision':2,'last_transition':event}
   with patch.object(H['os'],'replace',side_effect=OSError('synthetic replace failure')):
    with self.assertRaises(OSError):H['atomic_commit'](root,old,b,new,event,'new')
   self.assertEqual((root/'docs/task-status.json').read_bytes(),old);self.assertEqual((root/'docs/task-history.jsonl').read_bytes(),b);self.assertEqual((root/'docs/handoff.md').read_text(),'old')
 def test_readback_failure_stops_audit_and_handoff(self):
  with tempfile.TemporaryDirectory(prefix='t04-metadata-test-',dir=Path(__file__).parent.parent/'T-04.12') as name:
   root=Path(name);(root/'docs').mkdir();s,b=self.baseline();old=H['enc'](s);sp=root/'docs/task-status.json';sp.write_bytes(old);(root/'docs/task-history.jsonl').write_bytes(b);(root/'docs/handoff.md').write_text('old');event={'event_id':'e2','previous_state_revision':1,'state_revision':2};new={'state_revision':2,'last_transition':event};original=Path.read_bytes;count=0
   def guarded(path):
    nonlocal count
    if path==sp:
     count+=1
     if count>=3:return b'synthetic readback mismatch'
    return original(path)
   with patch.object(Path,'read_bytes',guarded):
    with self.assertRaises(AssertionError):H['atomic_commit'](root,old,b,new,event,'new')
   self.assertEqual(json.loads(sp.read_bytes()),new);self.assertEqual((root/'docs/task-history.jsonl').read_bytes(),b);self.assertEqual((root/'docs/handoff.md').read_text(),'old')
if __name__=='__main__':unittest.main(verbosity=2)
