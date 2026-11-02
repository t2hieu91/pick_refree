<#
.SYNOPSIS
Create an explicit PostgreSQL backup bundle, manifest and SHA256, without pruning.
.DESCRIPTION
APP_ENV, DATABASE_URL and EXPECTED_DATABASE must be set privately. Uses installed
PostgreSQL tools only. Does not start a database, migrate, seed or stop any app.
#>
[CmdletBinding()]
param([Parameter(Mandatory=$true)][string]$PgBin,[Parameter(Mandatory=$true)][string]$OutputDirectory)
$ErrorActionPreference='Stop'
Import-Module (Join-Path $PSScriptRoot 'local-runtime.psm1') -Force
$root=Get-LocalRoot;$prior=$env:PYTHONPATH
try {
    $env:PYTHONPATH=Join-Path $root 'backend/src'
    Invoke-LocalTool (Join-Path $root 'backend/.venv/Scripts/python.exe') @('-B','-m','pickle_referee.backup','backup','--pg-bin',$PgBin,'--directory',$OutputDirectory)
} finally { $env:PYTHONPATH=$prior }
