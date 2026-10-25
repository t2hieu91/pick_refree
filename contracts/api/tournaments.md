# Tournament management — T-14

Implemented backend routes are under `/api/v1`; source DTOs/handlers live in `modules/tournaments`. OpenAPI and TS/Dart clients are generated. Web forms remain T-50; no fake scheduling/checkout/scoring endpoint is added.

| Family | Implemented operations |
|---|---|
| /rule-profiles | GET three current T-09 profiles, authenticated |
| /tournaments | GET scoped list, POST create |
| /tournaments/{tournament_id} | GET, PUT metadata, DELETE archive |
| Tournament /lifecycle | POST forward transition |
| Tournament /divisions | GET list, POST create |
| Division /{division_id} | GET, PUT name, DELETE archive |
| Division /{division_id}/config-preview | POST preview |
| Division /{division_id}/config | POST apply preview |
| Division /{division_id}/config-versions | GET version history |
| Tournament /courts | GET list, POST create |
| Court /{court_id} | GET, PUT name, DELETE archive |

## Permissions and new scopes

All routes use T-11 server sessions/device binding; cookie mutations require Origin/CSRF. MANAGE is rechecked inside the domain transaction. Responses use no-store. Client actor/role fields are forbidden.

Management lists/tournament/shared-court management require a full tournament Admin scope. Division Admin can read/update/configure/archive its division with dependency guards, but cannot create siblings, manage shared courts or create tournaments. Referee match-read permission does not authorize division management. Missing/foreign IDs use generic FORBIDDEN. Public application methods also bind target IDs to the authorized scope, independently of route path construction.

Create-tournament requires authority_tournament_id for an existing full Admin scope and an explicitly new target UUIDv4, implementing P0 Admin-create from requirement section3. Auth's public application interface creates an explicit scoped Admin grant for that creator in the same transaction. It never grants access to an unrelated existing tournament and does not introduce system Super Admin. Existing-target collisions cannot assign a role there. Audit includes actor/reason, authority tournament, new role and bound device ID; credentials are excluded. First account creation still uses T-11 local bootstrap.

## Commands and atomicity

Every mutation supplies command_id UUIDv4, expected_revision and meaningful reason. Creation expects revision0/new entity ID; update/archive uses the row_revision previously read. PUT replaces only documented editable metadata, with explicit nullable fields. Dates are UTC instants and timezone is an explicit IANA identifier. Missing dates/location stay unknown; no planning times or business defaults are invented. Unicode names are preserved, never used as identity.

Domain/audit/immutable command receipt/journal/outbox commit together through T-10 scope-first transactions. A per-actor command lock binds typed payload/operation/target/scope hash. Exact retries after fresh authorization return the original result without another mutation/audit/cursor. Different content under the same command ID returns IDEMPOTENCY_KEY_REUSED. Stale revisions return REVISION_CONFLICT and authorized entity/current revision in string params. Failure leaves no partial domain/audit/receipt/journal/outbox; an unchanged command can retry after a transient500. Consumers must not lower a newer cached revision with an old retry response or silently replace expected_revision.

Lists paginate by stable UUID after/limit1..200; archived items are omitted unless include_archived=true. Config history uses after_version, default-1 including initial version0. DELETE archives; it never cascades accepted events, manifests, results or participants. Unexpected internal errors use the framework's non-debug500; expected auth/domain/validation errors use existing ApiError codes.

## Configuration and lifecycle

- New division: explicit unconfigured version0. Migration preserves legacy config/ruleset as a MIGRATION row (configured1, empty0), without reinterpretation or upgrade. History is immutable and DB checks the current pointer/content.
- Newly selected profiles are only T-09 first-to-cap11/15/21: single-game Side-out doubles, win_by1, cap=target; timeout/end-change fields exactly match the golden definitions. The runtime registry names this definition T09_FIRST_TO_CAP_V1, separate from engine/fixture/event versions. Superseded win-by2 and unresolved policies stay disabled.
- Preview saves actor-bound ID, expected revision, profile and fingerprint of division metadata, match heads/epochs/ownership states and manifest identities/versions. It returns frozen/future classifications. Preview is an immutable operational record/receipt, not an execution grant or a domain cursor.
- Apply rechecks current permission, expected revision, actor/scope/profile and fingerprint under the common scope lock. Changed source or mismatched preview returns IMPACT_PREVIEW_STALE/REVISION_CONFLICT. Possessing a preview ID grants no permission.
- Apply appends an immutable version and changes only the division pointer/row revision. Clearing config creates an explicit null version. It never rewrites match heads, frozen inputs, accepted events/receipts, snapshots, results or ownership. Future checkout must validate readiness/supported config; release/recheckout/correction stays in its own task.
- RUNNING permits metadata updates and independent new divisions/courts; a new current config does not change old frozen execution. There is no blanket tournament lock. Completed/archived parents reject structural additions/config changes; historical reads remain scoped.
- Lifecycle advances DRAFT→PREPARING→RUNNING→COMPLETED explicitly, without jumps/reopening. The flag alone grants no scoring readiness. Unfinished/unconfirmed matches, active reservations and unresolved ownership block completion. Empty-tournament completion fabricates no result. Result confirmation authority remains OPEN-04/T-46.
- Division/tournament archives are blocked by active/unconfirmed dependencies; tournament archive also rejects RUNNING. No forced release/result creation/history deletion occurs. Archived entities cannot be overwritten/restored implicitly.

## Court metadata and availability revisions

Create/update/archive return CourtMetadataView: row_revision versions metadata only. Exact command receipts therefore do not claim fresh availability.

GET/list return CourtView with holding_match_id, availability, availability_stream_id and availability_cursor. One SQL snapshot joins court metadata, active execution reservation/match and the scope journal head. The list uses one observation position. Compare availability by stream/cursor separately from metadata row revision: allocation changes do not require a court metadata update.

States are FREE without active reservation, RESERVED before start, IN_USE during play, AWAITING_RELEASE after finish while still held, ARCHIVED for inactive metadata. No planned time/heartbeat/local finish auto-releases a court. This is server-known allocation, not proof of physical presence or complete schedule conflict checking.

Active holders block archive. DB guards reject reserving archived courts and archiving held courts; T-10 unique resource allocation still permits one active holder. T-23/44 must enforce checkout/readiness/physical-resource workflow; T-14 does not allocate/transfer a writer.

## Evidence and boundaries

[Actual results](../../docs/verification/T-14.md): isolated PostgreSQL, ASGI HTTP, real concurrent writers/resource contenders, deferred commit rollback, scope/history guards, TS actual DTO roundtrip and TS/Dart compilation. Synthetic protected persistence rows are not an engine-valid scoring-stream oracle. No live DB migration, Web business UI/LAN/Android end-to-end claim or OPEN closure.
