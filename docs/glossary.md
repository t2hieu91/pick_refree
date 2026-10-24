# Thuật ngữ nghiệp vụ và đồng bộ

Phạm vi T-07, definition2; nguồn: [requirement](../requirement.md) DATA/CONS/OPS/SYNC/RES và [plan](../plan.md) §3–5, §11–12. Đây là cách đọc thống nhất baseline thiết kế, chưa phải schema/API hay bằng chứng chức năng đã chạy. Enum, event và mã lỗi bên dưới là tên thiết kế của plan; T-08 khóa wire contract. Không dịch ID/enum theo ngôn ngữ giao diện.

Xem [ma trận trạng thái](state-transitions.md) và [ownership/thứ tự khóa](ownership-locking.md). Các tài liệu này không thay requirement/plan hoặc tự phê duyệt policy.

## Đối tượng và nguồn dữ liệu

| Thuật ngữ | Nghĩa và ranh giới |
|---|---|
| Tournament | Giải; scope quyền, sân dùng chung và journal thông báo. RUNNING không khóa mọi chỉnh sửa. |
| Division | Nội dung thi đấu thuộc giải. Không gọi là Event để tránh nhầm MatchEvent. |
| Player | Một con người có stable ID, tên Unicode không unique; có thể dự nhiều nội dung. |
| TeamRegistration | Một đôi đăng ký trong một Division, đúng hai Player khác nhau. Sửa hồ sơ hiện tại không sửa đội hình lịch sử. |
| Group / GroupMembership | Bảng và thành viên thuộc cùng Division; pairing có generation riêng. |
| Match | Trận có hai đối thủ; planning có thể chưa rõ đội, nhưng checkout/start cần nguồn đã phân giải, đủ bốn Player không trùng. |
| ParticipantsSnapshot / RulesSnapshot | Đội hình/luật theo phiên bản đã freeze; không đọc cấu hình cha hiện tại để viết lại trận cũ. |
| GameSetup | Lựa chọn hợp lệ cho từng game như starting server, đầu sân, điểm danh/toss; được ghi bằng hành động trên manifest, không sửa manifest. |
| OfflineExecutionManifest | Gói frozen đầu vào, membership/source revisions, luật và setup constraints gắn trận/phiên bản. Checkout bảo vệ đầu vào từ trước khi server nhận START. |
| RefereeAssignment | Phân công; không tự cấp writer ownership hoặc quyền start offline. |
| WriterOwnership | Một writer actor/device/epoch được server công nhận cho trận. Không được cấp lại chỉ vì mất heartbeat. |
| OfflineGrant | Quyền server cấp gắn generation, actor/device, trận, manifest, epoch, capability và anchor. Khác API session; grant_id là tham chiếu, không phải secret. |
| SETUP_ONLY / EXECUTE_MATCH | Quyền chuẩn bị / quyền start và chấm đã giữ tài nguyên. Cache để xem khác cả hai. |
| ScheduleEntry | Lịch dự kiến: sân, thứ tự hoặc time window; không chứng minh sân đang rảnh. |
| ResourceReservation | Giữ quyền thực thi hiện tại cho sân, bốn Player và trọng tài trước khi cấp EXECUTE_MATCH. Mỗi tài nguyên tối đa một reservation thực thi hoạt động. |
| CourtOccupancy | Sân đang bị chiếm thực tế theo start/pause/finish/relocation hợp lệ. Pause, mất heartbeat, quá giờ dự kiến không tự giải phóng. |
| MatchResultVersion | Phiên bản kết quả chính thức; chỉ một phiên bản hiệu lực. Local finish, submit và ACK không phải official confirmation. |
| StandingProjection | Thống kê/xếp hạng từ kết quả CONFIRMED hiệu lực và policy version. Chưa đủ policy/nguồn thì chưa có rank dùng để đi tiếp. |
| StandingDecision / slot override | Quyết định tay lưu riêng giá trị tự động, actor/reason/source versions; nguồn đổi thì NEEDS_REVIEW, không tự xóa/ghi đè. |
| BracketSlot / SlotResolution | Nguồn đội có kiểu trong DAG và kết quả phân giải kèm provenance; team ID, không tên, nối các trận. |
| BYE | Nguồn miễn đấu theo allocation/policy đã duyệt; khác null/unknown slot, không dựng trận ảo kết quả 0–0. |

## Lịch sử, ACK và phiên bản

