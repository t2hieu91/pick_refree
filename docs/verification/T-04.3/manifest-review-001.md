Independent reviewer: /root/review_t01

CHANGES_REQUIRED — Node Smoke chưa cách ly đủ inherited environment.

Hiện chỉ xóa npm_config_*, NODE_OPTIONS, NODE_PATH. Các biến NODE_COMPILE_CACHE, NODE_V8_COVERAGE, NODE_REDIRECT_WARNINGS vẫn có thể ghi cache/coverage/warnings ngoài allowlist. Xóa các biến này trước mọi Node invocation và đặt process-local NODE_DISABLE_COMPILE_CACHE=1; có thể clear toàn bộ inherited NODE_* rồi thiết lập allowlist cần thiết. https://nodejs.org/api/cli.html#environment-variables

Checker cũng nên xác nhận riêng node.exe SHA pin và output npm version/executable path khớp smoke evidence/isolated target; hiện kiểm phiên bản ở evidence nhưng chưa đối chiếu đầy đủ projection.

Đã xác minh Node24.19.0 LTS/npm11.17.0 và ZIP/executable SHA pins bằng nguồn chính thức: https://nodejs.org/en/blog/release/v24.19.0 ; https://nodejs.org/download/release/v24.19.0/SHASUMS256.txt . Runtime script parser exit0; chưa chạy phase/checker.

Parent c805ecb86760a51864929fe1e9d24b4ab828ed2391f4aea89cabbb1b500ff71c
Child dbe6bab6a628a3d7cb314516e590429b60b9ae0742eb239ec360be8cb6b677e0
Impact cf502745821cbf1c8fbab80d030394761d6a930e485f75fa4ea979a25363e422
Runtime command ea90c93ec20ca2e9c209d72f0f5abb3f485da53b1361a6625da1c31587ae6f91
Proposed checker e9795124d73b6d2faf1c25f50c012675380fcf46bf6d913bb223f386be0346cb

Không sửa file; chưa approve graph/phases.
