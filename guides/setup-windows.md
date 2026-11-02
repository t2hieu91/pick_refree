# Cài đặt trên Windows

Đối tượng: người cài môi trường trên laptop Windows, có quyền tạo role/database PostgreSQL. Người điều hành và trọng tài dùng [hướng dẫn Admin](user-admin.md) và [hướng dẫn Mobile](user-referee.md).

Áp dụng cho source `0.1.0`, sau T-56, schema `0027_recovery_sources`. Các bước dưới đã đối chiếu source/script; **chưa đi lại toàn bộ trên Windows sạch, Android thật hoặc LAN không Internet**. Build offline và các smoke riêng đã đạt không thay thế nghiệm thu này.

## 1. Chuẩn bị một lần

1. Lấy đúng repository và xác nhận thư mục gốc có `plan.md`, `backend`, `web-admin`, `mobile`, `infra`.
2. Chuẩn bị đủ công cụ/cache dưới đây bằng bộ cài/archive được người phụ trách cung cấp. `.tools/`, cache Gradle/Pub, SDK, `.venv` và khóa ký **không được mang theo chỉ bằng Git clone**.
3. Đối chiếu phiên bản và nguồn/hash trong [toolchain lock](../docs/toolchain.lock.md), `backend/requirements.lock`, `web-admin/package-lock.json`, `mobile/pubspec.lock` và Gradle wrapper. Không thay bằng bản `latest` để chữa lỗi.

| Thành phần | Bộ phiên bản tham chiếu |
|---|---|
| Git | 2.55.0.windows.3 |
| Python / uv | 3.14.9 x64 / 0.13.5 |
| Node / npm | 24.19.0 x64 / 11.17.0 |
| PostgreSQL client và server | 18.6 |
| Flutter / Dart | 3.47.1 / 3.13.1 |
| JBR của Android Studio | 25.0.2 |
| Android SDK / Build Tools / NDK | API 36 / 36.0.0 / 28.2.13676358 |
| AGP / Gradle / Kotlin | 9.1.0 / 9.3.1 / 2.4.0 |

Đây là bộ đã dùng trong repo, không phải thông báo phiên bản mới nhất. Chuẩn bị cả Python wheels theo hash lock (gồm `wsproto`), npm cache, Pub cache, Flutter release engines arm/arm64/x64, Gradle và dependency Android đã khóa. Thiếu mục nào thì gom danh sách để cài/cache thủ công một lượt; không tự chuyển online, tải SDK/JDK hay tắt lint. Chủ máy tự xem/chấp nhận Android licenses khi cần.

Trong PowerShell tại repo, ví dụ máy hiện có:

```powershell
Set-Location -LiteralPath 'D:\Projects\pick_refree'
& '.tools/python-3.14.9/python.exe' --version
& '.tools/uv-0.13.5/uv.exe' --version
& '.tools/node-24.19.0/node-v24.19.0-win-x64/node.exe' --version
& 'D:/flutter/bin/cache/dart-sdk/bin/dart.exe' --version
```

Đường dẫn là ví dụ triển khai hiện có; sửa theo nơi **đã cài** trên máy mới. Dùng `&` và dấu nháy khi đường dẫn có khoảng trắng. Không đổi Execution Policy toàn máy; nếu chính sách chặn script, nhờ người quản lý máy cho phép cách chạy phù hợp.

