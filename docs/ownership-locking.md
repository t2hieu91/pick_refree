# Chủ sở hữu mutation và thứ tự khóa

T-07 đối chiếu [plan](../plan.md) §3.3/4/11/12 và [requirement](../requirement.md) DATA/CONS/OPS. Đây là baseline thiết kế cho các task hiện thực sau, chưa phải ORM schema/transaction code, không là bằng chứng chống race đã chạy. [Glossary](glossary.md) định nghĩa ID/revision; [ma trận trạng thái](state-transitions.md) quy định precondition, event, lỗi và queue. Không tự chốt OPEN trong [ledger](decisions/ledger.json).

## Quyền sở hữu và một cửa mutation

Owner là module chịu trách nhiệm ghi; khác actor người dùng có quyền. Auth kiểm quyền actor theo scope giải/nội dung/trận/assignment/device/epoch/trạng thái ở server. Một người kiêm Admin/trọng tài vẫn không được tạo hai nguồn chấm. Module khác gọi application interface, không import repository/ORM nội bộ rồi sửa lén. Scoring engine chỉ trả state/lỗi thuần, không tự commit database.

| Nhóm mutation | Owner ghi / cửa điều phối | Guard và hiệu lực phải giữ |
|---|---|---|
| Session, thiết bị, scoped role/permission, thu hồi API session | Auth | Xác thực actor/device binding; Web cookie+CSRF, Mobile secret trong OS storage. Thu hồi session không xóa offline queue; offline authority/expiry theo OPEN-16. |
| Tournament/Division/Court metadata và config/version | Tournaments | Scope + row_revision, audit theo ảnh hưởng; RUNNING không khóa mọi edit. Luật Division đổi không sửa rule snapshot trận đã freeze. |
| Player/TeamRegistration, membership/eligibility | Registrations | Stable ID, Unicode, đôi hai Player khác nhau/cùng Division; không unique Player toàn giải hoặc merge theo tên. C3 không phá participant snapshot đã cấp. |
| Group/membership, generate/regenerate pairing và thứ tự trận | Competitions | generation/group revision, pair uniqueness; preview/apply nguyên khối, không thay generation có checkout/lịch sử. FOUND khác PROVEN_UNSAT và SEARCH_LIMIT/UNKNOWN. |
| Ranking policy, standing projection/decision | Competitions; Results gọi trong confirmation/correction transaction | Chỉ official result versions hiệu lực, đủ policy OPEN-05; rank unresolved không fallback theo ID/tên. Quyết định tay riêng source versions và NEEDS_REVIEW khi nguồn đổi. |
| Bracket/DAG/slot source, resolver, BYE/selection, manual override | Competitions | Đúng Division, acyclic, typed source, exact provenance, policy OPEN-05/06/07; không overwrite override, không đổi target đã bảo vệ. |
| Lịch dự kiến C2, conflict diagnostics | Scheduling | schedule_revision, scope và guard dưới khóa; planned court overlap chặn. Player/referee overlap cảnh báo, unknown window không coi đã clear; OPEN-14 chưa cho cam kết nghỉ/tối ưu. |
| Assignment/nhận nhiệm vụ chưa thực thi | Referees | Scoped quyền/revision, history; không trực tiếp đổi writer owner hoặc grant từ một assignment. |
| Checkout/freeze manifest, cấp grant, nâng capability, revoke/release/handover | Matches application; Auth kiểm quyền, Sync protocol, Scheduling giữ tài nguyên | Dữ liệu/nguồn đủ, một writer, đúng epoch/generation/manifest. EXECUTE_MATCH giữ sân/bốn Player/referee cùng commit. Expiry/forced authority OPEN-16 không tự chọn. |
| ResourceReservation/CourtOccupancy, relocation thực tế | Scheduling qua Matches cho boundary thực thi | Tối đa một active reservation/tài nguyên và một occupancy/sân; reservation lấy trước quyền start, khác lịch dự kiến. Pause/mất heartbeat/quá giờ không auto-release; xác nhận thực tế khi transfer/release. |
| Setup, GAME_STARTED, RALLY_WON, Replay, timeout/pause/đổi sân | Matches application, dùng Scoring thuần | Một cửa cho route/upload/control; validated state/rules snapshot, actor/capability, head/revision. Không route PATCH scoreboard. Scoring không import DB/HTTP/UI/clock ẩn. |
| Candidate intake, request attempt, immutable fingerprint | Sync | Xác thực/quyền tiếp nhận, không secret; evidence khác accepted stream, giữ candidate sai/cũ/trùng sequence dự kiến, không công bố điểm từ intake. |
| Accept batch/receipt/head/snapshot | Matches application điều phối Sync và Scoring | Duplicate trước stale checks cho event mới, recheck dưới khóa; replay suffix nguyên khối; accepted/log/receipt/head/audit/outbox cùng commit. Sync không tự sửa payload hoặc áp LWW. |
| Local scoring/state/counter/outbox và seal | Mobile application + local data transaction | Một local writer/trận, engine Dart thuần; ghi SQLite nguyên tử trước phản hồi đã lưu. UI/Riverpod không là dữ liệu bền vững hoặc tự ghi official. |
| Upload transport, ACK/anchor/reconcile local | Mobile sync worker + local data transaction | Một worker/trận; request body bất biến khi retry; lưu receipt/state queue trước đổi anchor, giữ evidence/queue khi conflict/auth/restore. |
| SUBMIT_RESULT/submission và seal accepted segment | Results qua Matches; Sync vận chuyển | Đúng owner, log đủ, engine xác nhận finish, submit đúng head; ACK khác confirm. Không nhận score summary thay log. |
| CONFIRM_RESULT/result version, sửa kết quả/correction/reopen | Results qua Matches, phối hợp Competitions/Scheduling | OPEN-04/15/16, idempotency/reason/preview/revisions; correction ngoài owner đổi nền phải barrier/epoch; không xóa log/result hoặc cascade protected descendants. |
| Recompute/invalidate standing/slot và recheck lịch khi nguồn đổi | Owner projection là Competitions/Scheduling, trong transaction Results khi kết quả thay đổi | Source versions, lock/recheck toàn affected closure; core projections cùng commit, không giao notification worker tính kết quả sau commit. Chuyển sang async projection cần quyết định kiến trúc mới/readiness contract. |
| AuditLog/ConflictRecord | Audit nhận từ application owner cùng transaction quyết định; Sync giữ intake evidence riêng | Actor/reason/before-after/source versions/impact và phạm vi review; append-only theo lịch sử, không xóa evidence để “hết lỗi”. |
| Journal head/change envelope/NotificationOutbox | Transaction của application owner; dispatcher chỉ vận chuyển | Cursor tăng dưới scope head lock cùng commit; publish sau commit, at-least-once. Mark sent không tạo lại domain mutation/notification loop. |
| Dashboard/TanStack cache và freshness | Dashboard read projection/cache adapter | Chỉ server accepted, revision đơn điệu và tombstone; notification không cộng điểm/ranking hoặc sửa dữ liệu chính thức. Preference locale/view rotation chỉ local, không MatchEvent. |
| Backup/restore, recovery generation và reconciliation | Operations có quyền theo quy trình plan§14.1, phối hợp Auth/Matches/Sync/Results | Đích DB tường minh; không đụng dữ liệu thật trong T-07. Restore khác generation/stream, revoke/reconcile grant, giữ receipt/evidence cũ; OPEN-13/15/16 chặn quyết định mất dữ liệu/thẩm quyền, không tự import hoặc renumber. |

