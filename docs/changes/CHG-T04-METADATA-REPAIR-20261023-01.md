# CHG-T04-METADATA-REPAIR-20261023-01

Authority: current T-04-only user authorization and necessary correction of coordinator-written metadata. No product scope expansion.

Incident: coordinator Claim r147->148 serialized PowerShell 5.1 extended array scalars as objects such as {Length:4}. Post-commit DAG/type checks detected this before observer/installer execution. Preserve r148 snapshot bytes and append-only event148; do not reuse faulty coordinate.ps1.

Known scope: reconstruct correct JSON types from immutable pre-claim r147 backup (SHA256 0dcaf9ee69ba64bfa512f8c4a3bbd1cb5fd2315af1e7affa148d329c83aade8a), retain narrower authorized scope, persist T-04.7 INTERRUPTED/native UNKNOWN and parent blocked. A new r149 repair event contains full corrected state patch. No VERIFIED status created, other task values restored exactly to147. Old malformed event is historical evidence, not authoritative current dependency state.

Allowed: this change; docs/verification/T-04.7/reconcile-001/repair-metadata.py, repair-dry-run.json, repair-result.json, metadata-repair-review-001.json, metadata-repair-output-review-001.json; docs/checkpoints/T-04.7/reconcile-state-before-r148.json, reconcile-003-metadata-repair.json; docs/.task-status-t04-r149.tmp, docs/task-status.json, docs/task-history.jsonl, docs/handoff.md and exclusive docs/.coordinator.lock handle. Read-only baseline/source/checkpoint/history pins. All other paths protected.

Checks: exact reviewer approval of repair and input hashes; dry run and JSON scalar roundtrip; all history revisions and event IDs; baseline147 vs its history/checkpoint; current148 vs its event; task key set, definition/dependency equality, valid DAG and OPEN set; all other tasks semantically identical147; FileShare.None lock held by fixed PowerShell parent; CAS hashes immediately before atomic replace; immutable backup/checkpoint; readback before audit append; handoff generation; independent final review.

Impact: current corrupted references across tasks are restored, not redefined. Original current statuses outside T-04 are retained from147. No requirements/plan/decision/fixture/application/toolchain/system changes. Snapshot149 may become authoritative only after successful replace/readback. Never truncate history or restore an older revision number. Any unexpected hash/schema/output/CAS problem stops with incident evidence.
