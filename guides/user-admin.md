# Hướng dẫn Web Admin

Đối tượng: người điều hành có quyền Admin trong giải/nội dung được giao. Áp dụng Web source `0.1.0`, sau T-56. Tên nút dưới đây theo giao diện Việt hiện có; có thể đổi **Việt / English** trên thanh đầu trang. Tài liệu đã đối chiếu source, **chưa được người dùng đi qua toàn bộ hành trình**; không coi các task `PARTIAL` là đã nghiệm thu.

## 1. Đăng nhập và chọn phạm vi

1. Nhận URL Web và tài khoản từ người cài. Bản vận hành dùng URL chung Web/API; bản dev dùng URL Vite đã được cấu hình proxy. Không dùng địa chỉ `10.0.2.2` trên trình duyệt Windows.
2. Nhập username chữ thường ASCII và mật khẩu đã được cấp. Không có mật khẩu mặc định trong repo. Nếu sao chép, bỏ nháy và ký tự/khoảng trắng thừa ở username; không tự sửa mật khẩu.
3. Bấm **Đăng nhập**. Mong đợi: có các tab **Quản lý giải**, **Dashboard điều hành**, **Bảng đấu**, **Nhánh đấu**, **Lịch, sân và trọng tài**.
4. Trong từng tab, chọn đúng **giải** và **nội dung**. Chuyển tab không phải là chuyển quyền: phải kiểm lại lựa chọn trước khi ghi.

