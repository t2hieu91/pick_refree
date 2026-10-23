# Windows inventory — host observations, final review pending

T-03 / T-03-A01, observed 10/22/2026 13:39:49. Current report projects [host run 002](verification/T-03/inventory-run-002.json). [Sandbox run 001](verification/T-03/inventory-run-001.json) and [partial report](verification/T-03/partial-inventory-001.md) remain historical. Host access was explicitly authorized and independently reviewed. No install/migration/seed/config/cache writes were requested.

## Tools on current host command PATH

| Tool | Discovery | Version probe | Paths |
|---|---|---|---|
| git | ON_PATH | git version 2.55.0.windows.3 | C:\Program Files\Git\cmd\git.exe<br>C:\Users\Trung Hieu\.cache\codex-runtimes\codex-primary-runtime\dependencies\native\git\cmd\git.exe |
| node | ON_PATH | v24.19.0 | C:\Users\Trung Hieu\.cache\codex-runtimes\codex-primary-runtime\dependencies\node\bin\node.exe |
| npm | NOT_ON_PATH | Not executed / not on PATH |  |
| python | ON_PATH | SKIPPED_STORE_ALIAS — Avoid launching store/app alias | C:\Users\Trung Hieu\AppData\Local\Microsoft\WindowsApps\python.exe |
| python3 | ON_PATH | SKIPPED_STORE_ALIAS — Avoid launching store/app alias | C:\Users\Trung Hieu\AppData\Local\Microsoft\WindowsApps\python3.exe |
| py | ON_PATH | SKIPPED_STORE_ALIAS — Avoid launching store/app alias | C:\Users\Trung Hieu\AppData\Local\Microsoft\WindowsApps\py.exe |
| uv | NOT_ON_PATH | Not executed / not on PATH |  |
| psql | NOT_ON_PATH | Not executed / not on PATH |  |
| postgres | NOT_ON_PATH | Not executed / not on PATH |  |
| pg_dump | NOT_ON_PATH | Not executed / not on PATH |  |
| flutter | ON_PATH | NOT_EXECUTED — Wrapper may initialize/cache SDK; direct executable version only | D:\flutter\bin\flutter.bat<br>D:\flutter\bin\flutter |
| dart | ON_PATH | NOT_EXECUTED — Wrapper may initialize/cache SDK; direct executable version only | D:\flutter\bin\dart.bat<br>D:\flutter\bin\dart |
| java | NOT_ON_PATH | Not executed / not on PATH |  |
| adb | NOT_ON_PATH | Not executed / not on PATH |  |
| sdkmanager | NOT_ON_PATH | Not executed / not on PATH |  |
| winget | ON_PATH | SKIPPED_STORE_ALIAS — Avoid launching store/app alias | C:\Users\Trung Hieu\AppData\Local\Microsoft\WindowsApps\winget.exe |

## Existing SDK/IDE observations

- C:\Users\Trung Hieu\AppData\Local\Android\Sdk: exists=True.
  - C:\Users\Trung Hieu\AppData\Local\Android\Sdk\platforms: android-36, android-37.0
  - C:\Users\Trung Hieu\AppData\Local\Android\Sdk\build-tools: 36.0.0
  - C:\Users\Trung Hieu\AppData\Local\Android\Sdk\platform-tools: 
  - C:\Users\Trung Hieu\AppData\Local\Android\Sdk\cmdline-tools: latest
  - C:\Users\Trung Hieu\AppData\Local\Android\Sdk\emulator: bin64, drivers, include, lib, lib64, qemu, resources
- C:\Program Files\Android\Android Studio: exists=True.
  - C:\Program Files\Android\Android Studio\product-info.json: {"version":"AI-261.26222.65.2613.16025427","build_number":"261.26222.65.2613.16025427"}
- C:\Users\Trung Hieu\AppData\Local\Programs\Android Studio: exists=False.
- C:\src\flutter: exists=False.
- C:\flutter: exists=False.
- C:\Users\Trung Hieu\development\flutter: exists=False.
- C:\Program Files\PostgreSQL: exists=False.
- D:\flutter: exists=True.
  - D:\flutter\bin\cache\flutter.version.json: {"frameworkVersion":"3.47.1","channel":"stable","repositoryUrl":"https://github.com/flutter/flutter.git","frameworkRevision":"6655482ec06e547f90abf8ae7590466f4415978d","frameworkCommitDate":"2026-08-19 10:07:23 -0700","engineRevision":"5d531788691ec3404cac0cee66ead4007b177363","engineCommitDate":"2026-08-18 23:36:01.000Z","engineContentHash":"11d79658c444477b06513d32b52c8c4ccb7276b0","engineBuildDate":"2026-08-19 10:19:20.672","dartSdkVersion":"3.13.1","devToolsVersion":"2.60.0","flutterVersion":"3.47.1"}

## Permissions, ports and Android

- OS Microsoft Windows NT 10.0.26300.0, architecture X64, PowerShell 7.6.5; elevated administrator=False. Execution policies are captured as native enum values in JSON; no policies changed.
- Requested port listeners: 5432, 8000, 5173, 8080, 5037. Probe succeeded with 0 matching listener(s) at observation time. This is not a reservation or guarantee that these ports remain free.
- Present PnP matching Android/ADB: 0; CIM probe succeeded. Existing adb process=False. Device connection remains NOT_VERIFIED; no adb daemon/device command run.

## Limits and next consumer

Node is observed through the bundled Codex runtime; npm is not on current PATH. Python commands are WindowsApps aliases deliberately not executed. Flutter stable 3.47.1 / Dart 3.13.1 are metadata observations, not compatibility smoke. Android SDK exists at the actual user LocalAppData path; platform folders android-36/android-37.0 and build-tools 36.0.0 are present, but exact SDK package revisions must be read/verified in T-04. The folder name latest for cmdline-tools is an observed directory name, not a version lock. Java/adb/sdkmanager are not on PATH; their absence there is not proof that bundled SDK/JBR tools are uninstalled. PostgreSQL executables are not on PATH and its standard Program Files root was not found; alternate installations remain unverified. Do not reinstall any tool solely from PATH absence.

T-04 may consume only the independently reviewed complete inventory, then must do its own scoped compatibility/toolchain work. No application build, database health, Android/LAN/device compatibility or T-06 enforcement PASS is claimed by this inventory.
