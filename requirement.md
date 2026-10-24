# REQUIREMENT — HỆ THỐNG ĐIỀU HÀNH GIẢI PICKLEBALL

> **Loại tài liệu:** Product Requirements / Software Requirements (yêu cầu nghiệp vụ, chức năng và ràng buộc).  
> **Ngôn ngữ:** Tiếng Việt.  
> **Phiên bản:** 1.3 — 24/10/2026.  
> **Tình trạng:** Đặc tả nghiệp vụ; kế hoạch tại [plan.md](plan.md). Tiến độ triển khai thực tế theo `docs/task-status.json`, không suy từ header tài liệu.  
> **Mục đích:** Là nguồn yêu cầu nghiệp vụ cho người triển khai và AI/model; giữ nguyên quyết định đã chốt, đánh dấu điểm còn mở, không tự mở rộng phạm vi.  
> **Nguồn gốc:** Kế thừa requirement v1.0 do người dùng cung cấp, bổ sung yêu cầu trực tiếp trong cuộc trao đổi ngày 22/10/2026. Bản nguồn trong Downloads không bị sửa.  
> **Bổ sung v1.1:** Việt/Anh mặc định Việt; làm rõ nhất quán dữ liệu và điều chỉnh thủ công khi giải đang chạy; cài đặt môi trường; hướng dẫn sử dụng; ràng buộc thực thi cho model năng lực thấp.

> **Bổ sung v1.2:** Chỉ tinh gọn thực thi theo quyết định người dùng ngày 24/10/2026: không checker mới/review độc lập, kiểm tra theo rủi ro, dùng lại bằng chứng và checkpoint ở mốc có ý nghĩa. Nghiệp vụ/stack/OPEN giữ nguyên.

> **Bổ sung v1.3:** Không viết unit test mới, không target coverage/cài framework test; dùng kiểm tra trực tiếp/tích hợp theo rủi ro. SDK, môi trường và thư viện nặng do người dùng tải/cài thủ công theo hướng dẫn một lượt; không tự tải hoặc nâng cấp.

---

## 0. HƯỚNG DẪN ĐỌC VÀ QUY TẮC KHÔNG SUY DIỄN

**Cấp độ quyết định dùng xuyên suốt tài liệu:**

- **[ĐÃ CHỐT]**: chủ dự án đã nói rõ hoặc đã điều chỉnh rõ yêu cầu; phải giữ nguyên.
- **[ĐỊNH HƯỚNG]**: phương án kỹ thuật/UX được đề xuất trong trao đổi và đang được sử dụng để làm cơ sở; **không được coi là quyết định cuối cùng về tất cả chi tiết**.
- **[CẦN CHỐT]**: chưa có đủ thông tin; phải ghi thành câu hỏi/quyết định cần xác nhận, **không tự chọn thay người dùng**.
- **[MỞ RỘNG]**: tính năng hợp lý nhưng chưa thuộc phần lõi phải làm ngay; chỉ đưa vào kế hoạch riêng nếu được duyệt.
- **[NGOÀI PHẠM VI]**: không được tự thêm vào kế hoạch.

**Mức ưu tiên:** `P0` = năng lực cốt lõi cần có để chạy một giải đánh đôi từ đầu đến cuối; `P1` = bổ sung hữu ích nhưng không được làm chậm P0; `LATER` = đề xuất tương lai. Đây là phân nhóm phạm vi, **không phải sprint hoặc lịch trình**.

**Quy tắc dành cho AI/model tiếp nhận:**

1. Không thay đổi stack đã định hướng nếu chưa có yêu cầu; không đề xuất dịch vụ trả phí, cloud bắt buộc, SaaS hoặc thuê server trong giai đoạn local.
2. Không tạo ứng dụng/website Live Score công khai. **Dashboard là một màn hình bên trong cùng Web Admin, cùng source code**.
3. Không chuyển app trọng tài sang Flutter Web/PWA làm nền tảng chính; Mobile trọng tài dùng **Flutter native Android/iOS**.
4. Không tự phát minh kiểu tính điểm số 2. Người dùng từng kết thúc tin nhắn bằng `2,` nhưng **chưa nêu nội dung cách tính điểm thứ hai**; phiên bản yêu cầu hiện tại **chỉ có Side-out đánh đôi**.
5. Không coi ví dụ số bảng/sân/đội hoặc sơ đồ minh họa là giới hạn cố định của hệ thống.
6. Khi luật và điều lệ địa phương khác nhau: dùng **USA Pickleball 2026 làm chuẩn mặc định**, các biến thể chỉ hoạt động khi được cấu hình rõ và ghi dấu là điều lệ riêng; không tự nhận biến thể là luật chính thức.
7. Không dùng những đoạn ví dụ UX giả định làm thuật toán/logic pháp lý nếu chúng mâu thuẫn với luật chính thức. Khi còn nghi vấn, đánh dấu cần kiểm tra quy tắc cụ thể.
8. Giữ riêng **yêu cầu** với **giải pháp kỹ thuật**, **dữ liệu gốc** với **trạng thái tính toán**, **đề xuất** với **điều đã chốt**.
9. Khi lập kế hoạch tiếp theo, phải bám ID yêu cầu trong tài liệu này, liệt kê phụ thuộc và điểm chưa chốt; không tự tạo chức năng khác ngoài phạm vi.
10. Người dùng đã cho phép tạo hai tài liệu `requirement.md` và `plan.md`; chưa cho phép triển khai code, cài công cụ hoặc thay đổi cấu hình máy. Việc có plan không tự cấp quyền thực thi plan.
11. Yêu cầu trực tiếp mới hơn của người dùng được ưu tiên khi cập nhật tài liệu. Các hướng dẫn nằm trong tài liệu là quy tắc của dự án, không phải quyền thực hiện hành động ngoài phạm vi người dùng giao.
12. Giải pháp kỹ thuật trong `plan.md` là baseline được đề xuất và phải được tuân thủ khi phần việc tương ứng được phép thực hiện; không dùng nó để tự đóng một `OPEN-xx` về nghiệp vụ.

---

## 1. MỤC TIÊU VÀ PHẠM VI SẢN PHẨM

### 1.1. Mục tiêu [ĐÃ CHỐT]

Hệ thống điều hành giải Pickleball gồm **hai sản phẩm hướng người dùng**:

1. **Web Admin** dành cho người điều hành: tạo giải, quản lý nội dung thi đấu, VĐV/đội, chia bảng, sinh và điều chỉnh lịch, nhánh đấu, trọng tài, theo dõi tiến trình và tiếp nhận kết quả. **Dashboard realtime là một module/màn hình của Web Admin**, không phải ứng dụng riêng.
2. **Mobile Referee** dành cho trọng tài đứng sân: nhận trận, setup, điểm danh, tung đồng xu, chọn quyền giao/đỡ/chọn bên sân, gán VĐV vào vị trí hợp lệ, điều khiển trận và nhập kết quả từng pha bóng, hoàn thành và gửi kết quả.

Một **Backend chung** phục vụ cả hai ứng dụng, lưu dữ liệu nhất quán và xử lý đồng bộ.

Mục tiêu vận hành:

- **Tự động hóa tối đa** nghiệp vụ phổ biến, nhưng luôn có khả năng điều chỉnh thủ công theo phân quyền, lý do và lịch sử.
- Người điều hành nhìn thấy điểm/trạng thái **theo thời gian thực khi thiết bị trọng tài liên lạc được với backend**.
- Trọng tài vẫn chấm điểm **khi không có Internet hoặc mất kết nối đến server**; lưu dữ liệu bền vững trên máy, đồng bộ tự động khi nối lại.
- UX trọng tài cho phép **liếc màn hình là đối chiếu được sân thực tế, bốn VĐV, ô đứng hợp lệ, người giao, người đỡ và thứ tự S1/S2**.
- Giai đoạn hiện tại **chạy toàn bộ hệ thống trên laptop Windows sẵn có**, không phí thuê server hoặc SaaS; thuê VPS tính sau.

### 1.2. Đối tượng thi đấu [ĐÃ CHỐT]

- Phần tính điểm cốt lõi: **đánh đôi**, bao gồm đôi nam–nam, nữ–nữ và nam–nữ (mixed doubles), áp dụng cùng logic Side-out.
- Giai đoạn đầu **không cần engine đánh đơn**, Rally Scoring, Swiss hoặc các luật khác; chỉ mở rộng khi được xác nhận.
- Một giải có thể có nhiều nội dung (ví dụ đôi nam, đôi nữ, đôi nam nữ) với bảng/nhánh/lịch riêng và cùng sử dụng danh sách sân, trọng tài, VĐV khi thích hợp.

### 1.3. Nguyên tắc hệ thống

- Một nguồn dữ liệu chính thức là **PostgreSQL phía server**.
- Mobile dùng SQLite làm bộ nhớ làm việc offline, không phải cơ sở dữ liệu chính thức của toàn giải.
- **Đội thắng pha bóng ≠ luôn tăng một điểm** trong Side-out; nút chấm điểm phải diễn đạt “đội thắng pha” thay vì chỉ “+1 điểm”.
- **S1/S2 là thứ tự người giao trong một lượt cầm giao của đội**, không phải nhãn gắn cố định vào từng VĐV cho cả trận.
- **Đổi ô trái/phải trong nửa sân** khác hoàn toàn với **đổi đầu sân qua lưới** và khác với **xoay góc nhìn UI**.
- Mọi thao tác có ảnh hưởng đến kết quả/nhánh phải có khả năng truy vết.

---

## 2. KIẾN TRÚC VÀ CÔNG NGHỆ

### 2.1. Stack

| Thành phần | Trạng thái | Công nghệ/giải pháp |
|---|---|---|
| Mobile trọng tài | **[ĐÃ CHỐT]** | Flutter + Dart; Android trước, hỗ trợ source cho iOS |
| Backend | **[ĐÃ CHỐT]** Python; **[ĐỊNH HƯỚNG]** framework | Python + FastAPI |
| Web Admin (gồm Dashboard) | **[ĐÃ CHỐT]** tách Flutter; **[ĐỊNH HƯỚNG]** stack | React + TypeScript + Vite |
| Database chính | **[ĐỊNH HƯỚNG]** | PostgreSQL local trên Windows |
| Database Mobile | **[ĐỊNH HƯỚNG]** | SQLite + Drift |
| State Management Mobile | **[ĐỊNH HƯỚNG]** | Riverpod |
| Web UI | **[ĐỊNH HƯỚNG]** | Tailwind CSS + shadcn/ui, TanStack Query |
| Backend DB/Migration | **[ĐỊNH HƯỚNG]** | SQLAlchemy + Alembic |
| Realtime | **[ĐỊNH HƯỚNG]** | WebSocket giữa Backend và Web Admin |
| API | **[ĐỊNH HƯỚNG]** | REST/JSON; hợp đồng OpenAPI, type cho hai client |
| Xếp lịch nâng cao | **[MỞ RỘNG]** | Python + OR-Tools |
| Phiên bản mã nguồn | **[ĐỊNH HƯỚNG]** | Git/Monorepo |
| Kiến trúc Backend | **[ĐỊNH HƯỚNG]** | Modular Monolith, không Microservices |
| Triển khai local | **[ĐÃ CHỐT]** | Chạy trên laptop Windows, qua localhost/LAN |
| Docker | **[ĐỊNH HƯỚNG]** | Không bắt buộc giai đoạn đầu; có thể dùng sau |

**Tuyệt đối không hiểu Monorepo là một ứng dụng duy nhất**: các thành phần độc lập về chạy/build, chỉ cùng kho mã nguồn.

### 2.2. Phân chia source [ĐỊNH HƯỚNG]

```text
pickleball-system/
  mobile/          # Flutter native: ứng dụng trọng tài
  web-admin/       # React: admin + dashboard trong cùng ứng dụng
  backend/         # Python FastAPI: API + realtime + nghiệp vụ
  contracts/       # Hợp đồng API, fixtures và ca kiểm thử dùng chung
  infra/           # Cấu hình local/triển khai sau này (không bắt buộc Docker ngay)
```

`contracts/` và `infra/` là phần hỗ trợ của repo, **không phải sản phẩm hoặc nguồn chạy thứ tư/thứ năm**.

### 2.3. Ranh giới code nghiệp vụ [P0]

