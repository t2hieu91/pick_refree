# Các task chưa hoàn thành

Nguồn: docs/task-status.json revision124 và plan.md. Tổng60task gốc: T-04 BLOCKED_DECISION, T-05–T-63 NOT_STARTED.

T-04 chờ lựa chọn quyền Administrator/UAC cho PostgreSQL installer hoặc phương án portable được duyệt. Stop latch vẫn bật; danh sách này không cấp quyền hoặc tự đóng OPEN.

Các task con T-04.1–T-04.5 đã VERIFIED; Python/Node có verification revision2 tại D, uv đã recovery. Task cha T-04 còn PostgreSQL, các phần toolchain/compatibility/toolchain lock và bootstrap/doctor.

| Task | Trạng thái | Nội dung theo plan |
|---|---|---|
| T-04 | Chờ quyết định | Cài theo phạm vi được giao; compatibility smoke; `docs/toolchain.lock.md`, công cụ lock và script bootstrap/doctor |
| T-05 | Chưa bắt đầu | Skeleton ba app, package config, Git ignore/editor config, AGENTS.md ngắn dẫn state-first/common rules/stop latch của plan |
| T-06 | Chưa bắt đầu | Manifest/check runner và state coordinator: schema/CAS/checkpoint/recovery/impact/evidence validity; import/contract/protected-path/i18n gates |
| T-07 | Chưa bắt đầu | Glossary, state matrix, ownership boundaries, lock-order spec |
| T-08 | Chưa bắt đầu | DTO/event/error schemas, OpenAPI export, client generation proof |
| T-09 | Chưa bắt đầu | Golden scoring/sync fixture set; expected từng bước, rule mapping |
| T-10 | Chưa bắt đầu | Các manifest con: schema/constraints; primitive transaction journal/cursor theo commit + outbox append; active resource reservation guard |
| T-11 | Chưa bắt đầu | Local auth/session/device binding/scoped RBAC/admin bootstrap |
| T-12 | Chưa bắt đầu | Web i18n vi/en, locale preference, errors/formatting adapters |
| T-13 | Chưa bắt đầu | Flutter l10n vi/en, local preference |
| T-14 | Chưa bắt đầu | CRUD giải/division/court, config versions/lifecycle |
| T-15 | Chưa bắt đầu | Player/TeamRegistration, doubles validation/duplicate warnings |
| T-16 | Chưa bắt đầu | Referee accounts/assignment lifecycle/audit |
| T-17 | Chưa bắt đầu | Pure Python scoring engine |
| T-18 | Chưa bắt đầu | Pure Dart scoring engine |
| T-19 | Chưa bắt đầu | Parity runner + invariant/property scenarios deterministic |
| T-20 | Chưa bắt đầu | Drift schema/cache/candidate log/snapshot/outbox/receipt metadata + migration |
| T-21 | Chưa bắt đầu | One local command transaction, command serialization/tap handling |
| T-22 | Chưa bắt đầu | Rehydrate snapshot+suffix, timers/restart/clock anomaly |
| T-23 | Chưa bắt đầu | Checkout manifest/ownership tách grant SETUP_ONLY và EXECUTE_MATCH; atomic reservation sân/VĐV/trọng tài hiện tại trước cấp quyền start offline |
| T-24 | Chưa bắt đầu | Server upload verifier/atomic suffix/receipts/evidence |
| T-25 | Chưa bắt đầu | Mobile upload worker/backoff/receipt transaction/reconnect |
| T-26 | Chưa bắt đầu | Normal handover: freeze→sync→transfer→new snapshot |
| T-27 | Chưa bắt đầu | Forced handover/reconciliation/evidence quarantine |
| T-28 | Chưa bắt đầu | Nhiệm vụ/cache/offline readiness; điểm danh/tung xu/chọn quyền/setup game |
| T-29 | Chưa bắt đầu | Court renderer + hai nút thắng pha + score call/receiver |
| T-30 | Chưa bắt đầu | Timeout/pause/change ends/between games controls |
| T-31 | Chưa bắt đầu | Replay + Undo theo policy đã duyệt |
| T-32 | Chưa bắt đầu | Privileged in-match setup/score correction, reason/preview |
| T-33 | Chưa bắt đầu | Dispatcher outbox/journal đã có primitive ở T-10; scoped WS/subscription/replay |
| T-34 | Chưa bắt đầu | Dashboard cards/filters/history/freshness |
| T-35 | Chưa bắt đầu | Web reconnect/catch-up/snapshot+revision; monotonic REST/WS/mutation cache; server restart |
| T-36 | Chưa bắt đầu | Một trận thật xuyên chuỗi, ngắt mạng/restart/sync; hoàn tất local, chưa tự official |
| T-37 | Chưa bắt đầu | Group membership + round-robin pairs |
| T-38 | Chưa bắt đầu | Thứ tự tránh liên tiếp có bounded exact search |
| T-39 | Chưa bắt đầu | Ranking policy version/standing from confirmed results |
| T-40 | Chưa bắt đầu | Bracket structure/DAG/typed slot sources/validator |
| T-41 | Chưa bắt đầu | Slot resolver, qualification, BYE progression theo template duyệt |
| T-42 | Chưa bắt đầu | Manual override/swap/lock + provenance |
| T-43 | Chưa bắt đầu | Manual planned schedule/court interval check + participant candidates |
| T-44 | Chưa bắt đầu | Hoàn thiện planned/actual court integration, Dashboard và chuyển sân trên guard/reservation đã có ở T-10/23 |
| T-45 | Chưa bắt đầu | Submit final boundary/seal regular stream/derived summary |
| T-46 | Chưa bắt đầu | Confirmation workflow theo OPEN-04, result versions |
| T-47 | Chưa bắt đầu | Atomic confirmed result→standing→slots→dependent match revisions |
| T-48 | Chưa bắt đầu | Correction impact preview/DAG affected set/token revisions |
| T-49 | Chưa bắt đầu | Correction apply, result version/invalidation/conflict + audit |
| T-50 | Chưa bắt đầu | Web giải/nội dung/VĐV/đội/sân forms; chia manifest theo từng feature trước giao |
| T-51 | Chưa bắt đầu | Web groups/pairing/standing/policy decisions |
| T-52 | Chưa bắt đầu | Web bracket sources/resolution/manual swaps/locks |
| T-53 | Chưa bắt đầu | Web schedule/court/referee assignment/live operational edits |
| T-54 | Chưa bắt đầu | Web pending result/confirm/correction/evidence impact |
| T-55 | Chưa bắt đầu | Stable event mode build/start/stop/health/Android package |
| T-56 | Chưa bắt đầu | Backup manifest/checksum/restore riêng/recovery-generation đối soát |
| T-57 | Chưa bắt đầu | docs setup-windows/development, exact commands/expected outputs |
| T-58 | Chưa bắt đầu | user-admin + workflow live edits/results |
| T-59 | Chưa bắt đầu | user-referee + offline/ACK/handover |
| T-60 | Chưa bắt đầu | operations/troubleshooting: LAN/clock/token/queue/restore/lost device |
| T-61 | Chưa bắt đầu | Full acceptance run nhiều nội dung/bảng/nhánh/manual/offline |
| T-62 | Chưa bắt đầu | Đo capacity/latency/UI theo mục tiêu được chốt |
| T-63 | Chưa bắt đầu | Review kiến trúc/quyền/sync/migration/docs/state/history/checkpoints/impact, release checklist local |