`infra/scripts/doctor.ps1` và `bootstrap.ps1` là công cụ môi trường tham chiếu T-04. Doctor đọc service/cổng trong `infra/toolchain/toolchain.json`, không tự phát hiện cluster thử ở cổng khác. Bootstrap chỉ tạo môi trường tham chiếu mới dưới `.tools/t04-completion`; không cài trực tiếp ba app. Kết quả `READY_PRE_T05` không chứng minh DB ứng dụng, đăng nhập hoặc Android đã sẵn sàng. Cách restore dependency ứng dụng nằm trong [development](development.md#2-khôi-phục-dependency-offline).

## 2. Phân biệt địa chỉ và database

| Kết nối | Ví dụ | Dùng cho |
|---|---|---|
| PostgreSQL | `127.0.0.1:5432` | `psql`, migration, backend |
| Backend dev | `127.0.0.1:8000` | API, WebSocket; Mobile emulator dùng `10.0.2.2:8000` |
| Web dev | `127.0.0.1:5173` | Trình duyệt Admin, proxy tới backend |
| Bản vận hành | `127.0.0.1:56200` | Backend và Web build chung origin, theo cấu hình |

Chọn cổng thực tế còn trống; không tắt process lạ để lấy cổng. Cluster thử trước đây dùng PostgreSQL `56130`, backend `56140`, Web `5176`: đó là thông tin phiên thử, không là mặc định cho máy mới. **Không dùng cổng Web/API để kết nối psql.**

| `APP_ENV` | Tiền tố database bắt buộc |
|---|---|
| `dev` | `pick_refree_dev_` |
| `test` | `pick_refree_test_` |
| `local_event` | `pick_refree_event_` |

User PostgreSQL là role kết nối DB; tài khoản Admin/trọng tài là user trong ứng dụng. Hai loại không thay thế nhau.

## 3. Tạo DB dev mới và quyền kết nối

Chỉ làm khi chuẩn bị **DB mới**, không áp dụng vào DB đã có dữ liệu giải. Ví dụ dùng `pick_refree_dev_local`. Nếu tên role/DB đã tồn tại, dừng và kiểm tra; không drop hoặc ghi đè.

Mở terminal quản trị PostgreSQL bằng công cụ đã cài, thay cổng/user quản trị theo máy:

```powershell
& 'C:/Program Files/PostgreSQL/18/bin/psql.exe' --host 127.0.0.1 --port 5432 --username postgres --password --dbname postgres
```

Nhập trong **psql**, không phải PowerShell:

```sql
CREATE ROLE pick_refree_dev_owner LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
\password pick_refree_dev_owner
CREATE ROLE pick_refree_dev_app LOGIN NOSUPERUSER NOCREATEDB NOCREATEROLE NOREPLICATION NOBYPASSRLS;
\password pick_refree_dev_app
CREATE DATABASE pick_refree_dev_local OWNER pick_refree_dev_owner TEMPLATE template0 ENCODING 'UTF8';
REVOKE ALL ON DATABASE pick_refree_dev_local FROM PUBLIC;
GRANT CONNECT ON DATABASE pick_refree_dev_local TO pick_refree_dev_owner, pick_refree_dev_app;
\q
```

Hai lệnh `\password` hỏi mật khẩu ẩn; người cài tự đặt và lưu riêng. Không chép mật khẩu vào SQL, tài liệu hoặc Git. Với giải vận hành, chuẩn bị DB/roles **mới và riêng**, đúng tiền tố event; không đổi nhãn dev/test thành event trên cùng dữ liệu.

## 4. Cấu hình riêng và migrate

Sau khi đã restore dependency, trong terminal PowerShell riêng tại repo:

```powershell
$env:PYTHONPATH = Join-Path (Get-Location) 'backend/src'
$env:APP_ENV = 'dev'
$env:EXPECTED_DATABASE = 'pick_refree_dev_local'
$privateUrl = Read-Host 'Nhập URL postgres của role owner' -AsSecureString
$env:DATABASE_URL = [Net.NetworkCredential]::new('', $privateUrl).Password
$privateUrl.Dispose()
& backend/.venv/Scripts/python.exe -B -m alembic -c backend/alembic.ini current
if ($LASTEXITCODE -ne 0) { throw 'Dừng: kiểm tra đúng DB và role' }
& backend/.venv/Scripts/python.exe -B -m alembic -c backend/alembic.ini upgrade head
if ($LASTEXITCODE -ne 0) { throw 'Dừng: migration chưa hoàn tất' }
```

Prompt `-AsSecureString` che nội dung, dùng được trên Windows PowerShell 5.1 và PowerShell 7; bước chuyển sang biến môi trường chỉ giữ URL trong bộ nhớ tiến trình để driver sử dụng. URL có dạng `postgresql+psycopg://USER:PASSWORD@127.0.0.1:PORT/DATABASE`; ký tự đặc biệt trong user/password phải được URL-encode. Không in giá trị URL. `.env.example` không được ứng dụng tự load; `BIND_HOST`, `BIND_PORT`, `SESSION_SECRET` trong ví dụ cũ không tự điều khiển Uvicorn hoặc tạo tài khoản.

Kết quả mong đợi sau upgrade: head `0027_recovery_sources`. Không downgrade/xóa DB để chữa migration lỗi. Source tương lai có head khác phải đối chiếu đúng bản phát hành trước khi nâng cấp.

Kết nối DB mới bằng role owner để cấp quyền runtime sau migration:

```powershell
& 'C:/Program Files/PostgreSQL/18/bin/psql.exe' --host 127.0.0.1 --port 5432 --username pick_refree_dev_owner --password --dbname pick_refree_dev_local
```

```sql
REVOKE CREATE ON SCHEMA public FROM PUBLIC;
GRANT USAGE ON SCHEMA public TO pick_refree_dev_app;
GRANT SELECT, INSERT, UPDATE, DELETE ON ALL TABLES IN SCHEMA public TO pick_refree_dev_app;
GRANT USAGE, SELECT ON ALL SEQUENCES IN SCHEMA public TO pick_refree_dev_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT SELECT, INSERT, UPDATE, DELETE ON TABLES TO pick_refree_dev_app;
ALTER DEFAULT PRIVILEGES IN SCHEMA public GRANT USAGE, SELECT ON SEQUENCES TO pick_refree_dev_app;
\q
```

Runtime dùng role app; migration dùng owner. Không chạy backend hằng ngày bằng `postgres`/superuser. Thay `DATABASE_URL` trong terminal runtime bằng URL role app, vẫn giữ đúng DB. Đóng terminal riêng khi xong để kết thúc các biến môi trường của phiên đó.

## 5. Tạo Admin đầu tiên

Chỉ áp dụng khi `auth_users` còn rỗng. Module bootstrap không reset mật khẩu hoặc thêm user vào DB đã có tài khoản.

Trong terminal có đúng DB owner đã chọn và `PYTHONPATH` ở bước 4:

```powershell
$firstTournament = [guid]::NewGuid().ToString()
& backend/.venv/Scripts/python.exe -B -m pickle_referee.modules.auth.bootstrap --username admin1 --tournament-id $firstTournament --new-tournament-name 'Giai local' --new-tournament-timezone 'Asia/Ho_Chi_Minh'
if ($LASTEXITCODE -ne 0) { throw 'Dừng: Admin chưa được tạo' }
```

Nhập cùng mật khẩu hai lần ở prompt ẩn, độ dài 15–128 ký tự. Username gồm chữ thường ASCII/số/`_ . -`, dài 3–64 ký tự; không dán thêm nháy hoặc khoảng trắng. Kết quả: `Scoped admin created: …; tournament: …`. Admin này có quyền trong giải vừa tạo, không phải Admin toàn hệ thống. Không có tài khoản/mật khẩu mặc định để tra trong source.

Nếu DB đã có tài khoản nhưng quên mật khẩu, nhờ người phụ trách xử lý theo quyền; không tạo lại DB hoặc chạy bootstrap để thay mật khẩu. API chưa cung cấp luồng tự phục hồi mật khẩu.

## 6. Mở và nhận biết sẵn sàng

- Mở dev theo [development](development.md#3-chạy-backend-và-web-dev).
- Build bản vận hành và cài APK theo [development](development.md#5-build-và-cài-bản-local_event).
- Chạy/dừng, LAN, backup/restore theo [operations](operations.md).
- `/health` chỉ báo tiến trình sống. Bản build vận hành có `/ready`: phải kiểm cả `build`, `database`, `schema` và đúng build/instance.
- Đăng nhập bằng Admin vừa tạo, chọn giải và tải dữ liệu. Điện thoại thật cần bước LAN và kiểm chứng riêng; emulator không thay thế bước đó.

Lỗi cài đặt thường gặp xem [troubleshooting](troubleshooting.md). Không cần chạy Unit Test để thực hiện tài liệu này.
