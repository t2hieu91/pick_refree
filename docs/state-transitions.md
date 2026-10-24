# Ma trận trạng thái

Nguồn: [plan](../plan.md) §4, §11.3–12, §12.B–I; [requirement](../requirement.md) DATA/CONS/OPS/SYNC/RES. T-07 là đặc tả tham chiếu, chưa có transition handler, schema hay runtime proof. Tên enum/event/error theo baseline của plan, chưa khóa wire contract T-08. Actor “có quyền” luôn phải qua Auth kiểm scope phía server; không tự cấp quyền cho Admin để vượt OPEN-04/15/16.

Thuật ngữ ở [glossary](glossary.md); mỗi mutation và boundary ở [ownership/locking](ownership-locking.md). Không suy từ một trạng thái sang trạng thái khác chiều.

## Các chiều độc lập

| Chiều | Giá trị thiết kế | Chủ dữ liệu |
|---|---|---|
| Tournament lifecycle | DRAFT, PREPARING, RUNNING, COMPLETED | Tournaments |
| Match lifecycle | NOT_STARTED, IN_PROGRESS, FINISHED | Matches qua engine/accepted stream; Mobile có bản dự kiến |
| Game phase | SETUP, READY, PLAYING, FINISHED | Engine theo game |
| Interruption | NONE, PAUSED, TIMEOUT, CHANGE_ENDS_PENDING, BETWEEN_GAMES | Matches/engine; độc lập lifecycle |
| Device sync | SYNCED, PENDING, SYNCING, CONFLICT | SQLite/application worker từng thiết bị |
| Result | NONE, SUBMITTED, AWAITING_APPROVAL, CONFIRMED, CORRECTION_REQUIRED | Results server; local pending riêng |
| Ownership | UNASSIGNED, OWNED, REVOKED, HANDOVER_REVIEW | Matches application, theo actor/device/epoch |
| Checkout protection | NOT_CHECKED_OUT, CHECKED_OUT, RELEASED | Matches server; không đồng nghĩa execution capability |
| Capability | SETUP_ONLY, EXECUTE_MATCH | Grant server; cache xem không có capability |
| Dependency | CURRENT, UNRESOLVED, INVALIDATED, CONFLICT | Competitions/Results, theo source revisions |
| Business conflict | CLEAR, REVIEW_REQUIRED | Server trong phạm vi bị ảnh hưởng |
| Dashboard freshness | CONNECTING, LIVE, STALE, RECONCILING | Dashboard/cache, tách Web–Backend và Mobile–Backend |
| Candidate intake | RECEIVED, ACCEPTED, DUPLICATE, REJECTED, REVIEW_REQUIRED | Sync evidence; không thay accepted history |

Tournament chuyển giai đoạn do Tournaments kiểm quyền/revision và dữ liệu bắt buộc theo chức năng được giao; T-07 không tự thêm auto-complete, auto-reopen hoặc một danh sách điều lệ mới để đủ “ready”. RUNNING vẫn cho C1–C4 khi guard theo đối tượng cho phép.

## Transition nghiệp vụ

Các hàng dưới có điều kiện chung: actor xác thực/đúng scope, version tương thích, dữ liệu stable ID đúng tournament/division; command nhạy cảm có expected revisions và idempotency/reason theo loại. Lỗi thì không ghi nửa quyết định. Tên hành động mô tả hành vi; không phải endpoint mới.

