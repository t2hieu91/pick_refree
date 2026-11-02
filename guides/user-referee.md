# Hướng dẫn Mobile cho trọng tài

Đối tượng: trọng tài được phân công, dùng Android đã cài ứng dụng. Không cần tài khoản PostgreSQL, Git, Android Studio hoặc mật khẩu Admin để chấm trận thường ngày.

Áp dụng source `0.1.0` sau T-56. Các bước được đối chiếu màn hình/source/bản dịch; **chưa được walkthrough đầy đủ trên Android thật**. Kiểm trên emulator không thay thế nghiệm thu thiết bị/LAN ngoài sân. Bản APK mới phải được người cài cung cấp; app cũ có thể chưa có nút được mô tả ở đây.

## 1. Mở đúng app và đăng nhập

1. Mở **Pickle Referee Local Event** nếu được cấp bản vận hành song song; app **Pickle Referee** cũ là package/dữ liệu riêng, không tự chuyển dữ liệu sang nhau.
2. Ở **Chuẩn bị trận**, chọn **Việt / English** nếu cần.
3. Nhập **Địa chỉ Backend** do người điều hành cung cấp, dạng origin không có `/docs`, query, username/password hoặc đường dẫn phụ.
   - Emulator trên laptop: `http://10.0.2.2:PORT` khi đúng profile HTTP thử nghiệm đã được bật.
   - Điện thoại thật: địa chỉ HTTPS được tin cậy hoặc HTTP/IP LAN private đã được người cài cho phép. `127.0.0.1` trên Android không là laptop.
4. Nhập username chữ thường ASCII và mật khẩu được cấp riêng, bấm **Đăng nhập**. Không có mật khẩu mặc định để tìm trong source. Nếu `VALIDATION_FAILED`, kiểm tra username/backend có ký tự dán thừa; không tự thay dấu/ký tự trong mật khẩu.
5. Bấm **Tải nhiệm vụ**. Mong đợi: thấy đúng giải, nội dung, sân và trận. Nếu trống, nhờ Admin kiểm tra phân công/tài khoản hoạt động và quyền; không bấm tạo tài khoản khác hoặc nhận nhầm trận.

Không đăng xuất/xóa thông tin đăng nhập chỉ để chữa lỗi đồng bộ. Lần đăng nhập mới tạo danh tính thiết bị mới; log cũ được giữ nhưng không tự nhập vào phiên mới. Khi mất/hỏng máy cần luồng bàn giao có Admin.

## 2. Nhận và tải trận

1. Chọn nhiệm vụ, kiểm lại giải, nội dung, vòng, sân và đủ bốn VĐV.
2. Bấm **Nhận nhiệm vụ** nếu đang WAITING.
3. Bấm **Tải gói offline** khi đang online. Với gói đã có, nút là **Kiểm tra gói với server**.
4. Kiểm tra gói đúng trận, luật/profile, thiết bị/người giữ phiên và thời hạn quyền. `SETUP_ONLY` chỉ cho chuẩn bị; chưa được bắt đầu/chấm. Có cache không chứng minh quyền vẫn còn hiệu lực.

Nếu trận chưa xác định đội, thiếu VĐV, nguồn nhánh đang chờ, quyền đã thu hồi/hết hạn hoặc có command chưa rõ kết quả, dừng và liên hệ Admin. Không tự reset sequence, đổi dữ liệu gói hoặc tải gói mới đè lên lịch sử pending.

## 3. Điểm danh, tung xu và preview

