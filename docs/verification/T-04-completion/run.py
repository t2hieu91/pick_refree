"""Exact T04 offline completion steps. Any unexpected failure stops; no retries."""
import hashlib
import json
import os
import shutil
import subprocess
import sys
import traceback
from datetime import datetime, timezone
from pathlib import Path

ROOT = Path(r'D:\Projects\pick_refree')
BASE = ROOT/'docs/verification/T-04-completion'
WORK = ROOT/'.tools/t04-completion'
PYTHON = ROOT/'.tools/python-3.14.9/python.exe'
UV = ROOT/'.tools/uv-0.13.5/uv.exe'
NODE_ROOT = ROOT/'.tools/node-24.19.0/node-v24.19.0-win-x64'
NODE = NODE_ROOT/'node.exe'
NPM = NODE_ROOT/'node_modules/npm/bin/npm-cli.js'
PS = Path(r'C:\Windows\System32\WindowsPowerShell\v1.0\powershell.exe')


def sha(data):
    return hashlib.sha256(data).hexdigest()


def write(path, data):
    assert path.is_relative_to(ROOT)
    path.parent.mkdir(parents=True, exist_ok=True)
    with path.open('xb') as stream:
        stream.write(data.encode('utf-8') if isinstance(data,str) else data)


def save(path, value):
    write(path, json.dumps(value,ensure_ascii=False,indent=2)+'\n')


def verify_pins(receipt):
    for pin in receipt['fingerprints']:
        path = ROOT/pin['path']
        assert path.is_relative_to(ROOT) or path in (PS, Path(r'C:\Program Files\PostgreSQL\18\bin\psql.exe'), Path(r'C:\Program Files\Git\cmd\git.exe'))
        assert sha(path.read_bytes()) == pin['sha256'], pin['path']


def ps_command(script, args):
    # Existing PS5.1 -Command execution, no execution-policy/system change.
    quote = lambda x: "'"+str(x).replace("'","''")+"'"
    code = '& ([scriptblock]::Create([IO.File]::ReadAllText('+quote(script)+'))) '
    code += ' '.join(('-'+k+' '+quote(v)) for k,v in args.items())
    return [str(PS),'-NoProfile','-NonInteractive','-Command',code]