| Thuật ngữ | Nghĩa duy nhất |
|---|---|
| Candidate / CandidateEvidence | Thao tác bất biến do thiết bị tạo/gửi, chưa mặc nhiên được accepted. Nhiều nhánh có thể dự kiến cùng sequence; giữ evidence cả hai. |
| AcceptedMatchEvent / accepted stream | Lịch sử server đã kiểm chứng; append-only, unique event_id và vị trí match_id + event_seq. |
| event_seq | Số liên tục toàn trận, không reset qua game/epoch/reconnect. Candidate offline mang vị trí dự kiến, chưa chiếm chỗ chính thức. |
| match_revision | Phiên bản nền thực thi do server commit; tăng một lần mỗi transaction thay nền. Batch nhiều event có thể chỉ tăng một revision. |
| row_revision | Optimistic concurrency cho CRUD cụ thể; sửa tên/ghi chú không mặc nhiên đổi nền scoring. |
| writer_epoch | Thế hệ quyền ghi server cấp; barrier khi đổi owner hoặc người ngoài owner thay nền scoring. Epoch mới tiếp tục accepted sequence. |
| manifest_revision | Phiên bản frozen manifest; không thay bằng cấu hình Division/Team hiện tại khi replay. |
| ruleset_version / engine_spec_version | Phiên bản luật snapshot / đặc tả chuyển state; phải tương thích để replay, không nâng âm thầm giữa trận. |
| result_version | Chuỗi xác nhận/correction kết quả; không xóa phiên bản trước. |
| standing_revision / bracket_revision / schedule_revision | Phiên bản của từng projection/cấu trúc/lịch; không thay thế nhau hoặc match_revision. |
| source_dependencies | Danh sách stable ID + exact revision tạo ra standing/slot/quyết định; nguồn đổi phải đánh giá lại hiệu lực. |
| recovery_generation | Thế hệ server sau restore có đối soát; restart bình thường không đổi. Không so revision giữa hai generation để chọn bản thắng. |
| SyncReceipt / ACK | Bằng chứng event từng commit với fingerprint, seq, epoch/generation/revision chấp nhận. HTTP200 không tự ACK mọi candidate. |
| Anchor | Cặp head event_seq/match_revision đã nhận thật qua receipt/snapshot hợp lệ và lưu local. Không tăng theo mỗi pha offline hoặc lấy revision trong thông báo lỗi làm anchor. |
| Creation anchor / upload anchor | Creation anchor thuộc candidate bất biến; upload anchor thuộc body transport, có thể đổi sau lưu ACK thật mà không sửa candidate. |
| event_id / request_id | event_id định danh nội dung thao tác bất biến; request_id gắn một body upload bất biến. Retry đúng body giữ ID; đổi batch/anchor tạo request_id mới, giữ event_id. |
| Scoring segment / seal | Đoạn chấm; SUBMIT_RESULT seal đoạn cũ. Control/audit sau seal vẫn được; scoring tiếp cần correction có quyền và segment mới. |
| Barrier | Control event cùng transaction đổi nền/epoch/grant; không phải sửa scoreboard qua một đường phụ. |
| Local outbox | Hàng đợi candidate bền vững ở SQLite, cùng transaction state/event/counter. ACK mới cho bỏ khỏi hàng chờ gửi, không xóa lịch sử. |
| NotificationOutbox / journal | Bản ghi thay đổi server cùng commit nghiệp vụ; phát sau commit, at-least-once. Notification không thực hiện lại nghiệp vụ. |
| stream_id / realtime_cursor | Danh tính luồng và vị trí journal scoped theo thứ tự commit; khác event_seq/match_revision. BIGSERIAL/MAX(id) riêng lẻ không bảo đảm thứ tự commit. |
| Snapshot | Cache có version/head/nguồn, phải xác minh hoặc rebuild từ lịch sử hợp lệ; không thay accepted log. |
| Replay | Tái dựng bằng engine từ log. REPLAY_RECORDED là đánh lại một pha ngoài sân, không đồng nghĩa replay log. |

UTC timestamp dùng audit/timer, không chọn lịch sử thắng. `RIGHT/LEFT` theo đội nhìn lưới, `END_A/END_B` theo đầu sân vật lý; view rotation chỉ đổi cách vẽ, không tạo MatchEvent hoặc đổi server/receiver.

## Trạng thái chưa quyết định và phạm vi chưa triển khai

[Decision ledger](decisions/ledger.json) ghi OPEN-10 APPROVED theo [xác nhận stack](decisions/DEC-OPEN10-20261022.md). Những nhận xét “OPEN-10 chưa chốt” trong đoạn thiết kế cũ phải đọc cùng quyết định mới hơn; không suy rằng mọi policy nghiệp vụ đã được duyệt.

OPEN-02/03 chặn profile format/biến thể; OPEN-04 chặn người/quy trình official-confirm; OPEN-05/06 chặn tie/selection/BYE/mẫu nhánh và ràng buộc cùng bảng; OPEN-07 chặn ngoại lệ thay người/bỏ cuộc/xử thua. OPEN-13 chặn retention/đích backup/xóa tự động; OPEN-14 chặn cam kết thời gian nghỉ/tối ưu; OPEN-15 chặn Undo/correction qua ranh giới và lựa chọn A/B khi có protected descendant; OPEN-16 chặn expiry/offline authority/forced handover cuối cùng. Tài liệu chỉ mô tả guard và dữ liệu cần giữ, không bật đáp án mặc định.

OPEN-01 không cho thêm scoring thứ hai; OPEN-08/09 còn chặn nghiệm thu tải/thiết bị; OPEN-11/12 không mở rộng P0 sang iOS/ngoài LAN. Không có quyết định mới nào trong T-07. Contract typed/export là T-08, fixture là T-09, schema/transaction hiện thực từ T-10 và các task chức năng liên quan.
