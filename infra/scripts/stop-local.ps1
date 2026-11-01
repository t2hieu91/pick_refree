<#
.SYNOPSIS
Stop only the exact local-event backend identified by its ownership record.
.DESCRIPTION
Checks PID, creation time, executable and instance marker. Does not stop PostgreSQL,
other Python/Node processes, dev servers, or a process that merely reused the port.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$StateFile)
Set-StrictMode -Version Latest
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'local-runtime.psm1') -Force
$statePath=Get-LocalPath (Get-LocalRoot) $StateFile
$record=Get-Content -LiteralPath $statePath -Raw -Encoding UTF8|ConvertFrom-Json
if ($record.format -ne 'PICKLE_LOCAL_INSTANCE_V1') { throw 'Invalid ownership record.' }
if ($record.phase -eq 'STOPPED') { Write-Output 'Instance is already recorded as stopped.';exit 0 }
Stop-OwnedLocalProcess $record
$record.phase='STOPPED'
$record|Add-Member -NotePropertyName stopped_utc -NotePropertyValue ([DateTime]::UtcNow.ToString('o')) -Force
$record|ConvertTo-Json -Depth 5|Set-Content -LiteralPath $statePath -Encoding UTF8
Write-Output 'Owned event instance stopped. Database and other processes were left running.'
