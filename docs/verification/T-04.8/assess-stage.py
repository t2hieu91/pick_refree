"""Read-only provenance/source assessment; no executable installer/tool invocation."""
import hashlib
import json
import os
from datetime import datetime, timezone
from pathlib import Path

ROOT=Path(r'D:\Projects\pick_refree')
EV=ROOT/'docs/verification/T-04.8'
def sha(content):return hashlib.sha256(content).hexdigest()
def safe(path):
    assert path.is_absolute() and path.is_relative_to(ROOT)
    for p in reversed((path,*path.parents)):
        if p.exists():assert not p.lstat().st_file_attributes & 0x400,'reparse path'
def load(relative):
    path=ROOT/relative;safe(path);return json.loads(path.read_bytes())
def main():
    assert Path.cwd()==ROOT
    safe(EV)
    approval=load('docs/verification/T-04.8/manifest-review-001.json')
    assert approval['result']=='APPROVED_ASSESSMENT_EXECUTION_ONLY'
    for pin in approval['fingerprints']:
        path=ROOT/pin['path'];safe(path);assert sha(path.read_bytes())==pin['sha256']
    observation_path=ROOT/'docs/verification/T-04.7/reconcile-001/observation.json'
    safe(observation_path)
    observation=json.loads(observation_path.read_bytes())
    review=load('docs/verification/T-04.7/reconcile-001/output-review-001.json')
    assert review['result']=='APPROVED_RECONCILIATION_ONLY'
    assert review['observation_sha256']==sha(observation_path.read_bytes())
    assert observation['result']=='RECONCILED_WRAPPER_FAILED_NATIVE_UNKNOWN'
    assert observation['host_state_equal'] and not observation['related_processes'] and not observation['discovery_skipped_paths']
    native=load('docs/verification/T-04.7/attempt-003/native-exit.json')
    wrapper=load('docs/verification/T-04.7/attempt-003/launch-completed.json')
    assert native['exit_code'] is None and wrapper['exit_code']==1
    installer=load('docs/postgres-installer.json')
    installer_path=Path(installer['installer_path']);safe(installer_path)
    assert sha(installer_path.read_bytes())==installer['sha256']
    inventory={entry['path'].replace('\\','/').lower():entry for entry in observation['stage_inventory']}
    relative='installer/server/initcluster.ps1'
    script=ROOT/'.tools/pg-first-start-003/stage'/relative;safe(script)
    content=script.read_bytes()
    assert sha(content)==inventory[relative]['sha256']
    text=content.decode('utf-8-sig')
    wildcard_lines=[index for index,line in enumerate(text.splitlines(),1) if "listen_addresses = '*'" in line]
    assert wildcard_lines,'unexpected bundled initialization source'
    log_claims=observation['installer_log_claims']
    assert len(log_claims)==2 and all(log['self_report_completed'] and log['self_report_exit_zero'] for log in log_claims)
    report={
        'task_id':'T-04.8','observed_at_utc':datetime.now(timezone.utc).isoformat().replace('+00:00','Z'),
        'result':'SOURCE_ASSESSMENT_ONLY','reconciliation_sha256':sha(observation_path.read_bytes()),
        'installer_current_sha256':installer['sha256'],'installer_original_trust_ref':'docs/verification/T-04.6/output-review-001.json',
        'trust_limit':'Current bytes equal acquired signed artifact; this Python source assessment does not perform fresh Authenticode verification',
        'stage_inventory_count':observation['stage_file_count'],'bundled_initcluster_sha256':sha(content),'wildcard_assignment_lines':wildcard_lines,
        'original_wrapper_exit_code':1,'original_native_exit_code':None,'original_native_outcome':'UNKNOWN','installer_log_claims_correspond_to_success':True,
        'operational_use_authorized':False,'original_T047_verified':False,'deployed':False,
        'findings':['Preserved files and installer logs support extraction provenance, not original native exit reconstruction','Bundled initcluster explicitly writes wildcard listen_addresses; unprepared normal installation would violate retained loopback-first decision'],
        'required_next_gates':['Independent staged-tool validation eligibility with current source/trust/inventory pins','Concrete data path/secret/ACL/service-account cluster preparation reviewed before initdb','Actual bundled GUI proof of existing-cluster bypass before final Install and first server start','Post-install actual service/process/listener/effective config/authenticated SQL checks'],
        'side_effects':['Only this immutable source-assessment receipt; no native tool/server/installer/config/secret/database action'],
        'limitations':['No operational recovery/deployment approval','No standalone server/portable method substitution','Source-level branch descriptions do not prove actual GUI branch execution']
    }
    output=EV/'assessment.json';safe(output)
    with output.open('xb') as f:
        f.write((json.dumps(report,ensure_ascii=False,indent=2)+'\n').encode('utf-8'));f.flush();os.fsync(f.fileno())
    print(json.dumps({'result':report['result'],'operational_use_authorized':False,'assessment_sha256':sha(output.read_bytes())}))
if __name__=='__main__':main()
