# pick_refree

Hệ thống điều hành giải pickleball trên Windows/LAN: backend, Web Admin/Dashboard và ứng dụng trọng tài Android.

- [Yêu cầu sản phẩm](requirement.md) và [plan thực hiện](plan.md), phiên bản 1.3.
- [Trạng thái hiện hành](docs/task-status.json), [bàn giao](docs/handoff.md), [task chưa hoàn thành](docs/task-list-pending.md).
- **[Mốc sản phẩm: mở gì, chạy thế nào, giới hạn ra sao](docs/product-milestones.md)** — ưu tiên Web quản lý T-50, rồi Mobile chuẩn bị/chấm trận và Dashboard; không chạy task theo số mặc định.
- [Phiên bản công cụ và hướng dẫn offline](docs/toolchain.lock.md).

Quy trình thực hiện ngắn: đọc phần liên quan → xác định phạm vi/rủi ro → làm → kiểm tra phù hợp → cập nhật kết quả. Không tạo checker hoặc review độc lập. Mức kiểm tra và checkpoint theo plan mục 8/15–18; quyền thực hiện vẫn do người dùng cấp.

T-04 đã nghiệm thu với các ngoại lệ đã ghi. Các task sản phẩm chưa thực hiện không được coi là đã có chỉ vì xuất hiện trong plan. Không tự download, update/upgrade hoặc bắt đầu task ngoài phạm vi được giao.

Không viết unit test mới hoặc đặt target coverage/cài thêm framework test. Ưu tiên build/typecheck, smoke và kiểm thử tích hợp/kịch bản thực tế theo rủi ro; test cũ còn hữu ích được giữ.

SDK/runtime/môi trường và thư viện nặng: dùng cache trước; nếu thiếu thì agent hướng dẫn tải/cài thủ công một lượt và chờ người dùng xác nhận, không tự tải/upgrade hoặc online fallback.

T-01…T-25 đã VERIFIED trong phạm vi từng báo cáo; API quản lý/quyền/checkout/upload và các module Mobile đã có, nhưng Web/Mobile hiện chỉ mở shell/chọn ngôn ngữ. Hướng dẫn mở hiện tại và điều kiện cho từng bản tích hợp nằm ở [mốc sản phẩm](docs/product-milestones.md). Không coi module đã kiểm chứng là luồng điều hành giải đã nối xong.

Để dùng Node đã cài trong phiên PowerShell hiện tại, chạy từ thư mục repo:

```powershell
$taskNodeRoot = Join-Path (Get-Location) '.tools/node-24.19.0/node-v24.19.0-win-x64'
$env:PATH = "$taskNodeRoot;$env:PATH"
npm --prefix web-admin run dev
```

Backend đã qua smoke liveness; Web đã qua typecheck/build; Dart đã qua phân tích mã. Android chưa build/chạy trên thiết bị theo phạm vi người dùng đã chọn. Kết quả và giới hạn được ghi tại [bằng chứng T-05](docs/verification/T-05.md).

## Chọn kiểm tra theo phần thay đổi

| Thay đổi | Kiểm tra cần chọn |
|---|---|
| Tài liệu, UI hoặc cấu hình cục bộ | Đọc diff, kiểm nội dung/liên kết/cú pháp/hiển thị hoặc build phần liên quan. Không chạy toàn hệ thống. |
| Chức năng thường | Build/typecheck phần bị ảnh hưởng, thử luồng chính và lỗi đầu vào cơ bản; tái dùng kiểm tra cũ còn phù hợp. |
| Scoring, sync, quyền, migration; correction/cascade có rủi ro dữ liệu | Kiểm thử tích hợp sâu theo contract: đúng/sai, duplicate/gap, race, rollback, crash/restart, mất mạng/khôi phục và bất biến/parity khi liên quan. Dùng PostgreSQL test riêng cho server, persistence/thiết bị thật khi cần; không thay bằng SQLite/mock hoặc chỉ build. |

Trước khi làm: đọc state/handoff và thẻ task, xác nhận dependency/quyết định/allowlist; giữ diff của người dùng. Sau khi làm: ghi lệnh/kịch bản thực sự chạy, kết quả, phần chưa chạy và lý do. Chỉ lưu trạng thái ở mốc bắt đầu/kết thúc/phần lớn hoặc bị chặn; dùng lại bằng chứng còn hiệu lực, không chạy lại để tạo thêm log.

Nguồn bất biến và owner: [thuật ngữ](docs/glossary.md), [trạng thái](docs/state-transitions.md), [ownership/locking](docs/ownership-locking.md). Những tài liệu này là đặc tả, không chứng minh handler/race đã chạy. Quy tắc đầy đủ tại plan mục 8/15–17; không có công cụ tự động cưỡng chế toàn bộ quy trình.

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

Các biến môi trường chỉ áp dụng trong phiên PowerShell này; đóng terminal để kết thúc, không sửa PATH/cấu hình hệ thống lâu dài. Lệnh yêu cầu `.dart_tool/package_config.json` và cache đã có; không thêm pub restore/build vào mỗi lần analyze. Nếu chưa khôi phục dependency, dừng để xử lý theo phạm vi được giao. Dart analyze không chứng minh Android build hoặc hoạt động trên thiết bị; Android vẫn bỏ qua theo yêu cầu người dùng.

**Tích hợp/contract/parity**: hiện chưa có suite test sản phẩm trong ba app; chưa có lệnh chạy suite để ghi PASS. Backend đã có pytest trong toolchain, nhưng không tự tạo unit test, framework, checker hoặc một chương trình thay thế. Khi task hiện thực có kiểm thử tích hợp/kịch bản thực tế, ghi đúng file/case/lệnh đang tồn tại và database test đích, chạy phần trực tiếp bị ảnh hưởng theo mức rủi ro. Không chạy migration/seed lên database giải thật, sửa fixture chuẩn hoặc đặt target coverage. OpenAPI export/client generation và engine parity phải theo contract/fixture ở task được giao, không suy từ `/docs` hoặc skeleton hiện tại.

Bằng chứng T-05/T-06/T-07 ở các liên kết trên là lịch sử theo phạm vi. Tiến độ mới nhất theo [state](docs/task-status.json), các báo cáo trong `docs/verification/` và [mốc bàn giao](docs/product-milestones.md). Lượt chuyển tài liệu sang mốc sản phẩm không chạy lại ứng dụng/build; luôn phân biệt lệnh hướng dẫn với kết quả thực sự đã chạy.
