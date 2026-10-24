# CHG-EXECUTION-LEAN-20261024-01 — Quy trình thực hiện tinh gọn

- Nguồn quyền: người dùng yêu cầu bỏ checker mới và review độc lập, kiểm tra theo rủi ro, tái sử dụng bằng chứng và chỉ checkpoint ở mốc có ý nghĩa; sau khi đọc đề xuất, người dùng xác nhận: “Hãy chỉnh lại tài liệu theo đề xuất.” Ngày 24/10/2026, Asia/Bangkok.
- Phạm vi: thay quy trình thực hiện, không thay sản phẩm, stack, nghiệp vụ P0 hoặc quyết định OPEN. Không bắt đầu T-05; không tải, cài, nâng cấp hoặc chạy lại kiểm tra môi trường.
- Baseline: Git `d3209880d025281889634fb1dcdd13020c5b3741`; state revision 185; plan/requirement v1.1. Working tree có `.vscode/` của người dùng, không thuộc phạm vi sửa.
- Allowlist: `plan.md`, `requirement.md`, `README.md`, `docs/requirement-index.md`, `docs/task-list-pending.md`, `docs/decisions/ledger.json`, `docs/task-status.json`, `docs/task-history.jsonl`, `docs/handoff.md`, bản ghi này và file snapshot tạm cùng thư mục khi lưu trạng thái.
- Giữ nguyên: code, script hiện có, dependency locks, môi trường đã cài, manifest/checkpoint/evidence lịch sử, trạng thái nghiệm thu T-01…T-04, các ID/dependency nghiệp vụ và mọi OPEN. Không tạo checker, helper điều phối mới hoặc review độc lập.

## Thay đổi đã được duyệt

Một thẻ ngắn cho một mục tiêu; chỉ tách khi khác mục tiêu, dependency, rủi ro hoặc quyền. Dùng công cụ sẵn có và test nghiệp vụ cần thiết, không tạo framework/checker điều phối. Người thực hiện tự đối chiếu kết quả; không có cổng reviewer hoặc biên bản duyệt độc lập. VERIFIED dựa trên điều kiện hoàn thành và bằng chứng kiểm tra phù hợp, không dựa vào chữ ký.

- Tài liệu/giao diện/cấu hình cục bộ: kiểm tra phần thay đổi.
- Chức năng thông thường: test tập trung và thành phần trực tiếp bị ảnh hưởng.
- Tính điểm/đồng bộ/phân quyền/migration: kiểm thử sâu theo rủi ro sai điểm hoặc mất dữ liệu.
- Phân loại theo ảnh hưởng thực tế; sửa UI có tác động quyền/dữ liệu vẫn thuộc mức cao. Validator nghiệp vụ, bảo vệ dữ liệu và test ứng dụng không bị loại bỏ bởi lệnh cấm checker điều phối mới.
- Chỉ checkpoint khi bắt đầu/kết thúc task, hoàn thành phần lớn có thể tiếp tục độc lập, trước thao tác dài/rủi ro và khi bị chặn/dừng/chuyển phiên. Gộp bằng chứng routine, không tạo hồ sơ riêng cho từng lệnh.
- Tái sử dụng kết quả còn áp dụng, ghi commit/diff và focused checks; chỉ hash artifact cần giữ nguyên như lock/contract/fixture/migration. Không kiểm lại toàn môi trường sau mỗi sửa nhỏ.
- Giữ yêu cầu dừng trước download, không tự update/upgrade và dừng hỏi khi xử lý issue thất bại hoặc cần vượt phạm vi/quyết định nghiệp vụ.

## Ảnh hưởng và chuyển tiếp

T-06 chuyển sang cấu hình/hướng dẫn lệnh kiểm tra có sẵn; T-63 tổng hợp nghiệm thu, không phải review độc lập. Các task tương lai có mô tả/tiêu chí bị đổi sẽ tăng definition revision, giữ ID và dependencies. T-19 vẫn kiểm thử parity sâu bằng framework hiện có, không xây checker/framework riêng. EXEC-01/02/04/06/09/10 và AC-46/47 được đồng bộ, không hạ yêu cầu nghiệp vụ.

