# Bắt đầu: cần chuẩn bị gì và chạy hệ thống ở đâu?

Bạn không cần đọc hết mọi file. Chọn đúng trường hợp bên dưới rồi làm theo thứ tự. Tài liệu hướng dẫn sử dụng nằm trong **`guides/`**; thư mục `docs/` chủ yếu chứa kế hoạch kỹ thuật, trạng thái và lịch sử thực hiện.

Trong VS Code: mở file `.md`, nhấn **Ctrl + Shift + V** để đọc bản trình bày. Bấm các liên kết dưới đây để mở đúng mục cần xem.

## Hệ thống chạy local hay phải thuê hosting?

**Mô hình đã duyệt là chạy local trên laptop Windows của bạn.** Laptop đóng vai trò máy chủ. Bạn chưa cần thuê hosting/VPS, mua domain hoặc triển khai cloud; Docker không phải điều kiện bắt buộc.

| Thành phần | Chạy ở đâu? | Làm gì? | Bạn mở/chạy bằng gì? |
|---|---|---|---|
| **Database PostgreSQL** | Laptop Windows | Lưu tài khoản, giải, trận, lịch sử, kết quả | PostgreSQL service hoặc cluster đã chuẩn bị; phải chạy trước Backend |
| **Backend / API server** (`backend/`) | Laptop Windows | Đăng nhập, kiểm quyền, xử lý/lưu/đồng bộ trận | Python; xem [chạy dev](development.md#3-chạy-backend-và-web-dev) hoặc [bản build](operations.md#server-bản-build) |
| **Web Admin + Dashboard** (`web-admin/`) | Mở bằng trình duyệt trên laptop; có thể truy cập qua LAN đã cấu hình | Admin điều hành giải và xem điểm | Dev dùng Vite/Node riêng; bản build được Backend phục vụ chung URL |
| **Mobile trọng tài** (`mobile/`) | Android Emulator trên laptop **hoặc** điện thoại Android | Nhận nhiệm vụ, chuẩn bị/chấm trận, giữ log offline và đồng bộ | Cài APK rồi mở app; Mobile gọi Backend, không kết nối thẳng PostgreSQL |
| **Hỗ trợ vận hành** (`infra/`) | Các file/script trên laptop | Cấu hình, build, start/stop, backup/restore | Chỉ gọi script cần dùng; không có app/server `infra` phải bật riêng |

Luồng kết nối là **Web/Mobile → Backend → PostgreSQL**. Mobile có SQLite cục bộ để giữ log/queue; SQLite này không thay PostgreSQL của server. Tắt laptop thì Web/API và đồng bộ server dừng; Mobile chỉ có thể tiếp tục offline trong phạm vi dữ liệu/quyền đã được cấp.

## Cần chuẩn bị gì trước khi bấm chạy?

### Với máy hiện tại và emulator

Kiểm đủ các mục sau; có source code trong Git chưa có nghĩa đã sẵn sàng chạy:

1. **PostgreSQL đã cài, có đúng cluster và DB cần dùng.** Biết tên DB, cổng, role kết nối và người giữ mật khẩu. DB phải có schema phù hợp với bản Backend; source sau T-56 dùng `0027_recovery_sources`. Không tự nâng DB phiên cũ khi chưa backup và xác nhận môi trường đích.
2. **Backend có Python và dependency đã khôi phục**, cùng cấu hình trỏ đúng DB. Hướng dẫn chuẩn bị ở [setup](setup-windows.md) và [dependency offline](development.md#2-khôi-phục-dependency-offline).
3. **Có tài khoản ứng dụng đúng vai trò:** Admin cho Web, trọng tài cho Mobile. User PostgreSQL không dùng để đăng nhập hai app này. Admin phải tạo trọng tài và phân công trận trước thì Mobile mới có nhiệm vụ.
4. **Chọn một cách chạy Web/Backend** trong bảng bên dưới. Với dev cần Node và `web-admin/node_modules`; với bản build cần artifact và môi trường Python đúng phiên bản.
5. **Emulator Android đã có và mở được**, đồng thời có APK đúng bản đã cài. Muốn dùng điện thoại thật thì cần điện thoại, APK và mạng LAN truy cập được laptop; chỉ cài VS Code không tạo ra emulator/app.
6. **Biết URL/cổng của từng nơi:** PostgreSQL, Backend và Web. Máy hiện có từng dùng DB `56130`, Backend `56140`, Web `5176`; đó là cấu hình phiên thử, không bảo đảm tiến trình còn chạy hoặc bản/schema đã được nâng cấp.

| Bạn định làm gì? | Công cụ/thứ phải có thêm |
|---|---|
| Dùng APK đã được cung cấp trên điện thoại thật | Điện thoại đã cài APK, tài khoản trọng tài, URL Backend, kết nối tới laptop; không cần cài Flutter/Android Studio trên điện thoại |
| Dùng emulator trên laptop | Android Studio/Android SDK và máy ảo Android đã chuẩn bị; APK đúng bản |
| Tự build APK từ source | Flutter/Dart, JBR, Android SDK/NDK, Gradle, Pub/Gradle/engine caches theo lock và khóa ký; xem [build APK](development.md#5-build-và-cài-bản-local_event) |
| Chạy bản vận hành đã build | PostgreSQL + môi trường Python đúng bản + artifact/config; Node/Flutter phục vụ bước build, không cần chạy thêm Vite để mở Web của artifact |

Các SDK/cache/khóa ký/DB không có sẵn chỉ bằng Git clone. Thiếu đầu vào thì làm theo [cài máy mới](#cài-trên-windows-mới); không tự tải/nâng cấp hay tạo lại dữ liệu để vượt lỗi.

## Chọn cách chạy nào và mở theo thứ tự nào?

**Để kiểm source trên máy hiện tại với emulator, đọc luồng dev trước.** Bản vận hành là một lựa chọn khác khi đã có artifact/config và DB event được chuẩn bị.

| Cách chạy | Trên laptop cần bật | Web Admin mở ở đâu? | Mobile gọi đâu? |
|---|---|---|---|
| **Dev / kiểm source** | PostgreSQL → Backend Python → Web Vite | URL Web dev, ví dụ `http://127.0.0.1:5173/` | URL Backend; emulator ví dụ `http://10.0.2.2:8000` |
| **Bản vận hành local_event** | PostgreSQL → Backend bản build (kèm Web đã build) | URL Ready do `start-local.ps1` báo, ví dụ cổng `56200` | Cùng cổng Backend; emulator qua `10.0.2.2`, điện thoại thật qua IP LAN laptop |

Cổng trên là ví dụ, phải thay bằng cấu hình của bạn. HTTP chỉ dùng khi đúng profile thử nghiệm được bật; mặc định bản vận hành là HTTPS. Điện thoại thật dùng IP LAN, không dùng `127.0.0.1` của laptop hoặc địa chỉ emulator. Không mở cổng PostgreSQL cho điện thoại.

Làm lần lượt:

1. **Bật/kiểm PostgreSQL.** Máy hiện có dùng cluster `56130`: xem [lệnh cụ thể](operations.md#postgresql-thử-nghiệm-cổng-56130-trên-máy-hiện-có). Nếu DB đang chạy đúng thì không khởi tạo lại.
2. **Bật Backend**, chờ đúng địa chỉ/cổng; dùng [chạy dev](development.md#3-chạy-backend-và-web-dev) hoặc [start bản build](operations.md#server-bản-build).
3. **Mở Web Admin.** Dev phải bật thêm Vite; bản build chỉ mở URL Backend đã báo Ready. Kiểm đúng bản/schema/DB, rồi đăng nhập Admin.
4. **Admin chuẩn bị dữ liệu và phân công.** Theo [User Admin](user-admin.md); thiếu tài khoản/trận/phân công thì chưa thể kiểm Mobile có nhiệm vụ.
5. **Mở emulator/app Android**, nhập Backend origin đúng, đăng nhập trọng tài và **Tải nhiệm vụ**. Theo [User Referee](user-referee.md), không nhập URL Web Vite vào Mobile.
6. **Đối chiếu thao tác Mobile với Web.** Pha đang pending chỉ còn trên máy; không tự coi server đã nhận.
7. **Kết thúc buổi**, xử lý pending/tài nguyên và backup trước khi dừng server/DB. Xem [Operations](operations.md#4-trong-và-sau-buổi-dùng).

## Cài trên Windows mới

Làm lần lượt, không bỏ bước chuẩn bị dependency:

1. [Setup — mục 1–2](setup-windows.md#1-chuẩn-bị-một-lần): chuẩn bị công cụ/cache và hiểu các loại địa chỉ/DB.
2. [Development — mục 2](development.md#2-khôi-phục-dependency-offline): khôi phục dependency của ứng dụng bằng cache đã chuẩn bị.
3. [Setup — mục 3–5](setup-windows.md#3-tạo-db-dev-mới-và-quyền-kết-nối): tạo DB mới, cấp quyền, migrate và tạo Admin đầu tiên.
4. Chạy dev theo [development — mục 3](development.md#3-chạy-backend-và-web-dev). Nếu cần gói vận hành, đọc [build/cài local_event](development.md#5-build-và-cài-bản-local_event), rồi [operations — mục 1–3](operations.md#1-trước-ngày-dùng).
5. Chuyển sang hướng dẫn trong bảng vai trò bên dưới.

Các đường dẫn trong ví dụ phải khớp nơi công cụ đã được cài. Nếu thiếu cache/công cụ, dừng và nhờ người phụ trách chuẩn bị; không tự nâng cấp hoặc bỏ kiểm tra để chạy tiếp.

## Đọc theo vai trò

| Vai trò | Thứ tự đọc |
|---|---|
| **Admin điều hành** | [User Admin](user-admin.md), đọc từ mục 1 đến mục cần thao tác; khi gặp lỗi mở [Troubleshooting](troubleshooting.md) |
| **Trọng tài Android** | [User Referee](user-referee.md), đọc mục 1–4 trước khi chấm, mục 5–9 khi vận hành; mục 10 chỉ cách báo lỗi |
| **Người phụ trách laptop/server** | [Operations](operations.md), mục 1–4 dùng thường ngày; mục 5 backup; mục 6 chỉ dùng khi cần restore có quyền |
| **Lập trình viên** | [Setup Windows](setup-windows.md) nếu máy mới → [Development](development.md) → hướng dẫn theo vai trò để kiểm luồng liên quan |

Admin/trọng tài không cần đọc các lệnh cài toolchain, migration hoặc restore để làm thao tác thường ngày. Restore không phải bước chạy ứng dụng mỗi ngày.

## Tra nhanh khi cần

| Tôi cần… | Mở tài liệu |
|---|---|
| Biết user DB khác tài khoản đăng nhập thế nào; tạo Admin đầu tiên | [Setup Windows](setup-windows.md) |
| Chạy Backend/Web dev, build và cài APK | [Development](development.md) |
| Tạo giải, VĐV/đội, bảng/nhánh, lịch, trọng tài, chốt/sửa kết quả | [User Admin](user-admin.md) |
| Nhận trận, setup, chấm điểm, offline, Undo/Replay, gửi kết quả | [User Referee](user-referee.md) |
| Chạy/dừng bản build, mở cổng LAN, backup/restore | [Operations](operations.md) |
| Không login được, không thấy nhiệm vụ, pending/conflict hoặc server không vào được | [Troubleshooting](troubleshooting.md) |

## Những phần chưa hoàn tất cần biết

- Tài liệu đã được đối chiếu source; walkthrough đầy đủ trên máy sạch, Android thật, LAN và theo từng vai trò vẫn đang chờ kiểm chứng.
- Mobile hiện chưa có nút trả tài nguyên sau trận dù Backend đã có API. Gửi/chốt kết quả không tự trả sân; xem [giới hạn và cách báo xử lý](troubleshooting.md#7-trận-kết-thúc-nhưng-sân-vẫn-bị-giữ).
- Profile hiện tại là một ván; chưa có quy trình chuyển ván hai/ba trong UI.
- Tên file hướng dẫn hoặc lệnh ví dụ không có nghĩa bước đó đã được chạy trên máy của bạn. Không dùng trạng thái build đạt để thay cho xác nhận dữ liệu thực tế.
