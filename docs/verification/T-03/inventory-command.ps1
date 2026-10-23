$ErrorActionPreference='Stop'
function ProbeVersion($path,$arguments){
try{$out=& $path @arguments 2>&1|Out-String;$exit=$LASTEXITCODE;[ordered]@{command_path=$path;arguments=$arguments;exit_code=$exit;output=$out.Trim();status=$(if($exit-eq 0){'OBSERVED'}else{'ERROR'})}}catch{[ordered]@{command_path=$path;arguments=$arguments;status='ERROR';error=$_.Exception.Message}}
}
$toolRows=@()
foreach($name in @('git','node','npm','python','python3','py','uv','psql','postgres','pg_dump','flutter','dart','java','adb','sdkmanager','winget')){
$cmds=@(Get-Command $name -CommandType Application -All -ErrorAction SilentlyContinue)
if($cmds.Count-eq 0){$toolRows+=[ordered]@{name=$name;status='NOT_ON_PATH';paths=@();version_probe=$null};continue}
$paths=@($cmds|ForEach-Object Source|Select-Object -Unique);$probe=$null
$path=$paths[0]
if($path-match '\\WindowsApps\\'){$probe=@{status='SKIPPED_STORE_ALIAS';reason='Avoid launching store/app alias'}}
elseif([IO.Path]::GetExtension($path)-in @('.bat','.cmd')){$probe=@{status='NOT_EXECUTED';reason='Wrapper may initialize/cache SDK; direct executable version only'}}
elseif($name-in @('git','node','python','python3','psql','postgres','pg_dump','dart')){$probe=ProbeVersion $path @('--version')}
elseif($name-eq 'java'){$probe=ProbeVersion $path @('-version')}
else{$probe=@{status='NOT_EXECUTED';reason='Read-only inventory: avoid cache/package/SDK/daemon changes; path presence is not compatibility evidence'}}
$toolRows+=[ordered]@{name=$name;status='ON_PATH';paths=$paths;file_version=(Get-Item -LiteralPath $path).VersionInfo.FileVersion;version_probe=$probe}
}
$locations=@()
$candidates=@(
(Join-Path $env:LOCALAPPDATA 'Android\Sdk'),
(Join-Path $env:ProgramFiles 'Android\Android Studio'),
(Join-Path $env:LOCALAPPDATA 'Programs\Android Studio'),
'C:\src\flutter','C:\flutter',
(Join-Path $env:USERPROFILE 'development\flutter'),
(Join-Path $env:ProgramFiles 'PostgreSQL'))
foreach($envName in @('ANDROID_HOME','ANDROID_SDK_ROOT','JAVA_HOME','FLUTTER_ROOT')){$v=[Environment]::GetEnvironmentVariable($envName);if($v){$candidates+=$v}}
foreach($t in $toolRows|Where-Object name -in @('flutter','npm')){foreach($p in $t.paths){$root=Split-Path $p -Parent;if($t.name-eq 'flutter'){$root=Split-Path $root -Parent};$candidates+=$root}}
foreach($p in $candidates|Select-Object -Unique){
$exists=Test-Path -LiteralPath $p;$metas=@()
if($exists){
foreach($rel in @('product-info.json','version','bin/cache/flutter.version.json','node_modules/npm/package.json')){
$mp=Join-Path $p $rel
if(Test-Path -LiteralPath $mp -PathType Leaf){
$metaError=$null
$data=if($rel-eq 'version'){[IO.File]::ReadAllText($mp).Trim()}else{try{Get-Content -LiteralPath $mp -Raw|ConvertFrom-Json}catch{$metaError=$_.Exception.Message;$null}}
$selected=if($rel-eq 'product-info.json'){@{version=$data.version;build_number=$data.buildNumber}}elseif($rel-eq 'node_modules/npm/package.json'){@{version=$data.version}}else{$data}
$metas+=@{path=$mp;status=$(if($metaError){'ERROR'}else{'OBSERVED'});error=$metaError;sha256=(Get-FileHash -LiteralPath $mp).Hash.ToLower();observed=$selected}
}}
foreach($folder in @('platforms','build-tools','platform-tools','cmdline-tools','emulator')){
$dir=Join-Path $p $folder
if(Test-Path -LiteralPath $dir -PathType Container){$metas+=@{path=$dir;directories=@(Get-ChildItem -LiteralPath $dir -Directory|Select-Object -ExpandProperty Name)}}
}}
$locations+=@{path=$p;exists=$exists;metadata=$metas}
}
$ports=@();$portError=$null
try{$ports=@(Get-NetTCPConnection -State Listen -ErrorAction Stop|Where-Object LocalPort -in @(5432,8000,5173,8080,5037)|Select-Object LocalAddress,LocalPort,OwningProcess)}catch{$portError=$_.Exception.Message}
$pnp=@();$pnpError=$null
try{$pnp=@(Get-PnpDevice -PresentOnly -ErrorAction Stop|Where-Object{$_.FriendlyName-match 'Android|ADB'}|Select-Object Status,Class,FriendlyName)}catch{$pnpError=$_.Exception.Message}
$admin=$null;$permissionError=$null
try{$identity=[Security.Principal.WindowsIdentity]::GetCurrent();$principal=[Security.Principal.WindowsPrincipal]::new($identity);$admin=$principal.IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)}catch{$permissionError=$_.Exception.Message}
[ordered]@{schema_version=1;observed_at_utc=[DateTime]::UtcNow.ToString('o');mode='READ_ONLY_INVENTORY';os=[Environment]::OSVersion.VersionString;architecture=[Runtime.InteropServices.RuntimeInformation]::OSArchitecture.ToString();powershell=$PSVersionTable.PSVersion.ToString();workspace=$PWD.Path;tools=$toolRows;known_locations=$locations;permissions=@{elevated_admin=$admin;probe_error=$permissionError;execution_policy=@(Get-ExecutionPolicy -List|Select-Object Scope,ExecutionPolicy);allowed_write_scope='Current workspace and user-granted sandbox roots only; no system write tested'};ports=@{requested=@(5432,8000,5173,8080,5037);listeners=$ports;probe_error=$portError};android=@{adb_process_present=([bool](Get-Process adb -ErrorAction SilentlyContinue));present_pnp=$pnp;pnp_probe_error=$pnpError;device_connection='NOT_VERIFIED: no adb daemon or device connection commands executed'};side_effects=@('No install/update/restore/migrate/seed or Git initialization','No Flutter/npm/sdkmanager/adb execution','No PATH/firewall/service/config writes');limits=@('PATH absence does not prove uninstalled: known locations checked separately','Version presence is not compatibility smoke or Android/LAN validation','PnP names and existing process/listener signals do not prove ADB-authorized device access')}|ConvertTo-Json -Depth 30

