# Windows inventory — INCOMPLETE / environment access blocked

Task T-03, attempt T-03-A01. Observed at 2026-10-22T13:33:47.5710398Z from the current restricted tool environment. See [raw inventory](windows-inventory.json) and [actual command evidence](verification/T-03/inventory-run-001.json).

The command exited 0 because it captured individual probe results. **This is not a complete inventory PASS.** Port and present-device probes both failed: `Access to a CIM resource was not available to the client.` Empty arrays in those fields mean UNKNOWN, not free ports or no devices. T-03 is blocked; T-04 must not consume this as VERIFIED dependency evidence.

| Surface | Observation | Limit |
|---|---|---|
| OS / shell | Windows NT 10.0.26300.0, X64; PowerShell 7.6.5 | Current tool process environment |
| Git | `C:\Program Files\Git\cmd\git.exe`, version 2.55.0.windows.3 | Version command exit 0; project Git repository not initialized |
| Node | v24.19.0 via bundled Codex runtime | Observed executable, not evidence of an independent user toolchain install |
| npm / uv / PostgreSQL CLI | Not found on current PATH; standard Program Files PostgreSQL directory absent | PATH absence does not prove globally uninstalled |
| Python / python3 / py | WindowsApps aliases found, deliberately not executed | Actual Python installation/version unverified |
| Flutter / Dart | `D:\flutter` metadata reports Flutter 3.47.1 stable, revision 6655482ec06e547f90abf8ae7590466f4415978d; bundled Dart metadata 3.13.1 | Wrappers deliberately not executed; compatibility/cache readiness unverified |
| Android Studio | Existing Program Files metadata: AI-261.26222.65.2613.16025427 | IDE not launched; SDK/JBR compatibility not tested |
| Android SDK / Java / adb / sdkmanager | No respective commands on PATH; inspected SDK candidate absent | LOCALAPPDATA in this tool process resolves inside a sandbox package; actual user SDK path may differ; do not reinstall based on this alone |
| Permissions | Elevated admin=false; execution policies captured in JSON | No system write tested; allowed writes remain workspace/sandbox roots |
| Ports 5432/8000/5173/8080/5037 | UNKNOWN — CIM access blocked | No free-port assertion |
| Android connection | UNKNOWN — PnP CIM access blocked; no adb process observed | No ADB daemon/device command run; process absence is not proof of no connected device |

No install/update/dependency restore, migration, seed, Git initialization, Flutter/npm/sdkmanager/adb command, or PATH/firewall/service/config mutation was performed. No application/runtime/device/LAN check passed or was claimed. Original command and review artifacts are preserved. Resume requires an inventory environment able to read the required Windows port/device surfaces; retain existing observed hashes and check prior effects before any retry.
