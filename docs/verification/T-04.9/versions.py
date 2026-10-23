"""Only --version on six pinned staged tools; no installation or cluster actions."""
import hashlib,json,os,re,subprocess
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.9';STAGE=ROOT/'.tools/pg-first-start-003/stage';BIN=STAGE/'bin'
def sha(b):return hashlib.sha256(b).hexdigest()
def safe(p):
 assert p.is_absolute() and p.is_relative_to(ROOT)
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes & 0x400,'reparse path'
def load(p):safe(p);return json.loads(p.read_bytes())
def create(name,v):
 p=EV/name;safe(p)
 with p.open('xb') as f:f.write((json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode());f.flush();os.fsync(f.fileno())
def child(argv,cwd,env,timeout):
 p=subprocess.Popen(argv,cwd=cwd,env=env,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,creationflags=subprocess.CREATE_NO_WINDOW)
 try:out,err=p.communicate(timeout=timeout)
 except subprocess.TimeoutExpired:
  create('pending.json',{'task_id':'T-04.9','pid':p.pid,'executable':argv[0],'arguments':argv[1:],'reason':'Owned diagnostic process exceeded timeout; no retry or broad kill','utc':datetime.now(timezone.utc).isoformat()})
  raise RuntimeError('Owned diagnostic process pending; preserve PID')
 return {'pid':p.pid,'returncode':p.returncode,'stdout':out.decode('utf-8',errors='replace').strip(),'stderr':err.decode('utf-8',errors='replace').strip()}
def main():
 assert Path.cwd()==ROOT
 safe(EV);safe(BIN)
 for name in ('version-report.json','failure.json','pending.json'):assert not (EV/name).exists(),'previous run exists; reconcile'
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_VERSION_PROBES_ONLY'
 for pin in approval['fingerprints']:
  p=ROOT/pin['path'];safe(p);assert sha(p.read_bytes())==pin['sha256']
 state=load(ROOT/'docs/task-status.json')
 assert state['tasks']['T-04.9']['status']=='IN_PROGRESS'
 assert all(state['tasks'][k]['status']=='VERIFIED' for k in ('T-04.6','T-04.8'))
 assert state['tasks']['T-04.7']['status']=='FAILED'
 observation_path=ROOT/'docs/verification/T-04.7/reconcile-001/observation.json'
 observation=load(observation_path);review=load(ROOT/'docs/verification/T-04.7/reconcile-001/output-review-001.json')
 assert review['result']=='APPROVED_RECONCILIATION_ONLY' and review['observation_sha256']==sha(observation_path.read_bytes())
 assert observation['host_state_equal'] and not observation['related_processes'] and not observation['discovery_skipped_paths']
 assessment_path=ROOT/'docs/verification/T-04.8/assessment.json';assessment=load(assessment_path)
 assessed=load(ROOT/'docs/verification/T-04.8/output-review-001.json')
 assert assessed['result']=='APPROVED_ASSESSMENT_OUTPUT_ONLY' and assessed['assessment_sha256']==sha(assessment_path.read_bytes())
 assert not assessment['operational_use_authorized']
 installer=load(ROOT/'docs/postgres-installer.json');installer_path=Path(installer['installer_path']);safe(installer_path)
 assert sha(installer_path.read_bytes())==installer['sha256']=='227e2bc08091b4c2b8338c7d61b11d057f895711480b006f90bfcfcd2410a58a'
 expected={e['path'].replace('\\','/').lower():e for e in observation['stage_inventory'] if e['path'].replace('\\','/').lower().startswith('bin/')}
 actual={}
 for current,dirs,files in os.walk(BIN,followlinks=False):
  directory=Path(current);safe(directory)
  for name in dirs:safe(directory/name)
  for name in files:
   p=directory/name;safe(p);relative=p.relative_to(STAGE).as_posix().lower()
   assert relative in expected,'unexpected executable/DLL/file'
   assert p.stat().st_size==expected[relative]['bytes'] and sha(p.read_bytes())==expected[relative]['sha256'],'staged file drift'
   actual[relative]=expected[relative]['sha256']
 assert actual.keys()==expected.keys(),'incomplete bin subtree'
 powershell=Path(r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')
 assert sha(powershell.read_bytes())=='60c9b29843624dd8af6b6a7b26147753be6aeef65098b9a503cc50850afe410f'
 env={key:value for key,value in os.environ.items() if key.upper() in {'SYSTEMROOT','WINDIR','TEMP','TMP','COMSPEC','USERPROFILE','APPDATA','LOCALAPPDATA'}}
 env['PATH']=str(BIN)+os.pathsep+r'C:\Windows\System32'
 # The fixed literal contains no credentials or untrusted command interpolation.
 command=r"$ErrorActionPreference='Stop';$s=Get-AuthenticodeSignature -LiteralPath 'D:\Projects\pick_refree\.tools\downloads\postgresql-18.6-5-windows-x64.exe';[pscustomobject]@{status=[string]$s.Status;thumbprint=$s.SignerCertificate.Thumbprint}|ConvertTo-Json -Compress"
 signature_process=child([str(powershell),'-NoProfile','-Command',command],ROOT,env,60)
 assert signature_process['returncode']==0,'signature process failed'
 signature=json.loads(signature_process['stdout'])
 assert signature['status']=='Valid' and signature['thumbprint']=='7BEDD1269FCCF7A5D95F18274750B79893C06C70','fresh trust failed'
 results=[]
 for name in ('postgres.exe','initdb.exe','pg_ctl.exe','psql.exe','pg_dump.exe','pg_restore.exe'):
  executable=BIN/name;safe(executable)
  assert sha(executable.read_bytes())==expected['bin/'+name]['sha256']
  result=child([str(executable),'--version'],BIN,env,15)
  result.update(executable=name,arguments=['--version'],sha256=expected['bin/'+name]['sha256'])
  assert result['returncode']==0 and re.search(r'\(PostgreSQL\) 18\.6(?:\s|$)',result['stdout']),'version probe failed: '+name
  assert len(result['stdout'])<=4096 and len(result['stderr'])<=4096,'unexpected diagnostic output'
  results.append(result)
 report={'task_id':'T-04.9','observed_at_utc':datetime.now(timezone.utc).isoformat().replace('+00:00','Z'),'result':'TEMP_VERSION_PROBES_PASSED_NOT_DEPLOYED','fresh_installer_signature':signature,'installer_sha256':installer['sha256'],'verified_bin_file_count':len(actual),'verified_bin_inventory_sha256':sha(json.dumps(actual,sort_keys=True).encode()),'results':results,'cluster_initialized':False,'server_started':False,'service_installed':False,'deployed':False,'original_T047_verified':False,'limits':['Only --version invoked; no application/server compatibility or final installation proof','Original A03 native exit remains UNKNOWN and wrapper FAILED','Any cluster/full GUI installation requires separate reviewed first-start and secret gates']}
 create('version-report.json',report)
 print(json.dumps({'result':report['result'],'tools':len(results),'bin_files':len(actual),'report_sha256':sha((EV/'version-report.json').read_bytes())}))
if __name__=='__main__':
 try:main()
 except Exception as exc:
  if EV.exists() and not (EV/'failure.json').exists():
   create('failure.json',{'task_id':'T-04.9','error_type':type(exc).__name__,'message':str(exc),'next_safe_action':'Preserve effects/PIDs; no retry; review exact failure before further work'})
  raise
