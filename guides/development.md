# Phát triển và build ứng dụng

Đối tượng: lập trình viên. Áp dụng source `0.1.0`, schema hiện tại `0027_recovery_sources`. Tài liệu được đối chiếu source; các lệnh theo máy mới bên dưới là hướng dẫn, không là bằng chứng chúng vừa được chạy. Các build/smoke đã có được ghi trong `task-status.json`; walkthrough Windows sạch/thiết bị thật còn chờ.

## 1. Điều kiện và cấu trúc

Làm xong [setup Windows](setup-windows.md), dùng PowerShell tại gốc repo. Có ba app: `backend`, `web-admin` (gồm Dashboard), `mobile`. Client trong `mobile/lib/data/remote/generated` là thư viện, không là app thứ tư.

Giữ nguyên lockfiles và công cụ đã cài; không `npx`, init/add component, tự nâng cấp hoặc chuyển online khi cache thiếu. `bootstrap.ps1` khôi phục môi trường tham chiếu T-04, không thay các bước restore ứng dụng dưới đây.

## 2. Khôi phục dependency offline

### Backend

Chỉ chạy bước tạo venv nếu `backend/.venv` chưa tồn tại. Các đường dẫn cache là của máy tham chiếu; máy mới phải được chuẩn bị đủ đầu vào tương đương.

```powershell
$repoRoot = (Get-Location).Path
$uv = Join-Path $repoRoot '.tools/uv-0.13.5/uv.exe'
$python = Join-Path $repoRoot '.tools/python-3.14.9/python.exe'
if (Test-Path -LiteralPath 'backend/.venv') { throw 'Đã có venv; không tạo đè' }
& $uv --no-config --offline --no-python-downloads venv --python $python backend/.venv
if ($LASTEXITCODE -ne 0) { throw 'Tạo venv thất bại' }
& $uv --no-config --offline --no-python-downloads pip sync --python backend/.venv/Scripts/python.exe --no-index --find-links .tools/downloads/t04-backend-download-001/wheels --find-links .tools/m4 --require-hashes backend/requirements.lock
if ($LASTEXITCODE -ne 0) { throw 'Thiếu/sai wheel; dừng, không chuyển online' }
```

Nếu venv đã đúng phiên bản, bỏ bước tạo và chỉ sync khi thực sự cần đổi/khôi phục dependency. `requirements.lock` gồm `wsproto` cho WebSocket; không dùng bộ wheels T-04 thiếu phần bổ sung rồi coi restore đã hoàn tất.

### Web

`npm ci` thay `node_modules`; chỉ chạy khi cần restore, dừng dev server của chính mình trước. Không xóa source hoặc lockfile.

```powershell
$nodeRoot = Join-Path (Get-Location) '.tools/node-24.19.0/node-v24.19.0-win-x64'
$env:PATH = "$nodeRoot;$env:PATH"
& "$nodeRoot/node.exe" "$nodeRoot/node_modules/npm/bin/npm-cli.js" --prefix web-admin --cache .tools/manual-envs/web-001/npm-cache ci --offline --ignore-scripts --no-audit --no-fund --update-notifier=false
if ($LASTEXITCODE -ne 0) { throw 'Web restore thất bại; kiểm cache theo lock' }
```

### Mobile và generated client

SDK phải đã có sẵn. `pub get --offline` không tải package thiếu. Chọn cache thật trên máy; ví dụ dưới dùng cache tham chiếu `.tools/t08/pub-cache`. Nếu `package_config.json` hiện có trỏ cache khác hợp lệ, không sửa nó chỉ để giống ví dụ.

```powershell
$env:PUB_CACHE = Join-Path (Get-Location) '.tools/t08/pub-cache'
$env:FLUTTER_ROOT = 'D:/flutter'
$env:DART_SUPPRESS_ANALYTICS = 'true'
$env:FLUTTER_SUPPRESS_ANALYTICS = 'true'
$env:CI = 'true'
Push-Location mobile
try {
  & 'D:/flutter/bin/cache/dart-sdk/bin/dart.exe' pub get --offline --enforce-lockfile
  if ($LASTEXITCODE -ne 0) { throw 'Mobile restore thất bại' }
} finally { Pop-Location }
```

