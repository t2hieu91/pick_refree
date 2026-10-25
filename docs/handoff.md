# Handoff

- generated_from_state_revision:256
- Lượt này chỉ cập nhật tài liệu theo yêu cầu người dùng sang mốc sản phẩm. Nguồn:docs/product-milestones.md;thay đổi:docs/changes/CHG-PRODUCT-MILESTONES-20261025.md. Không code/chạy ứng dụng/download/upgrade/commit/push.
- T-01…T-25 giữ VERIFIED và giới hạn bằng chứng cũ;38task T-26…T-63 vẫn NOT_STARTED. Web/Mobile hiện chỉ shell/chọn ngôn ngữ,chưa nối màn nghiệp vụ. Task tiếp theo được ưu tiên khi người dùng giao là T-50/M1;không tự chạy T-26 hoặc T-50 trong lượt tài liệu.
- Thứ tự:Web quản lý cơ bản → Mobile chuẩn bị → màn chấm trận → Dashboard → thử sớm trận thường → bảng/nhánh/lịch → kết quả/can thiệp → vận hành. Preview/dùng thử sớm không đóng task/gate;API thật đi cùng quyền,chấm thật dùng lưu bền vững. OPEN/requirement/contract/golden/applied migrations giữ nguyên.
- Cách chạy và giới hạn:R-WEB/R-API/R-MOBILE trong docs/product-milestones.md. Chưa có Web proxy/login/forms hoặc Mobile onboarding đang nối;không giả định chỉ bật server là CRUD/chấm điểm hoạt động. Chưa chạy lại lệnh trong lượt này.
- Handoff vận hành trước vẫn cần đối soát thực tế trước dùng:PostgreSQL do người dùng chạy .tools/t23/pgdata:56130;test DB pick_refree_test_t25 ở0009 đã đổi generation có chủ ý và giữ1candidate CONFLICT;HTTP test56135 đã dừng theo T25. Không tự reset test history/dừng PG/đụng DB giải thật. Xem docs/verification/T-25.md.
