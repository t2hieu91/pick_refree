# Các task chưa hoàn thành — theo mốc sản phẩm

Nguồn: docs/task-status.json revision256 và plan.md v1.3 bổ sung mốc sản phẩm ngày25/10/2026. Đây là bản đọc nhanh, không cấp quyền thực thi.

**Còn38task gốc, đều chưa bắt đầu. T-01…T-25 đã VERIFIED theo phạm vi từng báo cáo; Web/Mobile hiện vẫn là shell/chọn ngôn ngữ.** Lịch sử và giới hạn kiểm chứng giữ nguyên ở state,history và docs/verification;không suy mức hoàn thiện giao diện từ số task kỹ thuật đã xong.

Ưu tiên tiếp theo: **T-50/M1 — Web quản lý giải cơ bản**. Lượt hiện tại chỉ cập nhật tài liệu, chưa bắt đầu T-50. Xem [cách mở, thao tác dự kiến và giới hạn từng mốc](product-milestones.md).

Thứ tự dưới ưu tiên phần nhìn thấy/dùng thử được. Preview và dùng thử sớm phải được giao rõ,không đủ đóng toàn task. Task backend cần cho tích hợp vẫn phải làm theo dependency gốc;API thật luôn đi cùng quyền,lưu điểm thật dùng transaction. Khi đã bàn giao preview và phần tiếp theo cần backend khác,ghi ứng viên backend phù hợp;không lặp preview hoặc đổi task thành VERIFIED để vượt dependency.

| Ưu tiên/mốc | Task | Trạng thái | Nội dung theo plan |
|---|---|---|---|
| M1 | T-50 | Chưa bắt đầu | Web giải/nội dung/VĐV/đội/sân forms; phạm vi từng tính năng rõ, gom chỉnh sửa cùng mục tiêu |
| M2 | T-28 | Chưa bắt đầu | Nhiệm vụ/cache/offline readiness; điểm danh/tung xu/chọn quyền/setup game |
| M3 | T-29 | Chưa bắt đầu | Court renderer + hai nút thắng pha + score call/receiver |
| M3 | T-30 | Chưa bắt đầu | Timeout/pause/change ends/between games controls |
| M4 preview rồi tích hợp | T-34 | Chưa bắt đầu | Dashboard cards/filters/history/freshness |
| M4 | T-33 | Chưa bắt đầu | Dispatcher outbox/journal đã có primitive ở T-10; scoped WS/subscription/replay |
| M4 | T-35 | Chưa bắt đầu | Web reconnect/catch-up/snapshot+revision; monotonic REST/WS/mutation cache; server restart |
| M5 thử sớm; M7/M8 hoàn tất | T-36 | Chưa bắt đầu | Dùng thử sớm luồng thường trước; nghiệm thu đầy đủ vẫn giữ các dependency gốc. Một trận thật xuyên chuỗi, ngắt mạng/restart/sync; hoàn tất local, chưa tự official |
| M6 | T-51 | Chưa bắt đầu | Preview màn hình trước; tích hợp sau backend tương ứng. Web groups/pairing/standing/policy decisions |
| M6 | T-37 | Chưa bắt đầu | Group membership + round-robin pairs |
| M6 | T-38 | Chưa bắt đầu | Thứ tự tránh liên tiếp có bounded exact search |
| M6 | T-39 | Chưa bắt đầu | Ranking policy version/standing from confirmed results |
| M6 | T-52 | Chưa bắt đầu | Preview màn hình trước; tích hợp sau backend tương ứng. Web bracket sources/resolution/manual swaps/locks |
| M6 | T-40 | Chưa bắt đầu | Bracket structure/DAG/typed slot sources/validator |
| M6 | T-41 | Chưa bắt đầu | Slot resolver, qualification, BYE progression theo template duyệt |
| M6 | T-42 | Chưa bắt đầu | Manual override/swap/lock + provenance |
| M6 | T-53 | Chưa bắt đầu | Preview màn hình trước; tích hợp sau backend tương ứng. Web schedule/court/referee assignment/live operational edits |
| M6 | T-43 | Chưa bắt đầu | Manual planned schedule/court interval check + participant candidates |
| M6 | T-44 | Chưa bắt đầu | Hoàn thiện planned/actual court integration, Dashboard và chuyển sân trên guard/reservation đã có ở T-10/23 |
| M7 | T-54 | Chưa bắt đầu | Preview màn hình trước; tích hợp sau backend tương ứng. Web pending result/confirm/correction/evidence impact |
| M7 | T-26 | Chưa bắt đầu | Normal handover: freeze→sync→transfer→new snapshot |
| M7 | T-27 | Chưa bắt đầu | Forced handover/reconciliation/evidence quarantine |
| M7 | T-31 | Chưa bắt đầu | Replay + Undo theo policy đã duyệt |
| M7 | T-32 | Chưa bắt đầu | Privileged in-match setup/score correction, reason/preview |
| M7 | T-45 | Chưa bắt đầu | Submit final boundary/seal regular stream/derived summary |
| M7 | T-46 | Chưa bắt đầu | Confirmation workflow theo OPEN-04, result versions |
| M7 | T-47 | Chưa bắt đầu | Atomic confirmed result→standing→slots→dependent match revisions |
| M7 | T-48 | Chưa bắt đầu | Correction impact preview/DAG affected set/token revisions |
| M7 | T-49 | Chưa bắt đầu | Correction apply, result version/invalidation/conflict + audit |
| M8 | T-55 | Chưa bắt đầu | Stable event mode build/start/stop/health/Android package |
| M8 | T-56 | Chưa bắt đầu | Backup manifest/checksum/restore riêng/recovery-generation đối soát |
| M8 | T-57 | Chưa bắt đầu | docs setup-windows/development, exact commands/expected outputs |
| M8 | T-58 | Chưa bắt đầu | user-admin + workflow live edits/results |
| M8 | T-59 | Chưa bắt đầu | user-referee + offline/ACK/handover |
| M8 | T-60 | Chưa bắt đầu | operations/troubleshooting: LAN/clock/token/queue/restore/lost device |
| M8 | T-61 | Chưa bắt đầu | Full acceptance run nhiều nội dung/bảng/nhánh/manual/offline |
| M8 | T-62 | Chưa bắt đầu | Đo capacity/latency/UI theo mục tiêu được chốt |
| M8 | T-63 | Chưa bắt đầu | Tổng hợp bằng chứng nghiệm thu và checklist phát hành local |

Các gate còn liên quan:OPEN-09(thiết bị/layout),OPEN-04(xác nhận kết quả),OPEN-05/06(xếp hạng/nhánh),OPEN-14(lịch theo phút),OPEN-15/16(Undo/correction/cưỡng chế),và OPEN-07 khi có ngoại lệ đội/người. Không tự chốt từ giao diện mẫu. Bằng chứng toolchain/engine/DB/sync còn hiệu lực được dùng lại;không viết unit test/checker mới hoặc review độc lập. SDK/runtime/thư viện nặng vẫn tải tay theo hướng dẫn,không upgrade/online fallback.
