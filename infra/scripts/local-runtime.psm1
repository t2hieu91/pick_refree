Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'

function Get-LocalRoot { [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..')) }
function Get-LocalPath([string]$Root,[string]$Value) {
    if ([string]::IsNullOrWhiteSpace($Value)) { throw 'An explicit nonempty path is required.' }
    if ([IO.Path]::IsPathRooted($Value)) { return [IO.Path]::GetFullPath($Value) }
    return [IO.Path]::GetFullPath((Join-Path $Root $Value))
}
function Read-LocalConfig([string]$Path) {
    $config = Get-Content -LiteralPath $Path -Raw -Encoding UTF8 | ConvertFrom-Json
    if ($config.schema_version -ne 1 -or $config.transport -notin @('https','http')) { throw 'Unsupported local-event configuration.' }
    if ($config.expected_database -notmatch '^pick_refree_event_[a-zA-Z0-9_]+$' -or $config.expected_database -match 'REPLACE_ME') { throw 'Configure a separate explicit event database; no dev/test fallback.' }
    return $config
}
function Invoke-LocalTool([string]$Executable,[string[]]$ToolArguments) {
    $prior = $ErrorActionPreference
    try { $ErrorActionPreference='Continue'; & $Executable @ToolArguments; $code=$LASTEXITCODE }
    finally { $ErrorActionPreference=$prior }
    if ($code -ne 0) { throw "Prepared tool failed (exit $code). Preserve output and diagnose; no online fallback." }
}
function Get-LocalProcessIdentity([int]$OwnedProcessId,[string]$Instance) {
    $process=Get-CimInstance Win32_Process -Filter "ProcessId=$OwnedProcessId" -ErrorAction Stop
    if (-not $process -or $process.CommandLine -notlike '*pickle_referee.local_runtime*' -or $process.CommandLine -notlike "*$Instance*") { throw 'Process identity does not match this local-event instance.' }
    return $process
}
function Stop-OwnedLocalProcess($Record) {
    if (-not (Get-CimInstance Win32_Process -Filter "ProcessId=$($Record.pid)" -ErrorAction Stop)) { return }
    $process=Get-LocalProcessIdentity -OwnedProcessId $Record.pid -Instance $Record.instance_id
    if ($process.CreationDate.ToUniversalTime().Ticks -ne ([DateTimeOffset]$Record.created_utc).UtcDateTime.Ticks -or $process.ExecutablePath -ne $Record.executable) { throw 'PID was reused or executable changed; no process was stopped.' }
    Stop-Process -Id $Record.pid -ErrorAction Stop
    Wait-Process -Id $Record.pid -Timeout 15 -ErrorAction SilentlyContinue
    if (Get-Process -Id $Record.pid -ErrorAction SilentlyContinue) { throw 'Owned backend did not stop; preserve its record.' }
}
function Get-OfflineGradle([string]$Root,[string]$Cache) {
    $properties=Get-Content -LiteralPath (Join-Path $Root 'mobile/android/gradle/wrapper/gradle-wrapper.properties') -Raw
    if ($properties -notmatch 'gradle-([0-9.]+)-(all|bin)\.zip') { throw 'Cannot identify the locked Gradle distribution.' }
    $version=$Matches[1];$kind=$Matches[2]
    $distribution=Join-Path $Cache "wrapper/dists/gradle-$version-$kind"
    if (-not (Test-Path -LiteralPath $distribution)) { throw 'Locked Gradle distribution is not cached. Prepare it manually; wrapper downloads are never used.' }
    $binaries=@(Get-ChildItem -LiteralPath $distribution -Filter 'gradle.bat' -File -Recurse | Where-Object {$_.Directory.Name -eq 'bin' -and $_.Directory.Parent.Name -eq "gradle-$version"})
    if ($binaries.Count -ne 1) { throw 'Expected exactly one installed locked Gradle distribution.' }
    return $binaries[0].FullName
}
function Assert-CachedSqlite([string]$Root) {
    $config=Get-Content -LiteralPath (Join-Path $Root 'mobile/.dart_tool/package_config.json') -Raw -Encoding UTF8|ConvertFrom-Json
    $package=@($config.packages|Where-Object {$_.name -eq 'sqlite3'})
    if ($package.Count -ne 1) { throw 'Prepared SQLite package configuration is missing.' }
    $uri=[Uri]$package[0].rootUri
    $packageRoot=if ($uri.IsAbsoluteUri) { $uri.LocalPath } else { Get-LocalPath (Join-Path $Root 'mobile/.dart_tool') $package[0].rootUri }
    $hashes=Get-Content -LiteralPath (Join-Path $packageRoot 'lib/src/hook/asset_hashes.dart') -Raw
    foreach ($abi in @('arm','arm64','x64')) {
        if ($hashes -notmatch ("'libsqlite3\."+$abi+"\.android\.so':\s*'([a-f0-9]{64})'")) { throw 'Prepared SQLite hash map is not supported; no download attempted.' }
        $expected=$Matches[1]
        $file=Join-Path $Root ('mobile/.dart_tool/hooks_runner/shared/sqlite3/build/download-'+$expected.Substring(0,8)+'/libsqlite3.so')
        if (-not (Test-Path -LiteralPath $file) -or (Get-FileHash -LiteralPath $file -Algorithm SHA256).Hash.ToLowerInvariant() -ne $expected) { throw "SQLite $abi is not cached with its expected hash. Prepare it manually; no online fallback." }
    }
}
Export-ModuleMember -Function Get-LocalRoot,Get-LocalPath,Read-LocalConfig,Invoke-LocalTool,Get-LocalProcessIdentity,Stop-OwnedLocalProcess,Get-OfflineGradle,Assert-CachedSqlite