- **Dart Scoring Engine cục bộ**: tính trạng thái ngay trên điện thoại không cần mạng.
- **Python Scoring Engine server**: tính/kiểm chứng diễn tiến điểm và quyết định dữ liệu chính thức.
- Hai ngôn ngữ **không tự động dùng chung logic**. Phải có một **đặc tả quy tắc thống nhất, test fixtures bất biến và kiểm thử tương đương Python/Dart**.
- API/type contract cần được quản lý nhất quán; việc sinh client từ OpenAPI là định hướng, không bắt buộc phải chọn công cụ cụ thể ngay.
- Không đặt logic xử lý luật thể thao vào Widget Flutter hoặc React component.

---

## 3. VAI TRÒ VÀ PHÂN QUYỀN

| Vai trò | Yêu cầu chính | Trạng thái |
|---|---|---|
| Người điều hành/Admin giải | Tạo/chỉnh giải, nội dung, bảng, nhánh, lịch, sân, phân công, duyệt/sửa kết quả theo quyền | P0 |
| Trọng tài sân | Chỉ thấy/truy cập các trận được giao hoặc được cho quyền nhận, setup, chấm và gửi kết quả | P0 |
| Trưởng trọng tài | Quản lý và điều chuyển trọng tài, hỗ trợ xử lý sự cố, phê duyệt can thiệp nếu được cấp quyền | P1 |
| Super Admin hệ thống | Quản lý toàn hệ thống, tài khoản và nhiều giải | P1 (chi tiết cần chốt) |
| Người xem/khán giả | Không có giao diện công khai | **NGOÀI PHẠM VI** |

**RBAC-01 [P0]**: Kiểm tra quyền ở backend cho mọi thao tác; không chỉ ẩn nút ở frontend.

**RBAC-02 [P0]**: Cùng người có thể kiêm vai trò; quyền phải gắn với giải/nội dung/trận cụ thể, không mặc nhiên có quyền trên mọi giải.

**RBAC-03 [P0]**: Trọng tài không được phép tự ý thay VĐV, thay kết quả đã được xác nhận hoặc chỉnh nhánh; thao tác ngoại lệ phải theo phân quyền.

**RBAC-04 [CẦN CHỐT]**: Ai là người cuối cùng xác nhận kết quả (trọng tài, người điều hành hoặc quy trình 2 bước), điều kiện nào yêu cầu duyệt bổ sung.

---

## 4. MÔ HÌNH DỮ LIỆU NGHIỆP VỤ — MỨC KHÁI NIỆM

> Đây là **danh mục đối tượng phải xét khi thiết kế dữ liệu**, không phải SQL schema; không tự coi tất cả trường là bắt buộc trong phiên bản đầu.

| Thực thể | Nội dung tối thiểu cần quản lý |
|---|---|
| Tournament | ID, tên, địa điểm, thời gian, trạng thái, người quản trị |
| Event/Division | Nội dung thi đấu, điều lệ tính điểm, số game, thể thức, danh sách tham dự |
| Player | ID ổn định, họ tên hiển thị, thông tin cần thiết để định danh |
| Team | ID, 2 VĐV, nội dung tham gia, trạng thái tham dự |
| Group | Mã bảng, các đội, các trận vòng tròn, cấu hình xếp hạng |
| GroupStanding | Thắng/thua, điểm/hiệu số và các giá trị phục vụ xếp hạng theo điều lệ |
| Bracket | Vòng, vị trí (slot), liên kết trận nguồn, quy tắc đi tiếp, trạng thái khóa |
| BracketSlot | Đội được gán hoặc công thức lấy đội (nhất A, nhì B, winner match…) |
| Court | Mã sân, tình trạng sẵn sàng/đang đấu/tạm dừng |
| Schedule | Trận, sân, thời gian dự kiến, lịch thay đổi |
| Referee/Assignment | Trọng tài, trận, sân, trạng thái phân công, lịch sử bàn giao |
| Match | Hai đội, ván, sân, trọng tài, cấu hình luật cố định tại thời điểm bắt đầu, trạng thái |
| GameState | Điểm từng đội, quyền giao, S1/S2, VĐV starting server mỗi đội, vị trí hợp lệ, bên sân vật lý, Time-out, trạng thái đổi sân |
| MatchEvent | ID duy nhất, match ID, trình tự, loại sự kiện, người/thiết bị tạo, thời gian, phiên bản, dữ liệu, trạng thái đồng bộ |
| MatchResult | Điểm từng ván, đội thắng, xác nhận, thời điểm kết thúc, trạng thái chính thức |
| SyncMetadata | Thiết bị sở hữu quyền ghi, event sequence, server revision, xác nhận ACK, hàng đợi chờ |
| AuditLog | Ai làm gì, khi nào, giá trị trước/sau, lý do, liên kết dữ liệu liên quan |

**DATA-01 [P0]**: Mọi thực thể và sự kiện quan trọng dùng ID ổn định, không phụ thuộc thứ tự hàng hoặc tên hiển thị.

**DATA-02 [P0]**: Kết quả nhánh phải liên kết bằng ID trận/đội/slot, **không chỉ nối bằng chuỗi tên**.

**DATA-03 [P0]**: Cấu hình luật của trận đã bắt đầu không được âm thầm cập nhật khi Admin đổi cấu hình giải; cần snapshot hoặc version rõ ràng.

**DATA-04 [P0]**: Lưu tên VĐV Unicode tiếng Việt; có tên hiển thị/rút gọn để phù hợp thiết bị.

---

## 5. WEB ADMIN — QUẢN LÝ GIẢI ĐẤU

### 5.1. Tạo giải/nội dung [P0]

- **ADM-01**: Tạo, xem, chỉnh thông tin giải: tên, ngày giờ, địa điểm, danh sách sân và trạng thái.
- **ADM-02**: Quản lý nhiều nội dung thi đấu trong một giải; nội dung có danh sách đội, bảng, nhánh và cấu hình trận riêng.
- **ADM-03**: Cấu hình Side-out đánh đôi: mục tiêu điểm, thắng cách biệt 2, số game, timeout, đổi sân và các điều lệ được phê duyệt.
- **ADM-04**: Có trạng thái tối thiểu `DRAFT/PREPARING/RUNNING/COMPLETED` (tên enum kỹ thuật chưa phải chốt); khóa/sửa phải tuân quy tắc trạng thái.
- **ADM-05**: Quản lý sân và nhận biết sân đang trống/đang có trận, tránh một sân bị gán hai trận đồng thời.

### 5.2. VĐV và đội [P0]

- **TEAM-01**: Thêm/sửa/xem danh sách VĐV, tạo đội 2 người, gán đúng nội dung.
- **TEAM-02**: Tự động hoặc thủ công gán đội vào bảng/nhánh.
- **TEAM-03**: Cảnh báo trùng VĐV/đội theo ngữ cảnh, thiếu người, đội sai cấu hình nội dung; không tự xóa dữ liệu để xử lý trùng.
- **TEAM-04**: Cho phép thay VĐV/đội trước thời điểm khóa hợp lệ; sau khi trận/vòng liên quan đã bắt đầu phải cảnh báo và theo cơ chế phê duyệt.
- **TEAM-05 [P1]**: Nhập danh sách hàng loạt CSV/bảng tính; định dạng file và quy tắc merge cần xác nhận.

### 5.3. Bảng đấu & vòng tròn [P0]

- **GROUP-01**: Tạo số bảng và số đội/bảng linh hoạt; tên A, B, C… chỉ là quy ước hiển thị.
- **GROUP-02**: Phân đội ngẫu nhiên, thủ công; phân theo hạt giống là tùy chọn khi dữ liệu hạt giống có sẵn.
- **GROUP-03**: Sinh lịch vòng tròn một lượt cho mỗi bảng (`n*(n-1)/2` trận nếu mọi đội gặp nhau đúng một lần).
- **GROUP-04**: Không lặp cặp đấu, không bỏ trận; kiểm tra trùng trận và thiếu đội.
- **GROUP-05**: Ưu tiên thứ tự trận để đội **không chơi hai trận liên tiếp** nếu ràng buộc có lời giải; nếu bất khả thi, phải báo rõ, không tự cam kết có lời giải.
- **GROUP-06**: Nhận kết quả được xác nhận, tự tính bảng xếp hạng và thứ hạng.
- **GROUP-07**: Tiêu chí tie-break có thể cấu hình; chỉ áp dụng tiêu chí nào đã được điều lệ chốt. **Thứ tự đối đầu, hiệu số, điểm ghi… hiện chưa được chủ dự án chốt**.
- **GROUP-08**: Cho người điều hành điều chỉnh, xử lý đồng hạng/ngoại lệ có lưu audit; không âm thầm thay thứ hạng đã công bố.

### 5.4. Nhánh knockout, play-off, đội đi tiếp [P0]

- **BRK-01**: Hỗ trợ vòng bảng → nhánh loại trực tiếp, và có thể có vòng play-off trung gian.
- **BRK-02**: Các vị trí nhánh có thể tham chiếu kết quả động (`nhất A`, `nhì B`, `thắng trận X`, `lucky loser đủ điều kiện`), không chỉ tên đội cố định.
- **BRK-03**: Tự điền đội từ bảng xếp hạng/kết quả khi các điều kiện đã đủ và kết quả đã chính thức.
- **BRK-04**: Sửa vị trí nhánh thủ công (đổi đội/hoán đổi slot/đặt đội trực tiếp) trước khi khóa; có xác nhận và audit.
- **BRK-05**: Hỗ trợ nhánh có BYE/vòng sơ loại khi tổng đội không bằng lũy thừa của 2; **quy tắc cụ thể cho từng số đội phải cấu hình, không tự bịa**.
- **BRK-06**: Cảnh báo nhánh vi phạm ràng buộc như đội cùng bảng gặp lại quá sớm, đội xuất hiện hai vị trí, nhánh thiếu slot, đội chưa đủ điều kiện.
- **BRK-07**: Ràng buộc “hai đội cùng bảng không gặp nhau trước chung kết” là **tùy chọn theo giải**, chỉ bảo đảm nếu cấu trúc nhánh cho phép; nếu bất khả thi cần thông báo xung đột.
- **BRK-08**: Cho phép các mẫu phổ biến nhất–nhì, nhất–lucky, đội nhì đánh play-off; **không cố định một công thức nhánh cho mọi giải**.
- **BRK-09**: Nếu sửa kết quả ở vòng trước làm đổi đội đi tiếp: chỉ tự cập nhật trận phụ thuộc khi những trận ấy **chưa bắt đầu/chưa khóa**; nếu đang chơi hoặc đã kết thúc thì chặn lan truyền tự động và yêu cầu quy trình can thiệp.
- **BRK-10**: Không công nhận kết quả local chưa đồng bộ hoặc sự kiện đang tranh chấp làm đầu vào tự chuyển vòng.
- **BRK-11 [CẦN CHỐT]**: Số lượng/mẫu nhánh cụ thể, thứ tự ưu tiên khi nhiều ràng buộc mâu thuẫn, cách chọn Lucky Loser và đồng hạng.

### 5.5. Lập lịch và phân sân [P0/P1]

- **SCH-01 [P0]**: Gán thời gian dự kiến, sân, thứ tự trận; cho phép kéo/chọn đổi sân hoặc lịch thủ công.
- **SCH-02 [P0]**: Không xếp một sân cho hai trận trùng thời điểm; cảnh báo một đội/VĐV hoặc trọng tài trùng lịch.
- **SCH-03 [P0]**: Hỗ trợ trận chờ kết quả vòng trước, chưa biết tên đội, mà vẫn có slot lịch dự kiến.
- **SCH-04 [P0]**: Xem các trận chờ, đang đấu, tạm dừng, xong theo sân/thời gian/nội dung.
- **SCH-05 [P1]**: Gợi ý sắp lịch thông minh với thời gian nghỉ tối thiểu, tránh liên tiếp, cân bằng sân.
- **SCH-06 [LATER]**: Solver tối ưu lịch bằng Python OR-Tools; xem kết quả đề xuất trước khi bấm áp dụng, không tự thay lịch đang chạy.
- **SCH-07 [CẦN CHỐT]**: Thời lượng dự kiến/trận, thời gian nghỉ tối thiểu, thứ tự ưu tiên khi không thể đáp ứng tất cả ràng buộc.

### 5.6. Điều phối trọng tài [P0]