Admin toàn giải thấy thêm thao tác tạo giải, sân, VĐV, trọng tài. Admin theo nội dung chỉ thao tác trong phạm vi được giao; không thấy nút hoặc gặp `FORBIDDEN` thì nhờ người quản lý quyền, không dùng tài khoản trọng tài để thay thế. Web chưa có màn quản lý tổng quát mọi tài khoản/Admin hay tự phục hồi mật khẩu. Tạo Admin đầu tiên thuộc [cài đặt](setup-windows.md#5-tạo-admin-đầu-tiên).

## 2. Chuẩn bị giải, nội dung, VĐV và sân

1. Trong **Quản lý giải**, chọn giải hiện có hoặc mở **Tạo giải mới** nếu có quyền toàn giải.
2. Nhập tên, địa điểm, timezone IANA (ví dụ `Asia/Ho_Chi_Minh`). Trường ngày giờ ghi **UTC** phải nhập dạng có `Z`, không nhập giờ địa phương rồi coi là UTC. Kiểm tra lại phần hiển thị theo múi giờ giải.
3. Ghi lý do và bấm **Gửi yêu cầu**. Mong đợi: bản ghi xuất hiện sau **Tải lại từ máy chủ**. Khi kết quả gửi chưa rõ, xem mục [lệnh chưa rõ kết quả](#10-khi-thao-tác-bị-từ-chối-hoặc-chưa-rõ-kết-quả), không tạo lệnh mới liên tục.
4. Chuyển giải từ **Nháp** sang **Đang chuẩn bị** khi sẵn sàng. Luồng trạng thái đi tới: Nháp → Đang chuẩn bị → Đang diễn ra → Đã hoàn tất; không dùng như nút Undo.
5. Bấm **Thêm nội dung**. Trong cấu hình nội dung, chọn profile đã có, bấm **Xem trước thay đổi cấu hình**, xem bản trước/sau và các trận bị khóa, rồi **Xác nhận áp dụng bản xem trước** nếu hợp lệ.
6. Trong VĐV, **Thêm VĐV** hoặc chọn hồ sơ đã có để tham gia giải. Kiểm tra tên hiển thị/tên ngắn và cảnh báo trùng; người trùng tên chưa chắc là một người. Không tự gộp hồ sơ.
7. Trong nội dung, **Đăng ký đội hai người** bằng hai VĐV khác nhau. Mong đợi: đúng hai người, đúng nội dung. Muốn đổi người dùng **Xem trước đổi đội hình**; không áp nếu còn trận đã checkout/bắt đầu khóa đội hình đó.
8. **Thêm sân**, đặt nhãn dễ phân biệt. Đổi tên sân chỉ đổi nhãn, không chuyển trận đang đấu sang sân khác.

Profile hiện được duyệt là đánh đôi side-out, mục tiêu 11/15/21, `win_by=1`. Không tự thêm điều lệ, tie-break, BYE, Lucky Loser hoặc cách thắng khác. Khi profile đã được freeze cho trận, cấu hình mới không được âm thầm đổi luật/VĐV của phiên đó.

**Lưu trữ** là thao tác có xác nhận và lý do, không xóa lịch sử. Nếu bị chặn vì đang được tham chiếu, đối soát dependency thay vì cố lưu trữ để giấu trận.

## 3. Tạo tài khoản trọng tài

1. Vào **Lịch, sân và trọng tài**, chọn đúng giải/nội dung.
2. Với quyền Admin toàn giải, mở mục trọng tài, **Tạo trọng tài**; nhập tên hiển thị, username đơn giản và mật khẩu 15–128 ký tự do mình đặt riêng.
3. Gửi yêu cầu, tải lại. Mong đợi: trọng tài có tài khoản liên kết và trạng thái hoạt động; thông báo tên đăng nhập/mật khẩu cho đúng người qua kênh riêng, không ghi vào tài liệu/log.
4. Có thể đổi tên/trạng thái hoạt động trong hồ sơ. Tắt hoạt động không phải cách bàn giao trận đang chấm; dùng luồng bàn giao ở mục 7.

Không tạo thêm tài khoản để chữa lỗi không thấy nhiệm vụ trước khi kiểm tra phân công và quyền. Nhiệm vụ chỉ được nhận khi đúng trọng tài, trạng thái và dữ liệu đã sẵn sàng.

## 4. Bảng đấu và thứ hạng

1. Vào **Bảng đấu**, chọn giải/nội dung ở khu thao tác dữ liệu thật. Phần ghi **dữ liệu mẫu/bản xem trước** chỉ để minh họa, không lưu vào giải.
2. Tạo bảng, chọn các đội thuộc đúng nội dung. Kiểm lại danh sách đội trước khi tạo cặp.
3. Xem trước các cặp vòng tròn, rồi **Lưu toàn bộ cặp đấu** khi danh sách hợp lệ. Sau lưu phải thấy trận thật trong bảng/lịch; bản xem trước chưa tạo trận.
4. Sắp thứ tự cặp nếu cần. Thứ tự cặp không tự là lịch sân/thời gian và không chứng minh VĐV được nghỉ đủ.
5. Khi có kết quả **đã xác nhận chính thức**, tải lại thứ hạng. Bản gửi từ Mobile hoặc ACK chưa làm đội đi tiếp.
6. Quy tắc đã duyệt: xếp theo số trận thắng giảm dần. Nếu bằng số trận thắng, Admin quyết định thứ tự với lý do; không tự dùng tên đội/ID/hiệu số làm tie-break.
7. Khi dữ liệu nguồn đổi và quyết định cũ cần xem lại, tải lại bảng và đối chiếu trước khi quyết định lại. Đừng chọn đội đi tiếp từ thứ hạng đang chờ đối soát.

## 5. Tạo và chỉnh nhánh

1. Vào **Nhánh đấu**, chọn cùng giải/nội dung và khu dữ liệu thật.
2. **Tạo nhánh từ hai bảng**, chọn bảng A và B, xem trước mẫu rồi lưu.
3. Mẫu hiện được duyệt: lấy hai đội mỗi bảng; bán kết **nhất A–nhì B**, **nhất B–nhì A**; hai đội thắng vào chung kết. Không tự thêm BYE/Lucky Loser/play-off.
4. Vị trí còn chờ đội phải giữ nguồn động. Dùng thao tác cập nhật/resolve nguồn khi đủ kết quả chính thức và quyết định thứ hạng; không gõ tên đội khác để lấp chỗ trống.
5. Muốn đổi vị trí/nguồn: xem trước thay đổi, đọc trước/sau, dependency và cảnh báo, ghi lý do rồi xác nhận bản vừa xem.
6. Tránh hai đội cùng bảng gặp trước chung kết là **cảnh báo** trong mẫu hiện tại; Admin có thể tiếp tục với lý do nếu quyết định phù hợp. Cảnh báo này không cho phép vượt khóa trận đã checkout/đang đấu.

Mong đợi: nhánh hiển thị nguồn và đội đúng, không tự sửa đối thủ của trận đã được bảo vệ. Nếu nhánh bị cách ly sau sửa kết quả, giữ trạng thái chờ đối soát; chưa có thao tác tự mở toàn bộ nhánh chỉ bằng tải lại.

## 6. Xếp lịch và phân công

1. Vào **Lịch, sân và trọng tài**, chọn trận đã xác định đội.
2. Chọn sân dự kiến, thứ tự và thời gian. Thời gian lịch nhập ISO có timezone, ví dụ `2026-11-02T09:00:00+07:00`; nếu chưa biết kết thúc thì để trống, không đoán thời lượng.
3. **Xem trước lịch**, xem tác động trước khi áp dụng. Sân trùng giờ đã biết có thể bị chặn; cảnh báo VĐV/đội/trọng tài và dữ liệu chưa đủ không được coi là “không xung đột”.
4. Áp dụng bản đã xem, tải lại và đối chiếu sân/giờ. Không đổi sân dự kiến của trận đang giữ phiên để thay cho chuyển sân thực tế.
5. Trong **Phân công trọng tài**, xem trước, chọn trọng tài đang hoạt động có tài khoản liên kết, xác nhận nhiệm vụ.
6. Trọng tài đăng nhập Mobile và **Tải nhiệm vụ**. Chờ họ nhận và chuẩn bị; phân công không tự cấp quyền chấm hoặc tự bắt đầu trận.
7. Muốn đổi phân công chưa được bảo vệ, hủy phân công hợp lệ có lý do rồi tạo lại. Trận đã checkout/bắt đầu dùng bàn giao, không hủy để né khóa.

Khi sắp bắt đầu các trận thật, chuyển giải sang **Đang diễn ra** theo quy trình. Hết giờ dự kiến/mất heartbeat không tự giải phóng sân/VĐV/trọng tài; xem trạng thái giữ tài nguyên thực tế.

## 7. Dashboard, chuyển sân và bàn giao

Mở **Dashboard điều hành**, chọn đúng phạm vi và chọn trận để xem lịch sử đã nhận. Điểm ở đây là dữ liệu server đã có; pha offline còn trên Mobile có thể chưa xuất hiện. Freshness/UNKNOWN/stale mô tả liên lạc, không quyết định quyền chấm.

### Chuyển sân trận đang đấu

1. Trong chi tiết trận ở Dashboard hoặc Lịch, tạo yêu cầu chuyển sang sân đích với lý do.
2. Liên lạc trọng tài đang giữ phiên; họ phải online, dừng chấm, đồng bộ hết và xác nhận sân thực tế trên Mobile.
3. Sau khi Backend chấp thuận, kiểm tra sân mới và quyền/snapshot mới. Sân đích không trống hoặc version đổi thì đối soát/xem lại; không tự kéo trận sang sân đang được giữ.

Không có cưỡng chế chuyển sân khi trọng tài offline.

### Bàn giao bình thường

1. Trong khối **Bàn giao bình thường**, chọn trọng tài nhận, ghi lý do và gửi yêu cầu. Chọn cùng trọng tài nếu đổi thiết bị.
2. Máy cũ phải dừng, online, đồng bộ hết và xác nhận bàn giao trên Mobile.
3. Người nhận đăng nhập thiết bị của họ và chấp nhận. Chỉ sau đó mới chuyển quyền nguyên tử; đối chiếu điểm/sân/VĐV, bảo đảm máy cũ không chấm tiếp.

### Bàn giao cưỡng chế / mất máy cũ

1. Chỉ dùng với Admin đúng quyền và lý do rõ ràng; chọn người nhận, xác nhận thu hồi quyền cũ.
2. Trận vào trạng thái đối soát và chưa có quyền mới. Liên hệ trọng tài/biên bản; điểm cuối server thấy chưa chắc là điểm ngoài sân.
3. Xem log/bằng chứng, đối chiếu đầy đủ điểm, người giao/đỡ, vị trí, time-out, đổi bên và gián đoạn. Dữ liệu máy cũ không tự cộng vào điểm.
4. **Duyệt trạng thái đã đối soát** với nguồn và xác nhận thực tế. Người nhận vẫn phải nhận trên Mobile trước khi chấm.
5. Nếu xuất hiện bằng chứng muộn hoặc preview cũ, đối soát lại. Không xóa queue máy cũ hoặc tự ép takeover vì stale.

## 8. Sửa trạng thái và chốt/sửa kết quả

| Tình huống | Luồng dùng |
|---|---|
| Pha gần nhất đủ điều kiện Undo | Trọng tài thao tác Mobile theo [giới hạn Undo](user-referee.md#6-replay-undo-và-gián-đoạn) |
| Trận chưa FINISHED, chưa gửi/chốt kết quả | **Sửa trạng thái trận có kiểm soát** |
| Máy đang giữ phiên offline | Bàn giao cưỡng chế/đối soát, không bỏ xác nhận online bằng sửa thường |
| Trận FINISHED, chưa gửi kết quả | Không dùng T-32; chưa có luồng mở lại để chấm tiếp |
| Kết quả đã gửi/chính thức | **Sửa kết quả đã gửi / chính thức**, trạng thái đích vẫn phải kết thúc hợp lệ |

**Sửa trước khi kết thúc:** gửi **Yêu cầu trọng tài dừng để sửa trạng thái**; chờ họ online, đồng bộ hết và xác nhận. Ghi lý do/nguồn; tạo bản xem trước đầy đủ trước/sau; duyệt đúng version. Giữ nguyên VĐV/luật đã khóa. Trọng tài phải nhận snapshot/quyền mới và xác nhận thực tế trước khi chấm tiếp.

**Chốt lần đầu:**

1. Trọng tài kết thúc hợp lệ, đồng bộ và gửi kết quả; ACK chỉ cho biết server đã nhận.
2. Trong **Xác nhận kết quả chính thức**, xem tỷ số từng ván, đội thắng và lịch sử trận.
3. Xác nhận đã xem, ghi lý do, bấm **Admin xác nhận chính thức**.
4. Tải lại, kiểm trạng thái đã xác nhận, thứ hạng bảng và đội/nguồn nhánh liên quan. Phạm vi hiện tại không yêu cầu chữ ký VĐV.

**Sửa kết quả đã gửi/chốt:**

1. Mở **Sửa kết quả đã gửi / chính thức**, nhập trạng thái kết thúc hợp lệ cần sửa, lý do và nguồn đối chiếu. Không đổi VĐV/luật hoặc mở lại để chấm tiếp.
2. **Xem trước ảnh hưởng sửa kết quả**: đọc tỷ số/đội thắng trước–sau, thứ hạng bảng, các vị trí nhánh và các trận bị ảnh hưởng.
3. Áp dụng đúng preview còn hiệu lực. Hệ thống tạo phiên bản mới, giữ kết quả cũ và audit.
4. Chính sách B đã duyệt: nếu ảnh hưởng trận đã checkout, đang đấu, đã xong hoặc bị khóa, nguồn correction được nhận nhưng nhánh liên quan bị cách ly để Admin đối soát; **không tự thay người/điểm của các trận đó**. Việc tải lại không tự mở nhánh.

Sau restore, dùng thêm **Đối soát sau khôi phục** theo [operations](operations.md#6-đối-soát-sau-restore); không dùng receipt cũ để kết luận toàn bộ dữ liệu còn trong DB mới.

## 9. Kết thúc giải

1. Đối chiếu tất cả trận hiện hành đã kết thúc, có kết quả chính thức và bảng/nhánh đã được xử lý đúng.
2. Kiểm tra không còn quyền OWNED/HANDOVER_REVIEW hoặc reservation đang giữ. **Giới hạn hiện tại:** Backend có API trả tài nguyên sau trận, nhưng Mobile chưa có nút gọi luồng này. Nhờ người phụ trách kỹ thuật xử lý theo API/quyền trọng tài đang giữ phiên và xác nhận thực tế; không giả rằng gửi/chốt kết quả tự trả sân, không lấy token từ secure storage hoặc sửa trực tiếp DB. Hành trình kết thúc giải hoàn toàn qua UI còn vướng điểm này.
3. Giải quyết các phần đang chờ đối soát; backup đúng DB theo [operations](operations.md).
4. Trong **Quản lý giải**, chọn **Chuyển trạng thái giải** → **Đã hoàn tất**, ghi lý do. Nếu bị chặn, xử lý nguyên nhân; không xóa trận hoặc ép SQL.
5. Tải lại và kiểm trạng thái. Đã hoàn tất là bước tới, không là đóng/mở tùy ý.

## 10. Khi thao tác bị từ chối hoặc chưa rõ kết quả

- `REVISION_CONFLICT` / `IMPACT_PREVIEW_STALE`: tải lại, đọc thay đổi mới, tạo/xem lại preview. Không gửi đề xuất dựa trên dữ liệu cũ.
- Mạng lỗi sau bấm gửi: giữ form/lệnh hiện có để thử lại đúng yêu cầu; kiểm dữ liệu/lịch sử trước khi tạo lệnh khác. Không bấm tạo nhiều lần sau khi chưa biết server đã nhận chưa.
- `AUTH_REQUIRED`: đăng nhập lại đúng Web, rồi tải dữ liệu mới; không tự coi lệnh trước đó đã thất bại.
- `DEPENDENCY_LOCKED`, `LOG_SEALED`, `MATCH_NOT_OFFLINE_READY`: đọc trạng thái trận và phụ thuộc; không bỏ khóa, sửa DB hoặc xóa lịch sử để chạy tiếp.
- Không thấy dữ liệu: kiểm giải/nội dung/quyền và **Tải lại từ máy chủ**; không tạo lại giải/đội chỉ vì danh sách đang trống do lỗi.

Chi tiết xử lý và dữ liệu cần giữ xem [troubleshooting](troubleshooting.md). Người vận hành không cần tài khoản PostgreSQL hoặc công cụ lập trình để làm các bước Web thường ngày.
