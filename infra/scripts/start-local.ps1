<#
.SYNOPSIS
Start one stable prebuilt event instance, with no migration, seed or database start.
.DESCRIPTION
Set PICKLE_EVENT_DATABASE_URL privately. LAN binding requires AllowLan.
HTTPS uses configured certificates and normal trust validation. The process record
contains ownership data only; stop-local never targets a process by port/name alone.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$Config,[Parameter(Mandatory=$true)][string]$Artifact,[ValidateSet('event')][string]$Mode='event',[switch]$AllowLan)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'local-runtime.psm1') -Force
$root=Get-LocalRoot;$settings=Read-LocalConfig (Get-LocalPath $root $Config)
$artifactPath=Get-LocalPath $root $Artifact
$manifest=Get-Content -LiteralPath (Join-Path $artifactPath 'build-manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
if ($manifest.format -ne 'PICKLE_LOCAL_EVENT_V1') { throw 'Select a built event artifact.' }
if ($manifest.transport_profile -ne $settings.transport) { throw 'Build transport profile differs from runtime configuration; select the matching artifact.' }
if (-not $env:PICKLE_EVENT_DATABASE_URL) { throw 'Set PICKLE_EVENT_DATABASE_URL privately; no inherited dev/test DATABASE_URL fallback.' }
$address=[Net.IPAddress]::Parse($settings.bind_address)
$bytes=$address.GetAddressBytes();$loopback=[Net.IPAddress]::IsLoopback($address)
$private=$address.AddressFamily -eq [Net.Sockets.AddressFamily]::InterNetwork -and ($bytes[0] -eq 10 -or ($bytes[0] -eq 172 -and $bytes[1] -ge 16 -and $bytes[1] -le 31) -or ($bytes[0] -eq 192 -and $bytes[1] -eq 168))
if (-not ($loopback -or ($private -and $AllowLan))) { throw 'Select loopback, or explicitly AllowLan for a private interface. Wildcard/public binds are not allowed.' }
$port=[int]$settings.port
if ($port -lt 1 -or $port -gt 65535) { throw 'Invalid port.' }
if (@([Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()|Where-Object {$_.Port -eq $port}).Count) { throw 'Selected port is occupied. No existing process was stopped.' }
$origin=([UriBuilder]::new($settings.transport,$address.ToString(),$port)).Uri.GetLeftPart([UriPartial]::Authority)
$runtime=Get-LocalPath $root $settings.runtime_root
New-Item -ItemType Directory -Path $runtime -Force | Out-Null
$instance=[Guid]::NewGuid().ToString()
$statePath=Join-Path $runtime ($instance+'.json')
$outLog=Join-Path $runtime ($instance+'.out.log');$errLog=Join-Path $runtime ($instance+'.err.log')
$python=Get-LocalPath $root $settings.python_executable
$arguments=@('-B','-m','pickle_referee.local_runtime','--artifact',('"'+$artifactPath+'"'),'--bind',$address.ToString(),'--port',[string]$port,'--instance-id',$instance)
if ($AllowLan) { $arguments+='--allow-lan' }
$saved=@{}
foreach ($name in @('PYTHONPATH','APP_ENV','DATABASE_URL','EXPECTED_DATABASE','ALLOWED_ORIGINS','AUTH_ALLOW_HTTP_DEV','AUTH_ALLOW_HTTP_LOCAL_EVENT','DASHBOARD_DEV_PRESENCE','TLS_CERT_FILE','TLS_KEY_FILE')) { $saved[$name]=[Environment]::GetEnvironmentVariable($name) }
$launcher=$null;$owned=$null
try {
    $env:PYTHONPATH=Join-Path $artifactPath 'backend/src';$env:APP_ENV='local_event'
    $env:DATABASE_URL=$env:PICKLE_EVENT_DATABASE_URL;$env:EXPECTED_DATABASE=$settings.expected_database
    $env:ALLOWED_ORIGINS=ConvertTo-Json -InputObject @($origin) -Compress
    $env:AUTH_ALLOW_HTTP_DEV=$null;$env:DASHBOARD_DEV_PRESENCE=$null
    $env:AUTH_ALLOW_HTTP_LOCAL_EVENT=if ($settings.transport -eq 'http') { 'true' } else { $null }
    $env:TLS_CERT_FILE=$null;$env:TLS_KEY_FILE=$null
    if ($settings.transport -eq 'https') {
        $env:TLS_CERT_FILE=Get-LocalPath $root $settings.tls_certificate_file
        $env:TLS_KEY_FILE=Get-LocalPath $root $settings.tls_private_key_file
        foreach ($path in @($env:TLS_CERT_FILE,$env:TLS_KEY_FILE)) { if (-not (Test-Path -LiteralPath $path -PathType Leaf)) { throw 'Prepared TLS certificate/key is missing.' } }
    }
    $launcher=Start-Process -FilePath $python -ArgumentList $arguments -WorkingDirectory $artifactPath -WindowStyle Hidden -RedirectStandardOutput $outLog -RedirectStandardError $errLog -PassThru
    $ready=$null
    for ($attempt=0;$attempt -lt 12;$attempt++) {
        try { $probe=Invoke-RestMethod -Uri ($origin+'/ready') -TimeoutSec 3 -ErrorAction Stop; if ($probe.instance_id -eq $instance -and $probe.build_id -eq $manifest.build_id -and $probe.status -eq 'ready') { $ready=$probe;break } }
        catch { if ($launcher.HasExited) { break } }
        Start-Sleep -Milliseconds 250
    }
    if (-not $ready) { throw 'Event instance did not become ready. Inspect its private runtime logs; do not reuse another server response.' }
    $owned=Get-LocalProcessIdentity -OwnedProcessId $ready.pid -Instance $instance
    $record=[ordered]@{format='PICKLE_LOCAL_INSTANCE_V1';instance_id=$instance;pid=[int]$ready.pid;created_utc=$owned.CreationDate.ToUniversalTime().ToString('o');executable=$owned.ExecutablePath;artifact=$artifactPath;build_id=$manifest.build_id;origin=$origin;phase='RUNNING';log=$errLog}
    $record|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $statePath -Encoding UTF8
    Write-Output "Ready: $origin"
    Write-Output "Ownership record: $statePath"
} catch {
    if ($launcher) {
        $candidates=@(Get-CimInstance Win32_Process -Filter "ParentProcessId=$($launcher.Id)" -ErrorAction SilentlyContinue)
        $parent=Get-CimInstance Win32_Process -Filter "ProcessId=$($launcher.Id)" -ErrorAction SilentlyContinue
        if ($parent) { $candidates+=$parent }
        foreach ($candidate in $candidates) {
            if ($candidate.CommandLine -like '*pickle_referee.local_runtime*' -and $candidate.CommandLine -like "*$instance*") {
                Stop-OwnedLocalProcess ([pscustomobject]@{pid=$candidate.ProcessId;instance_id=$instance;created_utc=$candidate.CreationDate.ToUniversalTime().ToString('o');executable=$candidate.ExecutablePath})
            }
        }
    }
    throw
} finally { foreach ($name in $saved.Keys) { [Environment]::SetEnvironmentVariable($name,$saved[$name]) } }