| Trước → sau / hành động | Actor và dữ liệu bắt buộc | Guard, event và hiệu lực | Lỗi, queue và phần giữ nguyên |
|---|---|---|---|
| Chưa checkout → CHECKED_OUT + OWNED; SETUP_ONLY hoặc EXECUTE_MATCH phù hợp | Trọng tài/thiết bị được cấp quyền; manifest/source/rule revisions, snapshot, grant/epoch/generation | Hai đội rõ, bốn Player hợp lệ, nguồn không dispute, luật đủ. Freeze manifest trong transaction; EXECUTE_MATCH chỉ sau giữ tài nguyên. | MATCH_NOT_OFFLINE_READY, FORBIDDEN, POLICY_NOT_CONFIGURED hoặc REVISION_CONFLICT; cache xem không nâng quyền, không tạo pending scoring. |
| SETUP_ONLY → EXECUTE_MATCH | Owner dừng tạo command, ACK hết setup; command ID, manifest/grant/epoch/head/revision hiện tại | Recheck setup/nguồn, giữ reservation sân/bốn Player/referee; barrier tăng epoch, revoke grant cũ và cấp snapshot/grant mới cùng commit. Local lưu response rồi mới mở START. | Thiếu ACK, stale hoặc tài nguyên bận: rollback nâng quyền, giữ SETUP_ONLY và queue/evidence. Mất response retry cùng command/tra receipt, không START bằng grant cũ. |
| Game SETUP → READY | Owner; điểm danh và lựa chọn setup từng game hợp lệ | Engine/application kiểm đủ setup theo manifest; ghi hành động setup, không rewrite manifest. | VALIDATION_FAILED/INVALID_TRANSITION; không tự chọn starting server/đầu sân, state cũ giữ nguyên. |
| NOT_STARTED/READY → IN_PROGRESS/PLAYING | Owner EXECUTE_MATCH; GameSetup đã xác nhận | GAME_STARTED theo contract; kiểm grant/manifest/reservation và nguồn bảo vệ. Local ghi event/state/queue/counter nguyên tử rồi mới báo lưu. | MATCH_NOT_OFFLINE_READY, OWNERSHIP_REVOKED, INVALID_TRANSITION; không suy quyền từ assignment hoặc download. |
| PLAYING → state kế / game FINISHED / match FINISHED | Owner; RALLY_WON(winning team ID), rules snapshot | Engine quyết định điểm, quyền giao/đỡ/vị trí và kết thúc; game/match finish là dẫn xuất. Chỉ serving team tăng điểm thông thường; không nhận rally khi đã finished hoặc interruption không cho phép. | INVALID_TRANSITION; không ghi event giả +1 hoặc finish độc lập mâu thuẫn. Lỗi commit local không báo đã lưu. |
| Game trước FINISHED → game sau SETUP/READY/PLAYING | Owner; setup hợp lệ game kế và rule snapshot | Theo format đã duyệt, ghi setup/start game tiếp; event_seq tiếp tục, không reset; BETWEEN_GAMES khác match FINISHED. | POLICY_NOT_CONFIGURED/INVALID_TRANSITION; không tự chọn Bo3/Bo5 hoặc replay game đã kết thúc. |
| Interruption NONE ↔ TIMEOUT/PAUSED; CHANGE_ENDS_PENDING → xác nhận | Owner hoặc can thiệp có quyền; team/type/reason, thời gian tường minh và xác nhận thực tế | TIMEOUT_STARTED/ENDED, PAUSE_STARTED/ENDED, END_CHANGE_CONFIRMED theo engine. Timer chỉ nhắc khi hết; đổi đầu sân khác flip UI. Pause vẫn giữ reservation/occupancy nếu chưa explicit release. | INVALID_TRANSITION/VALIDATION_FAILED; không tự resume/chấm điểm/release khi timer hoặc heartbeat hết. Event/state/queue local cùng commit. |
| PLAYING → replay/Undo hợp lệ | Owner theo policy; REPLAY_RECORDED hoặc UNDO_APPLIED(target event, reason khi cần) | Replay pha không phải replay log. Undo append-only, engine kiểm target/segment; không tự đảo thời gian/đầu sân vật lý. | POLICY_NOT_CONFIGURED/INVALID_TRANSITION/LOG_SEALED; OPEN-15 chưa cho Undo qua game/submit/result. Không xóa pending/accepted event để Undo. |
| Local FINISHED → local segment sealed + pending submit | Owner; xác nhận tỷ số/log boundary, SUBMIT_RESULT ở seq kế | Local commit submit và seal; queue vẫn gửi tuần tự, không cho thêm rally vào segment cũ. | Local commit lỗi giữ state/queue trước command; không ghi CONFIRMED hoặc cập nhật nhánh. |
| Accepted FINISHED + log đủ → server SUBMITTED/AWAITING_APPROVAL + seal | Sync nhận từ owner; submit head/versions và log đủ trước đó | Python replay xác nhận game/match kết thúc đúng luật, tỷ số khớp; Results tạo submission cùng transaction accepted/receipt/head. | MISSING_SEQUENCE, INVALID_TRANSITION, REVISION_CONFLICT, LOG_SEALED; suffix mới rollback, giữ evidence. ACK submit không phải CONFIRMED; chọn workflow theo OPEN-04. |
| Submission → CONFIRMED/result_version hiệu lực | Người được policy OPEN-04 cho phép; command ID + expected submission/result/match versions | Idempotent Results command; result, đứng bảng/slot an toàn hoặc dependency review, audit/outbox cùng commit. | FORBIDDEN/POLICY_NOT_CONFIGURED/REVISION_CONFLICT; không auto-confirm hoặc cộng thắng/thua lại khi notification trùng. |
| OWNED → owner mới / REVOKED | Luồng handover/revoke có quyền; old owner dừng, sync hết/ACK, expected head/revisions | Matches ghi barrier tăng epoch, thu hồi grant cũ; máy mới nhận snapshot/grant head mới. Reservation release/transfer phải đúng workflow và thực tế. | Stale head/pending chưa đối soát: không cấp nguồn chấm song song. Duplicate receipt cũ vẫn giữ; event mới epoch cũ không accepted. |
| OWNED → HANDOVER_REVIEW khi máy cũ offline | Chỉ người có thẩm quyền sau OPEN-16; reason, head ACK cuối và cảnh báo phần chưa biết | Barrier tăng epoch, giữ evidence/rủi ro; nguồn mới chỉ tiếp tục chính thức sau đối soát có quyền. | Không tự kích hoạt khi timeout. Máy cũ có thể tiếp tục bấm offline nhưng late suffix chuyển evidence/conflict, không thắng bằng timestamp. |
| Nền scoring/setup/result → correction/segment mới, có thể CORRECTION_REQUIRED | Can thiệp có quyền theo OPEN-15/16; coherent before/after, reason, preview token, source/expected revisions | Một cửa Matches phối hợp Results; replay/validate, recheck khóa, barrier khi ngoài owner thay nền, result version mới khi áp dụng; cấp grant mới nếu tiếp tục. | IMPACT_PREVIEW_STALE, DEPENDENCY_LOCKED, POLICY_NOT_CONFIGURED; giữ lịch sử cũ. Protected descendant không bị sửa; không tự chọn A chặn toàn correction hay B quarantine nhánh. |
| CHECKED_OUT → RELEASED / reservation được giải phóng | Owner/workflow có quyền, xác nhận release hoặc finish đã accepted và xác nhận tài nguyên rảnh | Matches/Scheduling cập nhật ownership/reservation/occupancy có audit; release/recheckout hợp lệ mới cấp manifest thay thế. | Không release theo lịch dự kiến/heartbeat/finish local chưa ACK. Forced release khi offline cần revoke và đối soát thực tế. |
| Dependency UNRESOLVED/INVALIDATED → CURRENT hoặc CONFLICT/review | Competitions từ official source/policy versions; quyết định tay nếu có | Resolver kiểm DAG, eligibility, nguồn đầy đủ/chính thức; ghi exact provenance. Override không bị resolver ghi đè; nguồn đổi chuyển NEEDS_REVIEW. | POLICY_NOT_CONFIGURED/DEPENDENCY_LOCKED; unknown khác BYE, rank không rõ không tự lấy ID/tên để chọn. Target checkout/playing/finished không auto-cascade. |

