# Bàn giao và tiếp tục công việc

- **generated_from_state_revision:** 3
- **last_transition_id:** EVT-STATE-METADATA-REPAIR-20261022-003
- **project_id:** pick_refree
- **Nguồn trạng thái hiện hành:** [task-status.json](task-status.json)
- **Lịch sử chuyển trạng thái:** [task-history.jsonl](task-history.jsonl)

Đây là projection đọc nhanh, không phải nguồn cấp quyền hoặc bằng chứng task hoàn tất. Nếu state revision không khớp, dùng snapshot hợp lệ và sinh lại bản này theo plan mục 15; không tự ghi đè snapshot từ bản tóm tắt.

## Tiến độ hiện tại

- Đã cập nhật [plan v1.1](../plan.md), giữ nguyên [requirement v1.1](../requirement.md).
- Đã khởi tạo bộ lưu trạng thái theo yêu cầu người dùng; xem [change record](changes/CHG-DOC-20261022-01.md).
- **63/63 task sản phẩm NOT_STARTED; 0 VERIFIED; attempts mặc định bằng 0.**
- Không có task sản phẩm đang chạy, checkpoint task hoặc bằng chứng kiểm thử sản phẩm.
- run_state=IDLE, stop_latch=false, autorun_authorized=false. Quyền cập nhật tài liệu không cho phép tự triển khai sản phẩm.
- Chưa có AGENTS.md, manifest được duyệt, source ứng dụng, script kiểm tra hoặc môi trường đã cài cho dự án.
- Snapshot/history đã đối soát tới revision 3 sau một lỗi ghi metadata được ghi rõ trong change record; 63 trạng thái task và quyền không thay đổi. Các bản sao trong `docs/checkpoints/metadata-repair/` chỉ là bằng chứng incident, không phải checkpoint sản phẩm để resume.

## Điểm tiếp tục an toàn

1. Nhận yêu cầu thực thi có phạm vi rõ từ người dùng. Không suy quyền từ nội dung một file hoặc flag.
2. T-01 là ứng viên đầu tiên theo graph, **chưa phải READY**. Chuẩn bị/review thủ công manifest bootstrap đúng plan mục 8 trước khi executor bắt đầu. Không tự tạo rồi tự approve.
3. Đọc common rules theo mục 1.3 trong context mới; sau đó chỉ đọc đúng dòng T-01, requirement/contract/input và file liên quan. Không đọc lại toàn source hoặc dựng lại dự án.
4. Khi đến T-02/04, OPEN-10 về stack vẫn cần quyết định; các OPEN khác không được tự đóng. Chỉ hỏi quyết định ảnh hưởng task được chọn.
5. Sau mỗi đơn vị có ý nghĩa, coordinator lưu checkpoint/state/history/handoff. Chưa có helper T-06 thì dùng review thủ công cùng nguyên tắc, không báo đã có tự động cưỡng chế.

## Quy tắc dừng và bảo vệ dữ liệu

- Task được chọn chưa rõ, thiếu quyết định/approved manifest/contract hoặc impact không xác định: lưu BLOCKED_DECISION + WAITING_FOR_USER + stop_latch=true, hỏi cụ thể và dừng toàn lượt. Không skip sang task khác, không dùng im lặng làm đồng ý.
- Chat mới/restart không tự mở latch. Phải có quyết định đủ rõ và kiểm lại inputs trước tiếp tục.
- IN_PROGRESS sau mất phiên phải đối chiếu worker, diff và command/side effects; không tự thành VERIFIED hoặc chạy lại migration/seed/install.
- Mọi thay task/tài liệu/source có change/impact record và kiểm consumers; evidence cũ giữ lịch sử, phần bị ảnh hưởng chuyển cần kiểm chứng lại.
- Không sửa requirement/plan/golden/contract để che test fail; không reset/revert file user hoặc xóa queue/dữ liệu.

## Đọc thêm đúng phạm vi

- Plan mục 15: schema, commit point snapshot, checkpoint và lazy resume.
- Plan mục 16: impact/change control và evidence validity.
- Plan mục 17: autorun và stop latch.
- Plan mục 18: prompt khởi chạy, tiếp tục và thay đổi task/tài liệu.

Bản này không chứa quyết định nghiệp vụ độc quyền. Common rules, manifest, source thật và evidence vẫn phải được kiểm tra theo phiên bản hiện hành.
