[CmdletBinding()]
param([string]$ApiHealthUri, [string]$WorkspaceRoot)
$ErrorActionPreference = 'Stop'
$root = if ($WorkspaceRoot) { [IO.Path]::GetFullPath($WorkspaceRoot) } else { [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..')) }
$config = Get-Content -LiteralPath (Join-Path $root 'infra/toolchain/toolchain.json') -Raw -Encoding UTF8 | ConvertFrom-Json
function Native-Version([string]$Executable, [string[]]$Arguments) {
    $output = (& $Executable @Arguments 2>&1 | Out-String).Trim()
    $code = $LASTEXITCODE
    if ($code -ne 0) { throw "Version command failed: $([IO.Path]::GetFileName($Executable))" }
    return $output
}
$python = Native-Version (Join-Path $root $config.python.path) @('--version')
$node = Native-Version (Join-Path $root $config.node.path) @('--version')
$uv = Native-Version (Join-Path $root $config.uv.path) @('--version')
$postgres = Native-Version $config.postgresql.client_path @('--version')
$gitCommand = Get-Command git.exe -ErrorAction Stop
$git = Native-Version $gitCommand.Source @('--version')
if ($python -ne "Python $($config.python.version)") { throw 'Python version differs from lock.' }
if ($node -ne "v$($config.node.version)") { throw 'Node version differs from lock.' }
if ($uv -notlike "uv $($config.uv.version)*") { throw 'uv version differs from lock.' }
if ($postgres -notmatch [regex]::Escape($config.postgresql.version)) { throw 'PostgreSQL client differs from lock.' }
$service = Get-Service -Name $config.postgresql.service_name -ErrorAction Stop
if ($service.Status -ne 'Running') { throw 'Selected PostgreSQL service is not running; no automatic restart.' }
$listeners = @([Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners() | Where-Object { $_.Port -eq $config.postgresql.port })
if ($listeners.Count -eq 0) { throw 'Selected database port has no listener.' }
foreach ($listener in $listeners) {
    if (-not [Net.IPAddress]::IsLoopback($listener.Address)) { throw 'Selected database port has a non-loopback listener.' }
}
foreach ($file in @('infra/toolchain/backend.requirements.lock','infra/toolchain/web/package.json','infra/toolchain/web/package-lock.json')) {
    if (-not (Test-Path -LiteralPath (Join-Path $root $file))) { throw "Missing reference lock: $file" }
}
$api = 'NOT_CONFIGURED_PRE_T05'
if ($ApiHealthUri) {
    $uri = [Uri]$ApiHealthUri
    if ($uri.Scheme -notin @('http','https') -or $uri.Host -notin @('127.0.0.1','localhost','[::1]','::1') -or $uri.UserInfo) {
        throw 'Only an explicitly supplied credential-free loopback health URL is permitted.'
    }
    $response = Invoke-WebRequest -Uri $uri.AbsoluteUri -UseBasicParsing -TimeoutSec 5 -MaximumRedirection 0
    if ($response.StatusCode -ne 200) { throw 'Explicit API health did not return HTTP 200.' }
    $api = 'HTTP_200_EXPLICIT_LOOPBACK_ENDPOINT'
}
[ordered]@{
    status = 'READY_PRE_T05'
    python = $python
    node = $node
    npm = $config.npm.version
    npm_evidence = 'LOCKED_PACKAGE_METADATA; no npm updater invoked'
    uv = $uv
    git = $git
    postgresql_client = $postgres
    postgresql_service = $service.Status.ToString()
    postgresql_listeners = @($listeners | ForEach-Object { $_.ToString() })
    database_scope = 'SERVICE_RUNNING_ONLY; current SQL evidence recorded separately; no schema/app health claim'
    api = $api
    android = 'SKIPPED_BY_USER'
    production_app_restores = 'DEFERRED_UNTIL_T05_MANIFESTS'
    mutations = 'NONE'
} | ConvertTo-Json -Depth 4