- **REF-01**: Danh sách và tài khoản trọng tài, trạng thái hoạt động.
- **REF-02**: Gán trọng tài vào trận/sân; giao trực tiếp hoặc gợi ý tự động theo lịch rảnh.
- **REF-03**: Trọng tài nhận/kiểm tra nhiệm vụ được giao trên Mobile; có trạng thái chờ nhận/đã nhận/đang thực hiện/hoàn thành.
- **REF-04**: Cảnh báo phân công trùng giờ, trận chưa có trọng tài, trọng tài chưa nhận, trọng tài bỏ dở/mất liên lạc.
- **REF-05**: Điều chuyển/bàn giao quyền chấm khi cần, bảo vệ nguyên tắc **một thiết bị chính có quyền tạo chuỗi sự kiện điểm cho một trận**.
- **REF-06**: Lưu lịch sử phân công, bàn giao, người đã thao tác và thời điểm.

---

## 6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)

> **[ĐÃ CHỐT] Không phải source thứ hai, không phải website Live Score.** Đây là một route/module React trong `web-admin/`, chỉ phục vụ người có quyền điều hành.

- **DBD-01 [P0]**: Tổng hợp tổng số trận, chờ đấu, đang đấu, tạm dừng, hoàn thành, kết quả chờ xác nhận.
- **DBD-02 [P0]**: Danh sách/thẻ theo từng sân: mã sân, trận, đội, điểm từng ván/điểm hiện tại, trọng tài, trạng thái, thời điểm cập nhật.
- **DBD-03 [P0]**: Khi server nhận và xác nhận sự kiện từ trọng tài, Dashboard tự cập nhật qua realtime mà không cần F5.
- **DBD-04 [P0]**: Nếu Mobile mất mạng, hiển thị **điểm cuối cùng server biết**, thời điểm cập nhật và cảnh báo dữ liệu có thể đã cũ. Không hiển thị như thể biết được điểm chưa gửi.
- **DBD-05 [P0]**: Khi WebSocket mất và nối lại, Dashboard phải nạp lại snapshot/chênh lệch để tránh bỏ sót sự kiện.
- **DBD-06 [P0]**: Click vào trận xem lịch sử điểm, trạng thái đồng bộ, kết quả, trọng tài, và thao tác phù hợp quyền.
- **DBD-07 [P0]**: Lọc theo nội dung, sân, trọng tài, trạng thái và xem tiến trình nhánh đấu.
- **DBD-08 [P1]**: Cảnh báo trận kéo dài, sân không hoạt động, trọng tài chưa nhận nhiệm vụ, kết quả cần đối soát.
- **DBD-09 [P0]**: Dashboard không tự động chuyển nhánh dựa trên một trận mới kết thúc cục bộ; phải qua bước chấp nhận kết quả chính thức theo workflow.

**Không có** trang live công khai, màn hình dành cho khán giả, TV scoreboard riêng, video/live stream hoặc hệ thống media.

---

## 7. MOBILE REFEREE — QUY TRÌNH TRƯỚC TRẬN

### 7.1. Danh sách nhiệm vụ [P0]

- **MOB-01**: Đăng nhập và duy trì phiên phù hợp để sử dụng offline sau khi đã tải dữ liệu cần thiết.
- **MOB-02**: Xem trận được giao: giải/nội dung/vòng, sân, hai đội và 4 VĐV, dự kiến giờ đấu, cấu hình luật, trạng thái.
- **MOB-03**: Tải/cache dữ liệu trận và các quy tắc thiết yếu trước khi vào sân, không phụ thuộc server khi chấm điểm.
- **MOB-04**: Thông báo tình trạng đồng bộ và việc một trận chưa đủ dữ liệu offline trước khi bắt đầu.

### 7.2. Setup trận bắt buộc [P0]

1. **MOB-05 — Xác nhận đúng trận, đúng sân, điều lệ:** không nhầm trận hoặc trận đang do người khác bắt.
2. **MOB-06 — Điểm danh riêng từng VĐV** (đủ 4 người), chỉ bắt đầu khi hoàn tất hoặc có xử lý ngoại lệ hợp lệ.
3. **MOB-07 — Tung đồng xu/phương thức công bằng:** xác định đội có quyền chọn trước; ghi nhận chọn giao, đỡ, bên sân hoặc nhường quyền chọn theo luật áp dụng; không tự áp kết quả tung đồng xu.
4. **MOB-08 — Chọn hai bên sân thực tế**, đội nào đang ở nửa sân nào, cho phép phù hợp góc đứng của trọng tài.
5. **MOB-09 — Chọn VĐV starting server cho mỗi đội theo từng ván**, VĐV đứng ô trái/phải hợp lệ, và xác nhận ai giao trước.
6. **MOB-10 — Preview toàn bộ 4 VĐV trên sơ đồ sân** và tô rõ server/receiver; trọng tài đối chiếu sân thực tế trước khi xác nhận.
7. **MOB-11 — Bắt đầu:** khởi tạo game với câu hô điểm `0–0–2`, snapshot setup, log sự kiện bắt đầu. Không cộng điểm trong bước setup.

**Các điểm cần phân biệt trong setup:**

- `starting server` là VĐV được xác định làm người giao đầu ván của đội tương ứng; có thể thay đổi giữa các ván theo quy tắc.
- `first server/second server (S1/S2)` là **thứ tự trong một lượt cầm giao cụ thể**, thay đổi sau side-out; mở đầu mỗi ván đội cầm giao khởi động ở **S2**, dù người đứng phát bóng là starting server đã chọn.
- `ô phải/ô trái` xác định theo **hướng mỗi đội nhìn về phía lưới**, không theo trái/phải tuyệt đối trên màn hình.
- `bên sân` là nửa sân vật lý ở hai phía lưới. `Flip View` chỉ xoay giao diện theo vị trí trọng tài, **không đảo dữ liệu điểm hay quyền giao**.

---

## 8. MOBILE REFEREE — UX/UI CHẤM ĐIỂM

### 8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]

**UX-01 [P0]**: Thiết kế cho tình huống trọng tài đang đứng/ngồi ngay cạnh sân, thao tác cực nhanh bằng một tay hoặc hai tay, ít nhìn màn hình.

**UX-02 [P0]**: **Sơ đồ sân là trung tâm giao diện**, không phải chỉ một bảng tỷ số lớn. Cho phép so sánh ngay với sân thật.

**UX-03 [P0]**: Ưu tiên **Landscape**; không cần cuộn khi bắt trận trên kích thước điện thoại mục tiêu. Chưa chốt màn hình tối thiểu.

**UX-04 [P0]**: Hiển thị **bốn VĐV cùng lúc** bằng tên dễ đọc; mỗi người gắn ô trái/phải hợp lệ và bên sân.

**UX-05 [P0]**: **Highlight đồng thời** người giao bóng (ví dụ xanh + biểu tượng bóng + nhãn `PHÁT`) và người nhận giao bóng (vàng + biểu tượng mục tiêu + nhãn `ĐỠ`); không chỉ dựa vào màu sắc.

**UX-06 [P0]**: Có hướng giao bóng chéo sân rõ ràng hoặc chỉ thị tuyến giao bóng tương đương; sơ đồ phải phù hợp hướng nhìn hiện tại.

**UX-07 [P0]**: Điểm hai đội và **câu hô điểm chính xác** (`điểm đội giao – điểm đội đỡ – S1/S2`) luôn nhìn thấy.

**UX-08 [P0]**: Chỉ có **hai hành động chấm điểm chính**: `Đội A thắng pha` và `Đội B thắng pha`. Sau khi bấm, Engine tự quyết định cộng điểm, đổi S1→S2, Side-out, server/receiver và ô hợp lệ.

**UX-09 [P0]**: Không mặc định dùng hai nút `+1 Đội A/B` vì gây sai logic Side-out.

**UX-10 [P0]**: Nút chính kích thước lớn, vùng chạm rõ, phân biệt được khi ở ngoài sân, có phản hồi ngay sau khi bấm. Chi tiết kích cỡ/animation chưa chốt.

**UX-11 [P0]**: Các thao tác phụ không che hai nút chính: Undo, Replay, Time-out, tạm dừng, đổi sân, menu sửa nâng cao.

**UX-12 [P0]**: Khi đổi người giao/Side-out hoặc cộng điểm, highlight VĐV và trạng thái mới ngắn gọn, không gây chậm nhập điểm.

**UX-13 [P0]**: `Flip View/Rotate Court` đổi chiều bản vẽ cho phù hợp vị trí trọng tài, **không sinh sự kiện thay sân thực tế**.

**UX-14 [P0]**: Khi thực sự **đổi bên sân giữa hai đội**, chỉ cập nhật bên sân vật lý sau khi trọng tài xác nhận; không thay đổi điểm/lượt giao.

**UX-15 [P0]**: Có khả năng hiệu chỉnh setup vị trí hợp lệ với nhật ký; hệ thống **không tuyên bố theo dõi vị trí di chuyển thực tế từng bước trong pha bóng**.

**UX-16 [P0]**: Nếu VĐV áp dụng `stacking`, cần phân biệt **vị trí hợp lệ để phát/đỡ** (máy tính được) và **vị trí đứng chiến thuật thực tế** (không tự suy ra); chỉ số vị trí hợp lệ là bắt buộc P0.

**UX-17 [P0]**: Hiển thị trạng thái mạng nhỏ, không che sân: `Đã đồng bộ`, `Offline — N sự kiện chờ`, `Đang đồng bộ`, `Cần đối soát`.

**UX-18 [P0]**: Thoát, tắt màn hình, khởi động lại app không làm mất trạng thái trận đã ghi bền vững; khôi phục đúng điểm, timeout, S1/S2, server/receiver, vị trí và queue.

### 8.2. Các chế độ/trạng thái UI [P0]

`SETUP` → `READY` → `IN_PROGRESS` ↔ `PAUSED/TIMEOUT/CHANGE_ENDS` → `GAME_FINISHED` → `NEXT_GAME_READY` (nếu còn ván) → `MATCH_FINISHED_LOCAL` → `SYNC_PENDING/RESULT_PENDING` → `RESULT_CONFIRMED`.

Đây là luồng nghiệp vụ, tên trạng thái chỉ mang tính mô tả. Kết thúc ván hoặc trận phải xử lý được khi offline; **`MATCH_FINISHED_LOCAL` không đồng nghĩa `RESULT_CONFIRMED`**.

### 8.3. Các hành động phụ [P0/P1]

- **MOB-12 [P0] Undo**: khôi phục trạng thái tính toán trước thao tác sai, bao gồm điểm và toàn bộ dữ liệu giao/đỡ/ô/bên sân/timer liên quan, giữ lại lịch sử sửa. Khi đã đồng bộ, phải gửi sự kiện sửa/hoàn tác, không tự xóa event đã được xác nhận trên server.
- **MOB-13 [P0] Replay**: sự kiện đánh lại pha, không cộng điểm/chuyển lượt theo mặc định; có lý do/loại Replay nếu cần.
- **MOB-14 [P0] Time-out tiêu chuẩn**: chọn đúng đội, trừ số lượt, đếm tối đa 60 giây, nhắc còn 15 giây, trọng tài chủ động xác nhận tiếp tục.
- **MOB-15 [P0] Đổi đầu sân giữa ván**: cảnh báo ở mốc hợp lệ và yêu cầu xác nhận đã đổi thực tế.
- **MOB-16 [P0] Kết thúc game**: hiển thị đội thắng, điểm ván, thời gian nghỉ tối đa 2 phút và chuyển ván đúng luật/config.
- **MOB-17 [P0] Kết thúc match**: hiển thị tổng game, từng tỷ số, đội thắng, thao tác xác nhận gửi kết quả, trạng thái ACK/đang chờ.
- **MOB-18 [P0] Sửa điểm/vị trí nâng cao**: chỉ người có quyền; hiển thị trước/sau, yêu cầu lý do và ghi audit, không cộng/trừ bừa để sửa lịch sử.
- **MOB-19 [P1]**: Tình huống VĐV vắng mặt, chấn thương, bỏ cuộc, xử thua/forfeit, tạm dừng do sân/thiết bị; cần workflow an toàn, chi tiết xử thua phải theo điều lệ/luật.
- **MOB-20 [CẦN CHỐT]**: Ký xác nhận điện tử/QR, yêu cầu chụp ảnh bảng điểm, giọng đọc điểm, rung/âm thanh, chế độ sáng tối — chưa được yêu cầu như chức năng P0.

---

## 9. LUẬT TÍNH ĐIỂM SIDE-OUT ĐÁNH ĐÔI — NỀN TẢNG BẮT BUỘC

> **Nguồn chuẩn:** USA Pickleball Official Rulebook 2026 (xem liên kết tại §18). Luật này áp dụng cho đôi nam, đôi nữ và đôi nam nữ. Nếu điều lệ giải có biến thể, phải cấu hình riêng và hiển thị/ghi nhận rõ ràng.

