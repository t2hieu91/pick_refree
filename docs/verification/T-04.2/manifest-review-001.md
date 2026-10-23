# Independent manifest review 001

Reviewer: /root/review_t01. Raw report:

CHANGES_REQUIRED — T-04.2 chưa được chạy phase.

Source pin đúng: official index xác nhận full `pythoncore-3.14-64`, URL và SHA256 `874d01…0191`; Windows docs cho phép extract offline ZIP và chạy trực tiếp, không đăng ký install. Official index: https://www.python.org/ftp/python/3.14.9/windows-3.14.9.json . Windows documentation: https://docs.python.org/3.14/using/windows.html#offline-installs .

Parser check exit **0**; không chạy runtime command.

Cần sửa:

1. **Reparse containment:** hiện chỉ kiểm `.tools`. Existing `.tools/downloads` hoặc `.tools/smoke` junction có thể dẫn download/venv ra ngoài workspace. Kiểm tất cả existing ancestors và leaf liên quan trước mỗi phase, gồm archive/partial, target/runtime và smoke paths; reject reparse points.
2. **Smoke executable provenance:** hash archive không xác minh extracted runtime hiện hành. Trước chạy interpreter, đối soát runtime với fingerprint extraction đã lưu hoặc verified archive; không chỉ hash `python.exe` sau execution. Kiểm loaded runtime files/reparse state đủ để không chạy target bị thay.
3. **Preexisting effects:** Download chỉ báo `target_exists`, không dừng; Smoke kiểm existing venv sau runtime invocation. Đưa các phase-specific preconditions về trước action đầu tiên và giữ bằng chứng khi phát hiện target/partial/smoke chưa đối soát.

Giữ three-phase checkpoints, predecessor exit guards, existing Python protection và parent unfinished.

SHA256 hiện tại:

- Parent: `99489f22f36bc7c22105d4c20595311eb69f01bfc6fd1003e84c4d97ab27a03c`
- Child: `83e2622f356c410f2565d5c484bb9190889f2ff5b27239bfcfb240e4dda21167`
- Impact: `ce9ce11a5a52725c8f3b322df407dd0888a5b7cf95243f3ab12e4018cbaf2082`
- Command: `770c6b55ad0363dcbb17614ec12ff52d70c9c3f09902d6ca6915824b55a4a77f`

Không sửa file hoặc thực thi phase.
