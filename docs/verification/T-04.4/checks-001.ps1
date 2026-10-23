$ErrorActionPreference='Stop'
function Assert($value,$why){if(-not $value){throw $why}}
function TextSHA([string]$v){[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($v))).ToLower()}
function FileSHA([string]$path){$stream=[IO.File]::OpenRead($path);$sha=[Security.Cryptography.SHA256]::Create();try{[Convert]::ToHexString($sha.ComputeHash($stream)).ToLower()}finally{$stream.Dispose();$sha.Dispose()}}
function ValidateGraph($tasks){
$seen=@{};$active=@{}
function Visit($id){Assert ($null-ne $tasks.$id) "Unknown dependency $id";Assert (-not $active[$id]) "Cycle $id";if($seen[$id]){return};$active[$id]=$true;foreach($d in $tasks.$id.depends_on){Visit $d};$active[$id]=$false;$seen[$id]=$true}
foreach($p in $tasks.PSObject.Properties){Visit $p.Name;$t=$p.Value;if($t.parent_task_id){Assert ($tasks.($t.parent_task_id).subtask_ids-contains $p.Name) 'Parent backlink'};foreach($c in $t.subtask_ids){Assert ($null-ne $tasks.$c -and $tasks.$c.parent_task_id-eq $p.Name) 'Child backlink'}}
}
$s=Get-Content docs/task-status.json -Raw|ConvertFrom-Json
$m=Get-Content contracts/task-manifests/T-04.4.json -Raw|ConvertFrom-Json
$output=Get-Content docs/backend-lock-tool.json -Raw|ConvertFrom-Json
$download=Get-Content docs/verification/T-04.4/phase-download-001.json -Raw|ConvertFrom-Json
$extract=Get-Content docs/verification/T-04.4/phase-extract-001.json -Raw|ConvertFrom-Json
$smoke=Get-Content docs/verification/T-04.4/phase-smoke-001.json -Raw|ConvertFrom-Json
foreach($phase in @($download,$extract,$smoke)){Assert ($phase.exit_code-eq 0 -and $phase.observed.result-eq 'PASS') 'Actual phase failed'}
$pin=$m.official_archive.sha256
Assert ((FileSHA '.tools/downloads/uv-0.13.5-x86_64-pc-windows-msvc.zip')-eq $pin -and $download.observed.archive_sha256-eq $pin -and $smoke.observed.archive_sha256-eq $pin) 'Archive pin'
$receipt=Get-Content docs/verification/T-04.4/extraction-files-001.json -Raw|ConvertFrom-Json
$receiptHash=FileSHA 'docs/verification/T-04.4/extraction-files-001.json'
Assert ($receiptHash-eq $extract.observed.extraction_receipt_sha256 -and $receiptHash-eq $smoke.observed.extraction_receipt_sha256) 'Extraction receipt changed'
$expectedRuntime=[IO.Path]::GetFullPath((Join-Path $PWD '.tools/uv-0.13.5'))
Assert ($receipt.runtime_path-eq $expectedRuntime -and $receipt.archive_sha256-eq $pin) 'Runtime receipt scope'
foreach($f in $receipt.files){$path=[IO.Path]::GetFullPath((Join-Path $expectedRuntime $f.path));Assert ($path.StartsWith($expectedRuntime+[IO.Path]::DirectorySeparatorChar,[StringComparison]::OrdinalIgnoreCase)) 'Receipt path escape';Assert ((FileSHA $path)-eq $f.sha256) "Runtime file changed $($f.path)"}
$q=[Collections.Generic.Queue[string]]::new();$q.Enqueue($expectedRuntime);$fileCount=0
while($q.Count){$dir=$q.Dequeue();foreach($path in [IO.Directory]::EnumerateFileSystemEntries($dir)){$attributes=[IO.File]::GetAttributes($path);Assert (-not($attributes -band [IO.FileAttributes]::ReparsePoint)) 'Runtime reparse point';if($attributes-band [IO.FileAttributes]::Directory){$q.Enqueue($path)}else{$fileCount++}}}
Assert ($fileCount-eq $receipt.files.Count -and $fileCount-eq $extract.observed.verified_file_count -and $fileCount-eq $smoke.observed.verified_runtime_file_count) 'Runtime file set/count'
$uv=Join-Path $expectedRuntime 'uv.exe'
$expectedPython=[IO.Path]::GetFullPath((Join-Path $PWD '.tools/python-3.14.9/python.exe'))
Assert ($smoke.observed.runtime.executable-eq $uv -and $output.observed_runtime.executable-eq $uv -and $output.selected_python-eq $expectedPython -and $smoke.observed.selected_python-eq $expectedPython -and $output.lock_help_locked_flag -and $smoke.observed.lock_help_locked_flag) 'Isolated uv executable/interpreter projection'
Assert ($smoke.observed.runtime.version -match '^uv 0\.13\.5(?:\s|$)') 'uv version'
Assert ($output.runtime_path-eq $expectedRuntime -and $output.observed_runtime.version-eq $smoke.observed.runtime.version -and $output.observed_status-eq 'RUNTIME_SMOKE_PASSED' -and $output.parent_task_complete-eq $false) 'Output runtime claim'
Assert (($output.observed_runtime|ConvertTo-Json -Compress)-eq ($smoke.observed.runtime|ConvertTo-Json -Compress)) 'Runtime projection'
Assert ($output.app_dependency_compatibility-eq 'NOT_CHECKED' -and $output.archive_sha256-eq $pin) 'False parent compatibility claim'
Assert (-not(Test-Path '.tools/downloads/uv-0.13.5-x86_64-pc-windows-msvc.zip.partial')) 'Unreconciled partial archive'
foreach($f in $m.inputs){Assert ((FileSHA $f.path)-eq $f.sha256) "Input drift $($f.path)"}
Assert ((FileSHA contracts/task-manifests/T-04.4.json)-eq $s.tasks.'T-04.4'.manifest_fingerprint) 'Child manifest drift'
Assert ((FileSHA contracts/task-manifests/T-04.json)-eq $s.tasks.'T-04'.manifest_fingerprint) 'Parent manifest drift'
Assert ((TextSHA $m.definition_text)-eq $s.tasks.'T-04.4'.definition_sha256) 'Child definition drift'
$roots=@($s.tasks.PSObject.Properties.Name|Where-Object{$_-match '^T-[0-9]{2}$'})
Assert ($roots.Count-eq 63) 'Root count'
foreach($row in Get-Content plan.md|Where-Object{$_-match '^\| T-\d{2} \|'}){$id=($row-split '\|')[1].Trim();Assert ((TextSHA $row)-eq $s.tasks.$id.definition_sha256) "Root definition $id";$deps=@([regex]::Matches(($row-split '\|')[2],'T-\d{2}')|ForEach-Object{$_.Value});Assert (($deps-join ',')-eq ($s.tasks.$id.depends_on-join ',')) "Root deps $id"}
ValidateGraph $s.tasks
$fake=$s.tasks|ConvertTo-Json -Depth 70|ConvertFrom-Json;$fake.'T-04.4'.depends_on=@('MISSING-ID');$reject=$false;try{ValidateGraph $fake}catch{$reject=$true};Assert $reject 'Unknown dependency not rejected'
$fake=$s.tasks|ConvertTo-Json -Depth 70|ConvertFrom-Json;$fake.'T-04.4'.depends_on=@('T-04.4');$reject=$false;try{ValidateGraph $fake}catch{$reject=$true};Assert $reject 'Cycle not rejected'
Assert ($s.tasks.'T-04'.status-ne 'VERIFIED') 'Parent falsely completed'
foreach($id in @('T-01','T-02','T-03','T-04.1','T-04.2','T-04.3')){Assert ($s.tasks.$id.status-eq 'VERIFIED') "Prior task status $id";foreach($f in $s.tasks.$id.output_fingerprints){Assert ((FileSHA $f.path)-eq $f.sha256) "Prior output $id"}}
$baseline=Get-Content docs/verification/T-04.4/file-baseline.json -Raw|ConvertFrom-Json
foreach($f in $baseline.protected_existing_tools){Assert ((FileSHA $f.path)-eq $f.sha256) "Existing user Python changed $($f.path)"}
foreach($f in $baseline.files){if($f.path-notin @('docs/task-status.json','docs/task-history.jsonl','docs/handoff.md')){Assert ((FileSHA $f.path)-eq $f.sha256) "Protected baseline changed $($f.path)"}}
$allowed=@($m.allowed_files)+@($m.coordinator_only)
foreach($f in Get-ChildItem -Recurse -File -Force){$p=[IO.Path]::GetRelativePath($PWD,$f.FullName).Replace('\','/');if($baseline.files.path-notcontains $p){$ok=$false;foreach($glob in $allowed){if($p-like $glob){$ok=$true}};Assert $ok "Outside allowlist $p"}}
$hist=@(Get-Content docs/task-history.jsonl|ForEach-Object{$_|ConvertFrom-Json})
Assert ([IO.File]::ReadAllText((Join-Path $PWD 'docs/task-history.jsonl')).EndsWith([string][char]10)) 'Audit tail'
Assert ($hist.Count-eq $s.state_revision -and @($hist.event_id|Select-Object -Unique).Count-eq $hist.Count) 'Audit count/duplicate'
for($i=0;$i-lt $hist.Count;$i++){Assert ($hist[$i].state_revision-eq $i+1 -and $hist[$i].previous_state_revision-eq $i) 'Audit sequence'}
Assert (($hist[-1]|ConvertTo-Json -Depth 80 -Compress)-eq ($s.last_transition|ConvertTo-Json -Depth 80 -Compress)) 'Last audit event'
$ho=Get-Content docs/handoff.md -Raw;Assert ($ho.Contains("generated_from_state_revision: $($s.state_revision)") -and $ho.Contains($s.last_transition.event_id)) 'Handoff stale'
$cp=Get-Content $s.checkpoint_index.active_checkpoint_ref -Raw|ConvertFrom-Json
Assert ($cp.task_id-eq 'T-04.4' -and $cp.attempt_id-eq 'T-04.4-A01' -and (FileSHA $s.checkpoint_index.active_checkpoint_ref)-eq $s.tasks.'T-04.4'.checkpoint_sha256) 'Checkpoint'
Assert ($null-eq $s.tasks.'T-04.4'.command_in_flight -and -not $s.run_control.stop_latch) 'Outstanding phase/blocker'
[ordered]@{result='PASS';task_id='T-04.4';checked_state_revision=$s.state_revision;runtime_version=$smoke.observed.runtime.version;runtime_files_verified=$fileCount;root_count=$roots.Count;effective_task_count=@($s.tasks.PSObject.Properties).Count;checks=@('Actual Download/Extract/Smoke receipts exit0/PASS and archive/receipt pins','Full current runtime file hashes/count/reparse scan and exact uv0.13.5 with verified Python selection','Prior user Python and protected workspace outputs unchanged, exact allowlist','Root63+declaredchild graph with negative unknown/cycle rejection','Parent incomplete, no app/backend dependency compatibility claim','Audit/snapshot/handoff/checkpoint/input/manifest fingerprints consistent');outputs=@{path='docs/backend-lock-tool.json';sha256=(FileSHA docs/backend-lock-tool.json)};runtime_artifact_fingerprint=@{archive_sha256=$pin;extraction_receipt_sha256=$receiptHash;runtime_file_count=$fileCount};environment=@{powershell=$PSVersionTable.PSVersion.ToString();dotnet=[Environment]::Version.ToString()};limits=@('Isolated uv only; backend lock/restore compatibility untested','ParentT-04 incomplete; T-06 helper not implemented')}|ConvertTo-Json -Depth 30