### 9.1. Cấu hình và mặc định

| Thuộc tính | Mặc định/chuẩn | Trạng thái |
|---|---|---|
| Hình thức tính điểm | Side-out, chỉ đội đang giao thắng pha mới cộng 1 | **[ĐÃ CHỐT]** |
| Điểm thắng ván | 11 | **[ĐÃ CHỐT]**, được tùy chỉnh |
| Mục tiêu thường gặp | 11/15/21 | **[ĐỊNH HƯỚNG]** cấu hình |
| Điều kiện thắng ván | Đạt mục tiêu và hơn ít nhất 2 điểm | Luật USA Pickleball mặc định |
| Số ván | 1 game hoặc Best of 3; Best of 5 là cấu hình mở rộng | **[CẦN CHỐT]** những format phải dùng ngay |
| Đội giao đầu mỗi ván | Bắt đầu câu hô `0–0–2` | Luật chuẩn; **không bắt đầu `0–0–1`** |
| S1 thua pha | Chuyển quyền giao sang S2 cùng đội, không cộng điểm | Luật chuẩn |
| S2 thua pha | Side-out sang đối thủ S1, không cộng điểm | Luật chuẩn |
| Timeout tiêu chuẩn 11/15 | 2 lần mỗi đội **mỗi game**, tối đa 60 giây/lần | Luật chuẩn |
| Timeout tiêu chuẩn 21 | 3 lần mỗi đội **mỗi game**, tối đa 60 giây/lần | Luật chuẩn |
| Nghỉ giữa ván | Tối đa 2 phút | Luật chuẩn |
| Đổi sân giữa ván | Trận một ván hoặc **ván quyết định/tie-breaker**: mốc 6 (11), 8 (15), 11 (21) | Luật USA Pickleball 2026 |
| Đổi sân giữa các ván | Đổi đầu sân và quyền giao đầu ván theo quy định trận nhiều ván | Luật chuẩn; tham chiếu nguồn |
| Thắng cách biệt 1 | **Không phải mặc định USA Pickleball** | Chỉ nếu chủ giải chấp thuận điều lệ riêng |

**Cảnh báo chống hiểu sai:** Mốc đổi sân 6 không được kích hoạt ở mọi ván 11 điểm của một trận Best of 3. Trong trận nhiều ván, mốc giữa ván chỉ áp dụng với ván quyết định theo luật chuẩn. Ngoại lệ liên quan ván đầu bị xử thua do đến muộn phải được xử lý theo điều lệ/law, không tự động đổi giữa ván quyết định đó.

### 9.2. Ý nghĩa câu hô điểm

- `A – B – S`: A = **điểm đội đang giao**, B = **điểm đội đang đỡ**, S = số thứ tự lượt giao 1 hoặc 2 của đội giao.
- Không phải lúc nào A cũng là “đội A” cố định trên UI. Khi Side-out, hai số đầu đổi theo đội vừa nhận giao.
- Server state phải lưu **team ID, player ID và server ordinal**, không suy chỉ từ chuỗi câu hô điểm.

### 9.3. Bảng chuyển trạng thái bắt buộc

| Trạng thái trước pha | Đội thắng pha | Điểm sau pha | Quyền giao/ô sau pha |
|---|---|---|---|
| Đội X đang S1 | X | X + 1 | Vẫn người giao đó S1; người giao đổi ô trái/phải |
| Đội X đang S2 | X | X + 1 | Vẫn người giao đó S2; người giao đổi ô trái/phải |
| Đội X đang S1 | Y | Không đổi | Đồng đội của S1 trở thành S2, đứng ô hợp lệ tương ứng, không đổi ô chỉ vì chuyển lượt |
| Đội X đang S2 | Y | Không đổi | Side-out sang Y; người ở ô phải hợp lệ của Y giao đầu ở S1 |
| **Đội giao đầu game ở S2** | Đối thủ thắng pha | Không đổi | **Side-out ngay**; không quay về S1 đội giao đầu |
| Replay hợp lệ | Không tính thắng pha | Không đổi | Giữ nguyên quyền giao/trạng thái trước pha |

### 9.4. Quy tắc vị trí người giao/đỡ

- Mỗi đội ghi lại **starting server** của ván. Khi điểm **đội đó là 0 hoặc số chẵn**, starting server nằm ở **ô phải hợp lệ**; khi điểm lẻ, ở **ô trái hợp lệ**. Đồng đội ở ô còn lại.
- Sau khi đội giao ghi điểm, **hai người đội giao đổi ô hợp lệ**; đội đỡ **không đổi ô chỉ vì đối thủ có điểm**.
- Khi S1 thua pha → S2, đồng đội giao từ **ô hợp lệ đang đứng**, không tự cho hai người đổi ô.
- Khi Side-out, đội nhận giao bắt đầu bằng người **đang ở ô phải hợp lệ**; người ấy được tính S1 của lượt giao này.
- Người đỡ đúng là người đứng ở **ô chéo sân tương ứng với ô phát bóng** theo quy ước bên sân; UI phải kiểm tra theo cả hai nửa sân và hướng nhìn.
- Trong pha bóng sau giao/đỡ, người chơi có thể di chuyển chiến thuật; **không biến sơ đồ ô hợp lệ thành bộ theo dõi GPS/vị trí thực**.
- Đổi nửa sân vì kết thúc game/mốc đổi sân **không tự đổi danh tính server/receiver** ngoài những thay đổi hợp lệ do bắt đầu game mới.

### 9.5. Một kịch bản mẫu chuẩn (fixture giải thích)

Đội A = Minh + Long; đội B = Hải + Hùng. Starting server A là Minh, B là Hải; A giao đầu game, hai starting server ở ô phải khi 0–0.

| Bước | Đội thắng pha | Câu hô **trước pha kế tiếp** | Người giao kế tiếp | Lý do |
|---|---|---|---|---|
| Bắt đầu | — | 0–0–2 | Minh (A) | Ngoại lệ đầu game S2 |
| 1 | A | 1–0–2 | Minh (A) | A +1, Minh đổi ô |
| 2 | B | 0–1–1 | Hải (B) | Side-out từ A sang B |
| 3 | B | 1–1–1 | Hải (B) | B +1, Hải đổi ô |
| 4 | A | 1–1–2 | Hùng (B) | B từ S1 sang S2 |
| 5 | A | 1–1–1 | Long (A) | Side-out sang A; Long ở ô phải hợp lệ |
| 6 | A | 2–1–1 | Long (A) | A +1, Long đổi ô |

Đây là kịch bản kiểm thử logic; không phải mã nguồn. Mỗi bước phải đối chiếu thêm vị trí đỡ bóng và ô hợp lệ của cả bốn người.

### 9.6. Time-out chuẩn

- **SCR-01 [P0]**: Mỗi đội có số timeout **theo từng game**; game 11/15 = 2, game 21 = 3.
- **SCR-02 [P0]**: Cho phép ghi nhận đội yêu cầu giữa các pha trước lần giao tiếp theo; không tự trừ nếu yêu cầu chưa hợp lệ.
- **SCR-03 [P0]**: Đếm tối đa 60 giây, thông báo 15 giây cuối, kết thúc/tiếp tục do trọng tài xác nhận.
- **SCR-04 [P0]**: Time-out tiêu chuẩn tách khỏi time-out đổi sân, trọng tài, y tế hoặc thiết bị; không trừ lẫn lượt.
- **SCR-05 [P0]**: Khi không còn lượt time-out tiêu chuẩn, không cho sử dụng tiếp như bình thường; bất thường/vi phạm xử lý theo luật và thẩm quyền.
- **SCR-06 [P1]**: Quy trình timeout tiêu chuẩn trong khoảng nghỉ giữa hai ván theo luật 2026, nếu cần vận hành giải chính thức tuyệt đối.

### 9.7. Đổi đầu sân

- **SCR-07 [P0]**: Nhắc đổi đầu sân sau game trong trận nhiều game.
- **SCR-08 [P0]**: Nhắc khi đội **đầu tiên** đạt 6/8/11 tùy game 11/15/21 **trong trận một game hoặc game quyết định**, không nhắc lại ở cùng game.
- **SCR-09 [P0]**: Chỉ chuyển nửa sân vật lý khi trọng tài xác nhận đã đổi; lưu sự kiện thời điểm xác nhận.
- **SCR-10 [P0]**: Đổi sân giữa game không đổi người đang giao và không sửa tỷ số.
- **SCR-11 [P0]**: Nếu quên đổi đúng mốc, cho phép thực hiện khi nhận ra, giữ nguyên tỷ số/lượt giao; có audit.
- **SCR-12 [P0]**: Giới hạn nghỉ đổi sân giữa game 60 giây; nghỉ giữa hai game tối đa 2 phút (cần tính theo luật/điều lệ thực tế).

### 9.8. Điều kiện kết thúc

- **SCR-13 [P0]**: Chỉ kết thúc game khi một đội đạt ngưỡng và cách biệt ít nhất 2 theo mode mặc định; ví dụ 10–10 → 11–10 **chưa xong**, 12–10 **xong**.
- **SCR-14 [P0]**: Match kết thúc khi đội đạt số game thắng theo thể thức đã cấu hình; không gửi lại trận về trạng thái “đang đấu” nếu không qua quyền sửa/mở lại.
- **SCR-15 [P0]**: Khi game kết thúc, không nhận thêm một sự kiện `RALLY_WON` vào cùng game; có workflow chuyển sang game kế tiếp.
- **SCR-16 [P0]**: Biến thể thắng cách biệt 1, ngưỡng trần điểm hoặc luật Rally không tự động bật.

---

## 10. OFFLINE-FIRST, ĐỒNG BỘ VÀ GIẢI QUYẾT XUNG ĐỘT

### 10.1. Quy trình ghi nhận sự kiện [P0]

**SYNC-01**: Khi trọng tài nhập một pha, ứng dụng tính kết quả tại chỗ rồi ghi **giao dịch bền vững trên SQLite** gồm sự kiện, trạng thái/snapshot liên quan và hàng đợi gửi. Chỉ hiển thị “đã lưu cục bộ” sau khi giao dịch thành công.

**SYNC-02**: Mất Internet, mất Wi-Fi hoặc server local tắt **không được khóa nút chấm điểm** nếu trận đã được tải đủ dữ liệu và người dùng có quyền offline hợp lệ.

**SYNC-03**: Mỗi sự kiện có ID duy nhất, `matchId`, `deviceId`/người tạo, sequence number tăng dần trong luồng trận, base server revision, loại, payload và thông tin thời gian. Không suy thời gian chuẩn từ đồng hồ thiết bị như thứ tự duy nhất.

**SYNC-04**: Gửi sự kiện theo đúng thứ tự (hoặc server tái sắp đúng theo sequence), chống trùng bằng **idempotency**; gửi lại nhiều lần không được cộng điểm nhiều lần.

**SYNC-05**: Backend kiểm tra quyền chấm hợp lệ, match revision, tính hợp lệ của chuyển trạng thái, đủ/sai sequence rồi ACK rõ event đã nhận/chưa nhận/từ chối/xung đột.

**SYNC-06**: Sau ACK, Mobile đánh dấu đã đồng bộ; dữ liệu còn chờ không mất khi ứng dụng bị đóng, thiết bị restart hoặc mạng chập chờn.

**SYNC-07**: Retry có backoff, tự đồng bộ khi kết nối khôi phục; không yêu cầu trọng tài thao tác gửi lại thủ công như luồng chính.

**SYNC-08**: Reconnect phải có cơ chế tải snapshot/revision chính thức và đối soát queue; Web Dashboard chỉ hiển thị **trạng thái đã xác nhận phía server**.

**SYNC-09**: Không áp dụng `last write wins`/ghi đè dữ liệu mới nhất khi hai bản lịch sử xung đột. Phải giữ bằng chứng cả hai phía và yêu cầu người có quyền đối soát.

**SYNC-10**: `MATCH_FINISHED_LOCAL` + còn event chờ ≠ `MATCH_CONFIRMED_SERVER`. Không cho kết quả chờ làm nguồn xếp hạng/nhánh tự động.

### 10.2. Quyền ghi duy nhất (single writer) [P0]