1. Xác nhận đúng trận và đánh dấu có mặt đủ **bốn VĐV**.
2. Ghi đội thắng tung xu và quyền họ chọn theo thực tế; lựa chọn phải khớp ai thực tế giao trước và phía sân.
3. Chọn **người giao đầu đội A**, **người giao đầu đội B**, **đội thực tế giao trước**, **phía đội A**. Không suy ra các giá trị này chỉ từ tên đội thắng tung xu.
4. Xem **Preview sân**: tỷ số mở đầu **0–0–2**, đúng người giao/đỡ, vị trí trái/phải và hai phía thực tế. Nếu cần, cuộn đầy đủ phần chuẩn bị; trên màn hình ngang có thể còn mục ở phía trên/dưới.
5. Chỉ đánh dấu **Đã đối chiếu đủ bốn VĐV, người phát/đỡ và hai nửa sân thực tế** sau khi đã kiểm.
6. Bấm **Lưu setup trên máy**. Mong đợi: trạng thái cục bộ được lưu; nếu đang pending thì đồng bộ đúng yêu cầu đó, không làm lại setup nhiều lần vì chưa thấy Web đổi ngay.

Lật góc nhìn preview chỉ đổi cách nhìn; không đổi phía đội A hoặc xác nhận đổi bên thi đấu.

## 4. Xin quyền và bắt đầu

1. Khi online và setup đã được server nhận, bấm **Xin quyền chấm trên sân**.
2. Xác nhận sân, VĐV và trọng tài thực tế sẵn sàng. Backend kiểm tài nguyên; sân/VĐV/trọng tài đang bị giữ bởi trận khác có thể chặn thao tác.
3. Chỉ tiếp tục khi gói có `EXECUTE_MATCH`, đúng thiết bị/phiên, chưa hết hạn và không có cờ đối soát.
4. Bấm **Bắt đầu trận**, xác nhận rồi mở màn **Chấm trận**. Mong đợi: trạng thái đang thi đấu, đúng đội giao/người giao và 0–0–2.

Chuẩn bị/setup có thể lưu cục bộ trong điều kiện được phép, nhưng xin/cấp quyền cần Backend. Khi đã có gói EXECUTE_MATCH hợp lệ và tài nguyên đã được giữ, ứng dụng mới cho phép các thao tác offline trong phạm vi quyền đó. Không coi mất mạng là được tự cấp quyền mới.

## 5. Chấm điểm và đọc sân

1. Trước mỗi pha, đối chiếu người giao, người đỡ, vị trí và cách gọi điểm trên màn sân.
2. Sau pha, bấm đúng đội thắng pha một lần. Chờ phản hồi đã lưu; không bấm thêm chỉ vì Web chưa đổi.
3. Ứng dụng tính điểm/quyền giao/vị trí theo side-out đánh đôi đã khóa. Đội đỡ thắng pha không nhất thiết được cộng điểm; không tự cộng bù bằng cách bấm thêm.
4. Khi không chắc pha đã lưu, kiểm tỷ số/lịch sử/trạng thái cục bộ trước khi thao tác tiếp.

Không có thao tác kéo người trên sơ đồ để tự sửa vị trí thi đấu. Đổi góc nhìn/đổi ngôn ngữ không đổi luật, điểm hoặc vị trí thực tế.

## 6. Replay, Undo và gián đoạn

### Đánh lại pha

Bấm **Đánh lại pha** khi đủ điều kiện, xác nhận; lý do là tùy chọn theo phạm vi hiện tại. Replay ghi lịch sử đánh lại, không đổi điểm hoặc lượt giao.

### Hoàn tác pha

Bấm **Hoàn tác pha**, nhập lý do và xác nhận. Chỉ hoàn tác pha thắng gần nhất còn hiệu lực trong ván/epoch hiện tại. Trước hoặc sau đồng bộ đều tạo sự kiện bù; không xóa pha cũ.

Không Undo vượt time-out, tạm dừng, đổi bên, bàn giao/correction, hết trận hoặc gửi/chốt kết quả. Nếu nút bị khóa hoặc không có pha hợp lệ, nhờ Admin dùng đúng luồng can thiệp; không xóa dữ liệu hoặc ghi một pha đối lập để giả Undo.

### Time-out và tạm dừng

