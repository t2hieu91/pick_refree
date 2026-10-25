# T-16 referee accounts and assignments

Typed source: `backend/src/pickle_referee/modules/referees/`; existing Auth owns credentials, sessions and read roles through public application interfaces. Generated OpenAPI/TS/Dart expose the routes below. This is backend work tracking, not a native Mobile or Web management feature.

## Routes and authority

All routes begin `/api/v1/tournaments/{tournament_id}` and use T-11 bound bearer or same-origin cookie/CSRF. Successful/error responses are no-store. UUIDv4/counters/UTC and standard ApiError apply. Command mutations require command_id, expected_revision and meaningful reason; create expects revision0. Client actor/device/role/owner fields are rejected.

| Suffix | Method | Scope |
|---|---|---|
| `/referees` | GET / POST | Full tournament Admin lists / provisions a new profile and login account |
| `/referees/{referee_id}` | PUT | Full tournament Admin changes current name/activity with revision |
| `/assignments` | POST | Tournament or matching division Admin assigns a referee to a match, optionally referencing a planned court |
| `/assignments/{assignment_id}` | GET | Matching Admin or this assignment's authenticated referee |
| `/assignments/{assignment_id}/transition` | POST | Assigned referee acknowledges work; matching Admin safely cancels |
| `/assignments/{assignment_id}/history` | GET | Same read scope; immutable actor/reason/revision/status/UTC history |
| `/divisions/{division_id}/assignments` | GET | Matching Admin list |
| `/my-assignments` | GET | Authenticated identity, filtered strictly to own referee account and requested tournament; includes own historical cancelled tasks |
| `/divisions/{division_id}/unassigned-matches` | GET | Matching Admin; not-started match IDs with no noncancelled assignment |

UUID keyset after/limit1..200 (default100) applies to lists; history uses after_revision>=0 with the same limit. Inbox is an own-identity query, not authority to enumerate another referee or tournament. Unrelated/foreign IDs return FORBIDDEN without foreign details. Division Admin cannot provision/disable tournament-wide accounts.

## Account behavior

Create takes explicit referee_id/user_id/username/password/display_name. Username and password constraints/KDF are the existing Auth policy; no public self-signup, account capture, default credential, global Admin or arbitrary account linking. New profiles reference a new account with immutable tournament provenance. Response/audit/receipt never contains plaintext password. Legacy referee rows preserve ID/name/revision and expose user_id=null until an explicitly implemented linking workflow exists; this API does not invent credentials for them.

Password hashing uses existing bounded scrypt before journal locks, after a permission precheck. A domain-separated actor/command UUID salt makes the slow verifier deterministic for exact retry; command fingerprint includes that verifier, not a fast plaintext digest. Payload/credential mismatch under the same command ID returns IDEMPOTENCY_KEY_REUSED. Secrets/verifiers are not returned or included in audit projections. No password reset API is added.

Changing activity is blocked while outstanding assignments, active reservations or owned/review execution remain. The account's Auth epoch changes atomically with allowed activity changes, invalidating old access and refresh sessions. Reactivation requires login again; old tokens do not revive. Applied migration backfills existing users/sessions to epoch0, retaining their validity. Approved Web24h/Mobile access24h/refresh7day maximum remain unchanged. A later elevated or foreign-shared account cannot be disabled through this scoped operation.

## Assignment lifecycle and execution boundary

Create records WAITING, then the assigned referee can request ACCEPTED. An Admin cannot impersonate acceptance. IN_PROGRESS requires ACCEPTED plus actual match IN_PROGRESS and OWNED ownership belonging to that referee; COMPLETED requires assignment IN_PROGRESS and actual match FINISHED. Work completion is not an official result, score acceptance or confirmation. Reverse/jump transitions are rejected. Parent lifecycle/archival guards apply; close work before closing/archiving its management scope.

An Admin may CANCEL WAITING/ACCEPTED only before any checkout manifest, protected ownership/epoch/head, started/finished lifecycle or current match reservation. Safe cancellation retains history. A new assignment may then be created; immutable binding prevents changing referee/match/court in place. Only one noncancelled assignment exists per match, including completed work.

Create grants only a match-scoped Auth REFEREE **read** role. Cancellation revokes only a read role created/reactivated by that assignment, retaining an external active read grant. Assignment CRUD never creates/modifies WriterOwnership, offline grants, manifests, accepted events, match state or actual resource reservations. A planned court reference is scoped metadata and does not allocate a court. Real checkout, physical transfer and forced reconciliation remain T-23/26/27 and their OPEN gates.

## Warnings and transaction semantics

- AWAITING_ACCEPTANCE reflects WAITING. Unassigned match IDs are available to matching Admin through the gaps query.
- OTHER_OUTSTANDING_ASSIGNMENTS is a potential conflict, not proof of overlapping times. ACTIVE_OTHER_MATCH reflects an actual unreleased referee reservation in another match, including a finished-but-not-released match.
- SCHEDULE_WINDOW_UNKNOWN and CONTACT_STATUS_UNKNOWN explicitly state that schedule windows and heartbeat evidence are not available here. No automatic disappearance, timeout, release, safe overlap conclusion or claim of a lost device is inferred. T-43/T-53/T-33 must integrate their sources later. Related match IDs are omitted from conflict warnings to avoid leaking other divisions through a narrower grant.

Warnings on historical idempotent replies are those recorded at commit; GET computes current warnings. Errors are stable untranslated codes; UI localization belongs to future business UI tasks.

Scope journal locks, transaction-bound session/role checks, expected revisions, actor-bound command receipts, domain changes, Auth role/account changes, immutable assignment history, audit and journal/outbox commit together. Exact authenticated retry returns the original reply without another cursor. Commit failure rolls back all effects; no permission or account survives a failed command. Missing/invalid scope returns403, invalid DTO422, stale state/revision/idempotency or execution guards409, KDF capacity429. No online fallback or startup migration.

Forward migration0007 adds Auth epochs/account provenance and assignment evidence. Previously applied migrations are immutable. No live database is migrated by this task; deployment must explicitly select a target and migration role when authorized.