Actor cho metadata/C1, lịch/phân công/C2, cấu trúc/C3, confirmation/correction/C4 được phân theo bảng mutation ở ownership/locking. Không một enum “lock toàn giải” nào thay guard từng đối tượng.

## Transition sync và phục hồi

| Trước / kích hoạt | Sau và xử lý bắt buộc | Khi lỗi hoặc chưa đủ bằng chứng |
|---|---|---|
| SYNCED + local command commit | PENDING; event/state/queue/counter cùng transaction, anchor server giữ nguyên | Commit lỗi không nhận command, không báo đã lưu. |
| PENDING + worker gửi | SYNCING; một worker/trận, body/request_id bất biến khi retry, batch cùng grant/epoch/manifest/generation | Mạng/5xx: backoff+jitter, giữ queue. AUTH_REQUIRED: xác thực lại trước sync, không xóa queue hay khóa scoring còn grant hợp lệ. |
| Upload được phép tiếp nhận | Intake RECEIVED; sau kiểm chứng gắn ACCEPTED/DUPLICATE/REJECTED/REVIEW_REQUIRED, receipt liên kết | Evidence không là accepted log; không áp unique accepted sequence để làm mất nhánh candidate. |
| Duplicate prefix đúng + suffix mới, anchor/head hiện tại khớp | Sync replay toàn suffix rồi commit nguyên khối; accepted receipts chỉ phát sau commit | Một suffix sai thì không nhận event mới nào của suffix; duplicate prefix đã accepted vẫn trả receipt thật sau kiểm quyền. ID khác nội dung → EVENT_ID_PAYLOAD_MISMATCH. |
| Toàn batch duplicate đúng nội dung | Trả receipt gốc; không replay/tăng revision/phát hiệu lực mới, dù epoch đã đổi | Auth/quyền xem receipt vẫn bắt buộc; receipt lịch sử không cấp quyền write mới. |
| Anchor cũ + duplicate prefix + suffix | Chỉ khi chứng minh delta đúng prefix, cùng epoch và không barrier/submit/correction mới: REANCHOR_REQUIRED, chưa nhận suffix | Nếu không chứng minh: REVISION_CONFLICT/OWNERSHIP_REVOKED/LOG_SEALED, giữ queue để đối soát, không tự nhặt revision lỗi làm anchor. |
| Receipt hiện hành khớp và prefix liên tục | SQLite lưu ACK, head/anchor, queue trong transaction. Còn suffix → PENDING; hết pending và đối soát đủ → SYNCED | Không tiến anchor qua gap hoặc chỉ do HTTP200; giữ lịch sử candidate sau bỏ khỏi outbox gửi. Retry batch đổi anchor dùng request_id mới, event_id không đổi. |
| Xung đột revision/epoch/manifest/luật hoặc ID mismatch | CONFLICT/review theo loại; giữ state/log/evidence hai phía và tải dữ liệu có quyền để đối soát | Không last-write-wins, không merge score/server/receiver từ nhiều revision, không reanchor/retry vô hạn. |
| Server restore khác recovery_generation | RECOVERY_RECONCILIATION_REQUIRED; giữ queue/receipt generation cũ làm bằng chứng, intake phục hồi riêng | Receipt cũ không chứng minh còn accepted hiện hành; không đặt SYNCED/tiến anchor generation mới, renumber hoặc tự cấp grant mới. Quyền/phần phục hồi theo OPEN-13/15/16. |
| Web mở WS/reconnect | CONNECTING/RECONCILING; buffer live + snapshot nhất quán C + replay liên tục đến caught_up H rồi mới LIVE nếu nguồn đủ mới | Gap cần replay; hết journal/stream mismatch → RESET_REQUIRED + snapshot. Socket mở không đủ Live; Mobile mất liên lạc → STALE dù Web–Backend khỏe. |
| REST/WS/mutation trả bản cũ về muộn | Cùng generation chỉ áp revision/cursor tiến đơn điệu, giữ tombstone mới hơn | Cùng revision khác nội dung là lỗi contract; khác generation phải reconcile, không so số xuyên generation. Snapshot cũ không hạ cache đã vượt C mà mất delta. |

