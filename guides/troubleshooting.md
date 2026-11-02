# Xử lý lỗi thường gặp

Đối tượng: người điều hành, trọng tài và người phụ trách cài đặt. Áp dụng source `0.1.0` sau T-56. Nội dung đã đối chiếu code; walkthrough thao tác thật còn chờ. Bắt đầu bằng đúng app, Backend origin, tên giải/nội dung/sân/trận; không gửi mật khẩu/token, không xóa lịch sử để chữa lỗi.

## 1. Không kết nối được Backend hoặc database

| Dấu hiệu | Kiểm theo thứ tự | Chưa thể kết luận |
|---|---|---|
| `psql` báo SSL negotiation có phản hồi `H` | Đang dùng nhầm cổng HTTP/Web; dùng cổng PostgreSQL thực tế | Không phải bằng chứng mật khẩu DB sai |
| `psql` connection refused / 接続を拒否 | Kiểm host/cổng và đúng service/cluster có lắng nghe; nhờ người phụ trách khởi động đúng data directory | Đổi mật khẩu, migrate hoặc tạo DB không chữa TCP không nghe |
| Loopback được, điện thoại không được | IP LAN/bind, cổng, Firewall Private, cùng mạng, Wi-Fi isolation | Ping thất bại không tự chứng minh API chết |
| Emulator không vào laptop | Dùng `10.0.2.2:API_PORT`; không dùng localhost của Android | Cổng Web 5173/5176 không là backend cho Mobile |
| App release từ chối HTTP | Kiểm đúng APK/profile; HTTP chỉ cho opt-in private LAN/loopback | Không được tắt kiểm chứng chỉ HTTPS để chữa |
| `/health` OK nhưng login/readiness lỗi | Xem đúng build/instance, DB role/schema, origin/cookie và tài khoản | Liveness không xác nhận nghiệp vụ |