- **SYNC-11**: Tại một thời điểm, **một thiết bị/trọng tài chính** có quyền sinh chuỗi sự kiện chấm điểm của một trận.
- **SYNC-12**: Bàn giao trọng tài/đổi thiết bị phải có giao thức chuyển quyền rõ ràng và revision; không để hai thiết bị cùng nhập điểm và tự hòa giải bằng ghi đè.
- **SYNC-13**: Nếu admin cưỡng chế bàn giao khi máy cũ đang offline: đánh dấu phiên cũ có nguy cơ xung đột; không chấp nhận tùy tiện sự kiện từ cả hai nguồn sau khi cùng nhập.
- **SYNC-14**: Nếu mất hẳn thiết bị chưa kịp đồng bộ thì server chỉ biết dữ liệu đã ACK; **không được hứa khôi phục các điểm chưa gửi trên máy đã mất/hỏng**. Cần quy trình đối soát với biên bản/nguồn xác thực khác.

### 10.3. Audit, Undo và sửa điểm [P0]

- **SYNC-15**: Event log điểm là chuỗi sự kiện có thể tái dựng trạng thái; có snapshot để mở trận nhanh. Không cần áp dụng Event Sourcing cho toàn bộ CRUD quản lý giải.
- **SYNC-16**: Undo/sửa đã được server nhận phải tạo sự kiện bù/correction có tham chiếu lịch sử, không xóa dấu vết.
- **SYNC-17**: Admin sửa dữ liệu khi trọng tài offline → khi hai bên nối lại, phát hiện revision conflict và xử lý thủ công, không âm thầm thắng một phía.
- **SYNC-18**: Các thao tác mở khóa/sửa trận sau khi đã đi tiếp phải xem ảnh hưởng đến trận phụ thuộc và lưu audit/approval.

### 10.4. Tình huống phải kiểm thử [P0]

1. Mất mạng từ 4–3, chấm tới 9–6, server còn 4–3 và báo dữ liệu cũ; khôi phục mạng → server xử lý đủ lịch sử và lên 9–6 **sau ACK**.
2. Cùng một event gửi lại 2–10 lần → chỉ ghi một lần.
3. Gửi sai thứ tự → không áp dụng sai trạng thái; yêu cầu bổ sung sequence thiếu.
4. Tắt app/tắt điện thoại giữa trận → khôi phục từ SQLite cả điểm, server, receiver, vị trí, timeout và queue.
5. Undo đã chấm offline, rồi đồng bộ → final state và audit đúng.
6. Admin và trọng tài offline sửa cùng revision → vào trạng thái tranh chấp, không last-write-wins.
7. Đổi trọng tài/đổi thiết bị giữa trận → chỉ một phiên quyền ghi hợp lệ.
8. Server có sự kiện trận hoàn thành nhưng có pending/unresolved conflict → không chuyển nhánh sớm.
9. Bật/tắt Wi-Fi liên tục và WebSocket mất/khôi phục → dữ liệu cuối cùng nhất quán.

---

## 11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH

- **RES-01 [P0]**: Điểm từng pha chỉ cập nhật tiến trình trận; **kết thúc trận cục bộ** và **chốt kết quả chính thức** là hai sự kiện khác nhau.
- **RES-02 [P0]**: Khi trọng tài kết thúc trận, ứng dụng hiển thị toàn bộ tỷ số ván, đội thắng, số ván thắng và yêu cầu xác nhận.
- **RES-03 [P0]**: Backend kiểm tra tính nhất quán của event log, điểm từng game, điều kiện kết thúc và quyền xác nhận trước khi chấp nhận kết quả.
- **RES-04 [P0]**: Khi kết quả đã chính thức: cập nhật bảng xếp hạng vòng bảng hoặc slot thắng/thua của nhánh, sau đó cập nhật những trận kế tiếp **nếu trạng thái của chúng cho phép**.
- **RES-05 [P0]**: Nếu sửa kết quả vòng trước và trận sau đã bắt đầu/hoàn tất → **không tự cascade**; hiển thị ảnh hưởng và đưa vào workflow can thiệp thủ công.
- **RES-06 [P0]**: Không cho cùng một kết quả “được xác nhận” hai lần dẫn đến nhân đôi điểm xếp hạng hoặc nhiều lần đi tiếp.
- **RES-07 [CẦN CHỐT]**: Có yêu cầu chữ ký VĐV, người điều hành duyệt tay sau trọng tài, hay trọng tài chốt là đủ — chưa xác định.

---

## 12. API, BACKEND VÀ REALTIME

- **API-01 [P0]**: Một FastAPI backend phục vụ cả Web Admin và Mobile; quản lý xác thực, phân quyền, CRUD nghiệp vụ, Match Engine, Sync Engine và dashboard realtime.
- **API-02 [P0]**: REST/JSON cho CRUD, phân công, trạng thái, xác nhận; WebSocket cho sự kiện cập nhật Dashboard. Giao thức chi tiết và endpoints **chưa chốt**.
- **API-03 [P0]**: Backend là nơi duy nhất quyết định kết quả chính thức, version và quyền ghi.
- **API-04 [P0]**: Realtime không được phát nội dung chưa được server kiểm chứng là trạng thái chính thức; có thể dùng trạng thái `pending` được gắn nhãn rõ nếu muốn hiển thị tiến độ đồng bộ.
- **API-05 [P0]**: Có version API và hợp đồng dữ liệu thống nhất giữa TypeScript và Dart; kiểm thử tương thích trước khi nâng phiên bản.
- **API-06 [P0]**: Backend chống truy cập trận không được phân công, sửa điểm trái phép, replay request, race condition và event trùng.
- **API-07 [P0]**: Cấu trúc Modular Monolith gồm Tournament, Teams, Groups, Brackets, Scheduling, Referees, Match, Scoring, Sync, Auth, Audit và Dashboard.
- **API-08 [P1]**: Monitoring lỗi, tình trạng database, thời điểm đồng bộ, event backlog và audit truy cập.
- **API-09 [LATER]**: Redis, message broker, Kubernetes, Microservices — **chưa cần** ở giai đoạn local.

---

## 13. TRIỂN KHAI LOCAL — KHÔNG PHÁT SINH PHÍ

### 13.1. Ràng buộc đã chốt

- **LOC-01 [ĐÃ CHỐT]**: Toàn bộ Web Admin, Backend, PostgreSQL, công cụ develop/test chạy **trên laptop Windows hiện có**.
- **LOC-02 [ĐÃ CHỐT]**: Ưu tiên **0đ phí phần mềm/dịch vụ thuê bao bắt buộc**: nguồn mở, miễn phí, tự host, không yêu cầu card thanh toán, không trial, không dịch vụ có hạn mức dẫn tới phát sinh phí.
- **LOC-03 [ĐÃ CHỐT]**: **Chưa thuê server/VPS, chưa mua domain, chưa đưa lên cloud**. Các hạng mục này chỉ được xem xét sau.
- **LOC-04 [ĐÃ CHỐT]**: Giai đoạn đầu thử nghiệm Android trước; dùng Flutter để giữ khả năng hỗ trợ iOS về sau.
- **LOC-05 [ĐỊNH HƯỚNG]**: Ưu tiên chạy trực tiếp Node.js, Python, PostgreSQL trên Windows; Docker có thể là tùy chọn chứ không thành phụ thuộc bắt buộc.

### 13.2. Kiến trúc kết nối LAN

- Web Admin: truy cập trình duyệt trên laptop hoặc thiết bị cùng Wi-Fi nội bộ.
- Backend: nghe trên địa chỉ mạng LAN khi thử nghiệm bằng điện thoại, không chỉ `localhost`.
- Mobile: gọi API/WebSocket đến IP máy chủ nội bộ được cấu hình cho môi trường local.
- PostgreSQL: chỉ để backend truy cập; không mở trực tiếp cho điện thoại.
- Laptop không được sleep/tắt trong khi chạy server thử nghiệm; Windows Firewall phải cho phép cổng cần thiết, Wi-Fi không có AP/client isolation.
- Dùng biến môi trường/cấu hình **không hard-code IP** trong mã nguồn để sau đổi qua VPS không sửa nghiệp vụ.
- Nếu laptop tắt/mất điện: Mobile vẫn chấm offline khi có dữ liệu đầy đủ; Web Admin không hoạt động và không có realtime cho tới khi máy chủ khôi phục.

### 13.3. Giới hạn được công nhận

- **0đ** là **phí giấy phép phần mềm, cloud và phí thuê server bắt buộc ở local**, không bao gồm điện, mạng, phần cứng, thời gian phát triển hoặc sửa chữa.
- Phát triển Flutter trên Windows/Android được; **build/ký/phát hành iOS yêu cầu macOS/Xcode hợp lệ**. Nếu phát hành App Store sau này có thể phát sinh phí Apple Developer; không mua trong giai đoạn đầu.
- Truy cập ngoài LAN (trọng tài ở sân khác mạng laptop) **chưa phải yêu cầu P0**; không tự mở router/port internet gây rủi ro bảo mật.
- Local có thể dùng HTTP/WS trong LAN thử nghiệm có kiểm soát khi nền tảng cho phép; khi triển khai Internet/production phải dùng HTTPS/WSS, xác thực và cấu hình an toàn. Không coi HTTP LAN là bảo mật production.

---

## 14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ

| ID | Mức | Yêu cầu |
|---|---|---|
| NFR-01 | P0 | Trọng tài không phải đợi mạng để phản hồi một thao tác chấm điểm đã ghi cục bộ thành công |
| NFR-02 | P0 | Dữ liệu sự kiện không mất khi app đóng bất ngờ nếu giao dịch SQLite đã hoàn tất |
| NFR-03 | P0 | Backend/Web hồi phục đúng state sau reconnect, không tự đặt scoreboard offline thành live |
| NFR-04 | P0 | Ứng dụng phục vụ thao tác bàn tay thực tế ngoài sân: tương phản rõ, chữ tên đọc được, nút đủ lớn, không cuộn khi nhập điểm ở thiết bị mục tiêu |
| NFR-05 | P0 | Dữ liệu VĐV tiếng Việt Unicode, tránh mất dấu/đổi tên do chuẩn hóa sai |
| NFR-06 | P0 | Tách quyền dữ liệu giữa các giải/trận; xác thực API và quyền ghi event |
| NFR-07 | P0 | Không để nhiều trình chấm độc lập ghi cùng một trận hợp lệ tại một thời điểm |
| NFR-08 | P0 | Có audit thay đổi quan trọng, backup database local và quy trình kiểm tra khôi phục |
| NFR-09 | P0 | Có test bằng cùng fixture cho Dart và Python với mọi chuyển trạng thái Side-out |
| NFR-10 | P0 | Không phụ thuộc nhà cung cấp dịch vụ có thu phí/hạn mức miễn phí để core chạy trong LAN |
| NFR-11 | P1 | Logs có khả năng tra cứu khi gặp mất sync/sai điểm hoặc từ chối sự kiện |
| NFR-12 | CẦN CHỐT | Số trận/sân/thiết bị đồng thời cần đảm bảo, SLA độ trễ, mục tiêu hiệu năng, kích thước màn hình tối thiểu — **chưa có số liệu chốt** |
| NFR-13 | CẦN CHỐT | Thời gian lưu lịch sử, chính sách xóa dữ liệu, backup sang ổ thứ hai và mã hóa local — chưa có chính sách |

---

## 15. TIÊU CHÍ NGHIỆM THU MẪU (ACCEPTANCE CRITERIA)

Các tiêu chí sau cần trở thành ca test khi lên kế hoạch. Đây là điều kiện hành vi, **không phải chỉ screenshot**.

### AC-GRP — Điều hành

- **AC-01**: Tạo một giải nhiều nội dung; đội tham gia nội dung A không tự xuất hiện nhầm vào nội dung B.
- **AC-02**: Tạo bảng 5 đội có chính xác 10 trận, mỗi cặp gặp đúng một lần, không trùng trận.
- **AC-03**: Sinh thứ tự tránh hai trận liên tiếp nếu có lời giải; trường hợp không có lời giải hiển thị cảnh báo rõ.
- **AC-04**: Sau khi tất cả trận vòng bảng đã chính thức, xếp hạng và nhánh đi tiếp cập nhật đúng theo tiêu chí đã cấu hình.
- **AC-05**: Sửa một slot nhánh trước khóa có audit; sửa sau khi trận phụ thuộc bắt đầu không tự ghi đè tên đội đang thi đấu.
- **AC-06**: Trọng tài được gán hai trận trùng giờ được cảnh báo trước khi hoàn tất phân công.

### AC-MOB — Setup & UX

