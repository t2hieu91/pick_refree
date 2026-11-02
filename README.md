# pick_refree

Hệ thống điều hành giải pickleball trên Windows/LAN: backend, Web Admin/Dashboard và ứng dụng trọng tài Android.

**[Bắt đầu tại đây: cần chuẩn bị gì, server chạy ở đâu và mở theo thứ tự nào?](guides/README.md)** — giải thích mô hình local, Backend/Web/Mobile/infra và dẫn từng bước theo nhu cầu.

- [Yêu cầu sản phẩm](requirement.md) và [plan thực hiện](plan.md), phiên bản 1.3.
- [Trạng thái hiện hành](docs/task-status.json), [bàn giao](docs/handoff.md), [thứ tự bàn giao](docs/product-milestones.md).
- **[Mốc sản phẩm: mở gì, chạy thế nào, giới hạn ra sao](docs/product-milestones.md)** — ưu tiên Web quản lý T-50, rồi Mobile chuẩn bị/chấm trận và Dashboard; không chạy task theo số mặc định.
- [Phiên bản công cụ và hướng dẫn offline](docs/toolchain.lock.md).
- [Cài đặt Windows](guides/setup-windows.md), [phát triển/build](guides/development.md).
- [Web Admin](guides/user-admin.md), [Mobile trọng tài](guides/user-referee.md).
- [Vận hành/backup/restore](guides/operations.md), [xử lý lỗi](guides/troubleshooting.md).

T-04 đã nghiệm thu với các ngoại lệ đã ghi. Các task sản phẩm chưa thực hiện không được coi là đã có chỉ vì xuất hiện trong plan. Không tự download, update/upgrade hoặc bắt đầu task ngoài phạm vi được giao.

Web quản lý/Dashboard và Mobile đã được nối nghiệp vụ qua M7; T-55/T-56 đã implement build vận hành và backup/restore có đối soát. Nhiều task vẫn `PARTIAL`, chưa nghiệm thu thủ công đầy đủ. Dùng các hướng dẫn bên trên cho source hiện tại; [mốc sản phẩm](docs/product-milestones.md) và các báo cáo cũ giữ ngữ cảnh bàn giao trước đây, không thay `task-status.json` về kết quả thực tế.

Quy tắc làm việc nằm ở [AGENTS.md](AGENTS.md); chọn kiểm tra theo plan mục 16.3. Cách mở ứng dụng và giới hạn từng bản thử dùng [mốc sản phẩm](docs/product-milestones.md).

## Lệnh kiểm tra hiện có

Chạy từ thư mục gốc repo trong PowerShell, dùng môi trường đã khôi phục. Các lệnh dưới là hướng dẫn lựa chọn khi phần liên quan thay đổi, không là bộ lệnh phải chạy sau mọi task. Nếu thiếu tool/package/cache: dừng, gom phần thiếu để người dùng tải/cài thủ công; không tự install, update/upgrade hoặc chuyển online. Khi xử lý issue thất bại hoặc thiếu quyết định bắt buộc, ghi kết quả và hỏi người dùng.

**Web — typecheck và production build**, không restore dependency:

```powershell
$taskNodeRoot = Join-Path (Get-Location) '.tools/node-24.19.0/node-v24.19.0-win-x64'
$env:PATH = "$taskNodeRoot;$env:PATH"
$taskNpm = Join-Path $taskNodeRoot 'node_modules/npm/bin/npm-cli.js'
& "$taskNodeRoot/node.exe" $taskNpm --prefix web-admin --offline --ignore-scripts --update-notifier=false run typecheck
if ($LASTEXITCODE -ne 0) { throw 'Web typecheck failed; stop here' }
& "$taskNodeRoot/node.exe" $taskNpm --prefix web-admin --offline --ignore-scripts --update-notifier=false run build
if ($LASTEXITCODE -ne 0) { throw 'Web build failed; stop here' }
```

Build đạt chỉ xác nhận biên dịch/đóng gói. Khi đổi UI, chạy Web theo hướng dẫn trên và xem phần đổi; khi đổi nghiệp vụ, thử cả luồng và lỗi liên quan. Không dùng `npx` hoặc CLI init/add để tự lấy package/components từ mạng.

**Backend — smoke liveness thủ công**: khởi động ứng dụng theo [Backend README](backend/README.md) trong terminal riêng. Chỉ dùng cổng 8000 khi trống; nếu cổng đã có ứng dụng khác, dừng đối soát, không tắt process lạ hoặc lấy response đó làm bằng chứng của repo. Trong terminal thứ hai tại repo:

