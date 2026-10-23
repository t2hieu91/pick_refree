"""Read-only historical first-start evidence assessment; no runtime repair or acceptance waiver."""
import hashlib,json,os,re,subprocess
from datetime import datetime,time,timedelta,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.13';LOG=Path(os.environ['LOCALAPPDATA'])/'Temp/install-postgresql.log';DATA=Path(r'D:\PickRefereeData\PostgreSQL18\data');PS=Path(r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')
def sha(b):return hashlib.sha256(b).hexdigest()
def safe(p):
 assert p.is_absolute() and '..' not in p.parts
 for q in reversed((p,*p.parents)):
  if q.exists():assert not q.lstat().st_file_attributes&0x400

def read(p):safe(p);return p.read_bytes()
def load(p):return json.loads(read(p))
def evidence(name,v):
 p=EV/name;safe(p)
 with p.open('xb') as f:f.write((json.dumps(v,ensure_ascii=False,indent=2)+'\n').encode());f.flush();os.fsync(f.fileno())
def main():
 assert Path.cwd()==ROOT and not any((EV/n).exists() for n in ('result.json','failure.json','pending.json','native-start-001.json'))
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_READONLY_FIRST_START_EVIDENCE_ASSESSMENT_ONLY'
 for p in approval['fingerprints']:assert sha(read(ROOT/p['path']))==p['sha256']
 state=load(ROOT/'docs/task-status.json');assert state['tasks']['T-04.13']['status']=='IN_PROGRESS' and state['tasks']['T-04.12']['status']=='VERIFIED'
 obs=load(ROOT/'docs/verification/T-04.11/attempt-002/observation.json');logpin=next(v for v in obs['host']['installer_logs'] if v['path'].lower()==str(LOG).lower())
 safe(LOG);assert LOG.stat().st_size<=4*1024*1024
 body=read(LOG);assert sha(body)==logpin['sha256'];lines=body.decode('utf-8-sig').splitlines()
 date=re.search(r'(\d{1,2})/(\d{1,2})/(\d{4})',lines[0]);assert date,'Native header date missing'
 day=datetime(int(date[3]),int(date[1]),int(date[2]))
 assert day.date().isoformat()=='2026-10-23'
 command=r"$ErrorActionPreference='Stop';$tz=[TimeZoneInfo]::Local;$d=[DateTime]::SpecifyKind([DateTime]::new(2026,10,23,21,30,7),[DateTimeKind]::Unspecified);@{id=$tz.Id;base_offset_minutes=$tz.BaseUtcOffset.TotalMinutes;historical_offset_minutes=$tz.GetUtcOffset($d).TotalMinutes;utc_now=[DateTime]::UtcNow.ToString('o');native_local_now=[DateTime]::Now.ToString('o')}|ConvertTo-Json -Compress"
 assert sha(read(PS))=='60c9b29843624dd8af6b6a7b26147753be6aeef65098b9a503cc50850afe410f'
 env={k:v for k,v in os.environ.items() if k.upper() in {'SYSTEMROOT','WINDIR','TEMP','TMP','COMSPEC','USERPROFILE','APPDATA','LOCALAPPDATA'}}
 p=subprocess.Popen([str(PS),'-NoProfile','-Command',command],env=env,cwd=ROOT,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,creationflags=subprocess.CREATE_NO_WINDOW)
 evidence('native-start-001.json',{'phase':'WINDOWS_TIMEZONE_READONLY','pid':p.pid,'no_setting_changes':True})
 try:out,err=p.communicate(timeout=20)
 except Exception:evidence('pending.json',{'pid':p.pid,'next_action':'Preserve owned diagnostic PID; no blind retry'});raise
 evidence('native-exit-001.json',{'pid':p.pid,'returncode':p.returncode,'stdout_sha256':sha(out),'stderr_sha256':sha(err)});assert p.returncode==0
 tz=json.loads(out);offset=timezone(timedelta(minutes=tz['historical_offset_minutes']));events=[];clock=None;initial_clock=None
 exact_marker='Switching to upgrade mode with cluster: '+str(DATA)
 for number,line in enumerate(lines,1):
  stamp=re.search(r'\b(\d{2}:\d{2}:\d{2})\b',line)
  if stamp:clock=stamp[1]
  if number==1:initial_clock=clock
  kind=None
  if exact_marker in line:kind='EXACT_EXISTING_CLUSTER_RECOGNIZED'
  elif re.search(r'Executing.*(?:registerservice|pg_ctl.*register)',line,re.I) and 'NetworkService' in line:kind='NETWORKSERVICE_REGISTRATION'
  elif 'Installation completed' in line:kind='INSTALLATION_COMPLETED'
  elif re.search(r'Exiting with code\s*0',line,re.I):kind='INSTALLER_EXIT0'
  elif re.search(r'Executing.*initcluster',line,re.I):kind='INITCLUSTER_EXECUTION'
  if kind:
   utc=datetime.combine(day.date(),time.fromisoformat(clock),offset).astimezone(timezone.utc).isoformat() if clock else None
   events.append({'line':number,'kind':kind,'native_clock':clock,'timestamp_mode':'ON_LINE' if stamp else 'NEAREST_PRECEDING_CLOCK','utc_if_recorded_windows_offset_applies':utc})
 init_start=load(ROOT/'docs/verification/T-04.10/attempt-002/native-start-005.json');init_exit=load(ROOT/'docs/verification/T-04.10/attempt-002/native-exit-005.json')
 assert init_exit['returncode']==0 and init_start['pid']==init_exit['pid']
 init_from=datetime.fromisoformat(init_start['utc']);init_to=datetime.fromisoformat(init_exit['utc']);postmaster=datetime.fromisoformat(obs['sql'][0]['result']['postmaster_start']);configs={}
 for name in ('postgresql.conf','pg_hba.conf','postgresql.auto.conf'):
  path=DATA/name;digest=sha(read(path));mtime=datetime.fromtimestamp(path.stat().st_mtime,timezone.utc)
  configs[name]={'sha256':digest,'matches_current_reviewed_observation':digest==obs['config_hashes'][name],'last_write_utc':mtime.isoformat(),'mtime_within_initdb_interval':init_from-timedelta(seconds=2)<=mtime<=init_to+timedelta(seconds=2),'mtime_precedes_observed_postmaster':mtime<postmaster}
 existing=[e for e in events if e['kind']=='EXACT_EXISTING_CLUSTER_RECOGNIZED'];registration=[e for e in events if e['kind']=='NETWORKSERVICE_REGISTRATION'];complete=[e for e in events if e['kind']=='INSTALLATION_COMPLETED'];exits=[e for e in events if e['kind']=='INSTALLER_EXIT0'];init_exec=[e for e in events if e['kind']=='INITCLUSTER_EXECUTION']
 pgserver=read(ROOT/'docs/verification/T-04.10/pgserver.xml.in');installer=read(ROOT/'docs/verification/T-04.10/installer.xml.in')
 checks={'initdb_actual_exit0':init_exit['returncode']==0,'initdb_loopback_argument_explicit':'listen_addresses=127.0.0.1,::1' in init_start['argv'],'actual_gui_exact_cluster_marker_before_registration':bool(existing and registration and max(e['line'] for e in existing)<min(e['line'] for e in registration)),'log_has_no_initcluster_execution_record':not init_exec,'registration_before_complete_exit0':bool(registration and complete and exits and max(e['line'] for e in registration)<min(e['line'] for e in complete)<min(e['line'] for e in exits)),'config_hashes_still_match_current_assessment':all(v['matches_current_reviewed_observation'] for v in configs.values()),'postgresql_conf_generated_during_original_initdb':configs['postgresql.conf']['mtime_within_initdb_interval'],'postgresql_conf_lastwrite_before_current_postmaster':configs['postgresql.conf']['mtime_precedes_observed_postmaster']}
 evidence('result.json',{'task_id':'T-04.13','result':'READONLY_FIRST_START_EVIDENCE_ASSESSMENT','observed_at_utc':datetime.now(timezone.utc).isoformat(),'installer_log_sha256':sha(body),'native_log_date':day.date().isoformat(),'native_log_initial_clock':initial_clock,'recorded_windows_timezone':tz,'client_timezone_for_user_reports':'Asia/Bangkok','ordered_log_events':events,'original_initdb_start':init_start,'original_initdb_exit':init_exit,'observed_postmaster_start_utc':postmaster.isoformat(),'config_evidence':configs,'installer_source_hashes':{'pgserver.xml.in':sha(pgserver),'installer.xml.in':sha(installer)},'causal_chain_checks':checks,'all_machine_checked_chain_conditions':all(checks.values()),'requires_independent_source_and_temporal_review':True,'limitations':['Current timezone rules alone cannot prove historical Windows timezone setting never changed','Filesystem mtimes are corroboration, not cryptographic historical attestation','No historical packet capture; do not rewrite earlier observation first-startfalse','Original A03 nativeexitUNKNOWN and A02ACL failure remain historical facts'],'no_external_mutation_or_upgrade':True})
 print(json.dumps({'result':'READONLY_FIRST_START_EVIDENCE_ASSESSMENT','machine_checked_chain_conditions':checks}))
if __name__=='__main__':
 try:main()
 except Exception as e:
  if not (EV/'failure.json').exists():evidence('failure.json',{'error_type':type(e).__name__,'next_action':'Preserve evidence; no old runner retry or reinstall'})
  print(json.dumps({'result':'STOPPED_FAILURE','error_type':type(e).__name__}));raise SystemExit(1)
