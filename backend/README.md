# Backend

M4 adds scoped Dashboard snapshot/history/journal and cookie-authenticated WebSocket transport; see [realtime contract](../contracts/api/realtime.md). `wsproto==1.3.2` is pinned with its official wheel hash; it reuses the already pinned h11. The dispatcher belongs to Backend and reads the existing PostgreSQL journal/outbox, with no broker or extra product app.

User-approved M4 development contact: set process `DASHBOARD_DEV_PRESENCE=true` with `APP_ENV=dev` or `test`, and apply forward revision0010_presence to the explicitly selected database. The active owning Mobile may POST its generation/grant/epoch to `/api/v1/matches/{id}/presence`; this updates a separate presence revision and the existing journal, never scoring head/receipts/ownership/grant expiry/resources. Snapshot exposes contact and a 15-second stale threshold. Without this explicit dev flag, source freshness is UNKNOWN and heartbeat is disabled (503). This is not a production SLA/configuration.

Thứ tự bàn giao hiện hành và cách mở bản tích hợp: [mốc sản phẩm, R-API](../docs/product-milestones.md#r-api--chạy-backend-cho-bản-tích-hợp). API/DB đã có không có nghĩa Web/Mobile đã nối màn hình; state và báo cáo task là nguồn trạng thái, các phần T-* bên dưới giữ ngữ cảnh của từng lần triển khai.

Application entrypoint: `src/pickle_referee/main.py`. `/health` reports process liveness only. T-10 supplies persistence primitives; T-11 adds local authentication/scoped guards and T-14 implements tournament/division/court management APIs. Health does not claim database or authentication readiness.

The selected manager is uv. `requirements.lock` is the exact hash lock already exercised in T-04, including the existing development tools; no new test framework is introduced. `pyproject.toml` declares runtime and development dependencies. This is a source application (`tool.uv.package=false`); no editable package build or build-backend download is needed.

From the repository root, using the restored local environment:

```powershell
& .\backend\.venv\Scripts\python.exe -m uvicorn pickle_referee.main:app --app-dir backend/src --host 127.0.0.1 --port 8000
```

Open `http://127.0.0.1:8000/health`. The expected liveness body is `{"status":"ok","service":"backend"}`. Interactive schema is at `/docs`; T-08/T-11/T-14 export the typed contract to `contracts/api/openapi.json`.

Local `.env` files stay outside Git. The example is configuration guidance, not an operational database selection or secret. No file is implicitly loaded; installed PostgreSQL service/data/accounts are untouched by the skeleton. T-10 was verified in its own temporary PostgreSQL cluster.

T-08 adds versioned typed transport schemas under `shared/contracts`. T-11 implements auth routes; shared scoring/upload DTO components remain contracts for future handlers. [Wire semantics](../contracts/api/README.md) distinguish schema validation from engine/authorization/transaction checks. [Export/client instructions](../contracts/codegen/README.md) describe the existing generator and offline cache; never edit generated outputs by hand. The canonicalizer fingerprints immutable candidate creation data, excluding upload anchors. No schema here decides an OPEN policy or accepts scores into a database.

## PostgreSQL schema and migrations (T-10)

Use the existing Alembic/SQLAlchemy/psycopg environment. Server persistence uses synchronous SQLAlchemy Session only; no async engine/session mix. `shared/persistence/database.py` requires all three private/process settings before opening a connection:

| Setting | Contract |
|---|---|
| APP_ENV | dev, test or local_event; never inferred. |
| DATABASE_URL | postgresql+psycopg URL with explicit local loopback host, user, port and database. Secret if credentials are present; do not print or pass it on a command line. |
| EXPECTED_DATABASE | Exact database name, namespace pick_refree_dev_, pick_refree_test_ or pick_refree_event_ matching APP_ENV. No fallback to an event database. |

Session timezone is UTC. No database or role is created by application startup, config loading or migration env. Provision the intended database/least-privilege role separately under its authorized task. Then, from the repo root with those settings already supplied privately:

```powershell
& .\backend\.venv\Scripts\python.exe -B -m alembic -c backend/alembic.ini current
if ($LASTEXITCODE -ne 0) { throw 'Database target/current revision check failed' }
& .\backend\.venv\Scripts\python.exe -B -m alembic -c backend/alembic.ini upgrade head
if ($LASTEXITCODE -ne 0) { throw 'Migration failed; stop' }
```

Revisions0001_schema,0002_primitives and0003_history_guards are immutable after successful application. Fixes add a forward revision. Destructive downgrade is deliberately rejected; do not drop/recreate a database to make an upgrade pass. Initial schema has no default admin, real event seed or implicitly selected scoring profile. It accepts the three approved first-to-cap profile IDs; null configuration remains unconfigured until a feature supplies it.

Tables cover tournament/division/player participation/doubles/courts/referees/matches, frozen execution manifests, current writer ownership, accepted events/receipts, candidate evidence, snapshots, result versions and audit; journal/outbox and execution resources supply later feature transactions. T-11 adds auth users/scoped roles/devices/sessions/refresh history in0004_auth. Groups/brackets/schedule expansion belongs to its feature migration. UUID columns are storage types; API validators/ID creators enforce UUIDv4. Actor/device UUID columns do not authenticate a caller.

Player identity is stable, with TournamentPlayer associations for scope and multiple divisions; names are not unique identity. Composite FKs constrain scope. Candidate branches may share proposed event sequence; accepted match_id+sequence and event_id are unique. Accepted history/receipts/manifests/audit are protected from update/delete; candidate original body is immutable while processing_status can change. Result contents are immutable with explicit current-version supersession. History cleanup/retention is not implemented without policy.

## Transaction and resource primitives

`make_engine`/`make_sessions` construct the standard engine/session factory. Use `mutation(sessions, scope_ids, entity_locks)` for a short write transaction; it owns commit/rollback. Callers must not manually commit/rollback or bypass the unit with another connection. Validate RBAC/expected revisions and declare the whole affected lock set first; do not call network/UI or wait for a person while holding database locks.

1. Scope journal heads are locked by sorted tournament UUID. A deferred FK permits creating the explicitly named new tournament in the same transaction.
2. Declared match/resource rows lock by sorted UUID, kind breaks ties. Discovering missing locks requires rollback/recompute, not taking them in a different order. Scope checks remain mandatory for the future handler.
3. Write domain changes through unit.session; call unit.record_change with explicit entity ID/revision/operation for every observed mutation. One cursor per changed scope/transaction, allocated while the scope head remains locked; no cursor for a no-op. Domain data, journal and outbox commit/rollback together.
4. Read unit.committed_cursors only after successful context exit, then respond/publish. Outbox references immutable journal payload; delivery marking is idempotent and does not append domain changes. Dispatcher/catch-up remains T-33 onward. Snapshot reads require one REPEATABLE READ READ ONLY transaction for data and cursor; cursor is not MAX of a preallocated sequence or a timestamp.

`reserve_resources` requires declared match/resource locks, current match epoch and scoped typed resources. A global key per kind/stable physical ID and partial unique index guarantee one active holder, including players shared across division/tournament scopes. Resource rows bind court/player/referee to the match tournament via FKs. Bundle insertion is atomic; conflicts never grant a partial set. `release_resources` is explicit, keeps the history row and returns zero for an already released set; it does not infer release from heartbeat, planned time or local finish.

Each reservation has exactly two immutable lifecycle states, acquired then first release. Notification revision is **per allocation row**:1 while released_at is null,2 after release. Projection queries use that same CASE expression; entity_id is the reservation UUID, never the match UUID or writer epoch. Multiple resource changes share one journal cursor; release of an unchanged set emits none. Relocation/ownership transfer creates new allocations and preserves released rows.

These are primitives, not grant/auth/scoring services. T-23 must validate the exact court/four distinct players/referee set, frozen rules/participants, capability and policy, and update barrier/epoch/head/revision/grant in the same transaction. T-24 must validate canonical event identity, contiguous accepted head, replay and receipts and record audit/journal/outbox atomically. DB structure alone does not validate sports transitions, four-person readiness, actor authority or complete event history; raw structural test rows are not authorized matches. No manual SQL scoreboard edit or bypass route is provided.

[Actual T-10 checks and historical environment limits](../docs/verification/T-10.md). Historical test clusters/configuration are not real-event environments.

## Local authentication (T-11)

Revision0004_auth is applied and immutable in the isolated test databases, alongside0001..0003. Nothing is migrated automatically at application startup. The real event DB/service was not changed. Apply forward migrations only to an explicitly provisioned target with the migration role; the runtime role needs scoped DB access and DML permissions, never superuser/schema creation.

Auth routes: POST `/api/v1/auth/login`, POST `/refresh`, GET `/me`, POST `/logout`, DELETE `/devices/{device_id}`. The last four use the same `/api/v1/auth` prefix. The [auth contract](../contracts/api/auth.md) defines cookie/CSRF, device binding, scoped application guards, Mobile OS storage requirements and consumers still to integrate.

API session deadlines approved by the user: Web24h absolute; Mobile access24h capped by a refresh family ending7days after initial login. Refresh cannot extend that family. Login/API expiry never deletes local candidates, outbox or receipts. No offline grant, writer handover, result confirmation/correction or assignment workflow is granted here.

| Additional setting | Contract |
|---|---|
| ALLOWED_ORIGINS | Required JSON array of exact Web origins, e.g. `["https://localhost:8000"]`; no wildcard, path, trailing slash or credentials. Match the deployed scheme/origin. |
| AUTH_ALLOW_HTTP_DEV | Optional, default unset/HTTPS. Exact value `true` permits HTTP auth only for APP_ENV=dev/test and requires HTTP origins; forbidden for local_event. Never a production/event security claim. |

Existing APP_ENV/DATABASE_URL/EXPECTED_DATABASE rules still apply. Configuration is read lazily: schema export and health do not need DB settings; auth returns typed503 POLICY_NOT_CONFIGURED if required configuration is missing/invalid. The opaque sessions use server DB token hashes, not a signing key; SESSION_SECRET/grant signing is not silently generated or used to issue future offline grants. No dotenv is implicitly loaded and no auth secret is logged.

For an explicit loopback development session, after privately configuring the intended dev DB, set process-only values:

```powershell
$env:ALLOWED_ORIGINS='["http://127.0.0.1:8000"]'
$env:AUTH_ALLOW_HTTP_DEV='true'
$env:PYTHONPATH = Join-Path (Get-Location) 'backend/src'
```

Use same-origin/proxied Web requests so browser cookies work as specified. The example does not select a real DB, change Firewall/TLS/proxy settings or turn HTTP LAN into secure event mode. HTTPS termination/trusted proxy deployment belongs to the authorized operating setup; direct HTTP requests are refused in the secure baseline.

Create the first scoped Admin locally in an interactive terminal using the selected DB configuration:

```powershell
& .\backend\.venv\Scripts\python.exe -B -m pickle_referee.modules.auth.bootstrap --username local.admin --tournament-id <uuid-v4>
```

The tournament must exist. For a genuinely new empty DB, explicitly add `--new-tournament-name "Giải nội bộ" --new-tournament-timezone Asia/Bangkok` with a new UUIDv4; this creates that DRAFT tournament and its first scoped admin together. Replace the UUID placeholder before running. Password is entered twice through a hidden prompt,15..128 characters; there is no password command-line/env/default seed option and no piped noninteractive fallback.

Bootstrap refuses if any account already exists; it cannot overwrite an existing tournament or become an unscoped/global admin. User/role/tournament creation, audit and journal/outbox commit atomically. Subsequent referee accounts/assignments belong to T-16. Do not reset a real account/database to repeat first-admin bootstrap.

Protected features reuse `modules.auth.api.current_principal` and `get_auth_service`. Authorize the actual tournament/division/match using the public AuthService guard in the same transaction as the domain operation, after acquiring the T-10 journal/entity locks. Authentication alone is not authorization; generic MANAGE does not grant scoring/confirmation/correction/forced-handover capabilities. Session/role/user/device revocation is checked server-side.

T-11 verification uses only synthetic data in the owned `.tools/t11` PostgreSQL cluster. Its stopped/running status is in `.tools/t11/runtime.json`; never restart/reinitialize or rerun migrations blindly. See [actual evidence and limitations](../docs/verification/T-11.md).

## Tournament management (T-14)

`modules/tournaments` owns scoped tournament/division/court CRUD, metadata/lifecycle and immutable configuration versions. See [management API contract](../contracts/api/tournaments.md) for routes, command fields, permissions, lifecycle/archive/previews and the distinction between court metadata revision and execution-availability stream/cursor. This is backend/API behavior; Web management forms remain T-50.

Revision0005_tournaments is a new forward-only expansion, verified on fresh and upgraded isolated test databases. It preserves legacy configuration/snapshot/history, adds metadata/date/location/archive fields, current config pointers/history, actor-bound previews and immutable per-actor command receipts, plus pointer and court archive/allocation guards. All applied0001..0005 are immutable. No startup migration runs automatically and no live event database was migrated.

Use the same explicit DB environment/least-privilege runtime role and T-11 transport configuration. Migrations use the separately authorized migration role against a named target; do not point a test command at an event database or alter old migrations to repair an upgrade. T-14 introduced no Python/npm/Dart dependency change; existing JAR/cache generated both clients.

A full tournament Admin can create an explicitly new tournament with an explicit scoped creator grant through Auth's public interface, never acquire unrelated existing scopes. Every mutation requires expected_revision, command_id and reason; audit/receipt/journal/outbox commit with domain changes before response. RUNNING metadata edits and new division config preserve frozen execution. Profile selection is limited to the human-approved T-09 first-to-cap definitions, with no default config or unresolved-policy fallback. DELETE archives without cascading history; active/unconfirmed dependencies block it.

Court mutation results are metadata-only. Court GET/list uses one SQL snapshot for active holder and scope journal position; availability is ordered by availability_stream_id/availability_cursor, not court row_revision. This does not create planned scheduling, physical release, checkout/ownership, confirmation/correction or WebSocket behavior. Those owners must reuse the public transaction/auth guards.

Actual PostgreSQL/HTTP/concurrency/rollback/immutable-data/client evidence and skips: [T-14 verification](../docs/verification/T-14.md). Standalone generated Dart build/analyze has0errors and11generated warnings; Android integration was not run or claimed. Owned test cluster/process state is .tools/t14/runtime.json, not the live Windows service. Never rerun initdb/migrations/fixtures blindly.

## T-15 registration management

The backend exposes authenticated Player/TeamRegistration management with Unicode display/short names, scoped duplicate warnings and exactly two distinct players. Roster changes require actor-bound impact preview and recheck; checkout/started matches remain protected. RUNNING does not freeze independent edits. No existing manifest or match history is rewritten. Soft archive preserves referenced data. Full tournament Admin owns profiles; division Admin owns own teams.

See [registration API](../contracts/api/registrations.md) and [actual T-15 verification](../docs/verification/T-15.md). New forward migration0006 is exercised only in synthetic PostgreSQL; startup does not apply migrations. No Web forms(T-50), approval/substitution policy(OPEN-07), group/bracket workflow or native Android feature is claimed. No dependency installation/upgrade is needed.

## T-16 referee accounts and assignments

Backend now provides scoped referee account/activity and assignment tracking with immutable history, revision/idempotency/audit/journal/outbox. Assignment grants only match read access; checkout/writer ownership remains T-23/26/27. Current schedule windows/contact evidence are explicitly UNKNOWN, never presumed safe. Parent and execution guards apply.

See [referee API](../contracts/api/referees.md) and [actual T-16 verification](../docs/verification/T-16.md). Forward0007 includes Auth session epochs so activity changes invalidate old access/refresh credentials even after reactivation;approved Web24h/Mobile24h/refresh7day ceilings remain. No Web/Mobile business UI or live DB migration was performed. Legacy referees retain nullable account linkage;no credentials or elevated roles are invented.

## T-17 pure scoring engine

`pickle_referee.scoring` exports ScoringContext,ScoringEngine,EngineState/TransitionResult and typed ScoringError. Build explicit context from the approved profile and participants; `ready(setup)` requires both starting servers,first serving team and physical end. `apply(state,action)` returns a full immutable state/error; `observe_timer(state,at)` takes an explicit UTC instant and never resumes automatically. `to_dict()` exports a fresh complete state-v2 mapping including timers/positions/ends/winner.

The library performs no IO,auth,deduplication or persistence. Application owners must enforce those boundaries. Only approved one-game Side-out first-to-cap11/15/21 is supported;Undo/correction/submit remain gated. See [T-17 evidence](../docs/verification/T-17.md) and the protected [scoring specification](../contracts/scoring/spec.md).

T-23: scoped Mobile checkout/grants/resource routes are described in ../contracts/api/matches.md. Apply forward0008 only to an explicitly selected database; no automatic startup migration. User test PostgreSQL is not managed/stopped by backend.

T-24: authenticated bounded upload through Sync/Matches is implemented; see ../contracts/api/sync.md. Forward0009 adds immutable request/result and accepted wire evidence. Migration remains explicit,never on backend startup.
