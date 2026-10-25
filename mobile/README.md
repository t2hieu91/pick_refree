# Mobile

Thứ tự bàn giao hiện hành: [M2 chuẩn bị → M3 chấm trận → M5 dùng thử luồng thường](../docs/product-milestones.md), với [cách mở Mobile và giới hạn](../docs/product-milestones.md#r-mobile--người-dùng-mở-trên-emulatorandroid-đã-chuẩn-bị). Shell chưa kích hoạt các module T-18…T-25. Phần có mốc T-* bên dưới ghi phạm vi/bằng chứng của lần triển khai đó; không suy rằng màn hình đã có hoặc tự xóa pending để mở bản thử.

Flutter native Android shell using the installed Flutter3.47.1/Dart3.13.1. T-13 adds the application identity/description and a vi/en selector. T-20 adds a file-backed Drift storage module; it is not yet connected to the shell. Scoring command persistence, sync, permissions and assignment UI retain their own assigned tasks.

App resources use the SDK's gen-l10n with `lib/l10n/app_vi.arb` as template and matching en resources. Typed generated output is under `lib/l10n/generated`, controlled by `l10n.yaml`. All resource attributes/placeholder metadata are provided; inspect `.dart_tool/l10n_untranslated.json` and the analyzer after generation. Generated files are not hand-edited. No unit test, counter demo or new test framework is created.

Android project files and wrapper are taken from the existing SDK templates/cache; no Android build, device check or SDK download is performed in T-05. The project is a development scaffold, not a signed release. Do not run wrapper/build commands that could fetch artifacts automatically; obtain any missing SDK/Gradle/native dependency manually first.

`android/local.properties` is machine-local and ignored. Flutter/pub package configuration is restored offline using the existing cache; `pubspec.lock` belongs in Git. Android runtime/build remains explicitly unverified by the user's instruction.

## Locale preference (T-13)

- First use/invalid saved language defaults to vi, regardless of OS language. Explicit vi/en preference is restored before runApp to avoid showing the wrong language during startup. App resources are bundled; no translation/CDN service is used.
- The locale-only ChangeNotifier is constructed once in main, outside widget build. MaterialApp keeps the same identity while its locale changes; no locale key, domain/query recreation, engine event, timer reset or queue deletion is introduced. No actual scoring engine/queue exists yet, so this is a foundation invariant rather than in-match device evidence.
- Existing cached `shared_preferences2.5.5` is pinned for the non-sensitive locale string `pickle_referee.locale`; intl0.20.3 is explicitly declared for generated localizations. Original lock versions are retained. Writes are serialized so a rapid older selection cannot finish after the newer one. Unsupported saved values/read or write failures fall back/preserve in-session operation and display a translated notice. This store must never contain passwords, refresh secrets, grants or scoring records; T-11's OS secure-storage contract is separate.
- Android plugin registration/native persistence must be exercised during the user's native build/run workflow. T-13 restored Dart packages directly offline to preserve existing Android generated/user files; it does not claim registration, native cold-restart persistence, APK, iOS or device-layout proof. A missing native plugin produces the localized preference warning rather than pretending persistence succeeded.
- Every visible shell string is obtained from generated AppLocalizations; language endonyms come from the bundle. Names/IDs/error codes/UTC domain values are not translated. Future feature resources must include matching vi/en keys and typed placeholder metadata, and actual business/target-device layouts retain their own acceptance.

The agent must not automatically invoke a Flutter command that may fetch missing SDK artifacts. For this task the user ran generation manually, then the existing Dart analyzer checked the changed app/controller/generated scope successfully. Do not blindly repeat pub/install/generation. If generation is needed after editing ARB, the user-controlled command from this directory is:

```powershell
& D:\flutter\bin\flutter.bat --suppress-analytics --no-version-check gen-l10n
```

No upgrade is required. Missing artifacts must be downloaded/cached manually under the current user instructions. See [actual T-13 evidence](../docs/verification/T-13.md) for checks and remaining native/device limits.

## T-18 pure Dart scoring

`lib/scoring/scoring_engine.dart` exports ScoringContext.fromJson,ScoringEngine.ready/apply/validateState/observeTimer,EngineState,TransitionResult and ScoringError. Explicit context/setup selects both starting servers,first serving team and physical end. Full immutable state-v2 toJson retains timer/end-change/position/winner data;it is larger than the existing transport MatchState projection.

Engine has no Flutter/IO/HTTP/database/clock dependency and is not wired into the UI yet. Native scoring/persistence/upload/auth/history belong to later tasks;application must enforce deduplication,permission/revision and durability. Only approved one-game first-to-cap11/15/21 is enabled;gated actions never grant authority. See [T18 evidence](../docs/verification/T-18.md).

## Local storage foundation (T-20)

`lib/data/local/local_database.dart` opens a real Drift/SQLite file. The caller must supply an absolute app-owned path in an existing directory, plus canonical UUIDv4 actor/device IDs. Use a separate file for each actor/device namespace. A mismatched identity fails without clearing or rebinding data; logout must not delete pending evidence. There is no in-memory fallback or reset API. Close the database when its owning service stops.

Schema version 1 is the initial shipped local schema. Initialization is transactional; connections enable foreign keys, WAL, FULL synchronous writes and a busy timeout. Unknown upgrade/downgrade versions and nonempty unversioned databases are rejected without deleting records. There is no historical v1-to-v2 migration yet; a future version requires an explicit forward migration and preservation evidence.

The generated Drift tables provide immutable cache revisions, original candidate documents, full state-v2 snapshots, accepted anchors/receipts, upload request evidence, and mutable local-head/outbox metadata. Full snapshots retain timer, end-change, winner, positions and score-call fields, including nulls. Candidate IDs bind their complete document and supplied fingerprint: `appendCandidate` returns false for an exact retry with reordered JSON keys and throws on conflicting content. Different evidence may share an epoch/sequence under different IDs. Fingerprint computation and authenticated receipt validation remain application responsibilities; storing a receipt is not proof of server authority.

History cannot be updated/deleted. Foreign keys and binding triggers reject invalid heads/anchors and ACK metadata without a matching receipt/event/fingerprint/generation. Inserting a receipt never automatically marks a queue row synced or advances an anchor. Pending events, old generations and old cache versions remain available for reconciliation. Public grant IDs/capability metadata may be stored; OPEN-16 authority/expiry policy remains unresolved. Passwords, tokens and grant secrets belong in the separate secure-storage contract. Recursive JSON guards reject reserved credential field names (snake/camel/kebab forms); they are a defensive guard, not a detector for arbitrary secret text under misleading names. `last_error_code` stores a bounded code, not a raw exception or response containing credentials.

This module is not wired to the UI. The T-21 command boundary is described below; T-22 owns replay/rehydration/timer handling, and later tasks own checkout and upload/ACK reconciliation. T-20's low-level transaction evidence alone does not establish those workflows.

Dependencies are pinned in pubspec/lock. Drift generation is restricted by build.yaml to the local module so the nested standalone API client is not regenerated. Windows uses the already installed `winsqlite3.dll`; Android retains the package native default. Do not run native builds that might acquire missing assets automatically: any SDK/heavy/native artifacts must be prepared manually under the repository download policy. No dependency upgrade is required.

Actual T-20 evidence is in [docs/verification/T-20.md](../docs/verification/T-20.md): Windows file persistence, 115 complete fixture states, receipt/ACK guards, transaction rollback, immutable evidence, namespace/version rejection and concurrent duplicate writes. Android native linking, device restart, power loss/disk-full and end-to-end scoring/sync are not claimed. Windows system-DLL evidence cannot establish Android compatibility.

## Atomic local commands (T-21)

`lib/data/local/local_command_writer.dart` connects the pure engine to the existing SQLite schema. It is an internal persistence service, not a permission service: a future T-23 caller must verify checkout/authority before invoking it. No scoring UI, grant expiry, handover or automatic permission decision is enabled here. Construct the writer with the database, immutable scoring context and exact match/generation/epoch/manifest/grant/ruleset binding. A ready full snapshot, accepted anchor and local head must already exist; missing, inconsistent, branched or gapped data is rejected for reconciliation instead of reset or guessed recovery.

Dispatch supplies exactly `event_id`, `event_type`, `payload` and `client_created_at`. The event ID is the stable action ID: reuse it for retries of one intent. A different ID means a different action; there is no time-based debounce that drops genuine taps. The service freezes submitted JSON, serializes dispatch by database/match, reserves SQLite's writer before reading the head, and applies the engine to the persisted full state. In one transaction it writes the candidate, full snapshot, pending outbox row and next local sequence/head. Accepted anchors/revisions and receipts are never advanced or fabricated. Sequence follows the persisted local head and accepted prefix; it is not reset by UI or retry.

An exact retry verifies the immutable candidate fingerprint and matching snapshot/outbox bundle before returning a duplicate. It does not reapply scoring and returns the latest current head, not an obsolete per-action state. Reusing an ID with different content fails `IDEMPOTENCY_KEY_REUSED`. Candidate-only evidence cannot masquerade as an acknowledged command. Source/version, corrupt state and unresolved branch/gap failures preserve all evidence. Existing engine gates for Undo/correction/submit remain unchanged.

Only a `LocalCommitResult` returned after SQLite commit has `saved=true`. A failure returns no success result; `LocalCommandFailure` exposes a bounded error code and `saved=false`, without raw database messages. Retain the original intent ID and reconcile/retry after errors or lost responses: a failed invocation does not prove that an earlier attempt never committed. No product UI should show a success before awaiting this result or remove pending data after an error. SQLite_FULL, constraint failure and pre-commit process termination cannot leave half a command; after-commit termination is recovered by exact-ID retry.

Candidate fingerprints use contract-v1 sorted UTF-8 JSON/SHA256, with UTC strings normalized to the backend representation. The already installed `crypto3.0.7` dependency is now direct; no version or SDK upgrade was performed. No SQLite schema/migration change was needed.

[T-21 verification and platform limits](../docs/verification/T-21.md). The shell still does not invoke this service.


## Recovery and timer continuity (T-22)

`LocalMatchRecovery(database, engine, binding).restore()` in `lib/data/local/local_match_recovery.dart` reads a consistent SQLite transaction. The default is read-only. It validates the selected accepted checkpoint,source/spec binding,candidate fingerprints,original creation anchors,contiguous unique sequence and queue/receipt metadata,then replays the complete suffix to the current local counter. Replay follows event sequence,not client timestamps. ACKed events after an unchanged anchor still contribute exactly once to local state. A receipt alone never changes queue status. No ACK,anchor/revision advance,grant or permission is manufactured.

The result contains the full state,all non-ACKed `pending` records,current-source `active_pending`,and complete retained `queue_evidence`. Other generations/epochs and CONFLICT entries remain visible;`requires_reconciliation` must be respected by future application/sync callers. Active means matching the selected source,not permission or upload eligibility. Missing/gapped/branched history,bad fingerprints,unknown sources/specs or missing required receipts fail without deleting records or renumbering counters.

A corrupt or semantically wrong working snapshot can be reconstructed from the accepted checkpoint and checked log. A corrupt accepted checkpoint can only be rebuilt from an earlier compatible accepted checkpoint plus a complete unambiguous receipt-backed prefix;otherwise recovery fails. Accepted checkpoints/receipts are supplied by the future authenticated checkout/sync boundary:local structural validation and SHA256 are not proof of server authority or protection against an attacker forging an entire accepted root. A coherent forged accepted root without independent trusted history cannot be diagnosed here.

If `persisted_head_matches` is false,the returned state is rebuilt in memory and the existing head is untouched. To materialize it,call restore with `repairedSnapshotId` set to an application-generated fresh UUIDv4. In one writer-reserved transaction,the service appends a new immutable LOCAL snapshot and changes only the head pointer. It never overwrites the damaged snapshot,accepted anchor,event history,outbox or sequence. Wait for the Future to succeed before treating the repaired checkpoint as installed. ID collision/failure rolls back;repeat after a committed repair is a no-op. Historical event-specific snapshots are deliberately not rewritten:T21 may still refuse an old intent retry whose original snapshot bundle is corrupt,rather than acknowledge unproven integrity. Preserve that evidence for reconciliation;new commands can use the repaired current head.

`RecoveryTimerClock` in `recovery_clock.dart` observes a validated immutable EngineState. Supply an explicit UTC/monotonic/domain reading and a nonnegative `allowedClockDrift` based on the real clock adapter's precision;there is no hardcoded production tolerance or authorization expiry. An optional `RecoveryTimerOrigin` must be the original reading for that timer start_event_id,with matching persisted start instant and proven same monotonic domain. Never create a new origin at restart for an already running timer. Without that proof,the result is UNVERIFIED_RESTART with unknown remaining seconds/warning;the original start,duration,quota,end-change and interruption remain unchanged. Backward/forward wall jumps,monotonic reversal or domain/origin mismatch produce a latched CLOCK_ANOMALY. A verified clock uses monotonic elapsed time,ceil-second display and the existing15second reminder. At0seconds the referee still confirms continuation;no event,timer reset,quota change or auto-resume is generated. Pause has no invented countdown. Device clock wiring/notification and controls belong to T30;the shell does not invoke these services yet.

[T-22 verification and platform limits](../docs/verification/T-22.md). Android/physical reboot and power loss remain unverified.


## Foreground upload worker (T-25)

Create SyncWorker in the application isolate with the actor/device LocalDatabase,versioned engine/frozen binding and an authenticated UploadTransport. MobileUploadTransport accepts an explicit backend origin and an access-token callback from the session feature;never put credentials in SQLite or logs. Call start while the feature is active,notifyCommitted after durable scoring,notifyConnectivityRestored on reconnect,and resumeAfterAuthentication only after valid login/session restoration. Await close before disposing the database. Timer/transport do not run as an Android OS background service.

Requests and backoff survive restart. Successful HTTP alone is not ACK:only matching receipts are saved atomically with queue flags and a proven anchor. AUTH_REQUIRED pauses;CONFLICT preserves evidence for authorized reconciliation;STORAGE_ERROR pauses automatic work until storage is repaired and worker restarted. Do not clear/reset pending data or overwrite it with a fetched snapshot. Reconnect also checks authority/generation when no events wait. Feature screens/auth storage/onboarding are wired in their own tasks;this worker is not auto-enabled by the shell app.

Actual native SQLite/backend verification and platform limits:../docs/verification/T-25.md. No schema/dependency change,download or upgrade is needed for this implementation.
