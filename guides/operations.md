# Vận hành local, backup và restore

Đối tượng: người phụ trách laptop/triển khai, phối hợp Admin và trọng tài. Source `0.1.0` sau T-56, schema `0027_recovery_sources`. Đây là quy trình cho môi trường local thử nghiệm có kiểm soát, chưa là SLA production. Build/runtime/backup/restore có smoke đã ghi trong status; **walkthrough ngày thi đấu, Android thật và LAN ngắt Internet còn chờ**.

## 1. Trước ngày dùng

1. Chuẩn bị công cụ, DB event, roles/migration và tài khoản theo [setup](setup-windows.md). Không dùng DB dev/test làm DB giải thật.
2. Chọn artifact immutable đã build, có manifest đúng schema/transport và APK. Cài đúng APK, giữ khóa ký ổn định; [development](development.md#5-build-và-cài-bản-local_event) mô tả cách build/cài. Không tự build/download giữa trận khi thiếu cache.
3. Giữ laptop cắm nguồn, đủ dung lượng; chuẩn bị chính sách sleep để không gián đoạn. Điện thoại đủ pin, cùng mạng có quyền sử dụng. Không chỉnh đồng hồ để kéo dài session/grant.
4. Chuẩn bị cấu hình riêng, bản backup gần nhất và đường dẫn ownership record. Bản backup chỉ có trên laptop vẫn có thể mất cùng laptop; nơi lưu thứ hai/mã hóa/retention còn cần chính sách được duyệt, không tự gửi cloud/email hay xóa bản cũ.
5. Kiểm đúng URL, tài khoản/quyền, dữ liệu giải, nhiệm vụ, điểm cục bộ/pending và quyền chấm. Diễn tập chỉ trên dữ liệu riêng, không tạo pha thử vào trận thật.

## 2. Chạy, kiểm và dừng bản build

### PostgreSQL thử nghiệm cổng 56130 trên máy hiện có

Phần này dành riêng cho cluster đã có ở `D:/Projects/pick_refree/.tools/t23/pgdata`. Đã đối chiếu `PG_VERSION=18`, `postmaster.opts` ghi PostgreSQL trong `C:/Program Files/PostgreSQL/18/bin`, bind `127.0.0.1`, cổng `56130`, và binary có tồn tại. **Các lệnh dưới chưa được chạy để start/stop DB trong lượt viết tài liệu này.** Đây không phải quy trình tạo cluster mới hoặc mặc định cho mọi máy.

Mở PowerShell thường bằng người dùng Windows có quyền với cluster, đặt đường dẫn và kiểm trạng thái:

```powershell
Set-Location -LiteralPath 'D:/Projects/pick_refree'
$pgBin = 'C:/Program Files/PostgreSQL/18/bin'
$pgData = Join-Path (Get-Location) '.tools/t23/pgdata'
if (-not (Test-Path -LiteralPath (Join-Path $pgData 'PG_VERSION'))) { throw 'Không thấy cluster cũ; dừng, không initdb' }
if ((Get-Content -LiteralPath (Join-Path $pgData 'PG_VERSION')).Trim() -ne '18') { throw 'Khác major PostgreSQL; dừng' }
& "$pgBin/pg_ctl.exe" -D $pgData status
$pgStatus = $LASTEXITCODE
```

- Exit `0` / `server is running`: giữ nguyên server, bỏ bước start.
- Exit `3` / `no server running`: có thể thực hiện bước start dưới đây.
- Kết quả khác: kiểm quyền/đường dẫn và nhờ người phụ trách; không xóa PID/data files.

Chỉ khởi động khi status vừa xác nhận cluster chưa chạy:

```powershell
if ($pgStatus -eq 3) {
  & "$pgBin/pg_ctl.exe" -D $pgData -l (Join-Path $pgData 'server.log') -o '-h 127.0.0.1 -p 56130' -w -t 60 start
  if ($LASTEXITCODE -ne 0) { throw 'PG chưa khởi động; giữ log và dừng xử lý' }
} elseif ($pgStatus -ne 0) { throw 'Chưa xác minh được cluster; không start' }
& "$pgBin/pg_isready.exe" --host 127.0.0.1 --port 56130
if ($LASTEXITCODE -ne 0) { throw 'Cổng PG chưa sẵn sàng' }
```

Mong đợi: `accepting connections`. Đây chỉ xác nhận listener; vẫn cần đúng DB/role/schema/tài khoản ứng dụng. Nếu cổng bận hoặc start lỗi, xem `server.log`; không tắt process khác, chạy `initdb`, drop DB hay đổi port để che lỗi. Service PostgreSQL khác ở `5432` không tự thay thế cluster này.

Để dừng cluster này, phải phối hợp xử lý pending, dừng đúng Backend đang dùng nó và được người phụ trách cho phép trước. Trong terminal vẫn giữ đúng `$pgBin`, `$pgData`:

```powershell
& "$pgBin/pg_ctl.exe" -D $pgData -m fast -w -t 60 stop
if ($LASTEXITCODE -ne 0) { throw 'Dừng PG chưa thành công; không kill cưỡng bức' }
```

Lệnh chỉ trỏ cluster có data directory nêu trên; nó có thể ngắt **tất cả kết nối tới các DB trong cluster đó**, không chỉ một giải. Không dùng nếu Backend/phiên thử khác vẫn cần cluster. Dừng Backend bằng `stop-local.ps1` không tự dừng PostgreSQL, và không cần dừng PG chỉ để restart Backend.

### Server bản build

Chạy PowerShell tại gốc repo. Public config lấy từ `infra/config/local-event.example.json`, chỉnh theo [development](development.md); file không chứa secret. DB/role/migration phải được chuẩn bị riêng trước khi start.

Để đọc đúng đầu ra UTF-8 của CLI trên console dùng codepage cũ, đặt encoding cho terminal hiện tại (không đổi thiết lập toàn máy):

```powershell
[Console]::OutputEncoding = [Text.UTF8Encoding]::new($false)
```

```powershell
$settingsPath = '.tools/local-event/settings.json'
$artifactPath = Read-Host 'Đường dẫn artifact đã chọn, có build-manifest.json'
$privateUrl = Read-Host 'URL DB event bằng role runtime' -AsSecureString
$env:PICKLE_EVENT_DATABASE_URL = [Net.NetworkCredential]::new('', $privateUrl).Password
$privateUrl.Dispose()
& infra/scripts/start-local.ps1 -Config $settingsPath -Artifact $artifactPath
```

Ví dụ dạng URL private: `postgresql+psycopg://USER:PASSWORD@127.0.0.1:PGPORT/pick_refree_event_NAME`. Không in URL hoặc dùng role superuser. Cách nhập kín dùng được với PowerShell 5.1/7; xem [setup](setup-windows.md#4-cấu-hình-riêng-và-migrate).

Mong đợi: `Ready: ORIGIN` và `Ownership record: PATH`. Start không tạo/migrate/seed/start PostgreSQL, không mở Firewall, không dùng dev hot reload. Cổng bận hoặc build/schema/config khác nhau thì dừng; không lấy response của server khác làm bằng chứng.

```powershell
$origin = Read-Host 'Origin vừa được start báo Ready'
$stateFile = Read-Host 'Đúng đường dẫn Ownership record vừa được báo'
Invoke-RestMethod "$origin/ready"
```

Mong đợi: `status=ready`, đúng `build_id`, `instance_id`, và `checks.build/database/schema=true`. `/health` chỉ là liveness. Mở `$origin/` trên trình duyệt, đăng nhập và tải dữ liệu đúng giải; không coi readiness thay cho kiểm nghiệp vụ.

Dừng đúng instance của mình:

```powershell
& infra/scripts/stop-local.ps1 -StateFile $stateFile
```

Mong đợi: `Owned event instance stopped…`; PostgreSQL/process khác vẫn chạy. Script kiểm PID, thời điểm tạo, executable và instance; nếu không khớp thì không ép dừng. Giữ ownership record để truy vết; không `taskkill` hàng loạt Python/Node hoặc dùng cổng để đoán chủ process.

Restart bình thường: start lại cùng artifact/config/DB đúng, lưu ownership record **mới**. Không đổi generation/stream chỉ vì restart, không reset DB hoặc queue. Script không tự khởi động PostgreSQL; nếu service/cluster dừng, chỉ người phụ trách khởi động đúng instance/data directory đã xác minh.

## 3. LAN và mất Internet

1. Xác định IPv4 Wi-Fi/LAN đang dùng của laptop, bỏ qua IP VMware/VPN không cùng mạng điện thoại.
2. Chọn đúng artifact/config transport. Mặc định HTTPS với certificate/key được cung cấp và trust bình thường. HTTP/WS chỉ là profile LAN thử nghiệm được bật rõ ràng; chỉ loopback/IP private, không hostname công khai hoặc wildcard `0.0.0.0`.
3. Đặt `bind_address` là IP LAN cụ thể và start với cờ rõ ràng:

```powershell
& infra/scripts/start-local.ps1 -Config $settingsPath -Artifact $artifactPath -AllowLan
```

4. Dùng đúng URL Ready bằng IP LAN cho cả Web và điện thoại thật. Nếu bind chỉ IP LAN, URL loopback có thể không nghe. Emulator truy cập laptop qua `10.0.2.2:PORT`; điện thoại thật không dùng địa chỉ emulator này.
5. Nếu Windows Firewall đang chặn, chỉ chủ máy/người được phép mới tạo rule tối thiểu cho đúng executable/cổng, mạng **Private** và LocalSubnet. Start script không làm bước đó.

Ví dụ lệnh cấu hình thủ công trong PowerShell có quyền quản trị, **chỉ sau khi kiểm ownership record của instance LAN hiện hành**:

```powershell
$runtimeInfo = Get-Content -LiteralPath $stateFile -Raw -Encoding UTF8 | ConvertFrom-Json
$publicSettings = Get-Content -LiteralPath $settingsPath -Raw -Encoding UTF8 | ConvertFrom-Json
if (Get-NetFirewallRule -Name 'PickleReferee-Event-LAN' -ErrorAction SilentlyContinue) { throw 'Rule đã có; kiểm tra, không tạo chồng' }
New-NetFirewallRule -Name 'PickleReferee-Event-LAN' -DisplayName 'Pickle Referee event LAN' -Direction Inbound -Action Allow -Protocol TCP -LocalAddress $publicSettings.bind_address -LocalPort $publicSettings.port -Program $runtimeInfo.executable -Profile Private -RemoteAddress LocalSubnet
```

Không mở PostgreSQL cho điện thoại/Internet, không tắt cả Firewall. Khi thay IP/executable, người quản lý phải đối chiếu rule của mình; không xóa rule của phần mềm khác. Nếu không có quyền máy/mạng, dừng và nhờ người phụ trách. Wi-Fi guest/client isolation có thể chặn hai thiết bị dù cùng tên mạng; không tự đổi router của địa điểm.

**Kiểm LAN không Internet còn cần làm tay:** giữ mạng LAN giữa laptop/Android, ngắt đường Internet theo cách chủ mạng cho phép, mở bản Web build, đăng nhập/tải trận, thực hiện luồng P0 trên dữ liệu thử và đối chiếu ACK/Web. Không coi bật airplane mode làm đứt cả LAN là phép kiểm tương đương. UI/bản dịch phục vụ local, không cần CDN/SaaS; lần chuẩn bị cache/công cụ có thể cần Internet được duyệt. Mobile còn pending chỉ mới an toàn trên thiết bị; laptop mất điện chưa chắc đã có các pha đó.

## 4. Trong và sau buổi dùng

Trong buổi: theo dõi nguồn điện, dung lượng, kết nối, error/pending, sân/VĐV/trọng tài đang giữ và các yêu cầu bàn giao/correction. Dashboard là dữ liệu server đã nhận; stale/UNKNOWN không tự thu hồi quyền hay giải phóng tài nguyên. Heartbeat 5 giây/stale 15 giây chỉ là profile dev đã duyệt, không mặc định production.

Cuối buổi: đối chiếu kết quả chính thức, pending/log các máy, reservation và ownership; làm backup đúng DB. Sau đó mới dừng đúng app/server theo quyền. Không shutdown laptop để thay cho việc xác nhận dữ liệu/tài nguyên đã xử lý. Giới hạn UI trả tài nguyên hiện có xem [troubleshooting](troubleshooting.md#7-trận-kết-thúc-nhưng-sân-vẫn-bị-giữ).

## 5. Backup thủ công

Chạy terminal riêng, chọn rõ **DB nguồn** và output folder riêng tư. Backup chứa dữ liệu tài khoản/VĐV/lịch sử; `.tools` được Git-ignore nhưng không đồng nghĩa được mã hóa hoặc có ACL riêng. Không chép dump vào source hay lưu password trong log.

```powershell
$env:APP_ENV = 'local_event'
$env:EXPECTED_DATABASE = Read-Host 'Tên DB event nguồn chính xác'
$privateUrl = Read-Host 'URL DB nguồn có quyền đọc toàn bộ dữ liệu cần dump' -AsSecureString
$env:DATABASE_URL = [Net.NetworkCredential]::new('', $privateUrl).Password
$privateUrl.Dispose()
$pgBin = Read-Host 'Thư mục bin PostgreSQL 18.6 đã cài'
$backupRoot = Read-Host 'Thư mục backup được phép, ngoài Git hoặc dưới .tools'
& infra/scripts/backup.ps1 -PgBin $pgBin -OutputDirectory $backupRoot
```

Mong đợi: `Backup bundle: PATH` chứa `database.dump` và `manifest.json`. Script dùng snapshot nhất quán, `pg_dump` custom archive, đọc lại archive, ghi SHA256/schema/generation và inventory dữ liệu. Tên bundle duy nhất; không tự overwrite/xóa theo retention. Lỗi exit khác 0 hoặc chỉ có `.partial` thì giữ dấu vết, không gắn nhãn thành công. Với DB test chọn `APP_ENV=test` và đúng tên test, không đổi DB bằng cách đoán tên gần giống.

Kiểm file vừa được báo, không tự chọn “backup mới nhất”:

```powershell
$bundle = Read-Host 'Đúng đường dẫn Backup bundle vừa tạo'
$backupManifest = Get-Content -LiteralPath (Join-Path $bundle 'manifest.json') -Raw -Encoding UTF8 | ConvertFrom-Json
$actualHash = (Get-FileHash -Algorithm SHA256 -LiteralPath (Join-Path $bundle 'database.dump')).Hash.ToLowerInvariant()
if ($actualHash -ne $backupManifest.archive_sha256) { throw 'Checksum không khớp; dừng' }
```

Hash đúng hoặc file tồn tại chưa chứng minh restore được. Hash cũng không chứng minh archive từ nguồn lạ là đáng tin: archive có thể thực thi SQL. Chỉ restore nguồn đã được phép; không coi `-TrustedArchive` là bước tự kiểm an toàn nội dung.

## 6. Đối soát sau restore

### Restore drill vào DB mới

Trước tiên báo chế độ bảo trì trong phạm vi cần khôi phục, giữ nguyên DB đang dùng, file và log/receipt/pending của thiết bị. Không cho điện thoại giải thật sync vào DB diễn tập.

Điều kiện: dùng PostgreSQL client/server cùng major với manifest, role restore được phép tạo DB mới, có quyền migrate/đọc toàn bộ target và kết nối DB maintenance `postgres`. Không nâng quyền role runtime để làm restore. Archive có chủ sở hữu/ACL bị bỏ khi restore, vì vậy quyền PostgreSQL runtime phải được cấp lại có kiểm soát trước khi dùng target.

Trong terminal riêng, với `$bundle`, `$pgBin`, `$backupManifest` đã chọn ở mục 5:

```powershell
$restoreName = 'pick_refree_test_restore_' + (Get-Date -Format 'yyyyMMddHHmmss') + '_' + [guid]::NewGuid().ToString('N').Substring(0,8)
$env:APP_ENV = 'test'
$env:EXPECTED_DATABASE = $restoreName
$privateUrl = Read-Host 'URL role restore tới đúng tên DB mới ở trên' -AsSecureString
$env:DATABASE_URL = [Net.NetworkCredential]::new('', $privateUrl).Password
$privateUrl.Dispose()
& infra/scripts/restore-local.ps1 -PgBin $pgBin -BackupDirectory $bundle -ArchiveSha256 $backupManifest.archive_sha256 -TrustedArchive
```

URL target cần đúng `$restoreName`; không dùng URL DB nguồn. Nếu DB đã tồn tại, script từ chối, không drop/retry vào nó. Nếu checksum/nguồn không hợp lệ hoặc restore lỗi, không nối app vào target. Giữ target/đầu ra lỗi để chẩn đoán; không giả rằng script đã đổi DB vận hành.

Mong đợi: JSON `verified=true`, `operational=false`, có `recovery_generation` mới. Script tạo DB mới, restore một transaction, so toàn bộ inventory/schema, **upgrade riêng target** rồi đổi generation/stream, thu hồi session/grant cũ và tạo khóa đối soát cho các trận. Không đổi URL của server đang chạy. Restart thông thường không làm các bước recovery này.

Muốn dùng target cho một giải vận hành đã được quyết định khôi phục, prefix phải là `pick_refree_event_restore_…` với `APP_ENV=local_event`; vẫn là DB mới và không tự cutover. Chỉ đổi cấu hình/start bản build phù hợp sau quyết định bảo trì/cutover có thẩm quyền. Giữ source và bằng chứng, không overwrite DB cũ. Artifact phải khớp schema sau upgrade; không dùng artifact cũ để né lỗi readiness.

### Nhận bằng chứng và quyết định

1. Thu cả log **đã ACK và pending**, receipt, điểm/biên bản ngoài sân từ các máy được phép. Máy mất/hỏng hoặc chưa liên lạc phải được ghi là chưa đối soát, không mặc định bằng 0.
2. Trên Mobile giữ log: dùng **Xuất bằng chứng sau khôi phục**, giữ nguyên toàn bộ nội dung clipboard cho Admin. Không đăng xuất/đổi package/origin để chữa lỗi. Nếu APK cũ chưa có nút, nhờ người phụ trách bản cập nhật cùng package/chữ ký hoặc phương án bảo toàn bằng chứng; cài app song song không tự đọc log cũ.
3. Admin đăng nhập lại vào **đúng backend target cách ly** bằng tài khoản/quyền có trong bản restore. Phiên/grant trước restore đã bị thu hồi. Tài khoản hoặc đổi mật khẩu sau thời điểm backup có thể không còn trong target; không tự cấp quyền hoặc sửa bảng auth để bỏ qua.
4. Chọn đúng trận ở Dashboard/Lịch, mở **Đối soát sau khôi phục**, dán nguyên gói bằng chứng và **Nhập bằng chứng để đối soát**. Trường dữ liệu này phục vụ nhập gói app đã xuất, không yêu cầu trọng tài tự chỉnh JSON.
5. Đọc trạng thái từ backup, phần receipt thiết bị báo ACK nhưng thiếu, event thiếu và nội dung xung đột. Receipt là bằng chứng cần đối chiếu, không tự là quyền nhập lại lịch sử.
6. Chỉ khi đủ liên lạc/bằng chứng: xác nhận đã đối soát thiết bị và lịch sử thiếu, ghi lý do/nguồn, **Duyệt giữ trạng thái khôi phục**. Đây là giữ trạng thái đang hiển thị, **không tự replay pha thiếu, không tự cấp quyền mới**.
7. Trận đang đấu cần tiếp tục thì dùng luồng T-27: Admin yêu cầu bàn giao cưỡng chế, đối soát trạng thái đầy đủ bằng engine, người nhận xác nhận thực tế trên Mobile rồi mới nhận grant/snapshot mới. Chỉnh kết quả kết thúc dùng luồng kết quả có preview/ảnh hưởng, không ép sự kiện cũ vào accepted stream.
8. Bằng chứng đến muộn có thể thu hồi grant và khóa lại trận để xem xét. Nếu chưa đủ hoặc xung đột chưa giải quyết, giữ khóa; không có nút mở hàng loạt nhánh/ownership bằng tải lại.
9. Kiểm lại bảng/nhánh, kết quả, audit, sân/VĐV/trọng tài thực tế và Dashboard, rồi backup trạng thái đã đối soát. Không tuyên bố cả giải SYNCED khi còn thiết bị chưa liên lạc.

Nếu dùng một origin mới chỉ để diễn tập, Mobile có thể mở kho cục bộ khác theo origin; không lấy việc “không thấy pending” ở kho mới để kết luận log cũ đã an toàn. Không thể hứa phục hồi dữ liệu mà mọi bản sao/log đều đã mất.

## 7. Bằng chứng hiện có và giới hạn

T-56 đã smoke trên các clone riêng: backup trước pha tại 8–0/seq 29; pha thật được Backend ACK sau backup làm clone nguồn lên 9–0/seq 30; bản restore vẫn 8–0/seq 29, phát hiện đúng event/receipt thiếu và không tự cộng lại. Intake đồng thời/idempotent, preview cũ, thiếu xác nhận thiết bị, bằng chứng muộn và grant generation mới qua bàn giao đã được kiểm riêng. Nguồn M7 gốc giữ nguyên.

Đó không là diễn tập hoàn chỉnh người dùng/Android thật/LAN, không là SLA hoặc bằng chứng không còn lỗi. Script/profile chưa cung cấp retention/xóa tự động, mã hóa backup, cutover tự động hoặc phục hồi dữ liệu từ máy đã mất mọi bản sao. Xem [troubleshooting](troubleshooting.md) khi có lỗi; không tự nới policy để vượt khóa.