Các cổng 56130/56140/5176 của phiên thử không là mặc định mọi máy. Không kill process lạ, mở PostgreSQL ra điện thoại hoặc tắt toàn bộ Firewall. Chi tiết LAN ở [operations](operations.md#3-lan-và-mất-internet).

## 2. Đăng nhập lỗi hoặc không thấy nhiệm vụ

1. Phân biệt **user PostgreSQL** với **user ứng dụng**; tên DB không phải tên đăng nhập Web.
2. Kiểm username chữ thường ASCII, tối thiểu ba ký tự; bỏ dấu nháy/khoảng trắng hoặc ký tự IME dán thừa. Mật khẩu nhập nguyên giá trị được cấp, không tự trim/đổi dấu. Không chụp ảnh mật khẩu để báo lỗi.
3. `VALIDATION_FAILED`: kiểm Backend chỉ là origin, username và trường bắt buộc; không kết luận ngay Backend chết. `AUTH_REQUIRED` có thể là hết/thu hồi phiên, không nhất thiết sai mật khẩu.
4. Trên Web dev, kiểm `DEV_BACKEND_URL`, Origin của trình duyệt và `ALLOWED_ORIGINS`; dùng một hostname nhất quán. Vite preview không có proxy dev. Không lưu bearer token Web vào localStorage hoặc bỏ CSRF.
5. Không thấy nhiệm vụ: bấm **Tải nhiệm vụ**, kiểm đúng Backend/tài khoản/phân công, trọng tài hoạt động, quyền đọc và đội/nguồn trận đã sẵn sàng. Nhờ Admin đối soát; đừng tạo tài khoản/giải/trận trùng.
6. Quên mật khẩu: nhờ người phụ trách. Bootstrap chỉ tạo Admin đầu tiên khi DB chưa có user, không phải reset password. Hiện không có màn tự phục hồi mật khẩu tổng quát.

## 3. Mất mạng, queue còn pending hoặc session hết hạn

| Dữ liệu/trạng thái | Mức an toàn thực tế |
|---|---|
| Đã commit SQLite, còn pending | Còn trên thiết bị đó; server/backup có thể chưa có |
| Request gửi rồi, chưa thấy ACK | Có thể server đã commit nhưng phản hồi mất; giữ đúng ID để retry |
| Có accepted receipt | Bằng chứng từng được server nhận trong generation đó |
| Kết quả gửi có ACK | Server đã nhận, Admin vẫn phải xác nhận chính thức |
| Sau restore cũ | Receipt cũ không chứng minh event còn trong DB hiện hành |

Để đồng bộ: giữ app/dữ liệu, nối đúng Backend, xử lý xác thực khi cần và chờ retry đúng lệnh; kiểm pending/lịch sử và Web. Không xóa outbox, đổi generation-at-creation, renumber pha hoặc bấm thêm pha để bù. Nếu form báo yêu cầu chưa rõ kết quả, kiểm dữ liệu/receipt trước khi tạo lệnh mới.

Mất session không xóa log, nhưng đăng xuất/đăng nhập mới tạo thiết bị mới và có thể không mở cùng kho cũ. Khi có pending hoặc cần chứng cứ, đừng chọn **Xóa thông tin đăng nhập cục bộ**, Clear storage hoặc uninstall để chữa lỗi. Liên hệ Admin để bàn giao/đối soát; không lấy token từ secure storage ra dùng ngoài app.

## 4. Conflict, dữ liệu cũ và quyền bị khóa

| Mã/trạng thái | Cách xử lý |
|---|---|
| `REVISION_CONFLICT`, `IMPACT_PREVIEW_STALE` | Tải dữ liệu mới, đối chiếu và tạo preview mới; không áp bản cũ |
| `REANCHOR_REQUIRED` | Để worker làm giao thức anchor; người dùng không sửa sequence/anchor bằng tay |
| `OWNERSHIP_REVOKED`, sai/hết grant | Dừng chấm, giữ bằng chứng; xác minh bàn giao/correction/expiry với Admin |
| `RECOVERY_RECONCILIATION_REQUIRED` | Đối soát generation/log/receipt, theo [restore](operations.md#6-đối-soát-sau-restore) |
| `DEPENDENCY_LOCKED`, `LOG_SEALED` | Kiểm trận đã checkout/bắt đầu/kết thúc/gửi kết quả hoặc nguồn bị bảo vệ; dùng đúng luồng can thiệp |
| `FORBIDDEN` | Kiểm tài khoản, giải/nội dung/trận được cấp quyền; không dùng ID URL khác để vượt phạm vi |
| Storage/snapshot lỗi | Dừng ghi, bảo toàn SQLite/secure storage; nhờ kỹ thuật chẩn đoán trước khi sửa |

Máy offline có điểm cao hơn Web không tự chứng minh Web sai hoặc máy có quyền ghi tiếp. Đối chiếu nguồn, epoch/generation, lịch sử và quyền trước khi quyết định. Nhánh cách ly sau correction không có thao tác tự mở toàn bộ hiện tại.

## 5. App/laptop restart, đồng hồ và timer

- Mở lại cùng app/package/origin/danh tính; app khôi phục dữ liệu từ SQLite nếu binding/snapshot hợp lệ. Kho của app song song hoặc origin khác không tự nhập lịch sử cũ.
- Đồng hồ lùi/nhảy hoặc restart có thể làm thời gian còn lại không xác định. Trọng tài đối chiếu thực tế và xác nhận tiếp tục/đổi bên bằng nút; đồng hồ không tự sinh pha, hết time-out hoặc cấp quyền mới.
- Laptop restart: chỉ khởi động đúng PostgreSQL/service và artifact/config đã chọn. Giữ ownership record cũ để đối chiếu; PID có thể đã được dùng lại. Start mới tạo record mới; không đổi recovery_generation chỉ vì restart.
- Mất phản hồi sau server crash: server có thể đã commit. Để retry bằng ID cũ và kiểm receipt; không khôi phục backup ngay chỉ vì server chưa chạy.

## 6. Dashboard stale/UNKNOWN, mất thiết bị

Stale/UNKNOWN là trạng thái liên lạc, không tự giải phóng sân hoặc bàn giao. Profile heartbeat 5 giây/15 giây là dev, không là SLA production; local_event không tự bật nó. Kiểm mạng/WebSocket và đúng scope; WebSocket reconnect phải tải/catch-up theo server, không merge thủ công điểm từ màn cũ.

Máy trọng tài mất/hỏng: thông báo Admin, giữ biên bản và liên lạc người ngoài sân. Admin có quyền chọn bàn giao cưỡng chế với lý do và đối soát, người nhận phải xác nhận thực tế. Nếu máy cũ trở lại, giữ log và receipt như bằng chứng, không cho upload/chấm tiếp vào quyền cũ. Nếu mọi bản sao/log đều mất, không hứa khôi phục được pha chỉ có trên máy đó.

## 7. Trận kết thúc nhưng sân vẫn bị giữ

Gửi kết quả, ACK, Admin chốt hoặc hết giờ dự kiến **không tự trả tài nguyên**. Backend có `POST /api/v1/matches/{match_id}/execution:release`, yêu cầu đúng Mobile đang giữ quyền và xác nhận giải phóng thực tế; **Mobile UI hiện chưa có nút/call này**. Vì vậy hành trình tự trả sân/hoàn tất giải hoàn toàn bằng UI còn thiếu.

Đây là việc cần bổ sung implementation riêng, không là nút ẩn. Báo Admin/người phụ trách cùng tên trận/sân và ownership/reservation đang giữ. Không cấp role Admin cho Mobile, chia sẻ token, sửa `released_at`/ownership bằng SQL hoặc hủy phân công đang được bảo vệ để né khóa. Không coi hướng dẫn tài liệu này đã chữa được khoảng trống UI.

## 8. Backup/restore hoặc build/start lỗi

- Backup không có manifest hoàn chỉnh/exit khác 0: giữ output và log; không đổi tên `.partial` thành dump hợp lệ. Kiểm đúng tool major/role/dung lượng/quyền thư mục. Không chép thư mục data PostgreSQL đang chạy làm backup logic.
- Checksum không khớp/nguồn không đáng tin: không restore. Target đã có: chọn target mới được phép, không drop. Role không đủ quyền: nhờ người quản lý cấp quyền restore riêng, không nâng runtime lên superuser.
- Restore script không tự đổi app sang DB mới. `verified=true`, `operational=false` chỉ xác nhận bước dữ liệu và cách ly; còn đối soát thiết bị/nguồn/kết quả/quyền. Tài khoản/mật khẩu/quyền trong DB target là của thời điểm backup.
- Sau restore, không clear queue, không phát lại toàn bộ ACK thành pha mới. Thu cả ACKed log và pending; Admin nhập bằng chứng, xem chênh lệch rồi quyết định có nguồn/lý do. Phần chưa đủ giữ khóa.
- Build thiếu cache: dừng, gom dependency đúng version để người phụ trách chuẩn bị; không online fallback, upgrade hoặc tắt lint/R8. `build-local -SkipAndroid` không tạo APK hoàn chỉnh.
- Start readiness không đạt: kiểm build/transport/DB/schema. Script không migrate hay khởi động PG; port bận không cho phép dừng process lạ.
- Stop từ chối ownership record: kiểm PID/creation time/executable/instance; không sửa record để ép stop.
- Mất khóa ký hoặc APK không cập nhật được: giữ dữ liệu; không tạo khóa/package mới hoặc uninstall để chữa. Nhờ người giữ khóa đúng xử lý.

## 9. Thông tin gửi khi cần hỗ trợ

Gửi người phụ trách được phép: bản app/build ID, app/package đang dùng, Backend origin/cổng (không chứa credential), tên giải/nội dung/sân/trận, tỷ số trên từng nơi, mã lỗi, pending/ACK nhìn thấy, thời điểm và thao tác cuối. Với restore thêm backup ID/hash và target/generation cần đối chiếu. Log runtime từ ownership record chỉ chuyển qua kênh riêng sau khi kiểm dữ liệu nhạy cảm.

Không gửi mật khẩu, private signing config/key, cookie/access/refresh token hoặc database dump vào chat công khai/Git. Giữ nguyên dữ liệu và dừng thao tác gây thay đổi nếu chưa rõ quyền hoặc lỗi không xử lý được. Các phần thiếu/nghiệm thu chưa làm phải giữ trạng thái chưa hoàn tất trong `task-status.json`.
