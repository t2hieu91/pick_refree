# Các mốc sản phẩm có thể mở và dùng thử

Được người dùng yêu cầu ngày 25/10/2026. Đây là thứ tự bàn giao sản phẩm, không phải một danh sách task mới hoặc quyền tự chạy task. Giữ ID T-01…T-63, requirement v1.3, quyết định đã duyệt và lịch sử nghiệm thu. Chi tiết kỹ thuật/dependency đầy đủ vẫn ở [plan mục 9](../plan.md#9-danh-mục-task-và-dependency-graph); trạng thái thực tế ở [task-status.json](task-status.json).

## Hiện tại mở được gì?

T-01…T-25 đã VERIFIED trong các phạm vi ghi ở từng báo cáo. Web và Mobile hiện vẫn là **khung có chọn ngôn ngữ**, chưa nối các module quản lý/chấm điểm vào màn hình. Backend đã có API quản lý, quyền, checkout và upload; Mobile đã có engine, SQLite, recovery và worker. Có module đã kiểm chứng không đồng nghĩa đã có luồng người dùng hoàn chỉnh.

Chạy khung hiện tại theo **R-WEB** hoặc **R-MOBILE** bên dưới; backend có **R-API**. Lượt cập nhật tài liệu này chỉ đối chiếu source/lệnh, không chạy ứng dụng hoặc xác nhận lại thiết bị. M1…M8 **chưa bàn giao**; các đường thao tác dưới đây là đầu ra phải hiện thực, không phải menu/route hiện đã tồn tại.

## Cách hoàn thiện một chức năng

1. **Giao diện:** mở được màn hình, xem bố cục và dữ liệu mẫu có nhãn rõ.
2. **Thao tác:** bấm/nhập/chuyển màn hình, duyệt luồng và thông báo; chưa giả thành công nghiệp vụ.
3. **Logic:** tận dụng module đã có; bổ sung đúng phần còn thiếu theo luật được duyệt.
4. **API và phân quyền:** nối dữ liệu thật cùng kiểm quyền backend. Không có giai đoạn ghi dữ liệu thật nhưng bỏ kiểm quyền; việc ẩn nút không thay RBAC.
5. **Lưu dữ liệu:** chứng minh đã lưu/chưa lưu, đóng mở lại giữ dữ liệu. Chấm điểm thật phải dùng transaction đã có ngay khi nối engine.
6. **Đồng bộ và offline:** dùng worker/receipt/recovery đã có; kiểm mất mạng, restart và xung đột trong đúng luồng vừa nối.

Lặp chuỗi này theo từng chức năng/mốc; không đợi làm xong toàn bộ giao diện của cả hệ thống mới nối API. Có API/logic phù hợp thì nối ngay, tránh làm lại. Bản mẫu chỉ được dùng dữ liệu riêng và phải hiện rõ **“Bản xem trước — dữ liệu mẫu”**; không báo đã lưu, đã đồng bộ, đã xác nhận kết quả hoặc đã cấp quyền thật.

Danh mục task chi tiết xem plan mục 9; trạng thái đọc từ task-status.json, không duy trì thêm bảng pending trùng lặp. Khi preview đã bàn giao nhưng còn cần backend, ghi ứng viên backend phù hợp thay vì lặp preview hoặc đóng task trước hạn.

Một task có thể bàn giao bản xem trước trước khi đủ dependency tích hợp. Thẻ được giao phải ghi rõ giai đoạn, file, nguồn dữ liệu và phần chưa chạy. Task vẫn IN_PROGRESS cho tới khi đủ điều kiện hoàn thành gốc; không tạo task con chỉ để xác nhận preview. Mốc sản phẩm không thay task status và không tự đóng gate.

## Thứ tự bàn giao và cách dùng thử

| Mốc | Sản phẩm/đường thao tác phải có | Task và thứ tự trong mốc | Cách mở khi đã bàn giao | Giới hạn trước nghiệm thu đầy đủ |
|---|---|---|---|---|
| **M0 — Khung hiện tại** | Web/Mobile mở được, đổi Việt/Anh; xem schema API | T-05/12/13 đã có; module nền T-01…25 được tái sử dụng | R-WEB; R-MOBILE; R-API để xem `/docs` | Chưa có form giải, nhiệm vụ hay màn chấm điểm; `/health` không chứng minh DB/login hoạt động. |
| **M1 — Quản lý giải dùng được** | Đăng nhập Web → chọn/tạo giải → nội dung → VĐV/đội → sân; sửa rồi tải lại vẫn giữ dữ liệu | **T-50 ưu tiên đầu tiên**; tái sử dụng T-11/12/14/15. Trong cùng phạm vi tính năng, nối session Web, điều hướng và adapter API cần thiết | Bản xem trước: R-WEB. Bản tích hợp: R-API + R-WEB, tài khoản dev và DB dev đã chuẩn bị rõ; bắt đầu từ màn đăng nhập | Preview không ghi DB. Bản thật phải có cookie/CSRF/RBAC và lưu được; không dùng DB giải thật. Chưa có chia bảng/nhánh/lịch tự động. |
| **M2 — Trọng tài chuẩn bị trận** | Đăng nhập Mobile → nhiệm vụ được giao → chi tiết trận → điểm danh/tung xu/chọn quyền/setup → thấy đủ/chưa đủ điều kiện chấm | **T-28**; nối hợp đồng session/device T-11, assignment T-16, checkout T-23 và worker T-25. Tái sử dụng storage thay vì tạo nguồn dữ liệu khác | Preview: R-MOBILE. Tích hợp: R-API + R-MOBILE với trọng tài/trận dev được cấp đúng quyền | Chưa có màn hình chấm điểm. Cache để xem, SETUP_ONLY và EXECUTE_MATCH phải phân biệt. Secure storage/session/onboarding chưa nối vào shell hiện tại; thiếu dependency thì hướng dẫn tải tay. |
| **M3 — Chấm một trận trên màn hình** | Nhiệm vụ → chuẩn bị → sân có bốn VĐV → hai nút thắng pha/câu hô điểm → timeout/tạm dừng/đổi sân | **T-29 → T-30**; dùng engine T-18/19, writer T-21, recovery T-22 và worker T-25. Preview luồng trước, rồi nối từng thao tác thật | R-MOBILE; thêm R-API khi thử cấp quyền/upload. Sau khi được cấp quyền và lưu đủ dữ liệu, thử thao tác offline trong dữ liệu dev | Preview không giả đã lưu điểm. Khi nối thật, mỗi thao tác phải chờ lưu bền vững; chưa mở Undo/correction/submit chưa có policy. Layout có thể duyệt trên thiết bị thử, nhưng OPEN-09 chưa tự được chốt. |
| **M4 — Điều hành nhìn thấy diễn biến** | Dashboard → lọc nội dung/sân/trọng tài → mở trận → xem điểm server đã nhận và trạng thái dữ liệu mới/cũ | **T-34 bản xem trước trước**; sau đó **T-33**, hoàn thiện T-34 tích hợp và **T-35** reconnect. Kết nối màn Mobile của M3 | Preview: R-WEB. Tích hợp: R-API + R-WEB + R-MOBILE | Preview phải có nhãn dữ liệu mẫu. Điểm chưa upload không được xuất hiện như điểm server biết; socket mở không đồng nghĩa nguồn Mobile đang trực tuyến. |
| **M5 — Dùng thử một trận thông thường** | Từ nhiệm vụ/setup đến chấm, kết thúc local, gửi lên server và quan sát Dashboard; ngắt mạng, đóng/mở lại rồi reconnect | Phần **dùng thử sớm của T-36**, sau T-28/29/30/33/34/35 đã tích hợp. Không chờ bàn giao cưỡng chế hoặc correction để thử luồng thường | R-API + R-WEB + R-MOBILE, một trận dev và thiết bị/emulator được ghi rõ. Làm theo đường thao tác M2 → M3 → M4 | Kết thúc chấm/server chấp nhận tiến trình **chưa là kết quả chính thức**. Đây chưa đóng T-36/G-VERTICAL đầy đủ; bàn giao/Undo/correction và nghiệm thu Android thật vẫn cần các dependency/kiểm tra gốc. |
| **M6 — Điều hành bảng, nhánh và lịch** | Trên Web: tạo bảng/cặp đấu → xem xếp hạng/nhánh → xếp lịch/phân sân/trọng tài | T-51/52/53 có thể preview từng màn; nối lần lượt T-37/38/39, T-40/41/42 và T-43/44, tuân thủ dependency gốc | Preview R-WEB; tích hợp R-API + R-WEB, R-MOBILE khi thử nhận trận | OPEN-05/06/14 giữ nguyên. Chưa chốt policy thì hiển thị chưa xác định; không tự xếp hạng, gán đội, BYE hoặc cam kết lịch theo phút. |
| **M7 — Kết quả và can thiệp có kiểm soát** | Gửi/duyệt kết quả; xem tác động sửa; bàn giao thường/cưỡng chế và đối soát theo quyền | T-54 preview; T-26/27/31/32 và T-45…49 tích hợp theo dependency/quyết định đã chốt. Hoàn tất phần còn lại của T-36 | R-API + R-WEB + R-MOBILE; dữ liệu dev và tài khoản từng vai trò; mở màn kết quả/bàn giao khi phần tương ứng được bàn giao | OPEN-04/07/15/16 chưa chốt thì không bật thao tác thành công tương ứng. Không dùng preview hoặc quyền UI thay kiểm quyền/transaction/audit thật. |
| **M8 — Bản vận hành và tài liệu sử dụng** | Khởi động bản ổn định; đi trọn hướng dẫn Admin/trọng tài; backup/restore diễn tập; nghiệm thu và đo tải | T-55…63 cùng T-36 đầy đủ; dùng lại bằng chứng còn hiệu lực | Lệnh build/start/stop và vị trí gói Android chính xác do T-55 bàn giao; hướng dẫn T-57…60 dẫn tới lệnh đó | Hiện chưa có lệnh phát hành/bộ start-stop vận hành đã nghiệm thu để cung cấp. R-WEB/R-MOBILE chỉ là dev; không coi hot reload, bản mẫu hoặc test DB là bản chạy giải. |

Sau M1, M2, M3, M4 phải có đường thao tác mở được để chủ dự án xem. Không dùng “module biên dịch đạt” thay cho bàn giao màn hình. Trong phạm vi người dùng đã giao, hoàn thiện mốc đang làm; không tự chuyển task khi gặp OPEN/thiếu dependency hoặc xử lý lỗi thất bại.

## Dependency theo giai đoạn

Bảng task trong plan tiếp tục mô tả **nghiệm thu đầy đủ**. Các ngoại lệ triển khai sớm dưới đây chỉ dành cho giai đoạn được ghi rõ trong thẻ công việc:

| Giai đoạn được giao | Cần có trước khi làm phần đó | Phần còn phải chờ |
|---|---|---|
| T-50 preview/tích hợp quản lý cơ bản | T-12; T-11/14/15 cho tích hợp thật (đã VERIFIED theo phạm vi) | Mỗi form vẫn cần session/API/lưu/quyền và kiểm tra phần trực tiếp bị ảnh hưởng trước đóng task. |
| T-28 preview luồng | T-13 và requirement setup | Tích hợp/hoàn thành cần đầy đủ dependency T-28, session/device và lưu bí mật đúng hợp đồng. |
| T-29/30 preview màn sân/controls | T-13, luật/engine đã duyệt, luồng setup đã được xác định | Không bật ghi thật nếu chưa có binding/quyền/writer; nghiệm thu thiết bị và nghiệp vụ giữ dependency/OPEN gốc. |
| T-34 preview Dashboard | T-12 và mô hình dữ liệu/trạng thái đã có | T-33 trước cập nhật thật; T-35 trước nghiệm thu reconnect/catch-up. |
| T-36 dùng thử sớm luồng thường | T-28/29/30/33/34/35 đã tích hợp, cùng nền tảng T-01…25 còn hiệu lực | T-26/27/31/32 và các điều kiện gốc trước VERIFIED T-36/G-VERTICAL. |
| T-51/52/53/54 preview | T-12 và các requirement/contract hiện hành liên quan | Backend tương ứng, phân quyền và mọi OPEN cần thiết trước thao tác thật/VERIFIED. Không suy policy từ dữ liệu mẫu. |

Không tạo API giả thành công hoặc nới quyền để ghép preview. Không sửa dependency đã nghiệm thu, golden, contract chuẩn, migration đã áp dụng hay business policy vì đổi thứ tự. Các task khác giữ dependency gốc.

## R-WEB — mở Web trên laptop

Chạy PowerShell từ repo, dùng Node/npm đã có. Lệnh không install/restore/upgrade:

```powershell
Set-Location 'D:\Projects\pick_refree'
$taskNodeRoot = Join-Path $PWD '.tools/node-24.19.0/node-v24.19.0-win-x64'
$env:PATH = "$taskNodeRoot;$env:PATH"
& "$taskNodeRoot/node.exe" "$taskNodeRoot/node_modules/npm/bin/npm-cli.js" --prefix web-admin --offline --update-notifier=false run dev -- --host 127.0.0.1 --port 5173 --strictPort
```

Mở `http://127.0.0.1:5173`; dừng bằng Ctrl+C trong terminal vừa chạy. Cổng bận thì đối soát, không tắt process lạ. Hiện chỉ thấy khung/chọn ngôn ngữ. Sau mỗi mốc Web, thẻ bàn giao phải ghi nhãn menu/URL cụ thể đã có; không giả định menu ở bảng trên đã tồn tại.

## R-API — chạy backend cho bản tích hợp

Chỉ chạy khi **database dev riêng, schema và tài khoản dev** đã được chuẩn bị theo [Backend README](../backend/README.md). Chọn rõ APP_ENV/DATABASE_URL/EXPECTED_DATABASE trong phiên; không lấy database/credentials từ test artifact hay database giải thật. Không tự tạo/migrate/seed chỉ để mở giao diện. Thiếu thì ghi đúng phần thiếu và dừng phần tích hợp phụ thuộc.

Trong terminal backend đã có cấu hình DB dev riêng (APP_ENV=dev), dùng origin loopback cho phát triển:

```powershell
Set-Location 'D:\Projects\pick_refree'
$env:AUTH_ALLOW_HTTP_DEV = 'true'
$env:ALLOWED_ORIGINS = '["http://127.0.0.1:5173"]'
& .\backend\.venv\Scripts\python.exe -m uvicorn pickle_referee.main:app --app-dir backend/src --host 127.0.0.1 --port 8000
```

Mở `http://127.0.0.1:8000/docs`; `/health` chỉ xác nhận tiến trình sống. Chạy R-WEB trong terminal khác. **Hiện Vite chưa có proxy/API wiring cho các form**: chỉ chạy hai server hoặc đặt biến VITE_API_BASE_URL không làm Web đăng nhập/CRUD được. T-50 phải bàn giao adapter/proxy phù hợp cookie/CSRF cùng màn hình và cấu hình origin đúng cách; không tắt bảo vệ để nối thử. Mobile cần địa chỉ laptop truy cập được từ thiết bị; loopback trên điện thoại không phải laptop. Khi đến mốc thiết bị/LAN, ghi địa chỉ/port thực tế đã kiểm, không tự mở firewall hoặc đổi host.

Dừng server vừa khởi động bằng Ctrl+C. Cách này là phát triển loopback, không phải cấu hình chạy giải/HTTPS/LAN đã nghiệm thu. Thông tin bí mật không đưa vào tài liệu, queue, log hoặc lệnh công khai.

## R-MOBILE — người dùng mở trên emulator/Android đã chuẩn bị

Người dùng chọn thiết bị từ môi trường đang dùng. Chỉ thực hiện khi Flutter/Android/emulator/package cache đã sẵn sàng:

```powershell
Set-Location 'D:\Projects\pick_refree\mobile'
$taskDevice = Read-Host 'Nhập ID thiết bị/emulator đã chuẩn bị'
& 'D:\flutter\bin\flutter.bat' run --no-pub -d $taskDevice
```

Đây là hướng dẫn người dùng thao tác tay, không phải cho phép agent tự gọi Flutter wrapper hoặc tải artifact. `--no-pub` bỏ pub get, **không bảo đảm Flutter/Gradle không cần tải thành phần khác**. Nếu thiếu/cần tải, dừng và gom hướng dẫn cài tay; không tự upgrade, online fallback hoặc xóa cache/dữ liệu. Hiện shell chỉ có chọn ngôn ngữ; khi mốc Mobile được bàn giao, bổ sung chính xác màn bắt đầu, tài khoản dev, cách cấp trận và thiết bị đã thử. Không ghi tài khoản/mật khẩu dùng chung trong repo.

## Bàn giao và kiểm tra tối thiểu mỗi mốc

Ghi ngay trong báo cáo task/handoff hiện có: **cách mở → đường thao tác → dữ liệu mẫu hay thật → phần dùng được → giới hạn/OPEN → kiểm tra thực sự đã chạy**. Đây là nội dung bàn giao, không phải checker/review độc lập hoặc một task mới. Trạng thái task vẫn theo plan mục 15.

Preview/tài liệu kiểm phần thay đổi; chức năng thường kiểm luồng chính và consumer trực tiếp. Khi nối điểm/quyền/storage/sync/migration, giữ kiểm tra sâu tương ứng; tái sử dụng nền đã VERIFIED, không chạy lại toàn hệ thống sau mỗi thay đổi bố cục. Không cần chờ hết OPEN của toàn dự án để xem preview trong phạm vi độc lập được giao, nhưng không vượt gate của phần đang được giao.
