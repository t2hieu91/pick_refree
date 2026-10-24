# Backend

Application entrypoint: `src/pickle_referee/main.py`. `/health` reports process liveness only; database-readiness/auth/business routes are not implemented. T-10 supplies schema/migrations and persistence primitives without connecting health to a database.

The selected manager is uv. `requirements.lock` is the exact hash lock already exercised in T-04, including the existing development tools; no new test framework is introduced. `pyproject.toml` declares runtime and development dependencies. This is a source application (`tool.uv.package=false`); no editable package build or build-backend download is needed.

From the repository root, using the restored local environment:

```powershell
& .\backend\.venv\Scripts\python.exe -m uvicorn pickle_referee.main:app --app-dir backend/src --host 127.0.0.1 --port 8000
```

Open `http://127.0.0.1:8000/health`. The expected liveness body is `{"status":"ok","service":"backend"}`. Interactive schema is at `/docs`; no generated contract is checked in before T-08.

Local `.env` files stay outside Git. The example is configuration guidance, not an operational database selection or secret. No file is implicitly loaded; installed PostgreSQL service/data/accounts are untouched by the skeleton. T-10 was verified in its own temporary PostgreSQL cluster.

T-08 adds versioned typed transport schemas under `shared/contracts`. Health is still the only implemented route; OpenAPI also exports shared DTO components for future handlers, without publishing fake business paths. [Wire semantics](../contracts/api/README.md) distinguish schema validation from engine/authorization/transaction checks. [Export/client instructions](../contracts/codegen/README.md) describe the existing generator and offline cache; never edit generated outputs by hand. The canonicalizer fingerprints immutable candidate creation data, excluding upload anchors. No schema here decides an OPEN policy or accepts scores into a database.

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

Tables cover tournament/division/player participation/doubles/courts/referees/matches, frozen execution manifests, current writer ownership, accepted events/receipts, candidate evidence, snapshots, result versions and audit; journal/outbox and execution resources supply later feature transactions. Groups/brackets/schedule/auth schema expansion belongs to its feature migration; no placeholder modules or false running handlers are added here. UUID columns are storage types; API validators/ID creators enforce UUIDv4. Actor/device UUID columns do not authenticate a caller.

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

T-10 verification used PostgreSQL18.6 binaries in `.tools/t10/pgdata`, a separate loopback port and only pick_refree_test_t10_* databases. Temporary cluster trust authentication is test-only, no real secrets/data, and the owned server is now stopped. The normal installed service remains running. Do not reuse that cluster/config for real events; test data/logs are ignored and not shipped. [Actual checks and limitations](../docs/verification/T-10.md).
