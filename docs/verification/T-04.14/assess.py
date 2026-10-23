"""Observe installed Flutter/Android/native versions; no Flutter wrapper or cache updater."""
import hashlib,json,os,re,subprocess,xml.etree.ElementTree as ET
from pathlib import Path
from datetime import datetime,timezone
ROOT=Path(r'D:\Projects\pick_refree');EV=ROOT/'docs/verification/T-04.14';FLUTTER=Path(r'D:\flutter');SDK=Path(r'C:\Users\Trung Hieu\AppData\Local\Android\Sdk');STUDIO=Path(r'C:\Program Files\Android\Android Studio')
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
def properties(p):
 result={}
 for line in read(p).decode('utf-8-sig').splitlines():
  if '=' in line and not line.lstrip().startswith('#'):
   k,v=line.split('=',1);result[k.strip()]=v.strip()
 return result

def main():
 assert Path.cwd()==ROOT and not any((EV/n).exists() for n in ('result.json','failure.json','pending.json')) and not list(EV.glob('native-*.json'))
 approval=load(EV/'manifest-review-001.json');assert approval['result']=='APPROVED_INSTALLED_SDK_READONLY_ASSESSMENT_ONLY'
 for v in approval['fingerprints']:assert sha(read(ROOT/v['path']))==v['sha256']
 for v in approval['external_fingerprints']:assert sha(read(Path(v['path'])))==v['sha256']
 required_binaries={FLUTTER/'bin/cache/dart-sdk/bin/dart.exe',STUDIO/'jbr/bin/java.exe',SDK/'build-tools/36.0.0/aapt2.exe',SDK/'platform-tools/adb.exe'}
 assert required_binaries.issubset({Path(v['path']) for v in approval['external_fingerprints']})
 state=load(ROOT/'docs/task-status.json');assert state['tasks']['T-04.14']['status']=='IN_PROGRESS' and state['tasks']['T-04.13']['status']=='VERIFIED'
 version=load(FLUTTER/'bin/cache/flutter.version.json');assert version['frameworkVersion']=='3.47.1' and version['dartSdkVersion']=='3.13.1' and version['channel']=='stable'
 selected=[FLUTTER/p for p in ('bin/cache/flutter.version.json','bin/cache/flutter_tools.snapshot','bin/cache/dart-sdk/bin/dart.exe','packages/flutter_tools/.dart_tool/package_config.json','bin/cache/engine.stamp','bin/cache/engine_stamp.stamp','bin/cache/flutter_sdk.stamp','bin/cache/android-sdk.stamp','packages/flutter_tools/lib/src/commands/doctor.dart','packages/flutter_tools/lib/src/runner/flutter_command_runner.dart','packages/flutter_tools/lib/src/runner/flutter_command.dart','packages/flutter_tools/lib/src/cache.dart','packages/flutter_tools/lib/src/flutter_cache.dart','packages/flutter_tools/lib/src/android/gradle_utils.dart')]
 hashes_before={str(p):sha(read(p)) for p in selected}
 stamps={n:read(FLUTTER/('bin/cache/'+n)).decode().strip() for n in ('engine.stamp','engine_stamp.stamp','flutter_sdk.stamp','android-sdk.stamp')};assert all(v==version['engineRevision'] for v in stamps.values())
 source=read(FLUTTER/'packages/flutter_tools/lib/src/android/gradle_utils.dart').decode();template={}
 for name in ('templateDefaultGradleVersion','templateAndroidGradlePluginVersion','templateKotlinGradlePluginVersion','ndkVersion','targetSdkVersion'):
  match=re.search(r"const "+name+r" = '([^']+)';",source);assert match;template[name]=match[1]
 studio=load(STUDIO/'product-info.json');jbr=properties(STUDIO/'jbr/release')
 component_paths=[SDK/'platforms/android-36/package.xml',SDK/'build-tools/36.0.0/package.xml',SDK/'platform-tools/package.xml',SDK/'cmdline-tools/latest/package.xml',SDK/('ndk/'+template['ndkVersion']+'/package.xml')]
 components=[]
 for p in component_paths:
  data=read(p);element=ET.fromstring(data);package=next(e for e in element.iter() if e.tag.split('}')[-1]=='localPackage');revision=next(e for e in package if e.tag.split('}')[-1]=='revision');parts={e.tag.split('}')[-1]:e.text for e in revision};components.append({'path':str(p),'sha256':sha(data),'package_id':package.attrib['path'],'revision':parts})
 gradle_root=Path(os.environ['USERPROFILE'])/'.gradle/wrapper/dists'/('gradle-'+template['templateDefaultGradleVersion']+'-all');safe(gradle_root);distributions=[]
 for child in gradle_root.iterdir():
  safe(child)
  if child.is_dir():
   candidate=child/('gradle-'+template['templateDefaultGradleVersion'])
   safe(candidate)
   if candidate.is_dir():distributions.append(candidate)
 assert len(distributions)==1,'Expected exact existing Gradle distribution only'
 licenses=SDK/'licenses';safe(licenses);license_metadata=[]
 for p in licenses.iterdir():safe(p);assert p.is_file();license_metadata.append({'name':p.name,'bytes':p.stat().st_size})
 env={k:v for k,v in os.environ.items() if k.upper() in {'SYSTEMROOT','WINDIR','TEMP','TMP','COMSPEC','USERPROFILE','APPDATA','LOCALAPPDATA'}}
 commands=[([str(FLUTTER/'bin/cache/dart-sdk/bin/dart.exe'),'--version'],'DART'),([str(STUDIO/'jbr/bin/java.exe'),'-version'],'JBR'),([str(SDK/'build-tools/36.0.0/aapt2.exe'),'version'],'ANDROID_AAPT2'),([str(SDK/'platform-tools/adb.exe'),'version'],'ADB_VERSION_ONLY')]
 results=[]
 for number,(argv,kind) in enumerate(commands,1):
  p=Path(argv[0]);safe(p);binary_hash=sha(read(p));process=subprocess.Popen(argv,cwd=ROOT,env=env,stdin=subprocess.DEVNULL,stdout=subprocess.PIPE,stderr=subprocess.PIPE,creationflags=subprocess.CREATE_NO_WINDOW)
  evidence(f'native-start-{number:03}.json',{'kind':kind,'pid':process.pid,'argv':argv,'binary_sha256':binary_hash})
  try:stdout,stderr=process.communicate(timeout=20)
  except Exception:evidence('pending.json',{'kind':kind,'pid':process.pid,'next_action':'Reconcile owned version process; no updater/retry'});raise
  evidence(f'native-exit-{number:03}.json',{'kind':kind,'pid':process.pid,'returncode':process.returncode,'stdout_sha256':sha(stdout),'stderr_sha256':sha(stderr)});assert process.returncode==0
  results.append({'kind':kind,'returncode':process.returncode,'stdout':stdout.decode('utf-8',errors='replace').strip(),'stderr':stderr.decode('utf-8',errors='replace').strip(),'binary_sha256':binary_hash})
 hashes_after={str(p):sha(read(p)) for p in selected};assert hashes_after==hashes_before
 evidence('result.json',{'task_id':'T-04.14','result':'INSTALLED_SDK_READONLY_ASSESSMENT','observed_at_utc':datetime.now(timezone.utc).isoformat(),'flutter_cached_metadata':version,'cached_source_and_artifact_hashes':hashes_before,'selected_sdk_files_unchanged':True,'engine_stamps':stamps,'template_versions':template,'android_studio':{'name':studio['name'],'version':studio['version'],'build_number':studio['buildNumber']},'jbr_release':jbr,'android_components':components,'existing_gradle_distribution':str(distributions[0]),'license_file_metadata_only':license_metadata,'native_version_results':results,'not_run':['Flutter wrapper/doctor/snapshot/cacheupdate','SDKmanager/license acceptance','ADB devices/server/start','Gradle wrapper/build/dependency download','Any install/update/upgrade or system config change'],'limits':['Cached metadata and existing artifacts are not complete Flutter/Android build proof','License file presence is not a legal acceptance statement','Full compatibility smoke and product restore are separate gated units']})
 print(json.dumps({'result':'INSTALLED_SDK_READONLY_ASSESSMENT','selected_sdk_files_unchanged':True}))
if __name__=='__main__':
 try:main()
 except Exception as e:
  if not (EV/'failure.json').exists():evidence('failure.json',{'error_type':type(e).__name__,'next_action':'Preserve evidence; identify exact missing installed component; no updater/upgrade/repair'})
  print(json.dumps({'result':'STOPPED_FAILURE','error_type':type(e).__name__}));raise SystemExit(1)