## Tổ hợp cần phân biệt

| Tổ hợp | Ý nghĩa/guard |
|---|---|
| FINISHED + PENDING | Hợp lệ cục bộ; server chưa biết đủ kết quả, không standings/advance. |
| SYNCED + SUBMITTED/AWAITING_APPROVAL | Có thể hợp lệ; chờ official workflow OPEN-04. |
| OWNED + SETUP_ONLY | Được chuẩn bị, chưa START/RALLY; không suy EXECUTE_MATCH. |
| CHECKED_OUT + NOT_STARTED | Đầu vào đã được bảo vệ; correction upstream không đổi snapshot target. |
| CONFIRMED + unresolved source/review | Không dùng làm nguồn tự đi tiếp; cần đối soát phạm vi bị ảnh hưởng, không xóa result version để che trạng thái. |
| WebSocket khỏe + Mobile offline | Điểm cuối server có nhãn stale/last seen; không giả biết điểm ngoài sân. |
| UNKNOWN window/participants | Chưa kiểm được overlap; không gắn CHECKED_CLEAR. Planned court overlap chặn, player/referee overlap là cảnh báo theo baseline. |

Không tự thêm transition FINISHED → PLAYING hay COMPLETED → RUNNING thông thường. Mở lại/correction chỉ qua workflow có quyền, revision, audit và OPEN liên quan. Các transition có gate được mô tả để giữ ranh giới, chưa được nghiệm thu như hành vi sản phẩm.