1. Bấm **Time-out A/B** đúng đội, xác nhận. Số lượt còn lại theo profile; không dùng tạm dừng để giả một time-out không còn quota.
2. Khi tiếp tục thực tế, bấm **Xác nhận tiếp tục** và xác nhận. Đồng hồ hết giờ không tự ghi sự kiện tiếp tục.
3. Với **Tạm dừng**, nhập lý do. Tạm dừng là luồng khác time-out; giữ trạng thái gián đoạn cho tới khi xác nhận tiếp tục.
4. Khi có yêu cầu đổi bên bắt buộc, thực hiện ngoài sân rồi bấm **Đã đổi sân thực tế**. Nút này là đổi bên theo luật, khác luồng chuyển sang một sân thi đấu khác ở mục 8.

Nếu mở lại app/đổi đồng hồ mà thời gian còn lại không xác định, đối chiếu thực tế với người điều hành; không chỉnh giờ máy để tạo quyền hoặc tự kết thúc gián đoạn.

**Ván tiếp:** các profile hiện hành đều `games_to_win=1` (một ván, mục tiêu 11/15/21, thắng theo cap đã duyệt). UI hiện chưa có quy trình chuyển sang ván hai/ba. Không bắt đầu một trận khác để giả chuyển ván; yêu cầu nhiều ván nằm ngoài profile hiện tại.

## 7. Offline, lưu trên máy và ACK

| Trạng thái | Ý nghĩa / cần làm |
|---|---|
| Đã lưu cục bộ, còn pending / OFFLINE | Pha còn trong SQLite máy; giữ nguyên app/dữ liệu, chưa coi Web đã nhận |
| AUTH_REQUIRED | Cần xử lý xác thực; không đồng nghĩa pha bị mất hoặc phải chấm lại |
| Backend đã nhận / ACK | Server đã commit pha của generation tương ứng; không là kết quả chính thức |
| CONFLICT / cần đối soát / quyền không hợp lệ | Dừng chấm, giữ log/receipt/pending, liên hệ Admin |
| Storage error / không lưu được | Không coi thao tác đã thành công; kiểm tra và dừng an toàn |

Khi mất mạng: tiếp tục chỉ khi app cho phép và grant còn hợp lệ. Bật lại đúng kết nối tới Backend; dùng nút đồng bộ nếu cần, chờ pending hết và đối chiếu Web. Hệ thống giữ ID yêu cầu để retry; không xóa queue hoặc đổi số thứ tự.

Khi đóng/mở lại: giữ nguyên package, tài khoản/dữ liệu và backend origin; app khôi phục từ SQLite. Nếu không khôi phục được hoặc snapshot/clock/binding không hợp lệ, giữ nguyên dữ liệu và nhờ xử lý. Đừng uninstall, Clear storage, đổi origin rồi coi dữ liệu cũ đã chuyển sang nơi mới.

ACK cũ vẫn là bằng chứng server từng nhận. Sau restore database, ACK cũ có thể không còn trong lịch sử server mới; phải đối soát generation, không phát lại mù hoặc tự đặt SYNCED.

## 8. Chuyển sân, bàn giao và correction

### Chuyển sang sân thi đấu khác

Admin gửi yêu cầu. Trên Mobile của trọng tài đang giữ quyền: dừng chấm, online và đồng bộ hết; mở yêu cầu chuyển sân, đối chiếu sân đích thực tế và xác nhận. Chờ Backend cấp snapshot/grant mới, kiểm đúng sân rồi mới tiếp tục. Không xác nhận khi vẫn đang ở sân cũ. Không có cưỡng chế chuyển sân khi offline.

### Bàn giao bình thường

