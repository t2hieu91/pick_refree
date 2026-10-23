$ErrorActionPreference = 'Stop'
Set-StrictMode -Version Latest
foreach ($scope in @(Get-ExecutionPolicy -List)) { if ([string]$scope.ExecutionPolicy -ne 'Undefined') { throw 'Configured execution policy; no source execution' } }
$root = 'D:\Projects\pick_refree'
if ($PWD.Path -ne $root) { throw 'Wrong workspace' }
$ev = Join-Path $root 'docs/verification/T-04.7/reconcile-001'
$old = Join-Path $root 'docs/verification/T-04.7/attempt-003'
$base = Join-Path $root '.tools/pg-first-start-003'
$stage = Join-Path $base 'stage'
function OrdinaryPath([string]$path) {
    $full = [IO.Path]::GetFullPath($path)
    if (-not ($full -eq $root -or $full.StartsWith($root + '\', [StringComparison]::OrdinalIgnoreCase))) { throw 'Path outside workspace' }
    $probe = [IO.Path]::GetPathRoot($full)
    foreach ($part in $full.Substring($probe.Length).Split('\')) {
        if (-not $part) { continue }
        $probe = Join-Path $probe $part
        $item = Get-Item -LiteralPath $probe -Force
        if ($item.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw "Reparse path: $probe" }
    }
}
function HashText([string]$text) {
    $sha = [Security.Cryptography.SHA256]::Create()
    try { return ([BitConverter]::ToString($sha.ComputeHash([Text.Encoding]::UTF8.GetBytes($text)))).Replace('-', '').ToLowerInvariant() } finally { $sha.Dispose() }
}
function Canon($value) {
    if ($null -eq $value) { return $null }
    if ($value -is [string] -or $value.GetType().IsValueType) { return $value }
    if ($value -is [Collections.IDictionary]) { $o = [ordered]@{}; foreach ($k in @($value.Keys | Sort-Object)) { $o[[string]$k] = Canon $value[$k] }; return $o }
    if ($value -is [array]) { $items = [Collections.Generic.List[object]]::new(); foreach ($element in $value) { $items.Add((Canon $element)) }; return ,$items.ToArray() }
    if ($value -is [pscustomobject]) { $o = [ordered]@{}; foreach ($p in @($value.PSObject.Properties | Sort-Object Name)) { $o[$p.Name] = Canon $p.Value }; return $o }
    return $value
}
function CanonHash($value) { return HashText (ConvertTo-Json -InputObject (Canon $value) -Depth 40 -Compress) }
$pins = [ordered]@{
    'contracts/task-manifests/T-04.7.json' = 'd8680a5a43af9d21b84a6df3941ac751ee50a2bd953c300d2875b92287e89a2c'
    'docs/verification/T-04.7/attempt-003/stage.ps1' = '204807f7bb4ae0083648468ef05df033021c01fffe4c2e803247ff21dd25649f'
    'docs/verification/T-04.7/attempt-003/stage-child.ps1' = '162e9008ff6b446290d16b86ea86e7b077a0b2288f512d7365da2755dc7546bb'
    'docs/verification/T-04.5/discovery.ps1' = 'bc6c816762875489180957adb2c668a34a05cd98d081a6a11a88027bb3140a0f'
}
OrdinaryPath $ev
$output = Join-Path $ev 'observation.json'
if (Test-Path -LiteralPath $output) { throw 'Immutable output already exists' }
foreach ($pin in $pins.GetEnumerator()) { $p = Join-Path $root $pin.Key; OrdinaryPath $p; if ((Get-FileHash -LiteralPath $p -Algorithm SHA256).Hash -ne $pin.Value) { throw "Source drift: $($pin.Key)" } }
$receipts = @('child-start.json','host-before.json','extract-start.json','native-process.json','native-exit.json','extract-failure.json','child-failure.json','launch-completed.json','launch-error.json')
$receiptHashes = foreach ($name in $receipts) { $p = Join-Path $old $name; OrdinaryPath $p; @{path=$p.Substring($root.Length+1);sha256=(Get-FileHash -LiteralPath $p).Hash.ToLowerInvariant()} }
$native = Get-Content -Raw -LiteralPath (Join-Path $old 'native-exit.json') | ConvertFrom-Json
$wrapper = Get-Content -Raw -LiteralPath (Join-Path $old 'launch-completed.json') | ConvertFrom-Json
if ($null -ne $native.exit_code -or $wrapper.exit_code -ne 1) { throw 'Unexpected preserved failure evidence' }
$allProcesses = @(Get-CimInstance Win32_Process)
$related = @($allProcesses | Where-Object { $_.ProcessId -in @(8148,2864) -or $_.ParentProcessId -in @(8148,2864) -or $_.Name -match '^(postgres|pg_ctl|initdb|postgresql.*)\.exe$' -or ($_.ExecutablePath -and $_.ExecutablePath.StartsWith($base, [StringComparison]::OrdinalIgnoreCase)) } | Select-Object ProcessId,ParentProcessId,Name,CreationDate,ExecutablePath)
# No command lines are captured: process arguments may contain credentials.
$discoverySource = [IO.File]::ReadAllText((Join-Path $root 'docs/verification/T-04.5/discovery.ps1'))
$discovery = & ([scriptblock]::Create($discoverySource)) | ConvertFrom-Json
$vc = @(); foreach ($p in @('HKLM:\SOFTWARE\Microsoft\VisualStudio\14.0\VC\Runtimes\x64','HKLM:\SOFTWARE\WOW6432Node\Microsoft\VisualStudio\14.0\VC\Runtimes\x64')) {
    if (Test-Path $p) { $v=Get-ItemProperty $p; $vc+=@{path=$p;installed=$v.Installed;version=$v.Version;major=$v.Major;minor=$v.Minor;bld=$v.Bld;rbld=$v.Rbld} } else { $vc+=@{path=$p;exists=$false} }
}
$accounts = @(Get-CimInstance Win32_UserAccount -Filter 'LocalAccount=True' | Select-Object -ExpandProperty SID | Sort-Object)
$selected = [ordered]@{registered_installations=$discovery.registered_installations;installed_apps=$discovery.installed_apps;matching_services=$discovery.matching_services;listeners_5432=$discovery.listeners_5432;known_locations=$discovery.known_locations;path_tools=$discovery.path_tools;vc_runtime=$vc;local_account_count=$accounts.Count;local_account_sid_sha256=(HashText ($accounts -join [char]10))}
$before = Get-Content -Raw -LiteralPath (Join-Path $old 'host-before.json') | ConvertFrom-Json
$hostEqual = (CanonHash $before.selected) -eq (CanonHash $selected)
$queue = [Collections.Generic.Queue[string]]::new(); OrdinaryPath $stage; $queue.Enqueue($stage)
$inventory = [Collections.Generic.List[object]]::new()
while ($queue.Count -gt 0) {
    $dir = $queue.Dequeue(); OrdinaryPath $dir
    foreach ($entry in @(Get-ChildItem -LiteralPath $dir -Force)) {
        if ($entry.Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Staged reparse entry; no traversal' }
        if ($entry.PSIsContainer) { $queue.Enqueue($entry.FullName) } else {
            $inventory.Add(@{path=$entry.FullName.Substring($stage.Length+1);bytes=$entry.Length;sha256=(Get-FileHash -LiteralPath $entry.FullName -Algorithm SHA256).Hash.ToLowerInvariant()})
        }
    }
}
$logs = foreach ($name in @('install-postgresql.log','installbuilder_installer.log')) {
    $p = Join-Path (Join-Path $base 'temp') $name; OrdinaryPath $p
    $item = Get-Item -LiteralPath $p
    if ($item.Length -gt 10MB) { throw 'Log exceeds bounded read size' }
    $tail = Get-Content -LiteralPath $p -Tail 30
    @{path=$p.Substring($root.Length+1);bytes=$item.Length;sha256=(Get-FileHash -LiteralPath $p).Hash.ToLowerInvariant();self_report_completed=[bool]($tail -match 'Installation completed');self_report_exit_zero=[bool]($tail -match 'Exiting with code 0')}
}
$required = foreach ($relative in @('bin/postgres.exe','bin/initdb.exe','bin/pg_ctl.exe','bin/psql.exe','bin/pg_dump.exe','bin/pg_restore.exe','installer/server/initcluster.ps1')) {
    $p = Join-Path $stage $relative; OrdinaryPath $p; $item = Get-Item -LiteralPath $p
    @{path=$relative;sha256=(Get-FileHash -LiteralPath $p).Hash.ToLowerInvariant();file_version=$item.VersionInfo.FileVersion;product_version=$item.VersionInfo.ProductVersion}
}
$safe = $hostEqual -and $related.Count -eq 0 -and @($discovery.skipped_paths).Count -eq 0
$report = [ordered]@{
    task_id='T-04.7';attempt_id='T-04.7-A03-RECONCILE-002';observed_at_utc=[DateTime]::UtcNow.ToString('o')
    result=$(if($safe){'RECONCILED_WRAPPER_FAILED_NATIVE_UNKNOWN'}else{'BLOCKED_OBSERVATION'})
    wrapper_exit_code=1;native_exit_code=$null;native_outcome='UNKNOWN';old_receipt_hashes=@($receiptHashes)
    related_processes=$related;host_state_equal=$hostEqual;before_recomputed_sha256=(CanonHash $before.selected);current_host_sha256=(CanonHash $selected)
    current_host_selected=$selected;discovery_skipped_paths=@($discovery.skipped_paths)
    stage_file_count=$inventory.Count;stage_inventory=@($inventory.ToArray());required_files=@($required);installer_log_claims=@($logs)
    installer_relaunched=$false;staged_binary_invoked=$false;task_verified=$false
    limits=@('No exit-code reconstruction or retroactive extraction PASS','Current process absence is point-in-time observation','Only stage inventoried; restricted temp subdirectories untouched and unasserted','Only two named root temp logs hashed; contents omitted to avoid sensitive logging','No persistent host mutation or database/server/service action')
    next_safe_action='Independent output review; preserve A03; any recovery/deployment needs separate reviewed manifest'
}
$bytes=[Text.UTF8Encoding]::new($false).GetBytes(($report | ConvertTo-Json -Depth 45)+[char]10)
$stream=[IO.File]::Open($output,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
try { $stream.Write($bytes,0,$bytes.Length); $stream.Flush($true) } finally { $stream.Dispose() }
@{result=$report.result;stage_files=$inventory.Count;host_equal=$hostEqual;related_processes=$related.Count;output_sha256=(Get-FileHash -LiteralPath $output).Hash.ToLowerInvariant()} | ConvertTo-Json -Compress
if (-not $safe) { exit 2 }