def main(k):
    assert k in ('T-04.16','T-04.17','T-04.18','T-04.19','T-04.20') and Path.cwd()==ROOT
    ev = ROOT/f'docs/verification/{k}'
    approval = json.loads((BASE/'preparation-review.json').read_bytes())
    assert approval['result']=='APPROVED_T04_OFFLINE_COMPLETION_SOURCES'
    verify_pins(approval)
    state=json.loads((ROOT/'docs/task-status.json').read_bytes())
    assert state['tasks'][k]['status']=='IN_PROGRESS' and state['run_control']['active_task_id']==k
    for dep in state['tasks'][k]['depends_on']:
        assert state['tasks'][dep]['status']=='VERIFIED'
        if dep.startswith('T-04.') and int(dep.split('.')[-1])>=16:
            prior=json.loads((ROOT/f'docs/verification/{dep}/output-review.json').read_bytes())
            assert prior['result']=='APPROVED_T04_COMPLETION_OUTPUT'
            for pin in prior['output_fingerprints']:
                assert sha((ROOT/pin['path']).read_bytes())==pin['sha256']
    env=os.environ.copy()
    for key in list(env):
        if key.upper().startswith(('UV_','NPM_CONFIG_')): del env[key]
    env.update(PYTHONDONTWRITEBYTECODE='1',PYTHONUTF8='1',PYTHONIOENCODING='utf-8',
        UV_OFFLINE='true',UV_PYTHON_DOWNLOADS='never',NPM_CONFIG_OFFLINE='true',
        NPM_CONFIG_UPDATE_NOTIFIER='false',NPM_CONFIG_IGNORE_SCRIPTS='true',
        PATH=str(NODE_ROOT)+os.pathsep+env.get('PATH',''))
    commands=[]

    def native(argv,cwd=ROOT,expected=0):
        index=len(commands)+1
        started=datetime.now(timezone.utc).isoformat()
        process=subprocess.Popen([str(v) for v in argv],cwd=cwd,env=env,stdout=subprocess.PIPE,stderr=subprocess.PIPE)
        save(ev/f'native-start-{index:03}.json',{'argv':[str(v) for v in argv],'cwd':str(cwd),'pid':process.pid,'started_at_utc':started})
        try:
            out,err=process.communicate(timeout=240)
        except subprocess.TimeoutExpired:
            save(ev/f'native-pending-{index:03}.json',{'pid':process.pid,'status':'TIMEOUT_PENDING_STOP_ASK_USER'})
            raise
        write(ev/f'stdout-{index:03}.txt',out)
        write(ev/f'stderr-{index:03}.txt',err)
        record={'pid':process.pid,'returncode':process.returncode,'expected_returncode':expected,
                'stdout_sha256':sha(out),'stderr_sha256':sha(err),'finished_at_utc':datetime.now(timezone.utc).isoformat()}
        save(ev/f'native-exit-{index:03}.json',record);commands.append(record)
        assert process.returncode==expected, f'{k}: command {index} returned {process.returncode}, expected {expected}; see stdout/stderr receipts'
        return out.decode('utf-8-sig',errors='replace')

    outputs=[];facts={}
    if k=='T-04.16':
        native([UV,'--no-config','--offline','--no-python-downloads','--cache-dir',WORK/'backend-compile-cache',
            'pip','compile','--python',PYTHON,'--no-index','--find-links',ROOT/'.tools/downloads/t04-backend-download-001/wheels',
            '--generate-hashes','--output-file',ROOT/'infra/toolchain/backend.requirements.lock',ROOT/'infra/toolchain/backend.requirements.in'])
        installed=ROOT/'.tools/manual-envs/backend-001/Scripts/python.exe'
        native([UV,'--no-config','--offline','--cache-dir',WORK/'backend-compile-cache','pip','check','--python',installed])
        output=native([installed,'-B',BASE/'backend-smoke.py'])
        facts=json.loads(output);assert facts['result']=='BACKEND_FOCUSED_SMOKE_PASSED'
        outputs=['infra/toolchain/backend.requirements.in','infra/toolchain/backend.requirements.lock']
    elif k=='T-04.17':
        target=WORK/'web-smoke'
        native(ps_command(ROOT/'infra/scripts/bootstrap.ps1',{'Target':'Web','Destination':target,'CacheRoot':WORK/'web-cache','WorkspaceRoot':ROOT}))
        for src,dst in [('web-main.tsx','src/main.tsx'),('web-vite.config.mjs','vite.config.mjs'),('web-smoke.mjs','smoke.mjs')]:
            write(target/dst,(BASE/src).read_bytes())
        write(target/'src/style.css','@import "tailwindcss";\n')
        write(target/'index.html','<!doctype html><html lang="vi"><head><meta charset="UTF-8"><title>T04 compatibility</title></head><body><div id="root"></div><script type="module" src="/src/main.tsx"></script></body></html>\n')
        save(target/'tsconfig.json',{'compilerOptions':{'target':'ES2022','lib':['ES2022','DOM'],'jsx':'react-jsx','module':'ESNext','moduleResolution':'Bundler','esModuleInterop':True,'strict':True,'skipLibCheck':True,'noEmit':True},'include':['src']})
        native([NODE,target/'node_modules/typescript/bin/tsc','--project',target/'tsconfig.json'],target)
        native([NODE,target/'node_modules/vite/bin/vite.js','build'],target)
        facts=json.loads(native([NODE,target/'smoke.mjs'],target))
        assert (target/'dist/index.html').is_file() and list((target/'dist/assets').glob('*.js')) and list((target/'dist/assets').glob('*.css'))
        assert facts['result']=='WEB_RENDER_I18N_QUERY_PASSED'
        facts.update(typescript_passed=True,vite_build_passed=True,tailwind_css_emitted=True,browser_device_test=False)
        outputs=['infra/toolchain/web/package.json','infra/toolchain/web/package-lock.json']
    elif k=='T-04.18':
        # Guard rejection is an expected negative test; no product directory may be created.
        assert not (ROOT/'backend').exists()
        native(ps_command(ROOT/'infra/scripts/bootstrap.ps1',{'Target':'Backend','Destination':ROOT/'backend','WorkspaceRoot':ROOT}),expected=1)
        assert not (ROOT/'backend').exists()
        native(ps_command(ROOT/'infra/scripts/bootstrap.ps1',{'Target':'Backend','Destination':WORK/'bootstrap-backend','CacheRoot':WORK/'bootstrap-cache','WorkspaceRoot':ROOT}))
        output=native([WORK/'bootstrap-backend/Scripts/python.exe','-B',BASE/'backend-smoke.py'])
        assert json.loads(output)['result']=='BACKEND_FOCUSED_SMOKE_PASSED'
        native(ps_command(ROOT/'infra/scripts/bootstrap.ps1',{'Target':'Web','Destination':WORK/'bootstrap-web','CacheRoot':WORK/'bootstrap-cache','WorkspaceRoot':ROOT}))
        write(WORK/'bootstrap-web/smoke.mjs',(BASE/'web-smoke.mjs').read_bytes())
        assert json.loads(native([NODE,WORK/'bootstrap-web/smoke.mjs'],WORK/'bootstrap-web'))['result']=='WEB_RENDER_I18N_QUERY_PASSED'
        facts={'offline_backend_restored':True,'offline_web_restored':True,'focused_smokes_passed':True,'outside_destination_rejected':True,'manual_inputs_unchanged':True}
        outputs=['infra/scripts/bootstrap.ps1']
    elif k=='T-04.19':
        facts=json.loads(native(ps_command(ROOT/'infra/scripts/doctor.ps1',{'WorkspaceRoot':ROOT})))
        assert facts['status']=='READY_PRE_T05' and facts['android']=='SKIPPED_BY_USER' and facts['api']=='NOT_CONFIGURED_PRE_T05'
        outputs=['infra/scripts/doctor.ps1','infra/toolchain/toolchain.json']
    else:
        package=json.loads((ROOT/'infra/toolchain/web/package.json').read_bytes())
        sdk=json.loads((ROOT/'docs/verification/T-04.14/result.json').read_bytes())
        doctor=json.loads((ROOT/'docs/verification/T-04.19/result.json').read_bytes())['facts']
        facts={'platform':'Windows x64','backend_lock':'infra/toolchain/backend.requirements.lock',
            'web_lock':'infra/toolchain/web/package-lock.json','android':'SKIPPED_BY_USER',
            'backend_web_native_checks':'PASSED: .16/.17/.18/.19 independently reviewed',
            'product_scaffolding':'NOT_STARTED_T05','app_database_roles_schema_and_LAN':'DEFERRED_TO_ASSIGNED_PRODUCT_TASKS'}
        lines=['# Exact toolchain lock - T-04','',
            'Recorded 2026-10-24, Asia/Bangkok. Windows 11 Pro x64 (observed build 10.0.26300).',
            'This is the reviewed pre-T05 toolchain/reference environment. It is not a deployed app or Android/device acceptance.',
            '', '| Tool | Exact version | Scope / source |','|---|---|---|',
            '| Git | '+doctor['git']+' | git-scm.com/install/windows; actual readonly doctor |',
            '| Python | 3.14.9 x64 | python.org; docs/python-runtime.json |',
            '| uv | 0.13.5 | astral-sh/uv; docs/backend-lock-tool.json; selected backend lock tool |',
            '| Node | 24.19.0 x64 | nodejs.org; docs/node-runtime.json |',
            '| npm | 11.17.0 | Bundled with selected Node; no upgrade |',
            '| PostgreSQL | 18.6 | Official EDB Windows installation, user manual outcome accepted .10def2 |',
            '| Flutter / Dart | 3.47.1 / 3.13.1 | Existing stable SDK; Androidverification SKIPPED_BY_USER |',
            '| Android Studio / JBR | AI-261.26222.65.2613.16025427 / 25.0.2 | Existing installation, no verification/build performed in completion |',
            '| Android SDK / BuildTools / NDK | API36 / 36.0.0 / 28.2.13676358 | Existing candidates, no additional download or verification |',
            '| AGP / Gradle / Kotlin | 9.1.0 / 9.3.1 / 2.4.0 | Cached Flutter-template candidates only; not Android build proof |','',
            'Backend direct candidates: fastapi0.162.0, SQLAlchemy2.1.6, Alembic1.20.1, psycopg[binary]3.3.6, uvicorn0.54.0, httpx0.28.1, pytest9.1.1.',
            'All indirect backend versions and wheel hashes are fixed in infra/toolchain/backend.requirements.lock; acquisition is the user manual fixed-PyPI wheel set. No SQLite substitute was used.',
            '', '## Web exact direct versions','']
        lines += ['- '+name+': '+version for name,version in sorted(package['dependencies'].items())]
        lines += ['', 'npm is the sole Web manager. All transitive resolutions/integrity values are in infra/toolchain/web/package-lock.json, acquired manually from registry.npmjs.org. i18next/react-i18next is selected for vi/en. shadcn CLI was acquired; no init/add or product components generated.',
            '', '## Actual evidence and limits','',
            '- .16: uv offline hash lock, built-in dependency check, FastAPI validation/ASGI HTTP, psycopg binary import, SQLAlchemy PostgreSQL dialect and Alembic SQL generation. No DB write/connection in this smoke; current authenticated SQL is separately reviewed under .11.',
            '- .17: fresh offline npm restore with scripts disabled; TypeScript check, Vite+React+Tailwind production build, React SSR, QueryClient and vi/en translation.',
            '- .18: fresh offline backend/Web restores by bootstrap, focused smokes and rejected out-of-scope destination.',
            '- .19: actual doctor versions and selected PostgreSQL service running. No invented API/schema health endpoint; no Android command.',
            '- .15 custom checker failed historically and is CANCELLED at user instruction, not PASS. A03 extraction nativeUNKNOWN and .10 A01/A02 failures stay immutable.',
            '- Android build/device/browser UI/LAN/app roles/schema/migrations are not proven by this task. Androidverification is skipped by explicit user choice; product work stays in its assigned tasks.',
            '', '## Offline commands','',
            'Run from repository root in PowerShell, using an execution environment allowed by your existing policy. No policy change is required or made by these scripts.',
            '```powershell',
            '.\\infra\\scripts\\bootstrap.ps1 -Target Backend -Destination "$PWD\\.tools\\t04-completion\\backend-new"',
            '.\\infra\\scripts\\bootstrap.ps1 -Target Web -Destination "$PWD\\.tools\\t04-completion\\web-new"',
            '.\\infra\\scripts\\doctor.ps1',
            '```',
            'For Windows PowerShell5.1 with restricted file invocation, the reviewed execution receipts use -Command with ScriptBlock.Create(ReadAllText(script)) and explicit -WorkspaceRoot. This executes supplied source without changing an execution-policy scope.',
            'Destinations must be fresh directories under .tools/t04-completion. Existing manual inputs and package caches are preserved. Missing cache/package or any failed command stops; no online fallback, auto repair, update or upgrade.',
            'These scripts restore reference compatibility environments. Actual backend/Web/mobile manifests and app restores do not exist before T05 and are not fabricated here.',
            '', '## Configuration handoff','',
            'infra/toolchain/toolchain.json supplies non-secret tool paths and versions. PostgreSQL is loopback127.0.0.1/::1:5432. API/Admin URLs and application DATABASE_URL/session secrets have no fabricated values; T05/T08 must supply the real typed app configuration before launch.',
            'Dev/test/event database names and least-privilege roles must remain separate under the assigned database tasks. Never put a superuser password, DPAPI plaintext, session key or private environment file in these locks.',
            '', 'Independent reviewer: /root/t04_reviewer; see per-child output-review.json and final root-review.json.\n']
        write(ROOT/'docs/toolchain.lock.md','\n'.join(lines))
        outputs=['docs/toolchain.lock.md']
    verify_pins(approval)
    facts.update(task_id=k,network_downloads=False,android_verification='SKIPPED_BY_USER',custom_checker_run=False)
    result={'task_id':k,'status':'PASSED','observed_at_utc':datetime.now(timezone.utc).isoformat(),
        'facts':facts,'native_commands':commands,'output_refs':outputs}
    save(ev/'result.json',result)
    print(json.dumps({'task_id':k,'result':'PASSED','native_count':len(commands)}))


if __name__=='__main__':
    key=sys.argv[1]
    try:
        main(key)
    except Exception as exc:
        ev=ROOT/f'docs/verification/{key}'
        save(ev/'failure.json',{'task_id':key,'status':'STOP_ASK_USER','error_type':type(exc).__name__,
            'message':str(exc),'traceback':traceback.format_exc(),'retry_allowed':False})
        print('STOP_ASK_USER: '+str(exc),file=sys.stderr)
        raise SystemExit(1)
