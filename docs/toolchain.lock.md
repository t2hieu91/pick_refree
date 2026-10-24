# Exact toolchain lock - T-04

Recorded 2026-10-24, Asia/Bangkok. Windows 11 Pro x64 (observed build 10.0.26300).
This is the reviewed pre-T05 toolchain/reference environment. It is not a deployed app or Android/device acceptance.

| Tool | Exact version | Scope / source |
|---|---|---|
| Git | git version 2.55.0.windows.3 | git-scm.com/install/windows; actual readonly doctor |
| Python | 3.14.9 x64 | python.org; docs/python-runtime.json |
| uv | 0.13.5 | astral-sh/uv; docs/backend-lock-tool.json; selected backend lock tool |
| Node | 24.19.0 x64 | nodejs.org; docs/node-runtime.json |
| npm | 11.17.0 | Bundled with selected Node; no upgrade |
| PostgreSQL | 18.6 | Official EDB Windows installation, user manual outcome accepted .10def2 |
| Flutter / Dart | 3.47.1 / 3.13.1 | Existing stable SDK; Androidverification SKIPPED_BY_USER |
| Android Studio / JBR | AI-261.26222.65.2613.16025427 / 25.0.2 | Existing installation, no verification/build performed in completion |
| Android SDK / BuildTools / NDK | API36 / 36.0.0 / 28.2.13676358 | Existing candidates, no additional download or verification |
| AGP / Gradle / Kotlin | 9.1.0 / 9.3.1 / 2.4.0 | Cached Flutter-template candidates only; not Android build proof |

Backend direct candidates: fastapi0.162.0, SQLAlchemy2.1.6, Alembic1.20.1, psycopg[binary]3.3.6, uvicorn0.54.0, httpx0.28.1, pytest9.1.1.
All indirect backend versions and wheel hashes are fixed in infra/toolchain/backend.requirements.lock; acquisition is the user manual fixed-PyPI wheel set. No SQLite substitute was used.

## Web exact direct versions

- @tailwindcss/vite: 4.3.3
- @tanstack/react-query: 5.104.5
- @types/react: 19.3.0
- @types/react-dom: 19.3.0
- @vitejs/plugin-react: 6.1.2
- i18next: 26.5.7
- react: 19.3.1
- react-dom: 19.3.1
- react-i18next: 17.1.5
- shadcn: 4.22.1
- tailwindcss: 4.3.3
- typescript: 7.0.2
- vite: 8.3.5

npm is the sole Web manager. All transitive resolutions/integrity values are in infra/toolchain/web/package-lock.json, acquired manually from registry.npmjs.org. i18next/react-i18next is selected for vi/en. shadcn CLI was acquired; no init/add or product components generated.

## Actual evidence and limits

- .16: uv offline hash lock, built-in dependency check, FastAPI validation/ASGI HTTP, psycopg binary import, SQLAlchemy PostgreSQL dialect and Alembic SQL generation. No DB write/connection in this smoke; current authenticated SQL is separately reviewed under .11.
- .17: fresh offline npm restore with scripts disabled; TypeScript check, Vite+React+Tailwind production build, React SSR, QueryClient and vi/en translation.
- .18: fresh offline backend/Web restores by bootstrap, focused smokes and rejected out-of-scope destination.
- .19: actual doctor versions and selected PostgreSQL service running. No invented API/schema health endpoint; no Android command.
- .15 custom checker failed historically and is CANCELLED at user instruction, not PASS. A03 extraction nativeUNKNOWN and .10 A01/A02 failures stay immutable.
- Android build/device/browser UI/LAN/app roles/schema/migrations are not proven by this task. Androidverification is skipped by explicit user choice; product work stays in its assigned tasks.

## Offline commands

Run from repository root in PowerShell, using an execution environment allowed by your existing policy. No policy change is required or made by these scripts.
```powershell
.\infra\scripts\bootstrap.ps1 -Target Backend -Destination "$PWD\.tools\t04-completion\backend-new"
.\infra\scripts\bootstrap.ps1 -Target Web -Destination "$PWD\.tools\t04-completion\web-new"
.\infra\scripts\doctor.ps1
```
For Windows PowerShell5.1 with restricted file invocation, the reviewed execution receipts use -Command with ScriptBlock.Create(ReadAllText(script)) and explicit -WorkspaceRoot. This executes supplied source without changing an execution-policy scope.
Destinations must be fresh directories under .tools/t04-completion. Existing manual inputs and package caches are preserved. Missing cache/package or any failed command stops; no online fallback, auto repair, update or upgrade.
These scripts restore reference compatibility environments. Actual backend/Web/mobile manifests and app restores do not exist before T05 and are not fabricated here.

## Configuration handoff

infra/toolchain/toolchain.json supplies non-secret tool paths and versions. PostgreSQL is loopback127.0.0.1/::1:5432. API/Admin URLs and application DATABASE_URL/session secrets have no fabricated values; T05/T08 must supply the real typed app configuration before launch.
Dev/test/event database names and least-privilege roles must remain separate under the assigned database tasks. Never put a superuser password, DPAPI plaintext, session key or private environment file in these locks.

Independent reviewer: /root/t04_reviewer; see per-child output-review.json and final root-review.json.