Không reset bằng chứng cũ chỉ vì đổi hash toàn plan/requirement. Kết quả T-01…T-04 giữ nguyên vì runtime, contract và hành vi đã kiểm tra không đổi. Review cũ là lịch sử, không là điều kiện mới; trường reviewer/approval lịch sử không bị xóa hay giả cập nhật. Decision ledger chỉ đổi thông tin nguồn và tham chiếu quy trình; nội dung/trạng thái OPEN giữ nguyên.

Kiểm tra phù hợp: đọc diff tài liệu; đối chiếu các mục bắt buộc đã được thay; JSON đọc được; ID/task dependency không mất/đổi ngoài phạm vi; nguồn/requirement-index/danh sách pending khớp; trạng thái T-04 và các OPEN giữ nguyên; history chỉ thêm một sự kiện và handoff cùng revision. Không chạy build/test sản phẩm cho thay đổi tài liệu này.

## Kết quả

Đã cập nhật plan/requirement v1.2, README, requirement index, danh sách 59 task pending, nguồn decision ledger và trạng thái/handoff. State revision186; chỉ thêm sự kiện EVT-DOC-LEAN-20261024-186 vào history.

Đã đạt: diff tài liệu; 270 ID/index và liên kết/anchor nội bộ khớp; JSON đọc được; 63 task gốc/ID/dependencies giữ nguyên; nội dung nghiệp vụ requirement mục0–25 và toàn bộ quyết định OPEN không đổi; các trạng thái task (đặc biệt T-04 VERIFIED/T-05 NOT_STARTED) và bằng chứng cũ giữ nguyên; source hashes/last event/handoff cùng revision. Chỉ tăng định nghĩa các task tương lai T-06/07/09/10/19/50/63 do thay mô tả/tiêu chí quy trình.

Không chạy build/test sản phẩm hoặc môi trường vì chỉ thay tài liệu/quy trình. Không có review độc lập/checker/helper mới, không commit/push và không chạm .vscode/ của người dùng.

## Bổ sung v1.3 theo xác nhận tiếp theo của người dùng

Nguồn: người dùng yêu cầu không viết unit test, SDK/môi trường/thư viện nặng phải hướng dẫn tải thủ công; sau đề xuất tiếp theo đã xác nhận “Hãy sửa thêm tài liệu theo đề xuất trên”. Cùng phạm vi tài liệu/metadata đã nêu, không code/checker/review độc lập hoặc download. Baseline bổ sung: state186, tài liệu v1.2 đang có trong working tree; không ghi đè thay đổi đã duyệt ở lượt trước.

Không viết unit test mới, không target coverage/cài framework test. Dùng build/typecheck, chạy thử luồng chính/lỗi đầu vào và ca tích hợp/kịch bản thực tế sâu cho tính điểm/sync/quyền/migration; giữ test cũ hữu ích và expected từ contract/nguồn luật. Không tạo chương trình checker để thay unit test. T-06 chỉ ghi checklist lệnh vào README/tài liệu hiện có; T-19 giữ parity bằng ca tích hợp/kịch bản, không tạo framework riêng.

SDK/runtime/môi trường và thư viện nặng do người dùng tải/cài thủ công theo bộ hướng dẫn gom một lượt, có tên/phiên bản/kiến trúc/nguồn/vị trí lưu và dung lượng khi có thông tin. Dùng cache trước, không tự tải/upgrade/đổi phiên bản để sửa lỗi hoặc online fallback qua bootstrap/postinstall/build. Giữ yêu cầu hỏi trước download khác, dừng khi xử lý issue thất bại và không tự chuyển task.

Đã đồng bộ tài liệu v1.3, chỉ mục 270 ID, ledger nguồn, pending, README và metadata state187/handoff; chỉ thêm sự kiện EVT-DOC-LEAN-20261024-187 vào history. T-06/T-19 tăng definition revision3, vẫn NOT_STARTED; mọi ID/dependency/status và OPEN giữ nguyên. Kiểm tra văn bản chính sách, index/JSON/nguồn và requirement nghiệp vụ mục0–25 đạt; không chạy build/test sản phẩm hoặc môi trường vì chỉ sửa tài liệu. Không tạo unit test/checker/agent review, không download/cài/upgrade; không commit/push hoặc chạm .vscode/.