1. Admin chọn người nhận; có thể chọn cùng trọng tài khi đổi thiết bị.
2. Máy cũ mở khối bàn giao/can thiệp, dừng chấm, online, đồng bộ hết và xác nhận bàn giao. Sau xác nhận phải giữ trạng thái khóa, không chấm tiếp.
3. Máy nhận đăng nhập tài khoản được giao, **Tải nhiệm vụ** để thấy yêu cầu nhận bàn giao. Kiểm lý do, điểm và trận/sân.
4. Khi yêu cầu sẵn sàng, chấp nhận và xác nhận VĐV/sân/thiết bị thực tế. Chỉ chấm sau khi nhận đủ snapshot/quyền mới; Web và Mobile phải thống nhất.

### Cưỡng chế hoặc sửa trạng thái

Máy cũ offline/hỏng: thông báo Admin, giữ máy/log nếu còn. Admin phải đối soát với trọng tài/biên bản; không có quyền nhận mới chỉ vì heartbeat stale. Máy cũ nối lại phải giữ bằng chứng, không tiếp tục upload vào quyền đã thu hồi.

Với correction bình thường, máy đang giữ quyền phải online, dừng và đồng bộ hết rồi xác nhận. Sau Admin duyệt preview, cùng trọng tài/thiết bị nhận trạng thái/quyền mới và xác nhận thực tế. Không chấm giữa hai bước; không tự sửa điểm của đề xuất Admin trên local.

### Sau khôi phục database

Trên màn chấm của máy giữ log, dùng biểu tượng có nhãn **Xuất bằng chứng sau khôi phục**. Đọc và xác nhận: app sao chép cả log đã ACK, pending và receipt vào clipboard, không cần hồi sinh phiên cũ và không tự cộng điểm. Chuyển nguyên nội dung cho đúng Admin qua kênh riêng; dữ liệu chứa thông tin trận, không đăng công khai. Giữ nguyên dữ liệu trên máy. Admin nhập ở khối **Đối soát sau khôi phục** theo [operations](operations.md#6-đối-soát-sau-restore).

## 9. Kết thúc và gửi kết quả

1. Khi engine kết luận trận kết thúc, kiểm lại từng tỷ số, đội thắng và lịch sử. Không Undo hoặc tiếp tục chấm sau ranh giới kết thúc.
2. Mở **Kết quả trận / gửi kết quả**, đọc hai đội, tỷ số từng ván, số ván thắng và đội thắng.
3. Bấm **Xác nhận gửi kết quả** sau khi kiểm đúng. Khi offline, lệnh có thể được lưu/pending; không coi là đã chốt.
4. Khi báo **Backend đã nhận; chờ xác nhận chính thức**, liên hệ Admin. Chỉ Admin xác nhận trên Web mới có kết quả chính thức để cập nhật bảng/nhánh.
5. Chờ đối chiếu và xác nhận sân/VĐV/trọng tài đã được trả theo quy trình. **Hiện Mobile chưa có nút trả tài nguyên sau trận**, dù Backend có API `execution:release`; gửi/chốt kết quả không tự trả sân. Nhờ người phụ trách xử lý bằng đúng quyền và xác nhận thực tế; không chuyển token ra ngoài, chỉnh DB hoặc nhận trận khác để ép trả sân.

Đây là giới hạn của UI hiện tại, không phải thao tác ẩn phải tự tìm. Khi giải bị chặn hoàn tất vì còn tài nguyên/ownership, báo Admin theo [troubleshooting](troubleshooting.md).

## 10. Khi nào phải dừng và báo Admin

- Sai trận/VĐV/luật, sân đang được giữ, hết quyền, bị thu hồi hoặc có yêu cầu can thiệp.
- Pha không được lưu, app báo conflict/storage/recovery, điểm Web và Mobile chưa đối chiếu được.
- Clock bất thường, máy mất/hỏng, hết phiên mà còn log chưa đối soát.

Gửi tên giải/nội dung/sân/trận, tỷ số nhìn thấy, trạng thái pending/lỗi và thời điểm; không gửi mật khẩu/token. Giữ nguyên app và bằng chứng. Cách xử lý chi tiết ở [troubleshooting](troubleshooting.md).