```powershell
Invoke-RestMethod -Uri 'http://127.0.0.1:8000/health' -Method Get
```

Đối chiếu response `status=ok`, `service=backend`; xem `/docs` nếu thay API. Dừng server vừa khởi động bằng Ctrl+C trong đúng terminal đó. Liveness không kiểm schema, database, đăng nhập hoặc chức năng giải. Smoke T-05 đã chạy bằng ASGI trong bộ nhớ; hướng dẫn HTTP ở đây chưa được chạy nghiệm thu TCP trong T-06.

**Mobile — phân tích Dart**, dùng binary của SDK đã cài để tránh Flutter wrapper tự chuẩn bị/tải SDK:

```powershell
$taskRepoRoot = (Get-Location).Path
$env:FLUTTER_ROOT = 'D:\flutter'
$env:PUB_CACHE = Join-Path $taskRepoRoot '.tools/t05/pub-cache'
$env:DART_SUPPRESS_ANALYTICS = 'true'
$env:FLUTTER_SUPPRESS_ANALYTICS = 'true'
$env:CI = 'true'
$env:LOCALAPPDATA = Join-Path $taskRepoRoot '.tools/t05/home/Local'
$env:APPDATA = Join-Path $taskRepoRoot '.tools/t05/home/Roaming'
$env:USERPROFILE = Join-Path $taskRepoRoot '.tools/t05/home'
Push-Location mobile
try {
  & 'D:\flutter\bin\cache\dart-sdk\bin\dart.exe' analyze lib
  if ($LASTEXITCODE -ne 0) { throw 'Dart analyze failed; stop here' }
} finally {
  Pop-Location
}
```

Các biến môi trường chỉ áp dụng trong phiên PowerShell này; đóng terminal để kết thúc, không sửa PATH/cấu hình hệ thống lâu dài. Lệnh yêu cầu `.dart_tool/package_config.json` và cache đã có; không thêm pub restore/build vào mỗi lần analyze. Nếu chưa khôi phục dependency, dừng để xử lý theo phạm vi được giao. Dart analyze không chứng minh Android build hoặc hoạt động trên thiết bị; xem [development](guides/development.md) và trạng thái kiểm chứng Android hiện hành.

**Tích hợp/contract/parity**: hiện chưa có suite test sản phẩm trong ba app; chưa có lệnh chạy suite để ghi PASS. Backend đã có pytest trong toolchain, nhưng không tự tạo unit test, framework, checker hoặc một chương trình thay thế. Khi task hiện thực có kiểm thử tích hợp/kịch bản thực tế, ghi đúng file/case/lệnh đang tồn tại và database test đích, chạy phần trực tiếp bị ảnh hưởng theo mức rủi ro. Không chạy migration/seed lên database giải thật, sửa fixture chuẩn hoặc đặt target coverage. OpenAPI export/client generation và engine parity phải theo contract/fixture ở task được giao, không suy từ `/docs` hoặc skeleton hiện tại.

Bằng chứng theo task được tham chiếu từ [state](docs/task-status.json); chỉ đọc báo cáo liên quan khi cần xác minh. Lệnh hướng dẫn không phải kết quả đã chạy.

## Hồ sơ lịch sử đã rút khỏi working tree

Một số snapshot/checkpoint, bản thay đổi và bản sao đã được dọn theo phê duyệt người dùng. Nội dung trước cleanup còn nguyên trong Git commit `3cc1e1032972080c4cb9bb9b9054b05f6f124020`; xem bằng `git show 3cc1e1032972080c4cb9bb9b9054b05f6f124020:<đường-dẫn-cũ>`. Tham chiếu trong history/bằng chứng cũ mô tả đường dẫn tại thời điểm đó; không ghi lại history để giả rằng file vẫn nằm trong working tree. Không có bản archive/report mới.

Backend dùng một nguồn dependency tại `backend/requirements.in` và `backend/requirements.lock`; các chú thích sinh lock nhắc đường dẫn infra cũ là provenance, không phải input runtime. Các coordinator/checker/repair script trong docs/verification là công cụ lịch sử, không thuộc luồng build/runtime hiện tại. Riêng checker T-04.15 đã CANCELLED và không được chạy/sửa lại; giữ các script làm bằng chứng, không tái dùng để cập nhật state hiện hành.
