$ErrorActionPreference='Stop'
$registryRoots=@('HKLM:\SOFTWARE\PostgreSQL\Installations','HKLM:\SOFTWARE\WOW6432Node\PostgreSQL\Installations','HKCU:\SOFTWARE\PostgreSQL\Installations','HKCU:\SOFTWARE\WOW6432Node\PostgreSQL\Installations')
$installs=@();$registryCoverage=@()
foreach($root in $registryRoots){
$exists=Test-Path -LiteralPath $root;$registryCoverage+=@{path=$root;exists=$exists}
if($exists){foreach($key in Get-ChildItem -LiteralPath $root){$k=Get-Item -LiteralPath $key.PSPath;$installs+=@{key=$key.Name;base_directory=$k.GetValue('Base Directory',$null);version=$k.GetValue('Version',$null);service_id=$k.GetValue('Service ID',$null);port=$k.GetValue('Port',$null)}}}
}
$uninstallRoots=@('HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall','HKLM:\SOFTWARE\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall','HKCU:\SOFTWARE\Microsoft\Windows\CurrentVersion\Uninstall')
$apps=@();$uninstallCoverage=@()
foreach($root in $uninstallRoots){
$exists=Test-Path -LiteralPath $root;$uninstallCoverage+=@{path=$root;exists=$exists}
if($exists){foreach($key in Get-ChildItem -LiteralPath $root){$k=Get-Item -LiteralPath $key.PSPath;$name=$k.GetValue('DisplayName',$null);if($name-like '*PostgreSQL*'){$apps+=@{name=$name;version=$k.GetValue('DisplayVersion',$null);install_location=$k.GetValue('InstallLocation',$null);publisher=$k.GetValue('Publisher',$null)}}}}
}
$services=@(Get-CimInstance Win32_Service|Where-Object{$_.Name-match '(?i)postgres|pgsql' -or $_.DisplayName-match '(?i)postgres|pgsql' -or $_.PathName-match '(?i)postgres\.exe|pg_ctl\.exe'}|ForEach-Object{
$exe=$null;$match=[regex]::Match([string]$_.PathName,'^\s*(?:"([^"]+)"|(\S+))');if($match.Success){$candidate=if($match.Groups[1].Success){$match.Groups[1].Value}else{$match.Groups[2].Value};if($candidate.EndsWith('.exe',[StringComparison]::OrdinalIgnoreCase)){$exe=$candidate}}
@{name=$_.Name;display_name=$_.DisplayName;state=$_.State;start_mode=$_.StartMode;executable_path=$exe}
})
$tools=@()
foreach($name in @('postgres','psql','pg_ctl','pg_dump','pg_restore')){$found=@(Get-Command $name -CommandType Application -All -ErrorAction SilentlyContinue);$tools+=@{name=$name;paths=@($found.Source)}}
$knownRoots=@('C:\Program Files\PostgreSQL','C:\Program Files (x86)\PostgreSQL','C:\PostgreSQL','D:\PostgreSQL','D:\Program Files\PostgreSQL')
$locations=@()
foreach($root in $knownRoots){$exists=Test-Path -LiteralPath $root;$children=@();if($exists){$children=@(Get-ChildItem -LiteralPath $root -Directory|Select-Object -ExpandProperty FullName)};$locations+=@{path=$root;exists=$exists;immediate_directories=$children}}
$candidates=[Collections.Generic.HashSet[string]]::new([StringComparer]::OrdinalIgnoreCase)
foreach($item in $installs){if($item.base_directory){$null=$candidates.Add([string]$item.base_directory)}}
foreach($item in $apps){if($item.install_location){$null=$candidates.Add([string]$item.install_location)}}
foreach($item in $locations){if($item.exists){$null=$candidates.Add($item.path);foreach($child in $item.immediate_directories){$null=$candidates.Add($child)}}}
$metadata=@()
foreach($base in $candidates){
if(-not[IO.Path]::IsPathRooted($base)){continue}
$resolved=[IO.Path]::GetFullPath($base)
if($resolved.TrimEnd('\')-eq [IO.Path]::GetPathRoot($resolved).TrimEnd('\')){continue}
foreach($name in @('postgres.exe','psql.exe','pg_ctl.exe','pg_dump.exe','pg_restore.exe')){
$p=Join-Path (Join-Path $resolved 'bin') $name
if(Test-Path -LiteralPath $p -PathType Leaf){$file=Get-Item -LiteralPath $p;$metadata+=@{path=$p;file_version=$file.VersionInfo.FileVersion;product_version=$file.VersionInfo.ProductVersion}}
}}
$identity=[Security.Principal.WindowsIdentity]::GetCurrent()
$principal=[Security.Principal.WindowsPrincipal]::new($identity)
$listener=@([Net.NetworkInformation.IPGlobalProperties]::GetIPGlobalProperties().GetActiveTcpListeners()|Where-Object Port -eq 5432|ForEach-Object{@{address=$_.Address.ToString();port=$_.Port}})
@{schema_version=1;task_id='T-04.5';observed_at_utc=[DateTime]::UtcNow.ToString('o');lookup_status='COMPLETED';context=@{workspace=$PWD.Path;host_scope='Windows host read-only; requested require_escalated';administrator=$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)};registry_coverage=$registryCoverage;registered_installations=$installs;uninstall_coverage=$uninstallCoverage;installed_apps=$apps;matching_services=$services;path_tools=$tools;known_locations=$locations;binary_metadata=$metadata;listeners_5432=$listener;side_effects=@('Read-only registry/services/PATH/file metadata/port lookup','No executable/installer/database/package/service/config/license action');limits=@('Absence applies to selected lookup scopes, not exhaustive drive search','Metadata alone does not prove server availability/compatibility or DB connection','Service command arguments and credentials not emitted')}|ConvertTo-Json -Depth 18
