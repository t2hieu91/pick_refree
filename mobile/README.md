# Mobile

Flutter native Android shell using the installed Flutter3.47.1/Dart3.13.1. T-13 adds the application identity/description and a vi/en selector. No scoring, SQLite outbox, sync, permissions or assignment feature is simulated. Riverpod/Drift wiring belongs to its assigned functionality tasks.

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
