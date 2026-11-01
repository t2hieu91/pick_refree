<#
.SYNOPSIS
Build an immutable local-event artifact from installed offline tools and caches.
.DESCRIPTION
No installation, database creation, migration, seed, firewall change or APK install.
SkipAndroid creates a clearly labelled Backend/Web-only artifact.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Config,[switch]$SkipAndroid,[string]$BuildId,[string]$SigningConfig)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'local-runtime.psm1') -Force
$root=Get-LocalRoot
$settings=Read-LocalConfig (Get-LocalPath $root $Config)
$python=Get-LocalPath $root $settings.python_executable
$node=Get-LocalPath $root $settings.node_executable
foreach ($tool in @($python,$node)) { if (-not (Test-Path -LiteralPath $tool -PathType Leaf)) { throw 'An installed tool is missing; prepare it manually.' } }
if (-not $BuildId) { $BuildId='event-'+[DateTime]::UtcNow.ToString('yyyyMMdd-HHmmss')+'-'+[Guid]::NewGuid().ToString('N').Substring(0,8) }
if ($BuildId -notmatch '^[a-zA-Z0-9][a-zA-Z0-9_-]{0,79}$') { throw 'Invalid build identifier.' }
$destination=Join-Path (Get-LocalPath $root $settings.artifact_root) $BuildId
if (Test-Path -LiteralPath $destination) { throw 'Artifact already exists; never overwrite it.' }
$saved=@{}
foreach ($name in @('PYTHONPATH','PUB_CACHE','JAVA_HOME','ANDROID_HOME','ANDROID_SDK_ROOT','GRADLE_USER_HOME','TEMP','TMP','CI','DART_SUPPRESS_ANALYTICS','FLUTTER_SUPPRESS_ANALYTICS','HTTP_PROXY','HTTPS_PROXY','PICKLE_EVENT_KEYSTORE_PATH','PICKLE_EVENT_STORE_PASSWORD','PICKLE_EVENT_KEY_PASSWORD','PICKLE_EVENT_KEY_ALIAS','PICKLE_EVENT_ALLOW_HTTP')) { $saved[$name]=[Environment]::GetEnvironmentVariable($name) }
try {
    $env:TEMP=Join-Path $root '.tools/tmp';$env:TMP=$env:TEMP
    New-Item -ItemType Directory -Path $env:TEMP -Force|Out-Null
    $env:HTTP_PROXY='http://127.0.0.1:9';$env:HTTPS_PROXY='http://127.0.0.1:9'
    $env:FLUTTER_SUPPRESS_ANALYTICS='true'
    if (-not $SkipAndroid) {
        if ($SigningConfig) {
            $private=Get-Content -LiteralPath (Get-LocalPath $root $SigningConfig) -Raw -Encoding UTF8|ConvertFrom-Json
            $env:PICKLE_EVENT_KEYSTORE_PATH=$private.keystore_path;$env:PICKLE_EVENT_KEY_ALIAS=$private.key_alias
            $env:PICKLE_EVENT_STORE_PASSWORD=$private.store_password;$env:PICKLE_EVENT_KEY_PASSWORD=$private.key_password
        }
        if (-not $env:PICKLE_EVENT_KEYSTORE_PATH -or -not $env:PICKLE_EVENT_STORE_PASSWORD -or -not $env:PICKLE_EVENT_KEY_PASSWORD) { throw 'Configure the approved local-event signing key/passwords privately before Android build.' }
        if (-not (Test-Path -LiteralPath $env:PICKLE_EVENT_KEYSTORE_PATH -PathType Leaf)) { throw 'Prepared signing keystore is missing.' }
        $env:PICKLE_EVENT_ALLOW_HTTP=($settings.transport -eq 'http').ToString().ToLowerInvariant()
    }
    Push-Location (Join-Path $root 'web-admin')
    try {
        Invoke-LocalTool $node @('node_modules/typescript/bin/tsc','-b')
        Invoke-LocalTool $node @('node_modules/vite/bin/vite.js','build')
    } finally { Pop-Location }
    New-Item -ItemType Directory -Path (Join-Path $destination 'web'),(Join-Path $destination 'backend/src') -Force | Out-Null
    foreach ($item in Get-ChildItem -LiteralPath (Join-Path $root 'web-admin/dist') -Force) {
        Copy-Item -LiteralPath $item.FullName -Destination (Join-Path $destination 'web') -Recurse
    }
    $source=Join-Path $root 'backend/src'
    foreach ($file in Get-ChildItem -LiteralPath $source -Recurse -File -Filter '*.py') {
        if (($file.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0) { throw 'Source reparse point is not supported.' }
        $relative=$file.FullName.Substring($source.Length+1);$target=Join-Path (Join-Path $destination 'backend/src') $relative
        New-Item -ItemType Directory -Path (Split-Path $target -Parent) -Force | Out-Null
        Copy-Item -LiteralPath $file.FullName -Destination $target
    }
    $migrationSource=Join-Path $root 'backend/migrations'
    foreach ($file in Get-ChildItem -LiteralPath $migrationSource -Recurse -File -Filter '*.py') {
        $target=Join-Path (Join-Path $destination 'backend/migrations') $file.FullName.Substring($migrationSource.Length+1)
        New-Item -ItemType Directory -Path (Split-Path $target -Parent) -Force | Out-Null
        Copy-Item -LiteralPath $file.FullName -Destination $target
    }
    foreach ($name in @('alembic.ini','requirements.lock','pyproject.toml')) { Copy-Item -LiteralPath (Join-Path $root "backend/$name") -Destination (Join-Path $destination "backend/$name") }
    if (-not $SkipAndroid) {
        $env:JAVA_HOME=Get-LocalPath $root $settings.java_home
        $env:ANDROID_HOME=Get-LocalPath $root $settings.android_sdk;$env:ANDROID_SDK_ROOT=$env:ANDROID_HOME
        $env:PUB_CACHE=Get-LocalPath $root $settings.pub_cache;$env:CI='true';$env:DART_SUPPRESS_ANALYTICS='true'
        if (-not $env:GRADLE_USER_HOME) { $env:GRADLE_USER_HOME=Join-Path $env:USERPROFILE '.gradle' }
        $gradle=Get-OfflineGradle $root $env:GRADLE_USER_HOME
        foreach ($abi in @('arm','arm64','x64')) {
            $engine=Join-Path (Get-LocalPath $root $settings.flutter_root) "bin/cache/artifacts/engine/android-$abi-release"
            if (-not (Test-Path -LiteralPath (Join-Path $engine 'flutter.jar'))) { throw 'A required Flutter release engine is not cached; prepare it manually.' }
        }
        if (-not (Test-Path -LiteralPath (Join-Path $root 'mobile/.dart_tool/package_config.json'))) { throw 'Mobile dependencies must be restored offline before building.' }
        Assert-CachedSqlite $root
        $defines=@('LOCAL_EVENT=true',('LOCAL_EVENT_ALLOW_HTTP='+($settings.transport -eq 'http').ToString().ToLowerInvariant()))
        $encoded=($defines|ForEach-Object {[Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($_))}) -join ','
        Push-Location (Join-Path $root 'mobile/android')
        try { Invoke-LocalTool $gradle @('--offline','--no-daemon','-Pandroid.builder.sdkDownload=false','-Ptarget-platform=android-arm,android-arm64,android-x64',"-Ptarget=$root/mobile/lib/main.dart","-Pdart-defines=$encoded",'app:assembleLocalEvent') }
        finally { Pop-Location }
        $apk=Join-Path $root 'mobile/build/app/outputs/apk/localEvent/app-localEvent.apk'
        if (-not (Test-Path -LiteralPath $apk)) { throw 'The expected signed local-event APK is missing.' }
        New-Item -ItemType Directory -Path (Join-Path $destination 'android') | Out-Null
        Copy-Item -LiteralPath $apk -Destination (Join-Path $destination 'android/local-event.apk')
    }
    $env:PYTHONPATH=Join-Path $destination 'backend/src'
    Invoke-LocalTool $python @('-B','-c','import sys;from pathlib import Path;from pickle_referee.local_runtime import build_manifest;build_manifest(Path(sys.argv[1]),sys.argv[2],sys.argv[3])',$destination,$BuildId,$settings.transport)
    Write-Output "Built artifact: $destination"
    if ($SkipAndroid) { Write-Output 'Backend/Web only: no Android package or full event acceptance claimed.' }
} finally { foreach ($name in $saved.Keys) { [Environment]::SetEnvironmentVariable($name,$saved[$name]) } }
