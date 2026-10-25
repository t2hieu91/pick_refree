# Các task chưa hoàn thành

Nguồn: docs/task-status.json revision248 và plan.md v1.3. Danh sách chỉ là bản đọc nhanh, không cấp quyền thực hiện task.

T-01…T-04 đã VERIFIED; T-04 giữ ngoại lệ kiểm chứng toolchain Android ở lần nghiệm thu cũ và checker cũ đã CANCELLED theo yêu cầu người dùng. T-05 đã VERIFIED: khung ba ứng dụng, backend smoke/Web build/Dart analyze đạt; Android chưa kiểm chứng theo yêu cầu. T-07 đã VERIFIED phần tài liệu thuật ngữ/trạng thái/ownership/locking; T-06 đã VERIFIED phần hướng dẫn kiểm tra có sẵn trong README. T-08 đã VERIFIED contract nền/export/client-generation proof; chưa có business handlers hoặc Android proof. T-09 đã VERIFIED definition3 golden data1ván Side-out first-to-cap11/15/21 theo quyết định mới, không cách2; success workflows còn OPEN giữ gate. Người dùng mới xác nhận Android app chạy được trên máy ảo (user-reported launch). T-10 đã VERIFIED schema/primitives bằng PostgreSQL test thật; test cluster đã dừng, không dùng DB giải thật. Không còn blocker cài PostgreSQL/UAC trong danh sách pending hiện tại.

T-11 đã VERIFIED phạm vi backend auth/session/device/scoped RBAC/admin bootstrap và contract lưu trữ Mobile; kiểm chứng PostgreSQL/HTTP/đồng thời/restart và biên dịch client đạt. Chưa tích hợp OS secure storage/Android auth/UI; OPEN vẫn giữ nguyên.

T-12 đã VERIFIED nền tảng Web vi/en, ghi nhớ lựa chọn, lỗi và định dạng; typecheck/build, compiler key/placeholder và kiểm tra trình duyệt đạt. Chưa thay UI nghiệp vụ hoặc Mobile.

T-13 đã VERIFIED nền tảng Flutter l10n/preference; sinh mã thủ công và analyzer đạt. Native Android/plugin/persistence restart/layout chưa kiểm chứng theo phạm vi đã ghi.

T-14 đã VERIFIED backend/API quản lý giải, nội dung, sân và cấu hình/lifecycle; PostgreSQL, phân quyền, concurrency/rollback/snapshot và client đạt. Chưa có form Web T-50, DB thật không được migrate; Dart mã sinh còn11cảnh báo.

Quy trình mới: không unit test/checker mới/review độc lập; SDK/runtime/thư viện nặng tải thủ công; kiểm tra theo rủi ro, dùng bằng chứng còn hiệu lực và checkpoint ở mốc có ý nghĩa. Chi tiết ở plan mục 8/15–18; không lặp thêm quy trình tại đây.

T-15 đã VERIFIED backend VĐV/đội, cảnh báo trùng và bảo vệ đội hình; API/PostgreSQL/client đạt. Giao diện Web thuộc T-50; thay người sau khóa còn theo OPEN-07.

T-16 đã VERIFIED backend tài khoản/phân công trọng tài, quyền đọc và lịch sử; không cấp quyền chấm. API/PostgreSQL/client đạt; Dart còn16cảnh báo mã sinh. Giao diện và lịch/heartbeat thực tế thuộc task sau.

T-17/T-18/T-19 đã VERIFIED engine Python/Dart thuần và parity: golden hiện hành cùng2015lần gọi bổ sung đạt. Chưa nối UI/offline/DB; các gate nghiệp vụ giữ nguyên.

T-20 đã VERIFIED nền tảng Drift/SQLite trên file Windows thật:115snapshot đầy đủ,rollback/guards/namespace/version/concurrency đạt;Android và command/replay/sync workflow thuộc các task sau.

T-21 đã VERIFIED lớp ghi lệnh nguyên tử/counter/snapshot/outbox,serialization và retry đúng mã;127lệnh chuẩn,crash tiến trình/SQLite_FULL/rollback đạt. Chưa bật quyền offline/UI hoặc T22replay.

T-22 đã VERIFIED khôi phục full snapshot+suffix/queue,repair append-only và timer/clock uncertainty;115checkpoint/19timer và40ca replay đạt. Không tự resume;Android/UI/authority còn ngoài phạm vi.

Tổng 41 task gốc chưa hoàn thành.

