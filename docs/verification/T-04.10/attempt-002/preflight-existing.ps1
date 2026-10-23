$ErrorActionPreference='Stop'
Set-StrictMode -Version Latest
$original='D:\Projects\pick_refree\docs\verification\T-04.10\acl.ps1'
if((Get-FileHash -LiteralPath $original).Hash-ne '5aec2407b95ae368bbb6e7895e41ccea4e2079c53f8b50a6bdaa959cbd861c28'){throw 'ACL source drift'}
# Original Verify is read-only, checks exact normalized ACLs, limited token and no listener.
$null=. ([scriptblock]::Create([IO.File]::ReadAllText($original))) -Mode Verify
function Children([string]$path,[string[]]$expected){
 Ordinary $path
 $actual=@(Get-ChildItem -LiteralPath $path -Force)
 foreach($entry in $actual){Ordinary $entry.FullName;if($entry.Attributes-band [IO.FileAttributes]::ReparsePoint){throw 'Reparse child'}}
 if((@($actual|ForEach-Object{$_.Name}|Sort-Object)-join '|')-ne (@($expected|Sort-Object)-join '|')){throw 'Unexpected existing child set'}
}
Children $namespace @('PostgreSQL18')
Children $base @('data','secrets','preparation')
Children $data @()
Children $private @('initdb.pw','superuser.dpapi')
Children (Join-Path $base 'preparation') @('initdb.stdout.txt','initdb.stderr.txt')
if((Get-FileHash -LiteralPath (Join-Path $private 'superuser.dpapi')).Hash-ne '7A31654AB1840BF75CC88E852D28645A05E08F2DD9FA66DAAA0D3FE35629E0E9'){throw 'Cipher drift'}
if((Get-Item -LiteralPath (Join-Path $private 'initdb.pw')).Length-ne 65){throw 'Pwfile size drift'}
if((Get-Item -LiteralPath (Join-Path $private 'superuser.dpapi')).Length-ne 294){throw 'Cipher size drift'}
$logroot=Join-Path $base 'preparation'
if((Get-FileHash -LiteralPath (Join-Path $logroot 'initdb.stdout.txt')).Hash-ne 'e9fca270a6bb4b3f752b77afdab8fc46563ee315f44d164d521004774bf1b0c1'){throw 'Old stdout drift'}
if((Get-FileHash -LiteralPath (Join-Path $logroot 'initdb.stderr.txt')).Hash-ne '70f763990bd7fe8a25ec61c5e5c8acdc0c82eeee8446ade4184e49321c1b6f5d'){throw 'Old stderr drift'}
if(Test-Path -LiteralPath 'C:\Program Files\PostgreSQL\18'){throw 'Installed path exists'}
if((Get-PSDrive D).Free-lt 3GB){throw 'Space'}
$driveRules=@((Get-Acl -LiteralPath 'D:\').GetAccessRules($true,$true,[Security.Principal.SecurityIdentifier]))
if(@($driveRules|Where-Object AccessControlType -eq Deny).Count){throw 'D root Deny'}
$wanted=[int][Security.AccessControl.FileSystemRights]::ReadAndExecute
if(-not @($driveRules|Where-Object{$_.IdentityReference.Value-in @('S-1-1-0','S-1-5-11','S-1-5-32-545','S-1-5-20') -and -not ($_.PropagationFlags-band [Security.AccessControl.PropagationFlags]::InheritOnly) -and (([int]$_.FileSystemRights-band $wanted)-eq $wanted)}).Count){throw 'D root traversal'}
$discoveryPath=Join-Path $workspace 'docs/verification/T-04.5/discovery.ps1'
if((Get-FileHash -LiteralPath $discoveryPath).Hash-ne 'bc6c816762875489180957adb2c668a34a05cd98d081a6a11a88027bb3140a0f'){throw 'Discovery source drift'}
$discovery=& ([scriptblock]::Create([IO.File]::ReadAllText($discoveryPath)))|ConvertFrom-Json
if(@($discovery.registered_installations).Count -or @($discovery.installed_apps).Count -or @($discovery.matching_services).Count -or @($discovery.listeners_5432).Count -or @($discovery.skipped_paths).Count){throw 'Host conflict/incomplete discovery'}
if(@(Get-CimInstance Win32_Process -Filter "Name='postgres.exe' OR Name='pg_ctl.exe' OR Name='initdb.exe' OR Name LIKE 'postgresql%exe'").Count){throw 'Existing PG process'}
@{result='EXACT_EMPTY_EXISTING_PREFLIGHT_PASS';data_empty=$true;old_logs_unchanged=$true;cipher_unchanged=$true;secret_contents_not_emitted=$true;static_ancestor_traversal=$true;no_pg_process_service_listener=$true}|ConvertTo-Json -Compress
