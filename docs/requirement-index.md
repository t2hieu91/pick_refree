# Requirement index — v1.3

Navigation projection only. Source: requirement.md v1.3 SHA256 e808886df8c598a36dbb4be115ca6961fdc9db3a27efde1cf5038d32c655d08a. Source labels and P0/P1/LATER retain their contextual meaning. This index grants no implementation authority or OPEN approval. Follow current user instructions and [decision ledger](decisions/ledger.json). Execution policy: plan v1.3; no new unit tests/checkers/independent review; heavy dependencies downloaded manually by the user.

## Source sections

| Source line | Section (source wording) |
|---|---|
| 17 | [0. HƯỚNG DẪN ĐỌC VÀ QUY TẮC KHÔNG SUY DIỄN](../requirement.md#0-hướng-dẫn-đọc-và-quy-tắc-không-suy-diễn) |
| 46 | [1. MỤC TIÊU VÀ PHẠM VI SẢN PHẨM](../requirement.md#1-mục-tiêu-và-phạm-vi-sản-phẩm) |
| 48 | [1.1. Mục tiêu [ĐÃ CHỐT]](../requirement.md#11-mục-tiêu-đã-chốt) |
| 65 | [1.2. Đối tượng thi đấu [ĐÃ CHỐT]](../requirement.md#12-đối-tượng-thi-đấu-đã-chốt) |
| 71 | [1.3. Nguyên tắc hệ thống](../requirement.md#13-nguyên-tắc-hệ-thống) |
| 82 | [2. KIẾN TRÚC VÀ CÔNG NGHỆ](../requirement.md#2-kiến-trúc-và-công-nghệ) |
| 84 | [2.1. Stack](../requirement.md#21-stack) |
| 106 | [2.2. Phân chia source [ĐỊNH HƯỚNG]](../requirement.md#22-phân-chia-source-định-hướng) |
| 119 | [2.3. Ranh giới code nghiệp vụ [P0]](../requirement.md#23-ranh-giới-code-nghiệp-vụ-p0) |
| 129 | [3. VAI TRÒ VÀ PHÂN QUYỀN](../requirement.md#3-vai-trò-và-phân-quyền) |
| 149 | [4. MÔ HÌNH DỮ LIỆU NGHIỆP VỤ — MỨC KHÁI NIỆM](../requirement.md#4-mô-hình-dữ-liệu-nghiệp-vụ--mức-khái-niệm) |
| 183 | [5. WEB ADMIN — QUẢN LÝ GIẢI ĐẤU](../requirement.md#5-web-admin--quản-lý-giải-đấu) |
| 185 | [5.1. Tạo giải/nội dung [P0]](../requirement.md#51-tạo-giảinội-dung-p0) |
| 193 | [5.2. VĐV và đội [P0]](../requirement.md#52-vđv-và-đội-p0) |
| 201 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| 212 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| 226 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| 236 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| 247 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| 265 | [7. MOBILE REFEREE — QUY TRÌNH TRƯỚC TRẬN](../requirement.md#7-mobile-referee--quy-trình-trước-trận) |
| 267 | [7.1. Danh sách nhiệm vụ [P0]](../requirement.md#71-danh-sách-nhiệm-vụ-p0) |
| 274 | [7.2. Setup trận bắt buộc [P0]](../requirement.md#72-setup-trận-bắt-buộc-p0) |
| 293 | [8. MOBILE REFEREE — UX/UI CHẤM ĐIỂM](../requirement.md#8-mobile-referee--uxui-chấm-điểm) |
| 295 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| 333 | [8.2. Các chế độ/trạng thái UI [P0]](../requirement.md#82-các-chế-độtrạng-thái-ui-p0) |
| 339 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| 353 | [9. LUẬT TÍNH ĐIỂM SIDE-OUT ĐÁNH ĐÔI — NỀN TẢNG BẮT BUỘC](../requirement.md#9-luật-tính-điểm-side-out-đánh-đôi--nền-tảng-bắt-buộc) |
| 357 | [9.1. Cấu hình và mặc định](../requirement.md#91-cấu-hình-và-mặc-định) |
| 378 | [9.2. Ý nghĩa câu hô điểm](../requirement.md#92-ý-nghĩa-câu-hô-điểm) |
| 384 | [9.3. Bảng chuyển trạng thái bắt buộc](../requirement.md#93-bảng-chuyển-trạng-thái-bắt-buộc) |
| 395 | [9.4. Quy tắc vị trí người giao/đỡ](../requirement.md#94-quy-tắc-vị-trí-người-giaođỡ) |
| 405 | [9.5. Một kịch bản mẫu chuẩn (fixture giải thích)](../requirement.md#95-một-kịch-bản-mẫu-chuẩn-fixture-giải-thích) |
| 421 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| 430 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| 439 | [9.8. Điều kiện kết thúc](../requirement.md#98-điều-kiện-kết-thúc) |
| 448 | [10. OFFLINE-FIRST, ĐỒNG BỘ VÀ GIẢI QUYẾT XUNG ĐỘT](../requirement.md#10-offline-first-đồng-bộ-và-giải-quyết-xung-đột) |
| 450 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| 472 | [10.2. Quyền ghi duy nhất (single writer) [P0]](../requirement.md#102-quyền-ghi-duy-nhất-single-writer-p0) |
| 479 | [10.3. Audit, Undo và sửa điểm [P0]](../requirement.md#103-audit-undo-và-sửa-điểm-p0) |
| 486 | [10.4. Tình huống phải kiểm thử [P0]](../requirement.md#104-tình-huống-phải-kiểm-thử-p0) |
| 500 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| 512 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| 526 | [13. TRIỂN KHAI LOCAL — KHÔNG PHÁT SINH PHÍ](../requirement.md#13-triển-khai-local--không-phát-sinh-phí) |
| 528 | [13.1. Ràng buộc đã chốt](../requirement.md#131-ràng-buộc-đã-chốt) |
| 536 | [13.2. Kiến trúc kết nối LAN](../requirement.md#132-kiến-trúc-kết-nối-lan) |
| 546 | [13.3. Giới hạn được công nhận](../requirement.md#133-giới-hạn-được-công-nhận) |
| 555 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| 575 | [15. TIÊU CHÍ NGHIỆM THU MẪU (ACCEPTANCE CRITERIA)](../requirement.md#15-tiêu-chí-nghiệm-thu-mẫu-acceptance-criteria) |
| 579 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| 588 | [AC-MOB — Setup & UX](../requirement.md#ac-mob--setup--ux) |
| 596 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| 608 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| 617 | [AC-LOCAL — Điều kiện chạy không phí](../requirement.md#ac-local--điều-kiện-chạy-không-phí) |
| 625 | [16. PHÂN BIỆT P0 / P1 / LATER ĐỂ TRÁNH PHÌNH PHẠM VI](../requirement.md#16-phân-biệt-p0--p1--later-để-tránh-phình-phạm-vi) |
| 627 | [P0 — Phải thiết kế để chạy được một giải đánh đôi trọn vẹn](../requirement.md#p0--phải-thiết-kế-để-chạy-được-một-giải-đánh-đôi-trọn-vẹn) |
| 641 | [P1 — Ưu tiên sau khi luồng P0 ổn định](../requirement.md#p1--ưu-tiên-sau-khi-luồng-p0-ổn-định) |
| 648 | [LATER — Chỉ cân nhắc khi được yêu cầu](../requirement.md#later--chỉ-cân-nhắc-khi-được-yêu-cầu) |
| 657 | [17. NGOÀI PHẠM VI (KHÔNG TỰ THÊM)](../requirement.md#17-ngoài-phạm-vi-không-tự-thêm) |
| 673 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| 700 | [19. CHỈ DẪN CHO MODEL THẤP HƠN KHI ĐỌC FILE NÀY](../requirement.md#19-chỉ-dẫn-cho-model-thấp-hơn-khi-đọc-file-này) |
| 717 | [20. NGUỒN THAM KHẢO & PHẠM VI TIN CẬY](../requirement.md#20-nguồn-tham-khảo--phạm-vi-tin-cậy) |
| 734 | [21. DANH SÁCH CẤM NHẦM LẪN — CHECKLIST CUỐI](../requirement.md#21-danh-sách-cấm-nhầm-lẫn--checklist-cuối) |
| 758 | [22. ĐA NGÔN NGỮ — BỔ SUNG ĐÃ CHỐT [P0]](../requirement.md#22-đa-ngôn-ngữ--bổ-sung-đã-chốt-p0) |
| 775 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| 793 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| 814 | [25. CÀI ĐẶT MÔI TRƯỜNG VÀ HƯỚNG DẪN SỬ DỤNG [P0]](../requirement.md#25-cài-đặt-môi-trường-và-hướng-dẫn-sử-dụng-p0) |
| 816 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| 833 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| 848 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| 868 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| 893 | [28. NHẬT KÝ CẬP NHẬT VÀ CÁCH THAM CHIẾU](../requirement.md#28-nhật-ký-cập-nhật-và-cách-tham-chiếu) |

## Requirement IDs

Rows link to the containing source section, not a rewritten requirement. An ID can include an unresolved detail; P0/AC labels do not close OPEN. Line numbers correspond to the source fingerprint above.

| ID | Source line | Section |
|---|---|---|
| RBAC-01 | 139 | [3. VAI TRÒ VÀ PHÂN QUYỀN](../requirement.md#3-vai-trò-và-phân-quyền) |
| RBAC-02 | 141 | [3. VAI TRÒ VÀ PHÂN QUYỀN](../requirement.md#3-vai-trò-và-phân-quyền) |
| RBAC-03 | 143 | [3. VAI TRÒ VÀ PHÂN QUYỀN](../requirement.md#3-vai-trò-và-phân-quyền) |
| RBAC-04 | 145 | [3. VAI TRÒ VÀ PHÂN QUYỀN](../requirement.md#3-vai-trò-và-phân-quyền) |
| DATA-01 | 173 | [4. MÔ HÌNH DỮ LIỆU NGHIỆP VỤ — MỨC KHÁI NIỆM](../requirement.md#4-mô-hình-dữ-liệu-nghiệp-vụ--mức-khái-niệm) |
| DATA-02 | 175 | [4. MÔ HÌNH DỮ LIỆU NGHIỆP VỤ — MỨC KHÁI NIỆM](../requirement.md#4-mô-hình-dữ-liệu-nghiệp-vụ--mức-khái-niệm) |
| DATA-03 | 177 | [4. MÔ HÌNH DỮ LIỆU NGHIỆP VỤ — MỨC KHÁI NIỆM](../requirement.md#4-mô-hình-dữ-liệu-nghiệp-vụ--mức-khái-niệm) |
| DATA-04 | 179 | [4. MÔ HÌNH DỮ LIỆU NGHIỆP VỤ — MỨC KHÁI NIỆM](../requirement.md#4-mô-hình-dữ-liệu-nghiệp-vụ--mức-khái-niệm) |
| ADM-01 | 187 | [5.1. Tạo giải/nội dung [P0]](../requirement.md#51-tạo-giảinội-dung-p0) |
| ADM-02 | 188 | [5.1. Tạo giải/nội dung [P0]](../requirement.md#51-tạo-giảinội-dung-p0) |
| ADM-03 | 189 | [5.1. Tạo giải/nội dung [P0]](../requirement.md#51-tạo-giảinội-dung-p0) |
| ADM-04 | 190 | [5.1. Tạo giải/nội dung [P0]](../requirement.md#51-tạo-giảinội-dung-p0) |
| ADM-05 | 191 | [5.1. Tạo giải/nội dung [P0]](../requirement.md#51-tạo-giảinội-dung-p0) |
| TEAM-01 | 195 | [5.2. VĐV và đội [P0]](../requirement.md#52-vđv-và-đội-p0) |
| TEAM-02 | 196 | [5.2. VĐV và đội [P0]](../requirement.md#52-vđv-và-đội-p0) |
| TEAM-03 | 197 | [5.2. VĐV và đội [P0]](../requirement.md#52-vđv-và-đội-p0) |
| TEAM-04 | 198 | [5.2. VĐV và đội [P0]](../requirement.md#52-vđv-và-đội-p0) |
| TEAM-05 | 199 | [5.2. VĐV và đội [P0]](../requirement.md#52-vđv-và-đội-p0) |
| GROUP-01 | 203 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-02 | 204 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-03 | 205 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-04 | 206 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-05 | 207 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-06 | 208 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-07 | 209 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| GROUP-08 | 210 | [5.3. Bảng đấu & vòng tròn [P0]](../requirement.md#53-bảng-đấu--vòng-tròn-p0) |
| BRK-01 | 214 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-02 | 215 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-03 | 216 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-04 | 217 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-05 | 218 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-06 | 219 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-07 | 220 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-08 | 221 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-09 | 222 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-10 | 223 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| BRK-11 | 224 | [5.4. Nhánh knockout, play-off, đội đi tiếp [P0]](../requirement.md#54-nhánh-knockout-play-off-đội-đi-tiếp-p0) |
| SCH-01 | 228 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| SCH-02 | 229 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| SCH-03 | 230 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| SCH-04 | 231 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| SCH-05 | 232 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| SCH-06 | 233 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| SCH-07 | 234 | [5.5. Lập lịch và phân sân [P0/P1]](../requirement.md#55-lập-lịch-và-phân-sân-p0p1) |
| REF-01 | 238 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| REF-02 | 239 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| REF-03 | 240 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| REF-04 | 241 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| REF-05 | 242 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| REF-06 | 243 | [5.6. Điều phối trọng tài [P0]](../requirement.md#56-điều-phối-trọng-tài-p0) |
| DBD-01 | 251 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-02 | 252 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-03 | 253 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-04 | 254 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-05 | 255 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-06 | 256 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-07 | 257 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-08 | 258 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| DBD-09 | 259 | [6. DASHBOARD ĐIỀU HÀNH (NẰM TRONG WEB ADMIN)](../requirement.md#6-dashboard-điều-hành-nằm-trong-web-admin) |
| MOB-01 | 269 | [7.1. Danh sách nhiệm vụ [P0]](../requirement.md#71-danh-sách-nhiệm-vụ-p0) |
| MOB-02 | 270 | [7.1. Danh sách nhiệm vụ [P0]](../requirement.md#71-danh-sách-nhiệm-vụ-p0) |
| MOB-03 | 271 | [7.1. Danh sách nhiệm vụ [P0]](../requirement.md#71-danh-sách-nhiệm-vụ-p0) |
| MOB-04 | 272 | [7.1. Danh sách nhiệm vụ [P0]](../requirement.md#71-danh-sách-nhiệm-vụ-p0) |
| UX-01 | 297 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-02 | 299 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-03 | 301 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-04 | 303 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-05 | 305 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-06 | 307 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-07 | 309 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-08 | 311 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-09 | 313 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-10 | 315 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-11 | 317 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-12 | 319 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-13 | 321 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-14 | 323 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-15 | 325 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-16 | 327 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-17 | 329 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| UX-18 | 331 | [8.1. Nguyên tắc ưu tiên [ĐÃ CHỐT]](../requirement.md#81-nguyên-tắc-ưu-tiên-đã-chốt) |
| MOB-12 | 341 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-13 | 342 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-14 | 343 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-15 | 344 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-16 | 345 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-17 | 346 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-18 | 347 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-19 | 348 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| MOB-20 | 349 | [8.3. Các hành động phụ [P0/P1]](../requirement.md#83-các-hành-động-phụ-p0p1) |
| SCR-01 | 423 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| SCR-02 | 424 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| SCR-03 | 425 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| SCR-04 | 426 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| SCR-05 | 427 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| SCR-06 | 428 | [9.6. Time-out chuẩn](../requirement.md#96-time-out-chuẩn) |
| SCR-07 | 432 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| SCR-08 | 433 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| SCR-09 | 434 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| SCR-10 | 435 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| SCR-11 | 436 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| SCR-12 | 437 | [9.7. Đổi đầu sân](../requirement.md#97-đổi-đầu-sân) |
| SCR-13 | 441 | [9.8. Điều kiện kết thúc](../requirement.md#98-điều-kiện-kết-thúc) |
| SCR-14 | 442 | [9.8. Điều kiện kết thúc](../requirement.md#98-điều-kiện-kết-thúc) |
| SCR-15 | 443 | [9.8. Điều kiện kết thúc](../requirement.md#98-điều-kiện-kết-thúc) |
| SCR-16 | 444 | [9.8. Điều kiện kết thúc](../requirement.md#98-điều-kiện-kết-thúc) |
| SYNC-01 | 452 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-02 | 454 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-03 | 456 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-04 | 458 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-05 | 460 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-06 | 462 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-07 | 464 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-08 | 466 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-09 | 468 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-10 | 470 | [10.1. Quy trình ghi nhận sự kiện [P0]](../requirement.md#101-quy-trình-ghi-nhận-sự-kiện-p0) |
| SYNC-11 | 474 | [10.2. Quyền ghi duy nhất (single writer) [P0]](../requirement.md#102-quyền-ghi-duy-nhất-single-writer-p0) |
| SYNC-12 | 475 | [10.2. Quyền ghi duy nhất (single writer) [P0]](../requirement.md#102-quyền-ghi-duy-nhất-single-writer-p0) |
| SYNC-13 | 476 | [10.2. Quyền ghi duy nhất (single writer) [P0]](../requirement.md#102-quyền-ghi-duy-nhất-single-writer-p0) |
| SYNC-14 | 477 | [10.2. Quyền ghi duy nhất (single writer) [P0]](../requirement.md#102-quyền-ghi-duy-nhất-single-writer-p0) |
| SYNC-15 | 481 | [10.3. Audit, Undo và sửa điểm [P0]](../requirement.md#103-audit-undo-và-sửa-điểm-p0) |
| SYNC-16 | 482 | [10.3. Audit, Undo và sửa điểm [P0]](../requirement.md#103-audit-undo-và-sửa-điểm-p0) |
| SYNC-17 | 483 | [10.3. Audit, Undo và sửa điểm [P0]](../requirement.md#103-audit-undo-và-sửa-điểm-p0) |
| SYNC-18 | 484 | [10.3. Audit, Undo và sửa điểm [P0]](../requirement.md#103-audit-undo-và-sửa-điểm-p0) |
| RES-01 | 502 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| RES-02 | 503 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| RES-03 | 504 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| RES-04 | 505 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| RES-05 | 506 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| RES-06 | 507 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| RES-07 | 508 | [11. KẾT QUẢ CHÍNH THỨC, XẾP HẠNG VÀ LAN TRUYỀN NHÁNH](../requirement.md#11-kết-quả-chính-thức-xếp-hạng-và-lan-truyền-nhánh) |
| API-01 | 514 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-02 | 515 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-03 | 516 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-04 | 517 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-05 | 518 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-06 | 519 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-07 | 520 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-08 | 521 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| API-09 | 522 | [12. API, BACKEND VÀ REALTIME](../requirement.md#12-api-backend-và-realtime) |
| LOC-01 | 530 | [13.1. Ràng buộc đã chốt](../requirement.md#131-ràng-buộc-đã-chốt) |
| LOC-02 | 531 | [13.1. Ràng buộc đã chốt](../requirement.md#131-ràng-buộc-đã-chốt) |
| LOC-03 | 532 | [13.1. Ràng buộc đã chốt](../requirement.md#131-ràng-buộc-đã-chốt) |
| LOC-04 | 533 | [13.1. Ràng buộc đã chốt](../requirement.md#131-ràng-buộc-đã-chốt) |
| LOC-05 | 534 | [13.1. Ràng buộc đã chốt](../requirement.md#131-ràng-buộc-đã-chốt) |
| NFR-01 | 559 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-02 | 560 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-03 | 561 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-04 | 562 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-05 | 563 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-06 | 564 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-07 | 565 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-08 | 566 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-09 | 567 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-10 | 568 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-11 | 569 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-12 | 570 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| NFR-13 | 571 | [14. PHI CHỨC NĂNG, BẢO MẬT VÀ KHẢ NĂNG BẢO TRÌ](../requirement.md#14-phi-chức-năng-bảo-mật-và-khả-năng-bảo-trì) |
| AC-01 | 581 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| AC-02 | 582 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| AC-03 | 583 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| AC-04 | 584 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| AC-05 | 585 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| AC-06 | 586 | [AC-GRP — Điều hành](../requirement.md#ac-grp--điều-hành) |
| AC-07 | 590 | [AC-MOB — Setup & UX](../requirement.md#ac-mob--setup--ux) |
| AC-08 | 591 | [AC-MOB — Setup & UX](../requirement.md#ac-mob--setup--ux) |
| AC-09 | 592 | [AC-MOB — Setup & UX](../requirement.md#ac-mob--setup--ux) |
| AC-10 | 593 | [AC-MOB — Setup & UX](../requirement.md#ac-mob--setup--ux) |
| AC-11 | 594 | [AC-MOB — Setup & UX](../requirement.md#ac-mob--setup--ux) |
| AC-12 | 598 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-13 | 599 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-14 | 600 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-15 | 601 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-16 | 602 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-17 | 603 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-18 | 604 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-19 | 605 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-20 | 606 | [AC-SCR — Side-out](../requirement.md#ac-scr--side-out) |
| AC-21 | 610 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| AC-22 | 611 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| AC-23 | 612 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| AC-24 | 613 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| AC-25 | 614 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| AC-26 | 615 | [AC-SYNC — Realtime/offline](../requirement.md#ac-sync--realtimeoffline) |
| AC-27 | 619 | [AC-LOCAL — Điều kiện chạy không phí](../requirement.md#ac-local--điều-kiện-chạy-không-phí) |
| AC-28 | 620 | [AC-LOCAL — Điều kiện chạy không phí](../requirement.md#ac-local--điều-kiện-chạy-không-phí) |
| AC-29 | 621 | [AC-LOCAL — Điều kiện chạy không phí](../requirement.md#ac-local--điều-kiện-chạy-không-phí) |
| OPEN-01 | 677 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-02 | 678 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-03 | 679 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-04 | 680 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-05 | 681 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-06 | 682 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-07 | 683 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-08 | 684 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-09 | 685 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-10 | 686 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-11 | 687 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-12 | 688 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-13 | 689 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-14 | 690 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-15 | 691 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| OPEN-16 | 692 | [18. CÁC ĐIỂM CÒN MỞ — CẤM AI TỰ CHỐT](../requirement.md#18-các-điểm-còn-mở--cấm-ai-tự-chốt) |
| CONS-01 | 781 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-02 | 782 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-03 | 783 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-04 | 784 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-05 | 785 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-06 | 786 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-07 | 787 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-08 | 788 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| CONS-09 | 789 | [23. NHẤT QUÁN DỮ LIỆU — LÀM RÕ YÊU CẦU ĐÃ CÓ [P0]](../requirement.md#23-nhất-quán-dữ-liệu--làm-rõ-yêu-cầu-đã-có-p0) |
| OPS-01 | 799 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-02 | 800 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-03 | 801 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-04 | 802 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-05 | 803 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-06 | 804 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-07 | 805 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-08 | 806 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-09 | 807 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| OPS-10 | 808 | [24. ĐIỀU CHỈNH THỦ CÔNG KHI GIẢI ĐANG DIỄN RA [P0]](../requirement.md#24-điều-chỉnh-thủ-công-khi-giải-đang-diễn-ra-p0) |
| ENV-01 | 820 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-02 | 821 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-03 | 822 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-04 | 823 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-05 | 824 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-06 | 825 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-07 | 826 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-08 | 827 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-09 | 828 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-10 | 829 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-11 | 830 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| ENV-12 | 831 | [25.1. Môi trường](../requirement.md#251-môi-trường) |
| DOC-01 | 837 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-02 | 838 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-03 | 839 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-04 | 840 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-05 | 841 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-06 | 842 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-07 | 843 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| DOC-08 | 844 | [25.2. Hướng dẫn theo vai trò](../requirement.md#252-hướng-dẫn-theo-vai-trò) |
| EXEC-01 | 852 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-02 | 853 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-03 | 854 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-04 | 855 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-05 | 856 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-06 | 857 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-07 | 858 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-08 | 859 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-09 | 860 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| EXEC-10 | 861 | [26. QUY TRÌNH THỰC THI TINH GỌN [P0]](../requirement.md#26-quy-trình-thực-thi-tinh-gọn-p0) |
| AC-30 | 872 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-31 | 873 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-32 | 874 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-33 | 875 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-34 | 876 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-35 | 877 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-36 | 878 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-37 | 879 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-38 | 880 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-39 | 881 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-40 | 882 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-41 | 883 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-42 | 884 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-43 | 885 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-44 | 886 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-45 | 887 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-46 | 888 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
| AC-47 | 889 | [27. TIÊU CHÍ NGHIỆM THU BỔ SUNG V1.1](../requirement.md#27-tiêu-chí-nghiệm-thu-bổ-sung-v11) |