- **AC-07**: Không thể bắt trận khi chưa có 4 VĐV hợp lệ và setup cần thiết, trừ workflow ngoại lệ được cấp quyền.
- **AC-08**: Từ màn hình đang chấm, trọng tài nhìn thấy tên cả 4 người, đội đang giao, đúng người phát, đúng người đỡ, ô hợp lệ và câu hô điểm.
- **AC-09**: Chọn đội thắng pha **một lần** thì state tính điểm/đổi server thay đổi đúng, không cần bấm thêm nút `Side-out` thông thường.
- **AC-10**: Flip View không làm thay đổi tỷ số, quyền giao, starting server hoặc trận trên server.
- **AC-11**: Đổi đầu sân chỉ xảy ra khi xác nhận đã đổi thực tế; người giao và tỷ số không đổi chỉ vì đổi sân.

### AC-SCR — Side-out

- **AC-12**: Mở game 0–0–2; đội giao đầu thua pha → đối thủ nhận giao S1 ngay.
- **AC-13**: Đội đang S1 thua pha → S2 của cùng đội, không ai được cộng điểm.
- **AC-14**: Đội đang S2 thua pha → Side-out, đội mới bắt đầu S1 ở ô phải hợp lệ, không cộng điểm.
- **AC-15**: Đội giao thắng nhiều pha liên tiếp → tăng đúng điểm, vẫn cùng người giao, đổi ô sau mỗi điểm.
- **AC-16**: Sau nhiều Side-out, S1 có thể là VĐV khác với S1 ở lượt trước; không gắn S1 cố định theo người.
- **AC-17**: 10–10 → 11–10 chưa kết thúc; 12–10 kết thúc game 11 điểm thắng cách biệt 2.
- **AC-18**: Game 11/15 có 2 timeout/đội; game 21 có 3; thời gian 60 giây; không trừ timeout đổi sân vào quota tiêu chuẩn.
- **AC-19**: Single game 11: tới 6 nhắc đổi sân một lần; game quyết định Best of 3 cũng vậy; game 1/2 của Best of 3 không nhắc ở mốc 6 theo chuẩn.
- **AC-20**: Undo/Replay khôi phục chính xác bốn vị trí hợp lệ, receiver, server, S1/S2 và điểm; Undo không xóa audit đã đồng bộ.

### AC-SYNC — Realtime/offline

- **AC-21**: Mất mạng ít nhất vài pha liên tiếp, mọi lần bấm đều được lưu SQLite và điểm trên Mobile tiếp tục đúng.
- **AC-22**: Dashboard đang offline chỉ hiển thị điểm cuối cùng server xác nhận cùng dấu hiệu stale; không suy đoán điểm Mobile.
- **AC-23**: Khi reconnect, số event đồng bộ chính xác và ACK rõ ràng; gửi lại không tạo event trùng/điểm trùng.
- **AC-24**: App bị đóng/mở lại vẫn phục hồi đúng đầy đủ match state và những event pending.
- **AC-25**: Hai thiết bị tranh quyền ghi cùng trận không thể cùng được coi là nguồn chính thức; xung đột phải chặn ghi đè tự động.
- **AC-26**: Kết thúc offline nhưng chưa đồng bộ → không có kết quả chính thức/không tự điền nhánh; sau sync và xác nhận hợp lệ → cập nhật một lần.

### AC-LOCAL — Điều kiện chạy không phí

- **AC-27**: Laptop Windows chạy được Web Admin, FastAPI, PostgreSQL và thử Android qua LAN mà không cần cloud/Internet trong các luồng cơ bản.
- **AC-28**: Có cách cấu hình IP/port môi trường khác nhau không sửa hard-code nghiệp vụ.
- **AC-29**: Không có dependency bắt buộc vào Firebase, Supabase Cloud, hosting, Maps, email/SMS gateway trả phí, AI API trả phí hoặc Apple Developer ở giai đoạn local.

---

## 16. PHÂN BIỆT P0 / P1 / LATER ĐỂ TRÁNH PHÌNH PHẠM VI

### P0 — Phải thiết kế để chạy được một giải đánh đôi trọn vẹn

- Web Admin tạo giải/nội dung, VĐV, đội, sân, bảng và lịch cơ bản.
- Vòng tròn, xếp hạng theo điều lệ được xác nhận, nhánh knockout + nguồn đội đi tiếp; chỉnh thủ công có kiểm soát.
- Gán trọng tài, nhiệm vụ Mobile, setup đủ 4 VĐV, tung xu/chọn quyền/chọn sân/vị trí.
- Mobile sơ đồ sân đầy đủ 4 VĐV và phát/đỡ, Side-out, 0–0–2, S1/S2, timeout tiêu chuẩn, đổi sân, Undo, Replay, kết thúc trận.
- Local SQLite, queue bền vững, Python kiểm chứng, chống trùng, chống xung đột.
- Dashboard trong Admin realtime; xác nhận kết quả và cập nhật bảng/nhánh.
- Triển khai/kiểm thử trên laptop Windows không thuê server.
- Web Admin (gồm Dashboard) và Mobile có tiếng Việt/tiếng Anh; mặc định tiếng Việt; Mobile sử dụng ngôn ngữ đã đóng gói khi offline.
- Người điều hành có thể điều chỉnh thủ công trong khi giải đang diễn ra theo quyền, revision, đánh giá ảnh hưởng và lịch sử; không khóa toàn giải chỉ vì trạng thái RUNNING.
- Có quy trình cài đặt môi trường miễn phí, chạy/dừng, chẩn đoán LAN, backup/restore và hướng dẫn sử dụng theo vai trò.
- Có quy tắc cấu trúc, contract, convention, thẻ task và cổng kiểm tra bắt buộc để giao việc cho model năng lực thấp.

### P1 — Ưu tiên sau khi luồng P0 ổn định

- Import VĐV hàng loạt, chi tiết vai trò trưởng trọng tài và nhiều giải.
- Thuật toán xếp lịch/phân trọng tài thông minh hơn, cảnh báo vận hành nâng cao.
- Workflow sâu cho bỏ cuộc/chấn thương/xử thua, tích hợp đầy đủ các tình huống đặc biệt của luật 2026.
- Số liệu hoạt động/audit/đối soát nâng cao, xuất báo cáo nếu được duyệt.

### LATER — Chỉ cân nhắc khi được yêu cầu

- Rally Scoring hoặc loại hình thi đấu đơn; Swiss/Double Elimination phức tạp.
- Python OR-Tools tối ưu đa ràng buộc hoàn chỉnh.
- Nhiều server đồng thời, Redis/Kafka, horizontal scaling, cloud/VPS production.
- Nhiều giải vận hành đồng thời ở quy mô lớn, nếu chưa có nhu cầu định lượng.

---

## 17. NGOÀI PHẠM VI (KHÔNG TỰ THÊM)

- **Không Live Score public**, không trang dành cho khán giả, không scoreboard TV riêng; chỉ có Dashboard của người điều hành trong Web Admin.
- Không livestream, video, camera AI, ghi hình/nhận dạng VĐV, tracking vật lý theo thời gian thực.
- Không đăng ký giải trực tuyến cho người tham gia, thanh toán lệ phí, tài trợ, bán vé, marketplace, mạng xã hội hoặc hệ thống bình chọn.
- Không tích hợp DUPR/điểm xếp hạng bên ngoài trong P0.
- Không thiết kế app dành cho VĐV/khán giả trong P0.
- Không bắt buộc QR check-in, chữ ký điện tử, âm thanh, SMS, email hay push notification bên thứ ba.
- Không bắt buộc chạy backend trên cloud, thuê VPS, domain hoặc public Internet trong giai đoạn hiện tại.
- Không viết Web Admin bằng Flutter; không tạo source `dashboard/` độc lập.
- Không yêu cầu build/test iOS trên Windows; phát hành App Store tính sau.
- Không ép dùng Docker, microservices, message broker, Kubernetes hoặc kiến trúc cloud phức tạp.
- Không tự bật kiểu scoring thứ hai; không chốt thuật toán Lucky Loser/tie-break khi thiếu điều lệ.

---

## 18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT

| ID | Cần xác nhận | Vì sao ảnh hưởng |
|---|---|---|
| OPEN-01 | Luật scoring thứ hai sau dòng `2,` trước đó là gì, hay không có? | Không được tự thêm Rally Scoring |
| OPEN-02 | Thể thức ván P0: 1 game/Best of 3/Best of 5; game 11/15/21 cho từng nội dung | Config/engine/test |
| OPEN-03 | Có cho thắng cách biệt 1 theo điều lệ địa phương, ngưỡng trần điểm không? | Khác luật USA Pickleball mặc định |
| OPEN-04 | Quy trình chính thức xác nhận kết quả: trọng tài một bước hay BTC duyệt hai bước? | Khóa nhánh và audit |
| OPEN-05 | Thứ tự tie-break bảng đấu, quy định đồng hạng, Lucky Loser, loại trực tiếp/Play-off/BYE | Xếp hạng và nhánh |
| OPEN-06 | Có bắt buộc giữ đội cùng bảng cách nhau đến chung kết ở mọi giải không? | Tính khả thi sơ đồ nhánh |
| OPEN-07 | Điều lệ thay người, bỏ cuộc, trận xử thua, thay đội giữa vòng | Các ngoại lệ liên kết dữ liệu |
| OPEN-08 | Số sân, trọng tài, trận đang chấm đồng thời; độ trễ kỳ vọng | NFR/thiết kế thử tải |
| OPEN-09 | Thiết bị Android mục tiêu, kích thước màn hình, chính sách Landscape cố định | UX responsive |
| OPEN-10 | Web Admin React+Vite/FastAPI/Drift/etc. là stack cuối cùng hay có thay thế? | Những mục này phần lớn là đề xuất kỹ thuật đã được tiếp nhận, chưa được user xác nhận từng package |
| OPEN-11 | Có sử dụng ứng dụng iOS để vận hành trước khi có macOS/Xcode không? | Khả năng build và phân phối |
| OPEN-12 | Có yêu cầu Mobile dùng ngoài cùng một LAN và khả năng truy cập từ xa khi laptop ở nhà không? | Nếu có, cần thiết kế bảo mật/mạng riêng; **chưa thuộc P0** |
| OPEN-13 | Lưu giữ sự kiện/backup bao lâu; sao lưu ra đâu? | Vận hành và khôi phục |
| OPEN-14 | Tự động phân lịch mức nào ở P0 so với P1; thời gian nghỉ tối thiểu | Phạm vi solver |
| OPEN-15 | Chi tiết phê duyệt sửa điểm/Undo sau trận, bản ghi biên bản, cần chữ ký hay không | Workflow trọng tài/Admin |
| OPEN-16 | Thời hạn quyền chấm offline; xử lý phiên API hết hạn; ai được cưỡng chế bàn giao/correction và quyền can thiệp offline | Không được khóa chấm chỉ vì mất mạng, cũng không tự cấp quyền vô hạn hoặc cho ghi chính thức từ phiên đã thu hồi |

**Làm rõ v1.1:** OPEN-15 bao gồm Undo qua lần đổi đầu sân thực tế, timeout, hết game/hết match và kết quả đã chính thức. OPEN-04/15 vẫn giữ trạng thái cần chốt dù người dùng đã yêu cầu cho phép chỉnh thủ công khi giải chạy. OPEN-01 không chặn P0 Side-out; OPEN-11/12 không tự trở thành yêu cầu iOS trước macOS hoặc Internet ngoài LAN. OPEN-10 chưa được tự đóng chỉ vì plan đã liệt kê baseline kỹ thuật.

**Nếu model khác lập kế hoạch mà cần giả định về OPEN-xx:** phải ghi nó là **giả định chờ duyệt**, lựa chọn có thể đảo ngược, không âm thầm biến thành requirement đã chốt.

---

## 19. CHỈ DẪN CHO MODEL THẤP HƠN KHI ĐỌC FILE NÀY

Mục tiêu của model tiếp theo là **lập kế hoạch triển khai theo yêu cầu hiện có**, không thiết kế lại sản phẩm. Hãy tuân thủ:

