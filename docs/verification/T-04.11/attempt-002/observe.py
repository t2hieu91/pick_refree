"""Observe only existing manually installed PostgreSQL; never repair/install/update."""
import hashlib,json,os,runpy,subprocess
from pathlib import Path
from datetime import datetime,timezone
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.11/attempt-002';BASE=Path(r'D:\PickRefereeData\PostgreSQL18');DATA=BASE/'data';PS=Path(r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')
def sha(b):return hashlib.sha256(b).hexdigest()
def safe(p):
 assert p.is_absolute() and '..' not in p.parts
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes&0x400,'Reparse path'
def read(p):
 safe(p);return p.read_bytes()
def emit(name,value):
 p=EV/name;safe(p);assert not p.exists()
 with p.open('xb') as f:f.write((json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode());f.flush();os.fsync(f.fileno())
def main():
 assert Path.cwd()==ROOT
 assert not any((EV/n).exists() for n in ('observation.json','failure.json','pending.json'))
 assert not list(EV.glob('native-*.json')),'Prior execution; reconcile'
 approval=json.loads(read(EV/'manifest-review-001.json'));assert approval['result']=='APPROVED_READONLY_POSTMANUAL_ASSESSMENT_ONLY'
 for p in approval['fingerprints']:assert sha(read(ROOT/p['path']))==p['sha256']
 state=json.loads(read(ROOT/'docs/task-status.json'));assert state['state_revision']==162 and state['tasks']['T-04.11']['status']=='IN_PROGRESS' and state['tasks']['T-04.11']['attempt_id']=='T-04.11-A02' and state['tasks']['T-04.10']['status']=='FAILED'
 assert sha(read(PS))=='60c9b29843624dd8af6b6a7b26147753be6aeef65098b9a503cc50850afe410f'
 sequence=0
 env={k:v for k,v in os.environ.items() if k.upper() in {'SYSTEMROOT','WINDIR','TEMP','TMP','COMSPEC','USERPROFILE','APPDATA','LOCALAPPDATA'}}
 def child(argv,phase,childenv=None,timeout=60):
  nonlocal sequence
  sequence+=1
  p=subprocess.Popen(argv,cwd=ROOT,env=env if childenv is None else childenv,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,creationflags=subprocess.CREATE_NO_WINDOW)
  try:
   emit(f'native-start-{sequence:03}.json',{'phase':phase,'pid':p.pid,'argv':argv})
   out,err=p.communicate(timeout=timeout)
  except Exception:
   emit('pending.json',{'phase':phase,'pid':p.pid,'next_action':'Reconcile owned process; do not rerun or broadly kill'})
   raise
  emit(f'native-exit-{sequence:03}.json',{'phase':phase,'pid':p.pid,'returncode':p.returncode,'stdout_sha256':sha(out),'stderr_sha256':sha(err)})
  assert p.returncode==0,'Read-only child failed; no repair'
  return out.decode('utf-8',errors='strict').strip()
 helper=ROOT/'docs/verification/T-04.11/host-readonly.ps1'
 command=r"$ErrorActionPreference='Stop';foreach($scope in Get-ExecutionPolicy -List){if([string]$scope.ExecutionPolicy-ne 'Undefined'){throw 'Configured policy; no command-source mode'}};& ([scriptblock]::Create([IO.File]::ReadAllText('D:\Projects\pick_refree\docs\verification\T-04.11\host-readonly.ps1')))"
 host=json.loads(child([str(PS),'-NoProfile','-Command',command],'HOST_READONLY_COMMAND_SOURCE',timeout=180))
 assert not host['old_owned_runners'],'Old runner must be reconciled'
 installed=Path(r'C:\Program Files\PostgreSQL\18\bin');stage=ROOT/'.tools/pg-first-start-003/stage/bin'
 observation=json.loads(read(ROOT/'docs/verification/T-04.7/reconcile-001/observation.json'))
 expected={v['path'][4:].lower():v for v in observation['stage_inventory'] if v['path'].replace('\\','/').lower().startswith('bin/')}
 assert len(expected)==69
 binaries=[]
 for folder in (installed,stage):
  safe(folder);actual=set()
  for path in folder.iterdir():
   safe(path);assert path.is_file(),'Unexpected bin directory'
   name=path.name.lower();assert name in expected and path.stat().st_size==expected[name]['bytes']
   digest=sha(read(path));assert digest==expected[name]['sha256'],'Installed/staged binary drift from pinned inventory'
   actual.add(name)
   if folder==installed:binaries.append({'name':name,'sha256':digest,'matches_reviewed_stage_inventory':True})
  assert actual==expected.keys(),'Bin file set drift'
 conf=read(DATA/'postgresql.conf');hba=read(DATA/'pg_hba.conf');auto=read(DATA/'postgresql.auto.conf')
 cipher=read(BASE/'secrets/superuser.dpapi');assert sha(cipher)=='7a31654ab1840bf75cc88e852d28645a05e08f2dd9fa66daaa0d3fe35629e0e9'
 original=ROOT/'docs/verification/T-04.10/runner.py';secret=runpy.run_path(str(original))['dpapi'](cipher,False);assert len(secret)==64
 sql="""SELECT json_build_object('server_version',current_setting('server_version'),'server_version_num',current_setting('server_version_num'),'current_user',current_user,'database',current_database(),'server_address',inet_server_addr(),'server_port',inet_server_port(),'transaction_read_only',current_setting('transaction_read_only'),'listen_addresses',current_setting('listen_addresses'),'timezone',current_setting('TimeZone'),'password_encryption',current_setting('password_encryption'),'data_directory',current_setting('data_directory'),'config_file',current_setting('config_file'),'hba_file',current_setting('hba_file'),'postmaster_start',pg_postmaster_start_time(),'backend_pid',pg_backend_pid(),'superuser_scram_verifier',(SELECT rolpassword LIKE 'SCRAM-SHA-256$%' FROM pg_authid WHERE rolname='postgres'),'hba_errors',(SELECT count(*) FROM pg_hba_file_rules WHERE error IS NOT NULL),'hba_rules',(SELECT json_agg(json_build_object('type',type,'database',database,'user_name',user_name,'address',address,'netmask',netmask,'auth_method',auth_method,'option_count',cardinality(options),'has_error',error IS NOT NULL)) FROM pg_hba_file_rules),'databases',(SELECT json_agg(json_build_object('name',datname,'encoding',pg_encoding_to_char(encoding),'provider',datlocprovider,'locale',datlocale,'collate',datcollate,'ctype',datctype)) FROM pg_database));"""
 sqlenv=dict(env);sqlenv.update(PGPASSWORD=secret.decode('ascii'),PGCONNECT_TIMEOUT='5',PGOPTIONS='-c default_transaction_read_only=on -c statement_timeout=10000',PGAPPNAME='T04_postmanual_readonly');secret=None;queries=[]
 try:
  for address in ('127.0.0.1','::1'):
   value=json.loads(child([str(installed/'psql.exe'),'-X','-w','-h',address,'-p','5432','-U','postgres','-d','postgres','-A','-t','-v','ON_ERROR_STOP=1','-c',sql],'READONLY_SQL_'+address,sqlenv,20));queries.append({'endpoint':address,'result':value})
 finally:sqlenv.pop('PGPASSWORD',None)
 emit('observation.json',{'task_id':'T-04.11','attempt_id':'T-04.11-A02','observed_at_utc':datetime.now(timezone.utc).isoformat(),'result':'READONLY_POSTMANUAL_OBSERVATION_NOT_ACCEPTANCE','host':host,'binaries':binaries,'sql':queries,'config_hashes':{'postgresql.conf':sha(conf),'pg_hba.conf':sha(hba),'postgresql.auto.conf':sha(auto)},'pg_version':read(DATA/'PG_VERSION').decode().strip(),'hba_active_record_count':len([v for v in hba.decode().splitlines() if v.strip() and not v.lstrip().startswith('#')]),'dpapi_authentication_used_without_disclosure':True,'private_pwfile_present':(BASE/'secrets/initdb.pw').exists(),'historical_first_start_loopback_proven':False,'old_T047_A03_exit_still_unknown':True,'old_T0410_A02_failed_preserved':True,'mutations':['New immutable workspace assessment evidence only; SQL may append ordinary server connection/statistics logs'],'not_performed':['No update/upgrade/download/install/restore','No restart/service/config/ACL/account/secret/data mutation','No original runner retry','No parent acceptance or historical-first-start claim']})
 print(json.dumps({'result':'OBSERVATION_COMPLETE','observation_sha256':sha(read(EV/'observation.json'))}))
if __name__=='__main__':
 try:main()
 except Exception as e:
  if not (EV/'failure.json').exists():emit('failure.json',{'error_type':type(e).__name__,'next_action':'Preserve receipts; reconcile failure; no blind retry/repair'})
  print(json.dumps({'result':'STOPPED_FAILURE','error_type':type(e).__name__}));raise SystemExit(1)
