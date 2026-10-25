# Mobile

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

This module is not wired to the UI. T-21 owns atomic command/scoring/snapshot/outbox updates and dispatch serialization; T-22 owns replay/rehydration/timer handling; later tasks own checkout and upload/ACK reconciliation. The low-level transaction evidence here does not claim these workflows are implemented.

Dependencies are pinned in pubspec/lock. Drift generation is restricted by build.yaml to the local module so the nested standalone API client is not regenerated. Windows uses the already installed `winsqlite3.dll`; Android retains the package native default. Do not run native builds that might acquire missing assets automatically: any SDK/heavy/native artifacts must be prepared manually under the repository download policy. No dependency upgrade is required.

Actual T-20 evidence is in [docs/verification/T-20.md](../docs/verification/T-20.md): Windows file persistence, 115 complete fixture states, receipt/ACK guards, transaction rollback, immutable evidence, namespace/version rejection and concurrent duplicate writes. Android native linking, device restart, power loss/disk-full and end-to-end scoring/sync are not claimed. Windows system-DLL evidence cannot establish Android compatibility.