| Task | Trạng thái | Nội dung theo plan |
|---|---|---|
| T-23 | Chưa bắt đầu | Checkout manifest/ownership tách grant SETUP_ONLY và EXECUTE_MATCH; atomic reservation sân/VĐV/trọng tài hiện tại trước cấp quyền start offline |
| T-24 | Chưa bắt đầu | Server upload verifier/atomic suffix/receipts/evidence |
| T-25 | Chưa bắt đầu | Mobile upload worker/backoff/receipt transaction/reconnect |
| T-26 | Chưa bắt đầu | Normal handover: freeze→sync→transfer→new snapshot |
| T-27 | Chưa bắt đầu | Forced handover/reconciliation/evidence quarantine |
| T-28 | Chưa bắt đầu | Nhiệm vụ/cache/offline readiness; điểm danh/tung xu/chọn quyền/setup game |
| T-29 | Chưa bắt đầu | Court renderer + hai nút thắng pha + score call/receiver |
| T-30 | Chưa bắt đầu | Timeout/pause/change ends/between games controls |
| T-31 | Chưa bắt đầu | Replay + Undo theo policy đã duyệt |
| T-32 | Chưa bắt đầu | Privileged in-match setup/score correction, reason/preview |
| T-33 | Chưa bắt đầu | Dispatcher outbox/journal đã có primitive ở T-10; scoped WS/subscription/replay |
| T-34 | Chưa bắt đầu | Dashboard cards/filters/history/freshness |
| T-35 | Chưa bắt đầu | Web reconnect/catch-up/snapshot+revision; monotonic REST/WS/mutation cache; server restart |
| T-36 | Chưa bắt đầu | Một trận thật xuyên chuỗi, ngắt mạng/restart/sync; hoàn tất local, chưa tự official |
| T-37 | Chưa bắt đầu | Group membership + round-robin pairs |
| T-38 | Chưa bắt đầu | Thứ tự tránh liên tiếp có bounded exact search |
| T-39 | Chưa bắt đầu | Ranking policy version/standing from confirmed results |
| T-40 | Chưa bắt đầu | Bracket structure/DAG/typed slot sources/validator |
| T-41 | Chưa bắt đầu | Slot resolver, qualification, BYE progression theo template duyệt |
| T-42 | Chưa bắt đầu | Manual override/swap/lock + provenance |
| T-43 | Chưa bắt đầu | Manual planned schedule/court interval check + participant candidates |
| T-44 | Chưa bắt đầu | Hoàn thiện planned/actual court integration, Dashboard và chuyển sân trên guard/reservation đã có ở T-10/23 |
| T-45 | Chưa bắt đầu | Submit final boundary/seal regular stream/derived summary |
| T-46 | Chưa bắt đầu | Confirmation workflow theo OPEN-04, result versions |
| T-47 | Chưa bắt đầu | Atomic confirmed result→standing→slots→dependent match revisions |
| T-48 | Chưa bắt đầu | Correction impact preview/DAG affected set/token revisions |
| T-49 | Chưa bắt đầu | Correction apply, result version/invalidation/conflict + audit |
| T-50 | Chưa bắt đầu | Web giải/nội dung/VĐV/đội/sân forms; phạm vi từng tính năng rõ, gom chỉnh sửa cùng mục tiêu |
| T-51 | Chưa bắt đầu | Web groups/pairing/standing/policy decisions |
| T-52 | Chưa bắt đầu | Web bracket sources/resolution/manual swaps/locks |
| T-53 | Chưa bắt đầu | Web schedule/court/referee assignment/live operational edits |
| T-54 | Chưa bắt đầu | Web pending result/confirm/correction/evidence impact |
| T-55 | Chưa bắt đầu | Stable event mode build/start/stop/health/Android package |
| T-56 | Chưa bắt đầu | Backup manifest/checksum/restore riêng/recovery-generation đối soát |
| T-57 | Chưa bắt đầu | docs setup-windows/development, exact commands/expected outputs |
| T-58 | Chưa bắt đầu | user-admin + workflow live edits/results |
| T-59 | Chưa bắt đầu | user-referee + offline/ACK/handover |
| T-60 | Chưa bắt đầu | operations/troubleshooting: LAN/clock/token/queue/restore/lost device |
| T-61 | Chưa bắt đầu | Full acceptance run nhiều nội dung/bảng/nhánh/manual/offline |
| T-62 | Chưa bắt đầu | Đo capacity/latency/UI theo mục tiêu được chốt |
| T-63 | Chưa bắt đầu | Tổng hợp bằng chứng nghiệm thu và checklist phát hành local |