1. Bắt đầu từ các mục **[ĐÃ CHỐT]**, không bỏ qua offline, câu hô điểm, vị trí bốn người, S1/S2 và nhánh tự động.
2. Đặt các thành phần trong cùng **Monorepo 3 source chạy chính**: `mobile/` (Flutter), `web-admin/` (React gồm Dashboard), `backend/` (FastAPI Python). Những folder hỗ trợ không tính là app mới.
3. Toàn bộ **chạy trên laptop Windows trong LAN**; không gán task thuê cloud/VPS/domain/thanh toán.
4. Chia việc theo tính phụ thuộc thực sự: data model/contract/quy tắc trận → client → offline/sync → realtime/nhánh; không để offline thành sửa chữa chắp vá cuối dự án.
5. Mọi kết quả từ Python Scoring Engine và Dart Engine phải có **fixture chung** và acceptance test.
6. Mọi tính năng web chỉ phục vụ điều hành; **Dashboard không có repo/web riêng**.
7. Ghi task với mã yêu cầu (`ADM-xx`, `GROUP-xx`, `UX-xx`, `SCR-xx`, `SYNC-xx`, `AC-xx`) và điều kiện hoàn thành kiểm chứng được.
8. Nêu các `OPEN-xx` đúng nguyên trạng, không tự đưa quyết định ngầm vào code hoặc plan.
9. Phân biệt rõ P0, P1, LATER, NGOÀI PHẠM VI. Không phát triển P1/LATER khi chưa được duyệt phạm vi.
10. Khi có mâu thuẫn giữa tóm tắt của người khác và **yêu cầu chốt trong tài liệu này**, ưu tiên điều đã chốt; nếu vấn đề liên quan luật phải đối chiếu nguồn USA Pickleball 2026.

---

## 20. NGUỒN THAM KHẢO & PHẠM VI TIN CẬY

**Luật chính thức (nguồn ưu tiên):**

- USA Pickleball — 2026 Official Rulebook: https://usapickleball.org/rules/
- Bản đọc công khai 2026, có Section 4 (Point Scoring), Section 5 (Player Positions and Serving Sequence), Section 6 (Calling the Score), Section 17 (Referee Responsibilities), Section 21 (Time-Outs and Breaks): https://fliphtml5.com/cksih/USAP-Official-Rulebook/
- Tóm tắt luật của USA Pickleball: https://usapickleball.org/rules/summary/

**Tham khảo sản phẩm cạnh tranh, không coi là đặc tả bắt buộc:**

- PickRef: https://www.pickref.com/
- Những ý tưởng về luồng setup/trọng tài có thể học hỏi nhưng không sao chép thiết kế, logic chưa kiểm chứng hoặc phụ thuộc API/website PickRef.

**Lưu ý pháp lý:** Tài liệu này là bản **diễn giải yêu cầu phần mềm**, không chép nguyên văn quyển luật. Nếu làm giải yêu cầu tuân thủ chính thức, đối chiếu bản Rulebook hiện hành vào thời điểm tổ chức.

---

## 21. DANH SÁCH CẤM NHẦM LẪN — CHECKLIST CUỐI

- [ ] Dashboard **nằm trong Web Admin**, cùng `web-admin/`, chỉ dành cho điều hành.
- [ ] Flutter **chỉ dành cho Mobile trọng tài**, web dùng React.
- [ ] Backend Python, ưu tiên FastAPI; database server PostgreSQL; offline SQLite.
- [ ] Chạy local Windows/LAN, chưa thuê server, chưa dùng dịch vụ trả phí.
- [ ] Mobile offline chấm được; Dashboard offline chỉ biết điểm server đã nhận.
- [ ] Tính điểm **Side-out đánh đôi**, không Rally trong P0.
- [ ] `0–0–2` đầu **mỗi game**; `S1/S2` không cố định theo VĐV.
- [ ] Sơ đồ sân **4 người**, thấy người phát, người đỡ, ô hợp lệ và hướng giao.
- [ ] Chỉ 2 nút chính **đội thắng pha bóng**, không phải nút cộng điểm trực tiếp.
- [ ] Time-out: game 11/15 = 2 × 60s/đội; game 21 = 3 × 60s/đội.
- [ ] Đổi sân giữa ván chỉ theo luật single-game/tie-breaker; không mặc định ở mọi game.
- [ ] Undo/correction không xóa mất lịch sử đã chính thức.
- [ ] Kết quả chưa ACK/chưa xác nhận **không** được dùng để auto chuyển nhánh.
- [ ] Nhánh và xếp hạng hỗ trợ chỉnh tay có quyền, audit và chống cascade sai.
- [ ] Quy tắc Lucky Loser, tie-break, phê duyệt cuối, scoring thứ hai **vẫn chờ quyết định**.
- [ ] Việt/Anh trên Web Admin và Mobile; mặc định Việt; đổi ngôn ngữ không đổi dữ liệu trận.
- [ ] Nhất quán chính thức và độ mới dữ liệu offline được phân biệt; không hứa mọi màn hình bằng nhau khi mất mạng.
- [ ] RUNNING không khóa toàn giải; can thiệp theo từng đối tượng, quyền và trạng thái ảnh hưởng.
- [ ] Có cài đặt môi trường, hướng dẫn sử dụng, backup/restore và ràng buộc thực thi có thể kiểm chứng.

---

## 22. ĐA NGÔN NGỮ — BỔ SUNG ĐÃ CHỐT [P0]

Yêu cầu trực tiếp của người dùng: hỗ trợ tiếng Việt và tiếng Anh, mặc định tiếng Việt. Phạm vi gồm Web Admin, Dashboard bên trong Web Admin và Mobile Referee.

| ID | Yêu cầu |
|---|---|
| I18N-01 | Hỗ trợ `vi` và `en`; lần đầu hoặc chưa có lựa chọn được lưu phải mở tiếng Việt, không tự lấy tiếng Anh từ hệ điều hành làm mặc định. |
| I18N-02 | Cho phép đổi ngôn ngữ và ghi nhớ lựa chọn trên thiết bị; chưa yêu cầu đồng bộ lựa chọn giữa mọi thiết bị. |
| I18N-03 | Mobile đóng gói đủ bản dịch để setup/chấm điểm/xác nhận/hiển thị lỗi khi offline; không gọi dịch vụ dịch thuật hoặc CDN. |
| I18N-04 | Đổi ngôn ngữ không reset màn chấm, điểm, người giao/đỡ, lượt giao, timer, quyền ghi hoặc queue. |
| I18N-05 | Không tự dịch tên VĐV, đội, giải và nội dung người dùng nhập; bảo toàn Unicode tiếng Việt. |
| I18N-06 | Cả hai ngôn ngữ phải đáp ứng UX bốn VĐV/nút chấm/không cuộn trên thiết bị mục tiêu được duyệt. |
| I18N-07 | Enum, event type, error code, ID và giá trị nghiệp vụ độc lập với chuỗi dịch. Hai ứng dụng thống nhất thuật ngữ nghiệp vụ; ngày giờ được định dạng theo locale và timezone đã cấu hình, không đổi timestamp gốc. |
| I18N-08 | Có kiểm tra khóa dịch thiếu, placeholder sai, chuỗi giao diện chưa được bản địa hóa; fallback tiếng Việt để tránh hỏng màn hình nhưng fallback không thay thế điều kiện đủ bản dịch khi nghiệm thu. |

---

## 23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]

**Thống nhất dữ liệu** nghĩa là có một lịch sử chính thức được backend công nhận, các bên dùng cùng định danh/đặc tả và hội tụ về lịch sử đó sau đồng bộ hợp lệ. Khi offline, local có thể mới hơn server; phải thể hiện rõ pending/stale/conflict, không tuyên bố nhất quán tức thời giữa các máy mất liên lạc.

| ID | Yêu cầu |
|---|---|
| CONS-01 | Web, Mobile và backend tham chiếu cùng thực thể bằng cùng ID ổn định; dữ liệu không giao thoa sai giải/nội dung. |
| CONS-02 | Điểm, người giao/đỡ, đội thắng, standing và slot đã phân giải có nguồn tính toán xác định; không để từng màn hình tự lưu và chỉnh một bản nghiệp vụ riêng. |
| CONS-03 | Một thao tác gửi lại không tạo nhiều hiệu lực; một ID sự kiện không được ứng với hai nội dung khác nhau. |
| CONS-04 | Trong mỗi database, các ghi thuộc cùng quyết định phải nguyên tử. Không suy diễn có một transaction chung xuyên SQLite và PostgreSQL; liên kết hai bên bằng ACK/idempotency/đối soát. |
| CONS-05 | Khi sync thành công và không còn tranh chấp, Mobile và các projection được cập nhật phải hội tụ về lịch sử server chấp nhận. Không xóa pending để giả tạo trạng thái đã sync. |
| CONS-06 | Khi xung đột, giữ lịch sử hai phía, đánh dấu phạm vi bị ảnh hưởng và yêu cầu người có quyền đối soát; không last-write-wins. |
| CONS-07 | Result, standing và slot resolution có phiên bản nguồn để phát hiện dữ liệu cũ, invalidated hoặc phụ thuộc chưa được giải quyết. |
| CONS-08 | Thông báo realtime chỉ phát sau commit; mất ACK/thông báo hoặc restart không được làm nhân đôi hiệu lực hay mất cập nhật vĩnh viễn. |
| CONS-09 | Python/Dart tuân cùng đặc tả và fixture đã duyệt; snapshot là bộ tăng tốc và phải có cách xác minh/tái dựng từ nguồn hợp lệ. |

---

## 24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]

**ĐÃ CHỐT:** Người điều hành được cấp quyền tương ứng có thể điều chỉnh khi giải đang chạy. Không khóa toàn bộ giải vì trạng thái RUNNING. Việc can thiệp vẫn phải bảo vệ tính nhất quán, luật đã áp dụng và lịch sử trận.

| ID | Yêu cầu |
|---|---|
| OPS-01 | Xét quyền sửa theo đối tượng/trường/trạng thái trận hoặc nguồn phụ thuộc; không dùng một cờ RUNNING để chặn mọi sửa đổi. |
| OPS-02 | Sửa nhạy cảm có lý do, actor, trước/sau, revision, thời điểm và audit; ghi dữ liệu cũ thay vì xóa dấu vết. |
| OPS-03 | Các can thiệp vào điểm/setup/quyền ghi đi qua một luồng nghiệp vụ trận; Admin không trở thành nguồn chấm song song với trọng tài. |
| OPS-04 | Can thiệp khi thiết bị offline phải thu hồi/chuyển phiên quyền ghi khi thay nền chấm điểm, đánh dấu cần đối soát; không hứa thiết bị offline nhận lệnh tức thì. |
| OPS-05 | Quyết định thủ công được phân biệt với giá trị tự động. Tự động hóa không âm thầm ghi đè quyết định tay; nguồn thay đổi phải làm rõ hiệu lực và yêu cầu review khi cần. |
| OPS-06 | Can thiệp chỉ khóa/đánh dấu phạm vi bị ảnh hưởng; trận độc lập vẫn vận hành. |
| OPS-07 | Sửa lịch/sân/phân công của trận chưa bắt đầu phải kiểm tra xung đột. Đổi sân hoặc trọng tài của trận đang đấu đi qua quy trình xác nhận thực tế/bàn giao. |
| OPS-08 | Đổi luật ở cấp nội dung không sửa snapshot trận đã bắt đầu. Đội hình/nguồn slot của trận đã được cấp quyền chấm offline cũng không được thay âm thầm; phải xem ảnh hưởng gói đã cấp. |
| OPS-09 | Sửa điểm/vị trí/kết quả dùng correction có quyền và preview. Khi nguồn thay đổi ảnh hưởng trận đã khóa/đang chơi/đã xong thì chặn cascade tự động và chuyển xử lý can thiệp. |
| OPS-10 | Trước khi áp dụng phải kiểm tra lại revision và trạng thái liên quan; preview cũ không còn hợp lệ khi dữ liệu đã đổi. Chỉ hiển thị hoàn tất sau commit, thông báo bên liên quan khi kết nối cho phép. |

Chi tiết người duyệt, giới hạn Undo và biện pháp giải quyết trận phụ thuộc đã chơi vẫn theo OPEN-04/07/15/16; yêu cầu điều chỉnh thủ công không tự cho phép thay người, sửa luật hoặc xóa kết quả tùy ý.

---

## 25. CÀI ĐẶT MÔI TRƯỜNG VÀ HƯỚNG DẪN SỬ DỤNG [P0]

### 25.1. Môi trường

