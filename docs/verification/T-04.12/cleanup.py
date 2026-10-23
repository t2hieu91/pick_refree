"""Delete only the reviewed temporary pwfile after current read-only authentication proof."""
import hashlib,json,os,runpy,secrets,subprocess
from pathlib import Path
from datetime import datetime,timezone
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.12';PRIVATE=Path(r'D:\PickRefereeData\PostgreSQL18\secrets');PW=PRIVATE/'initdb.pw';CIPHER=PRIVATE/'superuser.dpapi';PS=Path(r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')
phase='PREFLIGHT';deleted=False

def sha(b):return hashlib.sha256(b).hexdigest()
def safe(p):
 assert p.is_absolute() and '..' not in p.parts
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes&0x400

def load(p):safe(p);return json.loads(p.read_bytes())
def evidence(name,v):
 p=EV/name;safe(p)
 with p.open('xb') as f:f.write((json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode());f.flush();os.fsync(f.fileno())

def main():
 global phase,deleted
 assert Path.cwd()==ROOT
 assert not any((EV/n).exists() for n in ('result.json','failure.json','deletion-intent.json','native-start-001.json'))
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_EXACT_TEMPORARY_PWFILE_CLEANUP_ONLY'
 for v in approval['fingerprints']:safe(ROOT/v['path']);assert sha((ROOT/v['path']).read_bytes())==v['sha256']
 state=load(ROOT/'docs/task-status.json');assert state['tasks']['T-04.12']['status']=='IN_PROGRESS' and state['tasks']['T-04.11']['status']=='VERIFIED'
 obs=load(ROOT/'docs/verification/T-04.11/attempt-002/observation.json');out=load(ROOT/'docs/verification/T-04.11/attempt-002/output-review-001.json')
 assert out['result']=='APPROVED_READONLY_POSTMANUAL_OUTPUT_ONLY' and out['observation_sha256']==sha((ROOT/'docs/verification/T-04.11/attempt-002/observation.json').read_bytes())
 assert len(obs['sql'])==2 and all(v['result']['transaction_read_only']=='on' and v['result']['superuser_scram_verifier'] for v in obs['sql'])
 for p in (PRIVATE,PW,CIPHER):safe(p)
 assert PW==Path(r'D:\PickRefereeData\PostgreSQL18\secrets\initdb.pw') and PW.is_file() and PW.stat().st_size==65
 assert {p.name for p in PRIVATE.iterdir()}=={'initdb.pw','superuser.dpapi'}
 assert sha(PS.read_bytes())=='60c9b29843624dd8af6b6a7b26147753be6aeef65098b9a503cc50850afe410f'
 phase='ACL_AND_PROCESS_READONLY'
 command='$ErrorActionPreference=\'Stop\';$me=[Security.Principal.WindowsIdentity]::GetCurrent().User.Value;$allowed=@($me,\'S-1-5-18\',\'S-1-5-32-544\');foreach($p in @(\'D:\\PickRefereeData\\PostgreSQL18\\secrets\',\'D:\\PickRefereeData\\PostgreSQL18\\secrets\\initdb.pw\',\'D:\\PickRefereeData\\PostgreSQL18\\secrets\\superuser.dpapi\')){$a=Get-Acl -LiteralPath $p;if($a.GetOwner([Security.Principal.SecurityIdentifier]).Value-ne $me){throw \'Unexpected owner\'};if($p.EndsWith(\'secrets\') -and -not $a.AreAccessRulesProtected){throw \'Private directory not protected\'};$rules=@($a.GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier]));if($rules.Count-ne 3){throw \'Unexpected private rules\'};$actualSids=@($rules|ForEach-Object{$_.IdentityReference.Value}|Sort-Object);if(($actualSids-join \'|\')-ne (@($allowed|Sort-Object)-join \'|\')){throw \'Private SID set mismatch\'};$inherit=if($p.EndsWith(\'secrets\')){3}else{0};foreach($r in $rules){if($r.IdentityReference.Value-notin $allowed -or $r.AccessControlType-ne \'Allow\' -or [int]$r.FileSystemRights-ne 2032127 -or [int]$r.InheritanceFlags-ne $inherit -or [int]$r.PropagationFlags-ne 0){throw \'Unexpected private access\'}}};if(@(Get-CimInstance Win32_Process -Filter "Name=\'initdb.exe\'").Count){throw \'Initdb running\'};@{restricted_private_acl=$true;no_initdb_process=$true}|ConvertTo-Json -Compress'
 env={k:v for k,v in os.environ.items() if k.upper() in {'SYSTEMROOT','WINDIR','TEMP','TMP','COMSPEC','USERPROFILE','APPDATA','LOCALAPPDATA'}}
 p=subprocess.Popen([str(PS),'-NoProfile','-Command',command],cwd=ROOT,env=env,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,creationflags=subprocess.CREATE_NO_WINDOW)
 evidence('native-start-001.json',{'phase':phase,'pid':p.pid,'executable':str(PS),'no_secret_arguments':True})
 try:stdout,stderr=p.communicate(timeout=30)
 except Exception:
  evidence('pending.json',{'pid':p.pid,'phase':phase,'next_action':'Reconcile owned diagnostic process; no delete or retry'});raise
 evidence('native-exit-001.json',{'phase':phase,'pid':p.pid,'returncode':p.returncode,'stdout_sha256':sha(stdout),'stderr_sha256':sha(stderr)})
 assert p.returncode==0;acl=json.loads(stdout)
 phase='SECRET_COMPARE_MEMORY_ONLY'
 cipher=CIPHER.read_bytes();assert len(cipher)==294 and sha(cipher)=='7a31654ab1840bf75cc88e852d28645a05e08f2dd9fa66daaa0d3fe35629e0e9'
 before=PW.stat();plain=PW.read_bytes();secret=runpy.run_path(str(ROOT/'docs/verification/T-04.10/runner.py'))['dpapi'](cipher,False)
 assert len(plain)==65 and len(secret)==64 and secrets.compare_digest(plain,secret+b'\n')
 plain=None;secret=None
 safe(PW);after=PW.stat();assert (before.st_dev,before.st_ino,before.st_size,before.st_mtime_ns)==(after.st_dev,after.st_ino,after.st_size,after.st_mtime_ns)
 evidence('deletion-intent.json',{'task_id':'T-04.12','path':str(PW),'private_acl_checked':True,'secret_compared_in_memory':True,'no_initdb_running':True,'cipher_unchanged':True,'only_exact_file_delete_authorized':True})
 phase='DELETE_EXACT_TEMPORARY_FILE'
 safe(PW);final=PW.stat();assert (before.st_dev,before.st_ino,before.st_size,before.st_mtime_ns)==(final.st_dev,final.st_ino,final.st_size,final.st_mtime_ns)
 assert CIPHER.read_bytes()==cipher
 PW.unlink();deleted=True
 assert not PW.exists() and CIPHER.read_bytes()==cipher
 evidence('result.json',{'task_id':'T-04.12','result':'EXACT_TEMPORARY_PWFILE_REMOVED','observed_at_utc':datetime.now(timezone.utc).isoformat(),'plaintext_removed':True,'protected_cipher_unchanged':True,'cipher_bytes':294,'secret_compared_in_memory':True,'private_acl_readonly_result':acl,'other_external_mutations':False,'no_update_upgrade':True})
 print(json.dumps({'result':'EXACT_TEMPORARY_PWFILE_REMOVED'}))
if __name__=='__main__':
 try:main()
 except Exception as e:
  if not (EV/'failure.json').exists():evidence('failure.json',{'phase':phase,'error_type':type(e).__name__,'exact_file_delete_completed':deleted,'pwfile_exists':PW.exists(),'next_action':'Preserve cipher and receipts; reconcile; never recreate private plaintext or blindly retry'})
  print(json.dumps({'result':'STOPPED_FAILURE','phase':phase}));raise SystemExit(1)
