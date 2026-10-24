[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)][ValidateSet('Backend','Web')][string]$Target,
    [Parameter(Mandatory = $true)][string]$Destination,
    [string]$CacheRoot,
    [string]$WorkspaceRoot
)
$ErrorActionPreference = 'Stop'
function Invoke-OfflineTool([string]$Executable, [string[]]$ToolArguments) {
    $savedPreference = $ErrorActionPreference
    try {
        $ErrorActionPreference = 'Continue'
        & $Executable @ToolArguments
        $toolExitCode = $LASTEXITCODE
    } finally { $ErrorActionPreference = $savedPreference }
    if ($toolExitCode -ne 0) { throw "Offline tool exited $toolExitCode; preserve partial files and stop." }
}
$root = if ($WorkspaceRoot) { [IO.Path]::GetFullPath($WorkspaceRoot) } else { [IO.Path]::GetFullPath((Join-Path $PSScriptRoot '../..')) }
$boundary = [IO.Path]::GetFullPath((Join-Path $root '.tools/t04-completion')) + [IO.Path]::DirectorySeparatorChar
$destinationPath = [IO.Path]::GetFullPath($Destination)
if (-not $destinationPath.StartsWith($boundary, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'Destination must be a fresh directory below workspace .tools/t04-completion.'
}
if (Test-Path -LiteralPath $destinationPath) { throw 'Destination already exists; never overwrite or repair it automatically.' }
if (-not $CacheRoot) { $CacheRoot = Join-Path $root '.tools/t04-completion/bootstrap-cache' }
$cachePath = [IO.Path]::GetFullPath($CacheRoot)
if (-not ($cachePath + [IO.Path]::DirectorySeparatorChar).StartsWith($boundary, [StringComparison]::OrdinalIgnoreCase)) {
    throw 'CacheRoot must stay inside workspace .tools/t04-completion.'
}
foreach ($candidate in @($destinationPath, $cachePath)) {
    $ancestor = $candidate
    while ($ancestor) {
        if (Test-Path -LiteralPath $ancestor) {
            if ((Get-Item -LiteralPath $ancestor -Force).Attributes -band [IO.FileAttributes]::ReparsePoint) { throw 'Reparse paths are not supported.' }
        }
        $parent = [IO.Path]::GetDirectoryName($ancestor)
        if ($parent -eq $ancestor) { break }
        $ancestor = $parent
    }
}
$oldPath = $env:PATH
$oldUv = @{}
$oldNpm = @{}
foreach ($item in Get-ChildItem Env:) {
    if ($item.Name -like 'UV_*') { $oldUv[$item.Name] = $item.Value }
    if ($item.Name -like 'NPM_CONFIG_*') { $oldNpm[$item.Name] = $item.Value }
}
try {
    foreach ($key in @($oldUv.Keys) + @($oldNpm.Keys)) { [Environment]::SetEnvironmentVariable($key, $null, 'Process') }
    New-Item -ItemType Directory -Path $cachePath -Force | Out-Null
    if ($Target -eq 'Backend') {
        $uv = Join-Path $root '.tools/uv-0.13.5/uv.exe'
        $python = Join-Path $root '.tools/python-3.14.9/python.exe'
        $lock = Join-Path $root 'infra/toolchain/backend.requirements.lock'
        if (-not (Test-Path -LiteralPath $lock)) { throw 'Reviewed backend lock is missing.' }
        Invoke-OfflineTool $uv @('--no-config','--offline','--no-python-downloads','--cache-dir',$cachePath,'venv','--python',$python,$destinationPath)
        $envPython = Join-Path $destinationPath 'Scripts/python.exe'
        Invoke-OfflineTool $uv @('--no-config','--offline','--no-python-downloads','--cache-dir',$cachePath,'pip','sync',
            '--python',$envPython,'--no-index','--find-links',(Join-Path $root '.tools/downloads/t04-backend-download-001/wheels'),'--require-hashes',$lock)
    } else {
        $nodeRoot = Join-Path $root '.tools/node-24.19.0/node-v24.19.0-win-x64'
        $node = Join-Path $nodeRoot 'node.exe'
        $npm = Join-Path $nodeRoot 'node_modules/npm/bin/npm-cli.js'
        $env:PATH = "$nodeRoot;$oldPath"
        $npmCache = Join-Path $cachePath 'npm-cache'
        if (-not (Test-Path -LiteralPath $npmCache)) {
            Copy-Item -LiteralPath (Join-Path $root '.tools/manual-envs/web-001/npm-cache') -Destination $npmCache -Recurse
        }
        New-Item -ItemType Directory -Path $destinationPath | Out-Null
        Copy-Item -LiteralPath (Join-Path $root 'infra/toolchain/web/package.json') -Destination $destinationPath
        Copy-Item -LiteralPath (Join-Path $root 'infra/toolchain/web/package-lock.json') -Destination $destinationPath
        $utf8 = [Text.UTF8Encoding]::new($false)
        $userConfig = Join-Path $cachePath 'empty-user.npmrc'
        $globalConfig = Join-Path $cachePath 'empty-global.npmrc'
        [IO.File]::WriteAllText($userConfig, '', $utf8)
        [IO.File]::WriteAllText($globalConfig, '', $utf8)
        Invoke-OfflineTool $node @($npm,'--prefix',$destinationPath,'--userconfig',$userConfig,'--globalconfig',$globalConfig,
            '--cache',$npmCache,'--registry','https://registry.npmjs.org/','ci','--offline','--ignore-scripts',
            '--engine-strict','--include=dev','--include=optional','--no-audit','--no-fund','--update-notifier=false')
    }
    Write-Output "RESTORED_OFFLINE_REFERENCE: $Target"
} finally {
    $env:PATH = $oldPath
    foreach ($key in @($oldUv.Keys) + @($oldNpm.Keys)) {
        $value = if ($oldUv.ContainsKey($key)) { $oldUv[$key] } else { $oldNpm[$key] }
        [Environment]::SetEnvironmentVariable($key, $value, 'Process')
    }
}
