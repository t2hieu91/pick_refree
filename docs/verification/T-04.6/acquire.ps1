$ErrorActionPreference='Stop'
$root='D:\Projects\pick_refree'
if($PWD.Path-ne $root){throw 'Unexpected workspace'}
$ev=Join-Path $root 'docs/verification/T-04.6'
$part=Join-Path $root '.tools/downloads/postgresql-18.6-5-windows-x64.exe.part'
$target=Join-Path $root '.tools/downloads/postgresql-18.6-5-windows-x64.exe'
$projection=Join-Path $root 'docs/postgres-installer.json'
function NewJson($path,$data){$b=[Text.UTF8Encoding]::new($false).GetBytes(($data|ConvertTo-Json -Depth 12)+[char]10);$f=[IO.File]::Open($path,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None);try{$f.Write($b,0,$b.Length);$f.Flush($true)}finally{$f.Dispose()}}
foreach($p in @('D:\','D:\Projects',$root,(Join-Path $root '.tools'),(Join-Path $root '.tools/downloads'),(Join-Path $root 'docs'),(Join-Path $root 'docs/verification'),$ev)){$i=Get-Item -LiteralPath $p -Force;if(-not $i.PSIsContainer -or ($i.Attributes-band [IO.FileAttributes]::ReparsePoint)){throw 'Unsafe directory'}}
foreach($p in @($part,$target,$projection)){if(Test-Path -LiteralPath $p){throw 'Output already exists; reconcile before retry'}}
$pageUri='https://www.enterprisedb.com/downloads/postgres-postgresql-downloads'
$link='https://sbp.enterprisedb.com/getfile.jsp?fileid=1260607'
$url='https://get.enterprisedb.com/postgresql/postgresql-18.6-5-windows-x64.exe'
$expected=414966472L
try{
 $page=Invoke-WebRequest -Uri $pageUri -TimeoutSec 40
 $row=[regex]::Match($page.Content,'<tr[^>]*>\s*<td[^>]*>18\.6</td>.*?</tr>',[Text.RegularExpressions.RegexOptions]::Singleline)
 $cells=[regex]::Matches($row.Value,'<td[^>]*>.*?</td>',[Text.RegularExpressions.RegexOptions]::Singleline)
 if(-not $row.Success -or $cells.Count-ne 6 -or -not $cells[4].Value.Contains('href="'+$link+'"')){throw 'Official Windowsx64 version/link mapping changed'}
 $pageSha=([BitConverter]::ToString([Security.Cryptography.SHA256]::HashData([Text.Encoding]::UTF8.GetBytes($page.Content)))).Replace('-','').ToLowerInvariant()
 $head=Invoke-WebRequest -Method Head -Uri $link -TimeoutSec 40
 if([int]$head.StatusCode-ne 200 -or $head.BaseResponse.RequestMessage.RequestUri.AbsoluteUri-ne $url -or [long]($head.Headers['Content-Length']|Select-Object -First 1)-ne $expected){throw 'Official installer HEAD source/size changed'}
 NewJson (Join-Path $ev 'download-start.json') @{task_id='T-04.6';utc=[DateTime]::UtcNow.ToString('o');process_id=$PID;official_page=$pageUri;official_page_sha256=$pageSha;version='18.6';packaging_revision=5;architecture='x64';official_download_link=$link;final_url=$url;expected_bytes=$expected;next_safe_action='Observe this download; never retry install/download blindly'}
 $client=[Net.Http.HttpClient]::new();$client.Timeout=[TimeSpan]::FromSeconds(40)
 try{
  $response=$client.GetAsync($url,[Net.Http.HttpCompletionOption]::ResponseHeadersRead).GetAwaiter().GetResult()
  try{
   if(-not $response.IsSuccessStatusCode -or $response.RequestMessage.RequestUri.AbsoluteUri-ne $url -or $response.Content.Headers.ContentLength-ne $expected){throw 'Download response source/size mismatch'}
   $stream=$response.Content.ReadAsStreamAsync().GetAwaiter().GetResult()
   $out=[IO.File]::Open($part,[IO.FileMode]::CreateNew,[IO.FileAccess]::Write,[IO.FileShare]::None)
      $cancel=[Threading.CancellationTokenSource]::new([TimeSpan]::FromMinutes(15))
   try{
    $buffer=[byte[]]::new(1048576);$total=0L
    while($true){
     $read=$stream.ReadAsync($buffer,0,$buffer.Length,$cancel.Token).GetAwaiter().GetResult()
     if($read-eq 0){break}
     if($total+$read-gt $expected){throw 'Download exceeded exact allowed byte count'}
     $out.Write($buffer,0,$read);$total+=$read
    }
    if($total-ne $expected){throw 'Download ended before exact byte count'}
    $out.Flush($true)
   }finally{$cancel.Dispose();$out.Dispose();$stream.Dispose()}
  }finally{$response.Dispose()}
 }finally{$client.Dispose()}
 $size=(Get-Item -LiteralPath $part).Length
 if($size-ne $expected){throw 'Downloaded byte count mismatch'}
 $sha=(Get-FileHash -LiteralPath $part -Algorithm SHA256).Hash.ToLowerInvariant()
 $sig=Get-AuthenticodeSignature -LiteralPath $part
  $organization=[regex]::Match($sig.SignerCertificate.Subject,'(?:^|,\s*)O=([^,]+)(?:,|$)').Groups[1].Value.Trim('"')
 $commonName=$sig.SignerCertificate.GetNameInfo([Security.Cryptography.X509Certificates.X509NameType]::SimpleName,$false)
 if($sig.Status-ne 'Valid' -or $organization-cne 'EnterpriseDB Corporation' -or $commonName-cne 'EnterpriseDB Corporation'){throw 'Installer Authenticode/exact EnterpriseDB publisher not validated'}
 [IO.File]::Move($part,$target)
 $info=(Get-Item -LiteralPath $target).VersionInfo
 $report=@{schema_version=1;task_id='T-04.6';observed_at_utc=[DateTime]::UtcNow.ToString('o');candidate_version='18.6';packaging_revision=5;platform='Windows x64';source_page=$pageUri;official_link=$link;final_url=$url;installer_path=$target;bytes=$size;sha256=$sha;authenticode_status=[string]$sig.Status;signer_subject=$sig.SignerCertificate.Subject;signer_thumbprint=$sig.SignerCertificate.Thumbprint;timestamp_signer_subject=$sig.TimeStamperCertificate.Subject;file_version=$info.FileVersion;product_version=$info.ProductVersion;status='ACQUIRED_SIGNED_NOT_EXECUTED';upstream_checksum_available=$false;limitations=@('SHA256 is locally measured, authenticity gate is trusted Authenticode and official HTTPS source','Installer not executed; no server/client/compatibility readiness proof');side_effects=@('One local ignored installer file acquired','No installer execution/installation/DB/service/config changes')}
 NewJson $projection $report
 NewJson (Join-Path $ev 'download-result.json') @{task_id='T-04.6';utc=[DateTime]::UtcNow.ToString('o');result='PASS';installer_path=$target;sha256=$sha;bytes=$size;projection_sha256=(Get-FileHash $projection).Hash.ToLowerInvariant();installer_executed=$false}
 Write-Output "Acquired signed PostgreSQL18.6-5 installer, $size bytes; not executed."
}catch{
 NewJson (Join-Path $ev 'download-failure.json') @{task_id='T-04.6';utc=[DateTime]::UtcNow.ToString('o');error_type=$_.Exception.GetType().FullName;message=$_.Exception.Message;partial_exists=(Test-Path $part);final_exists=(Test-Path $target);next_safe_action='Stop and reconcile existing bytes/receipts; do not repeat download or execute installer'}
 throw
}