Generated client có package riêng; khi sửa API, dùng đúng quy trình [codegen hiện có](../contracts/codegen/README.md), gồm serializer generation bằng build_runner đã cache. Không sửa client bằng tay để che lệch contract; không sinh test/docs client dư thừa. Thiếu Gradle/Android artifacts phải được người phụ trách bổ sung cache đúng version; Pub thành công không chứng minh APK build được.

## 3. Chạy Backend và Web dev

Trong terminal Backend: đã có ba biến DB đúng **dev/test**, URL role runtime nhập kín theo setup. Ví dụ cổng mới trống `8000`, Web `5173`:

```powershell
$env:PYTHONPATH = Join-Path (Get-Location) 'backend/src'
$env:AUTH_ALLOW_HTTP_DEV = 'true'
$env:ALLOWED_ORIGINS = '["http://127.0.0.1:5173"]'
& backend/.venv/Scripts/python.exe -B -m uvicorn pickle_referee.main:app --app-dir backend/src --host 127.0.0.1 --port 8000 --ws wsproto --no-access-log
```

Mong đợi: Uvicorn lắng nghe đúng địa chỉ/cổng; `/health` trả `status=ok`, `service=backend`; `/docs` mở schema. Điều này chưa xác nhận schema/đăng nhập. Cần migration và Admin ở [setup](setup-windows.md).

Trong terminal Web khác tại repo:

```powershell
$nodeRoot = Join-Path (Get-Location) '.tools/node-24.19.0/node-v24.19.0-win-x64'
$env:PATH = "$nodeRoot;$env:PATH"
$env:DEV_BACKEND_URL = 'http://127.0.0.1:8000'
Push-Location web-admin
try {
  & "$nodeRoot/node.exe" node_modules/vite/bin/vite.js --config vite.config.mjs --host 127.0.0.1 --port 5173 --strictPort
} finally { Pop-Location }
```

Mở `http://127.0.0.1:5173/`. Config Vite proxy `/api/v1` và WebSocket tới `DEV_BACKEND_URL`, giữ Origin/cookie/CSRF. Nếu đổi cổng Web, sửa `ALLOWED_ORIGINS` rồi khởi động lại đúng Backend của mình. `localhost` và `127.0.0.1` là hai origin khác nhau. `vite preview` không có proxy dev nói trên; không dùng nó để kết luận đăng nhập/API hoạt động.

Dừng đúng terminal bằng Ctrl+C. Không kill hàng loạt Python/Node/PostgreSQL. Vite dev server không là bản vận hành giải.

Muốn kiểm heartbeat dev: chỉ với `APP_ENV=dev/test`, bật `DASHBOARD_DEV_PRESENCE=true` trong Backend và build Mobile debug có `M4_DEV_PRESENCE=true`. Ngưỡng đã duyệt là 5 giây/15 giây cho dev, không là SLA production. `localEvent` release không tự bật heartbeat dev; freshness có thể là UNKNOWN.

## 4. Kiểm tra khi sửa code

Chỉ chạy kiểm tra liên quan đến thay đổi. Không viết/chạy Unit Test hoặc tự cài tooling theo hướng dẫn này.

```powershell
$node = '.tools/node-24.19.0/node-v24.19.0-win-x64/node.exe'
& $node web-admin/node_modules/typescript/bin/tsc --project web-admin/tsconfig.json
if ($LASTEXITCODE -ne 0) { throw 'Typecheck lỗi' }
Push-Location web-admin
try {
  & "$PWD/../.tools/node-24.19.0/node-v24.19.0-win-x64/node.exe" node_modules/vite/bin/vite.js build
  if ($LASTEXITCODE -ne 0) { throw 'Web build lỗi' }
} finally { Pop-Location }
Push-Location mobile
try {
  & 'D:/flutter/bin/cache/dart-sdk/bin/dart.exe' analyze --no-fatal-warnings lib
  if ($LASTEXITCODE -ne 0) { throw 'Analyzer chưa đạt' }
} finally { Pop-Location }
```