Mọi mutation phát sinh sau này phải gắn owner và boundary trong nhóm tương ứng trước hiện thực; thiếu nhóm/không biết owner thì dừng đối soát, không đưa vào shared để né ranh giới. Các nhóm trên là yêu cầu thiết kế, không tuyên bố hiện đã có handler ngoài liveness T-05.

## Atomicity và thứ tự khóa PostgreSQL

Theo plan§11.10.1, baseline khóa ngắn theo thứ tự thống nhất cho mọi handler làm thay đổi dữ liệu quan sát được:

1. Xác định scope và tập đối tượng ảnh hưởng. Nếu nhiều scope, journal scope heads theo stable scope ID tăng dần trước.
2. Khóa journal head của scope trước mọi match/entity row. Trong mỗi lớp match/entity, sắp stable ID, gồm upstream/downstream matches và tài nguyên cần reserve/relocate; mọi handler phải dùng cùng một quy ước định danh/thứ tự.
3. Khóa slot/projection/decision thuộc affected set theo thứ tự cố định. Không đi ngược từ projection sang journal hoặc lấy entity còn thiếu sau khi đã giữ lớp projection. Nếu phát hiện affected set thay đổi/thiếu khóa, rollback và dựng lại command set an toàn, không nâng khóa tùy hứng.
4. Dưới khóa, đọc lại quyền/expected revisions, source dependencies, checkout/ownership, seal, reservation/occupancy và preview token; thực hiện kiểm tra constraint cùng quyết định ghi.
5. Ghi quyết định nguyên tử, tăng journal cursor và ghi envelope/outbox cùng transaction. Commit/rollback rồi mới ACK/thông báo; không giữ khóa khi gọi mạng, chờ người, phát WS hoặc chạy search/preview dài.

T-10 khóa chi tiết SQL schema/constraint và thứ tự định danh entity khác bảng; T-07 không tự chọn isolation/locking API ORM hoặc sync/async session mới. Yêu cầu không đổi là journal trước entity trước projection, ID ordering nhất quán, resource check+reservation và dependency check+mutation không có khoảng trống race. Không có transaction phân tán xuyên SQLite/PostgreSQL.

