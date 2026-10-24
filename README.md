# pick_refree

Hệ thống điều hành giải pickleball trên Windows/LAN: backend, Web Admin/Dashboard và ứng dụng trọng tài Android.

- [Yêu cầu sản phẩm](requirement.md) và [plan thực hiện](plan.md), phiên bản 1.3.
- [Trạng thái hiện hành](docs/task-status.json), [bàn giao](docs/handoff.md), [task chưa hoàn thành](docs/task-list-pending.md).
- [Phiên bản công cụ và hướng dẫn offline](docs/toolchain.lock.md).

Quy trình thực hiện ngắn: đọc phần liên quan → xác định phạm vi/rủi ro → làm → kiểm tra phù hợp → cập nhật kết quả. Không tạo checker hoặc review độc lập. Mức kiểm tra và checkpoint theo plan mục 8/15–18; quyền thực hiện vẫn do người dùng cấp.

T-04 đã nghiệm thu với các ngoại lệ đã ghi. Các task sản phẩm chưa thực hiện không được coi là đã có chỉ vì xuất hiện trong plan. Không tự download, update/upgrade hoặc bắt đầu task ngoài phạm vi được giao.

Không viết unit test mới hoặc đặt target coverage/cài thêm framework test. Ưu tiên build/typecheck, smoke và kiểm thử tích hợp/kịch bản thực tế theo rủi ro; test cũ còn hữu ích được giữ.

SDK/runtime/môi trường và thư viện nặng: dùng cache trước; nếu thiếu thì agent hướng dẫn tải/cài thủ công một lượt và chờ người dùng xác nhận, không tự tải/upgrade hoặc online fallback.