T-56 ghi nhận analyzer 0 lỗi/30 cảnh báo generated; cờ trên không bỏ qua lỗi. Không tắt chính sách analyzer/lint của app để chữa lỗi. Nghiệp vụ điểm/sync/quyền/migration còn cần kiểm luồng phù hợp trên DB/thiết bị, không chỉ build. Tài liệu chỉ cần kiểm nội dung, link và diff. Liveness không là kiểm đồng bộ; receipt lịch sử không chứng minh bản restore còn dữ liệu đó.

## 5. Build và cài bản local_event

Không build lại khi đã có artifact đúng phiên bản. Ví dụ bản đã build T-56: `.tools/local-event/kiểm tra có dấu/releases/t56-recovery-unicode-final-20261102` (schema 0027, Android included); đây là đường dẫn máy tham chiếu, không có sẵn sau Git clone.

Tạo public config riêng từ mẫu, không ghi đè cấu hình cũ:

```powershell
New-Item -ItemType Directory -Path .tools/local-event -Force | Out-Null
if (Test-Path .tools/local-event/settings.json) { throw 'Cấu hình đã có; đối chiếu trước khi sửa' }
Copy-Item infra/config/local-event.example.json .tools/local-event/settings.json
```

Sửa file này: đường dẫn Python/Node/Flutter/JBR/SDK/Pub cache đã cài, thư mục artifact/runtime, DB event **đã chuẩn bị**, địa chỉ bind và cổng. Config không chứa URL DB/mật khẩu. Mặc định HTTPS; cung cấp certificate/private-key paths và thiết lập trust bình thường. Profile HTTP/WS chỉ cho LAN thử nghiệm có kiểm soát, bật `transport=http` rõ ràng và dùng IP private/loopback; không bỏ kiểm chứng chỉ cho HTTPS.

Chỉ trên máy mới **chưa có khóa local-event**:

```powershell
& infra/scripts/new-local-signing-key.ps1 -JavaHome 'C:/Program Files/Android/Android Studio/jbr'
```

Khóa và `signing.private.json` nằm dưới `.tools/local-event/signing`, có ACL riêng. Giữ nguyên để cập nhật APK; không in file, tạo lại khóa, gửi qua Git hoặc copy secret vào tài liệu. Nếu thư mục đã tồn tại, script từ chối; dùng khóa đang có.

```powershell
& infra/scripts/build-local.ps1 -Config .tools/local-event/settings.json -SigningConfig .tools/local-event/signing/signing.private.json
```

Mong đợi: `Built artifact: …` và `build-manifest.json` ghi build ID, hashes, schema, transport và `android_included=true`. Thư mục build là immutable; muốn build mới dùng ID mới, không ghi đè. `-SkipAndroid` chỉ tạo Backend/Web, không phải gói Android hoàn chỉnh. Script dùng offline cache, không tải SDK, không migrate/seed/start DB, không cài APK hoặc mở Firewall. Thiếu cache thì dừng; không tắt app R8/lint.

Trên emulator/điện thoại đã cho phép USB debugging, chọn đúng serial từ `adb devices -l`, rồi cài đúng `android/local-event.apk` trong artifact:

```powershell
$deviceSerial = Read-Host 'Serial thiết bị đã xác nhận'
$apkPath = Read-Host 'Đường dẫn đầy đủ tới android/local-event.apk của artifact'
& 'C:/Android/sdk/platform-tools/adb.exe' -s $deviceSerial install -r $apkPath
if ($LASTEXITCODE -ne 0) { throw 'Chưa cài được APK; không uninstall/xóa dữ liệu để chữa' }
```

App tên **Pickle Referee Local Event**, package `vn.pickreferee.mobile.localevent`, cài song song với `vn.pickreferee.mobile`. Hai package không chia sẻ dữ liệu; không nhầm app khi kiểm tra. Sau cài, làm [hướng dẫn Mobile](user-referee.md); emulator dùng `10.0.2.2:PORT`, điện thoại thật dùng IP LAN laptop. `127.0.0.1` trên Android trỏ về chính Android.

Chạy/dừng bản build, cấu hình LAN và kiểm Internet-off nằm trong [operations](operations.md). Bản đã build không đồng nghĩa đã nghiệm thu Android thật/LAN.
