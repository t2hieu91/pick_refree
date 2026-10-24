"""Authorized existing Vite types correction and remaining Web steps; no restore."""
import copy
import hashlib
import json
import os
import subprocess
import traceback
from datetime import datetime,timezone
from pathlib import Path
ROOT=Path(r'D:\Projects\pick_refree')
EV=ROOT/'docs/verification/T-04.17/attempt-002'
TARGET=ROOT/'.tools/t04-completion/web-smoke'

def sha(b):return hashlib.sha256(b).hexdigest()
def save(path,value):
    with path.open('xb') as f:f.write((json.dumps(value,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))

def main():
    review=json.loads((EV/'recovery-review.json').read_bytes());assert review['result']=='APPROVED_T0417_VITE_TYPES_RECOVERY'
    for p in review['fingerprints']:assert sha((ROOT/p['path']).read_bytes())==p['sha256'],p['path']
    state=json.loads((ROOT/'docs/task-status.json').read_bytes())
    assert state['state_revision']==177 and state['tasks']['T-04.17']['attempt_id']=='T-04.17-A02'
    cp=json.loads((EV/'recovery-state.json').read_bytes());assert sha((ROOT/'docs/task-status.json').read_bytes())==cp['state_sha256']
    path=TARGET/'tsconfig.json';before=path.read_bytes();original=json.loads(before);updated=copy.deepcopy(original)
    assert 'types' not in original['compilerOptions']
    updated['compilerOptions']['types']=['vite/client']
    with (EV/'tsconfig-before.json').open('xb') as f:f.write(before)
    with path.open('wb') as f:f.write((json.dumps(updated,ensure_ascii=False,indent=2)+'\n').encode('utf-8'))
    assert json.loads(path.read_bytes())==updated
    node=ROOT/'.tools/node-24.19.0/node-v24.19.0-win-x64/node.exe'
    commands=[];env=os.environ.copy();env.update(NPM_CONFIG_OFFLINE='true',NPM_CONFIG_IGNORE_SCRIPTS='true',NPM_CONFIG_UPDATE_NOTIFIER='false')
    for i,args in enumerate(([node,TARGET/'node_modules/typescript/bin/tsc','--project',path],
        [node,TARGET/'node_modules/vite/bin/vite.js','build'],[node,TARGET/'smoke.mjs']),1):
        process=subprocess.Popen([str(v) for v in args],cwd=TARGET,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
        save(EV/f'native-start-{i:03}.json',{'argv':[str(v) for v in args],'cwd':str(TARGET),'pid':process.pid,'started_at_utc':datetime.now(timezone.utc).isoformat()})
        out,err=process.communicate(timeout=240)
        for label,data in [('stdout',out),('stderr',err)]:
            with (EV/f'{label}-{i:03}.txt').open('xb') as f:f.write(data)
        record={'pid':process.pid,'returncode':process.returncode,'stdout_sha256':sha(out),'stderr_sha256':sha(err),'finished_at_utc':datetime.now(timezone.utc).isoformat()}
        save(EV/f'native-exit-{i:03}.json',record);commands.append(record)
        assert process.returncode==0,f'A02 command{i} exit{process.returncode}; preserve logs and stop'
    facts=json.loads(out.decode('utf-8-sig'))
    assert facts['result']=='WEB_RENDER_I18N_QUERY_PASSED'
    assert (TARGET/'dist/index.html').is_file() and list((TARGET/'dist/assets').glob('*.js')) and list((TARGET/'dist/assets').glob('*.css'))
    for pin in review['fingerprints']:
        if pin['path']!=path.relative_to(ROOT).as_posix():assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
    result={'task_id':'T-04.17','attempt_id':'T-04.17-A02','status':'PASSED','observed_at_utc':datetime.now(timezone.utc).isoformat(),
        'facts':{**facts,'typescript_passed':True,'vite_build_passed':True,'tailwind_css_emitted':True,'browser_device_test':False,
            'network_downloads':False,'android_verification':'SKIPPED_BY_USER','custom_checker_run':False,'npm_restore_replayed':False},
        'historical_A01':{'npm_restore_exit':0,'typescript_exit':1,'failure_ref':'docs/verification/T-04.17/failure.json'},
        'native_commands':commands,'tsconfig_before_sha256':sha(before),'tsconfig_after_sha256':sha(path.read_bytes()),
        'output_refs':['infra/toolchain/web/package.json','infra/toolchain/web/package-lock.json']}
    save(ROOT/'docs/verification/T-04.17/result.json',result);print(json.dumps({'task_id':'T-04.17','attempt_id':'A02','result':'PASSED'}))

if __name__=='__main__':
    try:main()
    except Exception as e:
        save(EV/'failure.json',{'status':'STOP_ASK_USER','error_type':type(e).__name__,'message':str(e),'traceback':traceback.format_exc()})
        print('STOP_ASK_USER: '+str(e));raise SystemExit(1)
