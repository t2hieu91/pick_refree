<#
.SYNOPSIS
Create one persistent private Android local-event signing identity outside Git.
.DESCRIPTION
Refuses an existing directory. Passwords are generated in memory and supplied to
keytool through environment variables, never command arguments or console output.
Keep the resulting private directory for future APK updates; do not commit it.
#>
[CmdletBinding()]
param([string]$Directory='.tools/local-event/signing',[Parameter(Mandatory=$true)][string]$JavaHome)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'local-runtime.psm1') -Force
$root=Get-LocalRoot;$destination=Get-LocalPath $root $Directory
$privateBoundary=(Join-Path $root '.tools')+[IO.Path]::DirectorySeparatorChar
if (-not ($destination+[IO.Path]::DirectorySeparatorChar).StartsWith($privateBoundary,[StringComparison]::OrdinalIgnoreCase)) { throw 'Use a new private directory within ignored .tools; never a tracked source path.' }
if (Test-Path -LiteralPath $destination) { throw 'Signing directory already exists. Preserve the existing identity; do not regenerate it.' }
$keytool=Join-Path (Get-LocalPath $root $JavaHome) 'bin/keytool.exe'
if (-not (Test-Path -LiteralPath $keytool -PathType Leaf)) { throw 'Installed JDK keytool is missing; no download.' }
New-Item -ItemType Directory -Path $destination | Out-Null
$identity=[Security.Principal.WindowsIdentity]::GetCurrent()
& icacls.exe $destination '/inheritance:r' '/grant:r' ('*'+$identity.User.Value+':(OI)(CI)F') '*S-1-5-18:(OI)(CI)F' | Out-Null
if ($LASTEXITCODE -ne 0) { throw 'Cannot restrict the new signing directory ACL; no key was created.' }
$bytes=New-Object byte[] 32;$random=[Security.Cryptography.RandomNumberGenerator]::Create()
try { $random.GetBytes($bytes) } finally { $random.Dispose() }
$password=[Convert]::ToBase64String($bytes).TrimEnd('=').Replace('+','-').Replace('/','_')
$savedStore=$env:PICKLE_EVENT_STORE_PASSWORD;$savedKey=$env:PICKLE_EVENT_KEY_PASSWORD
try {
    $env:PICKLE_EVENT_STORE_PASSWORD=$password;$env:PICKLE_EVENT_KEY_PASSWORD=$password
    $store=Join-Path $destination 'local-event.p12'
    Invoke-LocalTool $keytool @('-genkeypair','-noprompt','-storetype','PKCS12','-keystore',$store,'-alias','local-event','-keyalg','RSA','-keysize','3072','-sigalg','SHA256withRSA','-validity','3650','-dname','CN=Pickle Referee Local Event','-storepass:env','PICKLE_EVENT_STORE_PASSWORD','-keypass:env','PICKLE_EVENT_KEY_PASSWORD')
    [ordered]@{keystore_path=$store;key_alias='local-event';store_password=$password;key_password=$password}|ConvertTo-Json|Set-Content -LiteralPath (Join-Path $destination 'signing.private.json') -Encoding UTF8
    Write-Output 'Persistent local-event signing identity created in the private directory. No password was printed.'
} finally { $env:PICKLE_EVENT_STORE_PASSWORD=$savedStore;$env:PICKLE_EVENT_KEY_PASSWORD=$savedKey;$password=$null }
