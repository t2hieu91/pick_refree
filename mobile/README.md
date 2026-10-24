# Mobile

Flutter native Android shell using the already installed Flutter3.47.1/Dart3.13.1. The current screen contains the application identity only. No scoring, offline persistence, sync, permissions or assignment feature is simulated. Riverpod/Drift wiring belongs to its assigned functionality tasks.

Material localization resources come from the SDK; vi is the initial locale and vi/en are supported. Full app resource generation and preference persistence belong to T-13. No unit test, counter demo or new test framework is created.

Android project files and wrapper are taken from the existing SDK templates/cache; no Android build, device check or SDK download is performed in T-05. The project is a development scaffold, not a signed release. Do not run wrapper/build commands that could fetch artifacts automatically; obtain any missing SDK/Gradle/native dependency manually first.

`android/local.properties` is machine-local and ignored. Flutter/pub package configuration is restored offline using the existing cache; `pubspec.lock` belongs in Git. Android runtime/build remains explicitly unverified by the user's instruction.
