"""One reviewed fresh durable cluster; no listening server/service/install action."""
import base64,ctypes,hashlib,json,os,re,subprocess,secrets
from ctypes import wintypes
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.10/attempt-002'
NAMESPACE=Path(r'D:\PickRefereeData');BASE=NAMESPACE/'PostgreSQL18';DATA=BASE/'data';PRIVATE=BASE/'secrets'
STAGE=ROOT/'.tools/pg-first-start-003/stage';BIN=STAGE/'bin'
PS=Path(r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')
ENTROPY=b'pick_refree:postgres18:superuser:v1'
pending=False
phase='PRECHECK'
sequence=0
owned_pid=None
owned_returncode=None
def sha(b):return hashlib.sha256(b).hexdigest()
def safe(p):
 assert p.is_absolute() and '..' not in p.parts
 assert p.is_relative_to(ROOT) or p==NAMESPACE or p.is_relative_to(NAMESPACE)
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes & 0x400,'reparse path'
def read(p):safe(p);return p.read_bytes()
def load(p):return json.loads(read(p))
def create(p,b):
 safe(p)
 with p.open('xb') as f:f.write(b);f.flush();os.fsync(f.fileno())
def evidence(name,v):create(EV/name,(json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
def child(argv,cwd,env,timeout):
 global pending,sequence,owned_pid,owned_returncode
 sequence+=1
 p=subprocess.Popen(argv,cwd=cwd,env=env,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,creationflags=subprocess.CREATE_NO_WINDOW)
 pending=True;owned_pid=p.pid;owned_returncode=None
 evidence(f'native-start-{sequence:03}.json',{'phase':phase,'pid':p.pid,'argv':argv,'utc':datetime.now(timezone.utc).isoformat()})
 try:stdout,stderr=p.communicate(timeout=timeout)
 except subprocess.TimeoutExpired:
  pending=True
  evidence('pending.json',{'phase':phase,'pid':p.pid,'executable':argv[0],'owned_process_pending':True,'next_safe_action':'Preserve owned PID/private files/data; no retry or broad kill'})
  raise RuntimeError('Owned process pending')
 pending=False;owned_returncode=p.returncode
 evidence(f'native-exit-{sequence:03}.json',{'phase':phase,'pid':p.pid,'returncode':p.returncode,'stdout_sha256':sha(stdout),'stderr_sha256':sha(stderr),'utc':datetime.now(timezone.utc).isoformat()})
 return {'pid':p.pid,'returncode':p.returncode,'stdout':stdout.decode('utf-8',errors='replace').strip(),'stderr':stderr.decode('utf-8',errors='replace').strip()}

def dpapi(content,protect):
 class Blob(ctypes.Structure):
  _fields_=[('cbData',wintypes.DWORD),('pbData',ctypes.POINTER(ctypes.c_ubyte))]
 def blob(value):
  buffer=(ctypes.c_ubyte*len(value)).from_buffer_copy(value)
  return Blob(len(value),ctypes.cast(buffer,ctypes.POINTER(ctypes.c_ubyte))),buffer
 crypt=ctypes.WinDLL('crypt32',use_last_error=True);kernel=ctypes.WinDLL('kernel32',use_last_error=True)
 incoming,in_buffer=blob(content);entropy,entropy_buffer=blob(ENTROPY);outgoing=Blob()
 kernel.LocalFree.argtypes=[ctypes.c_void_p];kernel.LocalFree.restype=ctypes.c_void_p
 function=crypt.CryptProtectData if protect else crypt.CryptUnprotectData
 function.argtypes=[ctypes.POINTER(Blob),ctypes.c_void_p,ctypes.POINTER(Blob),ctypes.c_void_p,ctypes.c_void_p,wintypes.DWORD,ctypes.POINTER(Blob)]
 function.restype=wintypes.BOOL
 if not function(ctypes.byref(incoming),None,ctypes.byref(entropy),None,None,1,ctypes.byref(outgoing)):
  raise OSError(ctypes.get_last_error(),'DPAPI operation failed')
 try:return ctypes.string_at(outgoing.pbData,outgoing.cbData)
 finally:
  if outgoing.pbData:
   ctypes.memset(outgoing.pbData,0,outgoing.cbData)
   kernel.LocalFree(ctypes.cast(outgoing.pbData,ctypes.c_void_p))
  ctypes.memset(in_buffer,0,len(content));ctypes.memset(entropy_buffer,0,len(ENTROPY))
def main():
 global phase
 assert Path.cwd()==ROOT
 safe(EV)
 for name in ('preparation-result.json','failure.json','pending.json'):assert not (EV/name).exists(),'Prior execution artifacts; reconcile'
 assert not list(EV.glob('native-*.json')),'Prior native receipt; reconcile before any process'
 assert not (BASE/'preparation/attempt-002').exists(),'Prior private attempt; reconcile'
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_PRECLUSTER_A02_EXECUTION_ONLY'
 for pin in approval['fingerprints']:assert sha(read(ROOT/pin['path']))==pin['sha256']
 state=load(ROOT/'docs/task-status.json')
 assert state['state_revision']==158 and state['tasks']['T-04.10']['status']=='IN_PROGRESS'
 assert state['tasks']['T-04.10']['attempt_id']=='T-04.10-A02'
 assert all(state['tasks'][k]['status']=='VERIFIED' for k in ('T-04.6','T-04.8','T-04.9'))
 assert state['tasks']['T-04.7']['status']=='FAILED'
 for directory in (NAMESPACE,BASE,DATA,PRIVATE):safe(directory);assert directory.is_dir()
 assert not list(DATA.iterdir()),'Data must remain exactly EMPTY'
 assert sha(read(PRIVATE/'superuser.dpapi'))=='7a31654ab1840bf75cc88e852d28645a05e08f2dd9fa66daaa0d3fe35629e0e9'
 observation_path=ROOT/'docs/verification/T-04.7/reconcile-001/observation.json';observed=load(observation_path)
 assert load(ROOT/'docs/verification/T-04.7/reconcile-001/output-review-001.json')['observation_sha256']==sha(read(observation_path))
 version_path=ROOT/'docs/verification/T-04.9/version-report.json';version=load(version_path)
 vreview=load(ROOT/'docs/verification/T-04.9/output-review-001.json')
 assert vreview['result']=='APPROVED_VERSION_OUTPUT_ONLY' and vreview['version_report_sha256']==sha(read(version_path))
 assert version['result']=='TEMP_VERSION_PROBES_PASSED_NOT_DEPLOYED'
 assert sha(PS.read_bytes())=='60c9b29843624dd8af6b6a7b26147753be6aeef65098b9a503cc50850afe410f'
 installer=ROOT/'.tools/downloads/postgresql-18.6-5-windows-x64.exe'
 assert sha(read(installer))=='227e2bc08091b4c2b8338c7d61b11d057f895711480b006f90bfcfcd2410a58a'
 expected={entry['path'].replace('\\','/').lower():entry for entry in observed['stage_inventory']}
 actual=set()
 phase='FULL_STAGE_HASH'
 for current,dirs,files in os.walk(STAGE,followlinks=False):
  current=Path(current);safe(current)
  for name in dirs:safe(current/name)
  for name in files:
   path=current/name;safe(path);relative=path.relative_to(STAGE).as_posix().lower()
   assert relative in expected and path.stat().st_size==expected[relative]['bytes'],'Stage file set/size drift'
   assert sha(read(path))==expected[relative]['sha256'],'Stage content drift'
   actual.add(relative)
 assert actual==expected.keys(),'Stage incomplete'
 env={k:v for k,v in os.environ.items() if k.upper() in {'SYSTEMROOT','WINDIR','TEMP','TMP','COMSPEC','USERPROFILE','APPDATA','LOCALAPPDATA'}}
 env['PATH']=str(BIN)+os.pathsep+r'C:\Windows\System32';env['LC_ALL']='C'
 signature_command=r"$ErrorActionPreference='Stop';$s=Get-AuthenticodeSignature -LiteralPath 'D:\Projects\pick_refree\.tools\downloads\postgresql-18.6-5-windows-x64.exe';[pscustomobject]@{status=[string]$s.Status;thumbprint=$s.SignerCertificate.Thumbprint}|ConvertTo-Json -Compress"
 signature_probe=child([str(PS),'-NoProfile','-Command',signature_command],ROOT,env,60)
 assert signature_probe['returncode']==0
 signature=json.loads(signature_probe['stdout'])
 assert signature['status']=='Valid' and signature['thumbprint']=='7BEDD1269FCCF7A5D95F18274750B79893C06C70'
 acl_path=ROOT/'docs/verification/T-04.10/acl.ps1'
 def acl(mode,timeout=120):
  assert sha(read(acl_path))==next(p['sha256'] for p in approval['fingerprints'] if p['path']=='docs/verification/T-04.10/acl.ps1')
  command=r"& ([scriptblock]::Create([IO.File]::ReadAllText('D:\Projects\pick_refree\docs\verification\T-04.10\acl.ps1'))) -Mode "+mode
  result=child([str(PS),'-NoProfile','-Command',command],ROOT,env,timeout)
  assert result['returncode']==0,'ACL/preflight helper failed'
  return json.loads(result['stdout'])
 phase='HOST_PREFLIGHT'
 preflight_path=EV/'preflight-existing.ps1'
 preflight_probe=child([str(PS),'-NoProfile','-Command',r"& ([scriptblock]::Create([IO.File]::ReadAllText('D:\Projects\pick_refree\docs\verification\T-04.10\attempt-002\preflight-existing.ps1')))"],ROOT,env,120)
 assert preflight_probe['returncode']==0,'Existing host preflight failed'
 preflight=json.loads(preflight_probe['stdout']);assert preflight['result']=='EXACT_EMPTY_EXISTING_PREFLIGHT_PASS' 
 phase='OPTION_HELP'
 help_result=child([str(BIN/'initdb.exe'),'--help'],BIN,env,15)
 assert help_result['returncode']==0
 for option in ('--builtin-locale','--locale-provider','--pwfile','--auth','--username','--set','--no-clean','--no-instructions'):assert option in help_result['stdout'],'Missing required initdb option'
 controldata_version=child([str(BIN/'pg_controldata.exe'),'--version'],BIN,env,15)
 assert controldata_version['returncode']==0 and '(PostgreSQL) 18.6' in controldata_version['stdout']
 phase='PRIVATE_SECRET_IN_MEMORY_CHECK'
 cipher=read(PRIVATE/'superuser.dpapi');secret=dpapi(cipher,False);pwfile=PRIVATE/'initdb.pw';password_file=read(pwfile)
 assert len(secret)==64 and len(password_file)==65 and secrets.compare_digest(password_file,secret+b'\n'),'Protected secret mismatch'
 secret=None;cipher=None;password_file=None
 assert not list(DATA.iterdir()),'Data changed before initdb'
 private_logs=BASE/'preparation/attempt-002';safe(private_logs);private_logs.mkdir()
 arguments=['--username=postgres','--auth=scram-sha-256','--encoding=UTF8','--locale-provider=builtin','--locale=C','--builtin-locale=C.UTF-8','--no-clean','--no-instructions','--pgdata='+str(DATA),'--pwfile='+str(pwfile),'-c','listen_addresses=127.0.0.1,::1','-c','port=5432','-c','timezone=UTC','-c','password_encryption=scram-sha-256']
 phase='INITDB'
 initialized=child([str(BIN/'initdb.exe'),*arguments],BIN,env,300)
 # Native messages never include the pwfile contents; retain private diagnostic bytes only.
 create(private_logs/'initdb.stdout.txt',initialized['stdout'].encode('utf-8'))
 create(private_logs/'initdb.stderr.txt',initialized['stderr'].encode('utf-8'))
 assert initialized['returncode']==0,'initdb failed; preserve data'
 phase='DATA_ACL';applied=acl('ApplyData',180)
 assert applied['result']=='DATA_ACL_APPLIED'
 phase='CONFIG_VERIFICATION'
 assert read(DATA/'PG_VERSION').decode().strip()=='18'
 effective={}
 for setting,expected_value in [('listen_addresses','127.0.0.1,::1'),('port','5432'),('timezone','UTC'),('password_encryption','scram-sha-256')]:
  probe=child([str(BIN/'postgres.exe'),'-D',str(DATA),'-C',setting],BIN,env,15)
  assert probe['returncode']==0 and probe['stdout']==expected_value,'Unexpected effective configuration'
  effective[setting]=probe['stdout']
 hba=read(DATA/'pg_hba.conf').decode('utf-8')
 records=[line.split('#',1)[0].strip() for line in hba.splitlines() if line.split('#',1)[0].strip()]
 assert records and all(re.fullmatch(r'(?:local\s+(?:all|replication)\s+all\s+scram-sha-256|host\s+(?:all|replication)\s+all\s+(?:127\.0\.0\.1/32|::1/128)\s+scram-sha-256)',record) for record in records),'Unexpected HBA/include/auth scope'
 control=child([str(BIN/'pg_controldata.exe'),str(DATA)],BIN,env,15)
 assert control['returncode']==0 and re.search(r'Database cluster state:\s+shut down(?:\s|$)',control['stdout']),'Cluster not cleanly shut down'
 phase='REMOVE_EXACT_PLAINTEXT'
 safe(pwfile);assert pwfile==Path(r'D:\PickRefereeData\PostgreSQL18\secrets\initdb.pw')
 pwfile.unlink();assert not pwfile.exists()
 phase='FINAL_ACL_AND_LISTENER';verified=acl('Verify',180)
 assert verified['result']=='ACL_AND_NO_LISTENER_VERIFIED'
 report={'task_id':'T-04.10','attempt_id':'T-04.10-A02','observed_at_utc':datetime.now(timezone.utc).isoformat().replace('+00:00','Z'),'result':'PREPARED_CLUSTER_NOT_STARTED_NOT_INSTALLED','durable_data_path':str(DATA),'secret_store_path':str(PRIVATE/'superuser.dpapi'),'secret_format':'CurrentUser DPAPI raw ciphertext; CRYPTPROTECT_UI_FORBIDDEN; entropy pick_refree:postgres18:superuser:v1','fresh_installer_signature':signature,'verified_stage_file_count':len(actual),'preflight':preflight,'initdb_pid':initialized['pid'],'initdb_returncode':initialized['returncode'],'initdb_arguments':arguments,'effective_config':effective,'pg_version':'18','hba_records':records,'postgresql_conf_sha256':sha(read(DATA/'postgresql.conf')),'pg_hba_conf_sha256':sha(read(DATA/'pg_hba.conf')),'pg_control_sha256':sha(read(DATA/'global/pg_control')),'control_state':'shut down','acl_result':verified,'data_acl_entries':applied['entries'],'dpapi_roundtrip':True,'existing_secret_compared_in_memory':True,'cipher_sha256':sha(read(PRIVATE/'superuser.dpapi')),'plaintext_pwfile_removed':True,'listening_server_started':False,'service_installed':False,'full_installer_run':False,'original_T047_verified':False,'limits':['initdb standalone bootstrap only; no multiuser listener/service','Static D-root and explicit NetworkService data ACL validated; actual service-token access remains post-install gate','Actual existing-cluster GUI recognition and full installer/first-start still pending; no parent VERIFIED']}
 evidence('preparation-result.json',report)
 phase='DONE';print(json.dumps({'result':report['result'],'report_sha256':sha(read(EV/'preparation-result.json')),'data_path':str(DATA)}))
if __name__=='__main__':
 try:main()
 except Exception as exc:
  # Never include exception values or native output in public failure evidence.
  if EV.exists() and not (EV/'failure.json').exists():
   evidence('failure.json',{'task_id':'T-04.10','attempt_id':'T-04.10-A02','phase':phase,'error_type':type(exc).__name__,'owned_process_pending':pending,'last_owned_pid':owned_pid,'last_owned_returncode':owned_returncode,'durable_path_exists':BASE.exists(),'private_pwfile_may_remain':(PRIVATE/'initdb.pw').exists(),'next_safe_action':'Preserve partial data/private artifacts and any owned PID; do not retry, reset, delete data, or start server'})
  print(json.dumps({'result':'STOPPED_FAILURE','phase':phase,'error_type':type(exc).__name__,'pending':pending}))
  raise SystemExit(3 if pending else 1)