| ID | Yêu cầu |
|---|---|
| ENV-01 | Có hướng dẫn cài mới trên Windows cho Git, Python, Node.js, PostgreSQL, Flutter/Dart, Android Studio/SDK và các phụ thuộc thực sự cần thiết; chỉ nguồn chính thức và công cụ miễn phí. |
| ENV-02 | Có bước kiểm tra tương thích rồi khóa exact version của toolchain/dependency; không dùng `latest` làm baseline tái lập. Không tự chọn major mới/preview/RC khi chưa kiểm chứng. |
| ENV-03 | Phân biệt cài công cụ hệ thống, khôi phục dependency dự án và chạy ứng dụng. Script không tự cài phần mềm/cấu hình Windows ngoài phạm vi đã được phép. |
| ENV-04 | Có hướng dẫn cấu hình biến môi trường, database role, migration, tạo tài khoản Admin đầu tiên, chạy/dừng/chẩn đoán. Không có mật khẩu mặc định công khai hoặc secret trong Git/tài liệu/log. |
| ENV-05 | Có cấu hình tách dữ liệu dev, test và giải vận hành; chạy test/seed không được xóa hoặc ghi nhầm database giải thật. |
| ENV-06 | Có hướng dẫn LAN: IP/port cấu hình, Firewall tối thiểu, Wi-Fi isolation, Android kết nối laptop. Không tắt toàn bộ Firewall hoặc mở PostgreSQL ra điện thoại/Internet. |
| ENV-07 | Có bước build/cài Android local và kiểm tra trên thiết bị thật; không yêu cầu build iOS bằng Windows. HTTP/cleartext thử nghiệm chỉ giới hạn cấu hình local được phép. |
| ENV-08 | Có cách chạy phục vụ giải bằng bản build ổn định; không coi hot reload/dev server là cấu hình vận hành mặc định. |
| ENV-09 | Sau khi cài/cache/build đủ, các luồng P0 cơ bản chạy LAN không cần Internet. Tài nguyên giao diện/bản dịch không phụ thuộc CDN/SaaS. Tải công cụ/dependency lần đầu có thể cần Internet. |
| ENV-10 | Có backup và kiểm tra restore vào database riêng, không ghi đè database đang vận hành; kiểm chứng dữ liệu, tài khoản, event, kết quả, audit và đồng bộ sau khôi phục. |
| ENV-11 | Có checklist trước/trong/sau ngày thi đấu; laptop nguồn điện/sleep, Wi-Fi, trạng thái server, điện thoại và điểm đồng bộ. |
| ENV-12 | Lệnh/script được ghi là dự kiến cho đến khi được triển khai và chạy kiểm chứng; không tuyên bố môi trường đã cài hoặc lệnh đã chạy chỉ từ tài liệu. |

### 25.2. Hướng dẫn theo vai trò

| ID | Yêu cầu |
|---|---|
| DOC-01 | Có hướng dẫn cài đặt/lập trình viên độc lập với hướng dẫn người điều hành và trọng tài; chỉ dẫn rõ đối tượng đọc. |
| DOC-02 | Hướng dẫn Admin: đăng nhập, cấu hình ngôn ngữ, tạo giải/nội dung/điều lệ, VĐV/đội/sân, bảng, nhánh, lịch, trọng tài, Dashboard, chốt/sửa kết quả và kết thúc giải. |
| DOC-03 | Hướng dẫn trọng tài: đăng nhập/cấu hình server, tải nhiệm vụ, kiểm tra offline-ready, điểm danh/tung xu/setup, sơ đồ sân, thắng pha, Replay/Undo/timeout/đổi sân, chuyển game, gửi kết quả, ACK và bàn giao. |
| DOC-04 | Có hướng dẫn sửa thủ công khi RUNNING: quyền, lý do, preview ảnh hưởng, revision conflict, thiết bị offline và trận phụ thuộc đã bắt đầu. |
| DOC-05 | Có xử lý lỗi thường gặp: không thấy server, session hết hạn, mất mạng, chưa đủ dữ liệu, queue không hết, conflict, mất thiết bị, ứng dụng/laptop restart; nêu dữ liệu nào đã/chưa an toàn. |
| DOC-06 | Có hướng dẫn backup/restore/sự cố sau restore, phân biệt ACK từng được phát với dữ liệu còn trong bản backup; không xóa queue hoặc phát lại mù để chữa lỗi. |
| DOC-07 | Hướng dẫn đổi Việt/Anh và thuật ngữ nghiệp vụ nhất quán; mô tả thao tác phải khớp UI của phiên bản phát hành. Chưa yêu cầu hai bộ tài liệu dịch đầy đủ riêng biệt. |
| DOC-08 | Tài liệu phát hành ghi phiên bản, prerequisites, bước làm, kết quả mong đợi và cách nhận biết lỗi; được đi qua bằng tài khoản đúng vai trò và thiết bị mục tiêu. |

---

## 26. QUY TRÌNH THỰC THI TINH GỌN [P0]

| ID | Yêu cầu |
|---|---|
| EXEC-01 | Đọc state và phần requirement/plan/contract/fixture/source thực sự liên quan; dùng lại ngữ cảnh còn đúng, không đọc lại toàn repo/tài liệu cho mỗi task. Có tài liệu không tự cấp quyền triển khai. |
| EXEC-02 | Task có ID/mục tiêu, dependency/quyết định cần, phạm vi file, mức rủi ro/ảnh hưởng trực tiếp, kiểm tra, điều kiện hoàn thành và kết quả thật. Chỉ tách khi khác mục tiêu/dependency/rủi ro/quyền; không cần reviewer/chữ ký/fingerprint mọi file. |
| EXEC-03 | Cấu trúc thư mục, chiều phụ thuộc và quyền sở hữu module được khóa theo baseline. Không tự thêm app/dashboard public, stack, scoring hoặc dịch vụ ngoài phạm vi. |
| EXEC-04 | Không sửa contract, fixture chuẩn, migration đã áp dụng, baseline hoặc policy để làm test xanh. Thay đổi các phần đó phải được giao rõ và kiểm thử theo ảnh hưởng; không tạo cổng review độc lập. |
| EXEC-05 | Điểm chưa rõ phải ghi bằng ID quyết định; chỉ dừng phần phụ thuộc, không tự phát minh điều lệ hoặc mặc định che lỗi. |
| EXEC-06 | Tài liệu/UI/config cục bộ kiểm phần đổi; chức năng thường build/typecheck và chạy thử luồng chính/lỗi đầu vào. Tính điểm/sync/quyền/migration kiểm thử tích hợp sâu và kịch bản thực tế. Không viết unit test mới hoặc target coverage; báo đúng phần đạt/chưa kiểm tra, build không chứng minh mọi hành vi đúng. |
| EXEC-07 | Không ghi secret/dữ liệu giải thật vào fixture, log hoặc Git; không chạy thao tác phá dữ liệu để sửa lỗi. |
| EXEC-08 | Thực thi theo dependency graph; chỉ song song task có contract ổn định và phạm vi ghi không xung đột. |
| EXEC-09 | Dùng công cụ build/compiler/analyzer/smoke và kiểm thử tích hợp hiện có cho phần liên quan. Không tạo checker/chương trình kiểm chứng riêng thay unit test, không viết unit test mới hoặc cài framework test. Test cũ hữu ích có thể tái dùng; validator nghiệp vụ vẫn cần hiện thực; không báo PASS khi chưa kiểm tra hoặc còn lỗi bắt buộc. |
| EXEC-10 | Không tạo review độc lập, agent reviewer, chữ ký hoặc vòng duyệt riêng. Người thực hiện tự đối chiếu contract/nguồn luật và báo bằng chứng; tính điểm/ownership/sync/RBAC/migration/correction/cascade kiểm thử sâu. Quyết định nghiệp vụ còn mở vẫn do người dùng chốt. |


Dùng công cụ ổn định đã có; tái sử dụng bằng chứng còn áp dụng; chỉ checkpoint ở đầu/cuối task, mốc lớn có thể tiếp tục độc lập, trước thao tác dài/rủi ro và khi dừng/chuyển phiên. Gộp báo cáo routine. Giữ yêu cầu dừng trước download, không tự update/upgrade và dừng hỏi khi xử lý issue thất bại. SDK/runtime/môi trường và thư viện nặng phải do người dùng tải/cài thủ công; gom tên/phiên bản/nguồn/vị trí lưu và lệnh một lượt, chờ xác nhận hoàn tất rồi tiếp tục. Dùng cache trước; không bootstrap/postinstall/build âm thầm tải thêm hoặc đổi phiên bản để chữa lỗi. Quy trình chi tiết ở plan mục 8/13/15–18.

---

## 27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1

| ID | Điều kiện nghiệm thu | Truy vết |
|---|---|---|
| AC-30 | Cài mới Web/Mobile đều mở tiếng Việt; chọn tiếng Anh, đóng/mở lại giữ lựa chọn. | I18N-01/02 |
| AC-31 | Mobile dùng đủ Việt/Anh khi offline; đổi ngôn ngữ giữa trận không đổi toàn bộ domain state, timer và queue. | I18N-03/04 |
| AC-32 | Bản dịch đủ khóa/placeholder; tên tiếng Việt nguyên dấu; hai locale đạt layout thiết bị mục tiêu. | I18N-05..08 |
| AC-33 | Gửi lại event, mất ACK và restart không nhân đôi hiệu lực; Web/Mobile hội tụ sau sync hợp lệ. | CONS-01..09 |
| AC-34 | Hai người cùng sửa một revision nhận conflict có thể xử lý; không ghi đè âm thầm. | CONS-06, OPS-10 |
| AC-35 | Giải RUNNING đổi lịch một trận chưa bắt đầu; các trận đang chấm độc lập không bị khóa/reset. | OPS-01/06/07 |
| AC-36 | Đổi luật nội dung không đổi snapshot trận đã bắt đầu; gói offline đã cấp được bảo vệ/thu hồi đúng. | OPS-08, DATA-03 |
| AC-37 | Tự động hóa chạy lại không ghi đè quyết định tay; nguồn thay đổi hiển thị cần review khi quyết định hết hiệu lực. | OPS-05 |
| AC-38 | Admin can thiệp lúc trọng tài offline; khi reconnect không ghi đè correction, giữ đủ lịch sử để đối soát. | OPS-03/04/09 |
| AC-39 | Sửa kết quả nguồn đồng thời bắt đầu trận phụ thuộc không thay đội âm thầm giữa trận. | OPS-09/10, RES-05 |
| AC-40 | Người thực hiện đi theo hướng dẫn cài mới Windows và đạt kiểm tra toolchain/migration/đăng nhập/Android LAN. | ENV-01..07 |
| AC-41 | Bản build vận hành chạy luồng P0 LAN khi ngắt Internet, không có dependency CDN/SaaS bắt buộc. | ENV-08/09, LOC |
| AC-42 | Quy trình chạy/dừng/chẩn đoán không ảnh hưởng process/database ngoài dự án; dev/test không chạm dữ liệu giải thật. | ENV-03..05/11/12 |
| AC-43 | Tạo backup và restore vào database riêng, kiểm tra dữ liệu/lịch sử/quyền; có đối soát mobile sau restore. | ENV-10, DOC-06 |
| AC-44 | Người điều hành theo hướng dẫn hoàn tất hành trình tạo giải tới chốt kết quả và sửa tay có kiểm soát. | DOC-01/02/04/07/08 |
| AC-45 | Trọng tài theo hướng dẫn hoàn tất setup/chấm offline/phục hồi/sync/gửi kết quả/bàn giao. | DOC-03/05/07/08 |
| AC-46 | Task đủ dependency/quyết định, trong phạm vi quyền và đạt kiểm tra theo rủi ro; không sửa fixture trái phép, không yêu cầu checker hoặc review độc lập mới. | EXEC-01..10 |
| AC-47 | Schema/generated contract, boundaries, translation và parity liên quan được kiểm bằng công cụ/framework hiện có, có kết quả rõ; không tạo checker riêng hoặc chạy mọi gate sau sửa nhỏ. | API-05, EXEC-03/04/09 |

---

## 28. NHẬT KÝ CẬP NHẬT VÀ CÁCH THAM CHIẾU

- **v1.0:** Giữ nội dung nghiệp vụ gốc tại các mục 0–21, chỉ sửa metadata/quyền tạo tài liệu và bổ sung tham chiếu cần thiết.
- **v1.1:** Bổ sung mục 22–27 theo yêu cầu trực tiếp của người dùng; thêm OPEN-16 và các làm rõ liên quan. Không đánh dấu các OPEN còn lại là đã được duyệt.
- **Nguồn yêu cầu:** File này. **Thiết kế/contract dự kiến/thứ tự task/cài đặt/hướng dẫn vận hành:** [plan.md](plan.md).
- Việc tạo hai tài liệu không đồng nghĩa ứng dụng, script, test, môi trường hoặc tài liệu phát hành tương lai đã tồn tại. Các artifact đó chỉ được tạo khi task triển khai tương ứng được giao.

**Kết thúc requirement v1.1.**
