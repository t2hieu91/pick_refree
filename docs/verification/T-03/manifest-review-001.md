# Independent T-03 manifest review 001

Reviewer: /root/review_t01. Raw report:

CHANGES_REQUIRED — chưa được chạy inventory.

Finding bắt buộc: nhánh version probe chạy `dart --version` qua `$paths[0]` mà không kiểm executable trực tiếp. Trên Flutter Windows, `dart.bat` có thể khởi tạo/cache SDK, trái protected cache scope và yêu cầu không mutation.

Sửa command:

- Không thực thi `.bat`/`.cmd` wrappers trong version probes.
- Với Dart, chỉ chạy executable SDK trực tiếp đã tồn tại và được xác định rõ, hoặc ghi `NOT_EXECUTED` rồi đọc metadata.
- Ghi trạng thái/lý do khi metadata JSON parse lỗi; hiện `catch {$null}` làm mất lỗi quan sát.

Cập nhật command fingerprint trong manifest và wording impact trước review lại. Không thay đổi scope.

SHA256 đã kiểm độc lập:

- Manifest: `498f3a904f0f5d0996b0a10a93dbd7f3b76f2a6c92b229451cb17944422053cd`
- Impact: `86c6ac66e491009904166926aa32a95236cea7d0a69254247ace875d237b4117`
- Command: `494ed8577e5135c4c280cbee4a9bde3b328aca4633a823c23cff3cccef9e35b5`

Các ranh giới inventory, OPEN, consumers và phân biệt observations/compatibility phù hợp. Chưa thực thi command; không sửa file.
