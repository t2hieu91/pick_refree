# Bàn giao

- generated_from_state_revision: 209
- last_transition_id: EVT-T10-20261024-209
- T-10 VERIFIED definition2: scoped PostgreSQL schema/3 immutable Alembic revisions, sync SQLAlchemy journal/outbox và active resource guard primitives.
-18 real-DB check groups đạt: clean+upgrade giữ Unicode, cursor commit-order hai session, commit-time rollback, unique/atomic reservations, scoped FK/history/outbox/role guards và allocation revision1/2. Source/docs/evidence refs trong docs/verification/T-10.md.
- OWNED TEST CLUSTER STOPPED: .tools/t10/runtime.json, PGDATA .tools/t10/pgdata, port56123. Service PostgreSQL chính vẫn Running; không thay data/role/config thật. Không mở lại test server hoặc rerun migrate mù.
- Failure SQL kiểm chứng JSON/bind giữ lịch sử; đã sửa tham số, chỉ chạy tiếp phần thiếu. Applied migration hashes .tools/t10/applied-migration-hashes.json; tuyệt đối không sửa revision đã áp dụng.
- Chưa auth/grant/scoring/sync/result handlers, full crash durability hoặc Android business integration; OPEN giữ nguyên. Primitive caller phải kiểm quyền/policy/revision, record_change và không commit thủ công.
- T-08/T-09/T-10 và user Flutter/.vscode chưa commit/push. Không unit test/checker/helper/reviewer/download/upgrade, chưa T-11 hoặc task khác.
