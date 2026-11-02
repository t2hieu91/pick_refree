<#
.SYNOPSIS
Restore a trusted backup into a NEW isolated test database and verify its contents.
.DESCRIPTION
Set APP_ENV, DATABASE_URL and EXPECTED_DATABASE privately. Target must be a NEW
pick_refree_test_restore_* (test) or pick_refree_event_restore_* (local_event).
Never drops/overwrites a DB or switches a running app. The newly restored target
is explicitly upgraded and quarantined: old sessions/grants are revoked,
generation/streams rotate and matches require scoped Admin review.
ArchiveSha256 must be obtained from a trusted source; archive SQL must be trusted.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$PgBin,[Parameter(Mandatory=$true)][string]$BackupDirectory,
      [Parameter(Mandatory=$true)][string]$ArchiveSha256,[switch]$TrustedArchive)
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'local-runtime.psm1') -Force
$root=Get-LocalRoot;$prior=$env:PYTHONPATH
try {
    $env:PYTHONPATH=Join-Path $root 'backend/src'
    $arguments=@('-B','-m','pickle_referee.backup','restore','--pg-bin',$PgBin,'--directory',$BackupDirectory,'--archive-sha256',$ArchiveSha256)
    if ($TrustedArchive) { $arguments+='--trusted-archive' }
    Invoke-LocalTool (Join-Path $root 'backend/.venv/Scripts/python.exe') $arguments
} finally { $env:PYTHONPATH=$prior }