| Boundary | Các ghi phải cùng commit | Ngoài boundary / rollback |
|---|---|---|
| Local action | Candidate + state/snapshot liên quan + outbox + sequence counter | Không báo đã lưu trước commit, mạng ở ngoài transaction. |
| Accepted suffix | Events + receipts + accepted head/match_revision + state/snapshot/projection + audit + notification outbox/journal | Một suffix sai không nhận phần mới nào; intake evidence và duplicate receipt đã tồn tại vẫn giữ. |
| Checkout/upgrade execution | Frozen manifest/ownership/grant + protection + reservation khi EXECUTE_MATCH; upgrade thêm barrier/epoch/revoke grant cũ | Không cấp grant rồi mới giữ sân; nếu bận rollback toàn nâng quyền, giữ SETUP_ONLY. |
| Handover/can thiệp nền | Barrier + epoch/ownership/grant revocation + state/revision/audit + thay tài nguyên hợp lệ + outbox | Không change owner bằng assignment CRUD; authority/risk/physical confirmation phải đủ. |
| Confirm/correction | Result version/match revision + standing/slot an toàn hoặc review state + recheck lịch liên quan + audit/outbox | Chưa có OPEN-04/15 policy thì không confirm/apply; không nửa correction hoặc phát realtime trước commit. |
| C1–C3 CRUD/generation | Dữ liệu/version + guard scope/locks/affected dependencies + audit theo tác động + journal/outbox | Không sửa snapshot trận đã checkout qua CRUD; preview không thay recheck trong apply. |
| Local ACK | Receipt được kiểm chứng + pending/outbox status + accepted anchor/head liên tục | Không xóa lịch sử hoặc nhảy anchor qua gap. Crash trước commit thì retry cùng request an toàn. |

Sequence tự tăng được cấp trước commit không làm realtime_cursor: transaction A giữ10 chưa commit, B commit11 rồi snapshot11 có thể bỏ sót A khi resume. Scope head lock phải serialize cấp cursor đến commit/rollback; đây là tradeoff P0, chưa phải cam kết capacity OPEN-08.

Snapshot dashboard đọc dữ liệu và journal head cùng PostgreSQL REPEATABLE READ READ ONLY transaction để có C nhất quán. Dispatcher đọc committed journal theo scope; at-least-once và dedupe stream_id/cursor. Web buffer/replay mọi cursor >C liên tục đến H; không subscribe-only bỏ mất khoảng snapshot–live, không lấy MAX(id) làm bằng chứng đã catch up.

## Race và can thiệp cần giữ

| Cạnh tranh | Kết quả hợp lệ theo baseline |
|---|---|
| Hai upload cùng head hoặc retry mất ACK | Recheck duplicate/head dưới cùng khóa; chỉ một accepted hiệu lực. Retry trả receipt thật, không replay duplicate. |
| Hai cấp EXECUTE_MATCH dùng chung sân/Player/referee | Reservation guard trong transaction chỉ cho một active holder; không chờ upload START rồi mới giữ tài nguyên. SETUP_ONLY không giữ quyền thực thi cả ngày. |
| Correction upstream U với checkout/start dependent D | Cùng affected U/D/slot locks theo thứ tự chuẩn. Correction thắng khi D chưa bảo vệ: đổi nguồn/versions nguyên tử, checkout cũ phải tải lại. Checkout thắng: D đã freeze kể cả chưa START, không đổi snapshot D. |
| Preview xong rồi source/lock thay trước apply | Recheck đầy đủ; IMPACT_PREVIEW_STALE, không dùng preview để bypass concurrency. |
| Correction gặp D đã checkout/playing/finished/manual override | Giữ provenance cũ và blocker, không propagate xuyên; override chuyển NEEDS_REVIEW khi nguồn đổi. OPEN-15 còn chặn chọn A toàn correction hay B quarantine branch. |
| Admin correction trong lúc old owner offline | Barrier/epoch mới có quyền; old suffix giữ evidence/conflict, duplicate accepted giữ receipt. Không hứa ngăn thiết bị chưa nhận revoke bấm cục bộ. |
| Crash sau server commit trước ACK/WS | Retry/dedupe từ receipt đã lưu; outbox phát lại, không ghi lại result/điểm hoặc mất cập nhật. |
| Finish local chưa ACK hoặc timeout lịch | Server không suy sân rảnh; không tự release/grant trận sau. Cần accepted finish + xác nhận giải phóng hoặc workflow can thiệp hợp lệ. |
| Restore lùi accepted history | Receipt generation cũ là bằng chứng từng nhận; generation mới cần recovery intake/đối soát. Không ACK thường/renumber/LWW để ghép hai lịch sử. |
| REST r10 về sau WS/mutation r11 | Cache giữ r11/tombstone; response khác generation buộc reconcile. Không merge field từng phần hoặc replay notification như domain command. |

Mỗi ca là điều kiện thiết kế phải được kiểm thử sâu ở task transaction/sync/quyền/migration tương ứng bằng PostgreSQL, persistence và kịch bản tích hợp thực tế. T-07 chỉ đối chiếu tài liệu; không tạo test/checker mới, không coi các bảng là kết quả chạy hoặc đóng OPEN.
