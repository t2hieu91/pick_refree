$ErrorActionPreference='Stop'
function ObserveFile($path){
if(-not(Test-Path -LiteralPath $path -PathType Leaf)){return @{path=$path;exists=$false}}
$hash=(Get-FileHash -LiteralPath $path).Hash.ToLower()
$ext=[IO.Path]::GetExtension($path)
if($ext-eq '.json'){try{$value=Get-Content -LiteralPath $path -Raw|ConvertFrom-Json;@{path=$path;exists=$true;sha256=$hash;status='OBSERVED';value=$value}}catch{@{path=$path;exists=$true;sha256=$hash;status='ERROR';error=$_.Exception.Message}}}
elseif($ext-eq '.xml'){
try{[xml]$xml=Get-Content -LiteralPath $path -Raw;$lp=$xml.SelectSingleNode('//*[local-name()="localPackage"]');$revision=$lp.SelectSingleNode('./*[local-name()="revision"]');$rev=@{};foreach($node in $revision.ChildNodes){$rev[$node.LocalName]=$node.InnerText};@{path=$path;exists=$true;sha256=$hash;status='OBSERVED';value=@{package=$lp.path;revision=$rev;display_name=$lp.SelectSingleNode('./*[local-name()="display-name"]').InnerText;license_ref=$lp.SelectSingleNode('./*[local-name()="uses-license"]').ref}}}catch{@{path=$path;exists=$true;sha256=$hash;status='ERROR';error=$_.Exception.Message}}
}else{@{path=$path;exists=$true;sha256=$hash;status='OBSERVED';lines=@(Get-Content -LiteralPath $path|Where-Object{$_-match '^(JAVA_VERSION|JAVA_RUNTIME_VERSION|IMPLEMENTOR|OS_ARCH|Pkg\.|AndroidVersion\.|Version|Dart)'} )}}
}
$inventory=Get-Content docs/windows-inventory.json -Raw|ConvertFrom-Json
$pythonRoots=@(
(Join-Path $env:LOCALAPPDATA 'Programs\Python'),
(Join-Path $env:LOCALAPPDATA 'Python'),
(Join-Path $env:LOCALAPPDATA 'Python\bin'))
$python=@();$registry=@()
foreach($key in @('HKCU:\Software\Python\PythonCore','HKLM:\Software\Python\PythonCore','HKLM:\Software\WOW6432Node\Python\PythonCore')){
if(Test-Path -LiteralPath $key){foreach($child in Get-ChildItem -LiteralPath $key){$ip=Join-Path $child.PSPath 'InstallPath';if(Test-Path -LiteralPath $ip){$v=Get-ItemProperty -LiteralPath $ip;$root=$v.'(default)';$registry+=@{registry_key=$ip;install_path=$root;executable_path=$v.ExecutablePath};if($root){$pythonRoots+=$root}}}}
}
foreach($root in $pythonRoots|Select-Object -Unique){
$exists=Test-Path -LiteralPath $root -PathType Container;$children=@();$bins=@()
if($exists){$children=@(Get-ChildItem -LiteralPath $root -Directory|Select-Object -ExpandProperty Name);$cands=@((Join-Path $root 'python.exe'));foreach($name in $children){$cands+=Join-Path (Join-Path $root $name) 'python.exe'};foreach($p in $cands){if(Test-Path -LiteralPath $p -PathType Leaf){$bins+=@{path=$p;file_version=(Get-Item -LiteralPath $p).VersionInfo.FileVersion;product_version=(Get-Item -LiteralPath $p).VersionInfo.ProductVersion;sha256=(Get-FileHash -LiteralPath $p).Hash.ToLower()}}}}
$python+=@{root=$root;exists=$exists;child_directory_names=$children;existing_executables=$bins}
}
$node=@()
foreach($path in ($inventory.tools|Where-Object name -eq 'node').paths){$root=Split-Path $path -Parent
$files=@((Join-Path $root 'node_modules\npm\package.json'),(Join-Path $root 'node_modules\npm\bin\npm-cli.js'),(Join-Path $root 'npm.cmd'))
$node+=@{node_path=$path;file_version=(Get-Item -LiteralPath $path).VersionInfo.FileVersion;metadata=@(ObserveFile $files[0]);cli_files=@($files[1..2]|ForEach-Object{@{path=$_;exists=(Test-Path -LiteralPath $_)}})}
}
$sdkRoots=@((Join-Path $env:LOCALAPPDATA 'Android\Sdk'))
foreach($loc in $inventory.known_locations){if($loc.path.EndsWith('\Android\Sdk') -and $loc.exists){$sdkRoots+=$loc.path}}
$sdk=@()
foreach($root in $sdkRoots|Select-Object -Unique){
$metadata=@();$licenses=@();$bins=@()
if(Test-Path -LiteralPath $root){
foreach($sub in @('platforms','build-tools','platform-tools','cmdline-tools')){
$base=Join-Path $root $sub
if(Test-Path -LiteralPath $base){
$packages=if($sub-eq 'platform-tools'){@($base)}else{@(Get-ChildItem -LiteralPath $base -Directory|ForEach-Object FullName)}
foreach($p in $packages){foreach($f in @('source.properties','package.xml')){$metadata+=ObserveFile (Join-Path $p $f)}}
}}
$ld=Join-Path $root 'licenses';if(Test-Path -LiteralPath $ld){$licenses=@(Get-ChildItem -LiteralPath $ld -File|ForEach-Object{@{name=$_.Name;sha256=(Get-FileHash -LiteralPath $_.FullName).Hash.ToLower();nonempty=($_.Length-gt 0)}})}
foreach($rel in @('platform-tools\adb.exe','cmdline-tools\latest\bin\sdkmanager.bat')){$p=Join-Path $root $rel;$bins+=@{path=$p;exists=(Test-Path -LiteralPath $p)}}
}
$sdk+=@{root=$root;metadata=$metadata;license_files=$licenses;license_limit='Existing files only; no license accepted or legal consent inferred';binaries=$bins}
}
$studio=@()
foreach($loc in $inventory.known_locations|Where-Object{$_.exists -and $_.path.EndsWith('Android Studio')}){
$release=Join-Path $loc.path 'jbr\release';$java=Join-Path $loc.path 'jbr\bin\java.exe'
$studio+=@{root=$loc.path;jbr_release=(ObserveFile $release);java_executable=@{path=$java;exists=(Test-Path -LiteralPath $java);file_version=$(if(Test-Path -LiteralPath $java){(Get-Item -LiteralPath $java).VersionInfo.FileVersion})}}
}
$flutter=@()
foreach($loc in $inventory.known_locations|Where-Object{$_.exists -and $_.path-match '\\flutter$'}){
$root=$loc.path;$base=Join-Path $root 'packages\flutter_tools\gradle'
$files=@((Join-Path $root 'bin\cache\flutter.version.json'),(Join-Path $root 'bin\cache\dart-sdk\version'),(Join-Path $root 'bin\cache\dart-sdk\bin\dart.exe'),(Join-Path $root 'bin\cache\lockfile'),(Join-Path $root 'bin\cache\flutter_tools.snapshot'))
$flutter+=@{root=$root;metadata=@(ObserveFile $files[0]);cache_artifacts=@($files[1..4]|ForEach-Object{@{path=$_;exists=(Test-Path -LiteralPath $_);file_version=$(if((Test-Path -LiteralPath $_)-and [IO.Path]::GetExtension($_)-eq '.exe'){(Get-Item -LiteralPath $_).VersionInfo.FileVersion})}});gradle_metadata_directory_exists=(Test-Path -LiteralPath $base)}
}
$system=$null
try{$os=Get-CimInstance Win32_OperatingSystem -ErrorAction Stop;$sys=Get-CimInstance Win32_ComputerSystem -ErrorAction Stop;$disks=@(Get-CimInstance Win32_LogicalDisk -Filter 'DriveType=3' -ErrorAction Stop|Select-Object DeviceID,Size,FreeSpace);$system=@{os_caption=$os.Caption;os_version=$os.Version;total_ram_bytes=$sys.TotalPhysicalMemory;fixed_disks=$disks}}catch{$system=@{error=$_.Exception.Message}}
[ordered]@{schema_version=1;task_id='T-04.1';observed_at_utc=[DateTime]::UtcNow.ToString('o');context='AUTHORIZED_HOST_READ_ONLY_DISCOVERY';python_registry=$registry;python_roots=$python;node_npm=$node;android_sdk=$sdk;studio_jbr=$studio;flutter_cache=$flutter;system=$system;side_effects=@('No executables/wrappers/aliases invoked','No install/download/dependency restore/migration/seed','No SDK/cache/PATH/registry/firewall/service/license write');limits=@('File metadata and license-file presence do not prove compatibility or legal acceptance','No exact-version selection or package installation approved by this discovery','Unfound installations outside enumerated roots remain unknown')}|ConvertTo-Json -Depth 50

