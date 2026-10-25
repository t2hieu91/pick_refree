# Chuyển thứ tự bàn giao sang mốc sản phẩm — 25/10/2026

Nguồn: người dùng yêu cầu “đổi tài liệu … sang các mốc sản phẩm có thể mở và dùng thử, kèm cách chạy và giới hạn của từng mốc”. Phạm vi lượt này chỉ tài liệu và metadata tiến độ; không thực hiện T-50 hoặc task sản phẩm khác.

- Ưu tiên: Web quản lý cơ bản T-50 → Mobile chuẩn bị T-28 → chấm trận T-29/30 → Dashboard T-34 preview rồi T-33/35 tích hợp → dùng thử sớm luồng thường T-36 → bảng/nhánh/lịch → kết quả/can thiệp → vận hành/nghiệm thu.
- M0…M8 là mốc bàn giao, không thêm namespace task hoặc thay task status. Giữ ID/dependency nghiệm thu đầy đủ và trạng thái T-01…25; preview/giai đoạn độc lập phải được giao rõ và không đóng task/gate trước hạn.
- UI/thao tác trước, tận dụng logic/API sẵn có; API thật luôn đi cùng RBAC, thao tác điểm thật dùng lưu bền vững. Không lùi bảo vệ quyền/dữ liệu tới cuối dự án, không tự chốt OPEN.
- Nguồn hướng dẫn: [product-milestones.md](../product-milestones.md), liên kết từ plan/README/handoff/pending và README ba app. Hướng dẫn phân biệt lệnh hiện có, điều kiện DB/session/proxy/thiết bị còn thiếu và lệnh phát hành chưa có.
- Không đổi requirement, source sản phẩm, contract/golden, dependency lock hay migration. Không download/update/upgrade, checker/unit test/reviewer/commit/push.

Kiểm tra lượt tài liệu: đối chiếu các đường dẫn/lệnh với package.json, Vite config, entrypoint backend và shell Mobile; kiểm link/file, diff, JSON state và lịch sử. Không chạy server, Flutter, build/typecheck hoặc integration vì chỉ sửa tài liệu; các lệnh chạy là hướng dẫn, không phải bằng chứng đã thực thi.
