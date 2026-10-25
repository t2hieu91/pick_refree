# T-15 registration API

Typed source: `backend/src/pickle_referee/modules/registrations/`. OpenAPI and TS/Dart transports are generated from that source. This implements backend management; Web forms belong to T-50.

## Scope and routes

All paths begin `/api/v1/tournaments/{tournament_id}`. Every request uses the existing T-11 cookie/CSRF or bound Mobile bearer transport. Every service read/mutation rechecks scoped authorization. Responses are private (`Cache-Control: no-store`); IDs are UUIDv4 and wire timestamps are UTC.

| Suffix | Method | Operation / permission |
|---|---|---|
| `/players` | GET / POST | List / create a new stable profile; full tournament ADMIN |
| `/players/{player_id}` | GET / PUT / DELETE | Read / edit current display and short names / soft archive; full tournament ADMIN |
| `/divisions/{division_id}/teams` | GET / POST | List / register a pair; tournament ADMIN or ADMIN of this division |
| `/divisions/{division_id}/teams/{team_id}` | GET / PUT / DELETE | Read / apply previewed roster / soft archive; same division ADMIN |
| `/divisions/{division_id}/teams/{team_id}/roster-preview` | POST | Preview affected and locked matches, proposed warnings; same division ADMIN |

GET lists use UUID keyset `after`, `limit` 1..200 (default100), and `include_archived=false`. A division Admin can read roster IDs through team views but cannot enumerate/change tournament-wide player profiles. A referee grant does not grant management rights. Foreign IDs or mismatched entity/division/tournament return FORBIDDEN without foreign names or current revisions.

## Commands, names and warnings

- Mutations require `command_id`, `expected_revision`, meaningful `reason`. Create expects revision0 and explicit `player_id`/`team_id`; successful entities begin revision1. Update/archive must match current row revision. Actor/device come from authentication, never command fields.
- Profile creation inserts both Player and tournament membership atomically. Existing global profile IDs cannot be captured/linked by this API. There is no cross-tournament linking/merge workflow. A profile already shared across tournaments is rejected for update/archive here, pending a future explicitly authorized multi-scope operation.
- Player `display_name` is nonblank Unicode up to200 characters; required-nullable `short_name` is nonblank up to80 when present. Text is preserved, not translated or silently normalized. Null short name means the consumer can use display name; it is not an alternative identity. Current names appear in profile views; old manifests keep frozen names.
- A team always identifies exactly two distinct, nonarchived Player IDs linked to this tournament. Membership belongs to one division, and the same player/pair can be registered in another division. Composite foreign keys prevent cross-division match references.
- Warnings are data, not silent destructive cleanup: `DUPLICATE_PLAYER_NAME` identifies active same-tournament profiles matching SQL lower/trim name comparison; `DUPLICATE_TEAM_PAIR` identifies unordered equal active pairs in this division; `PLAYER_IN_OTHER_TEAM` identifies active teams sharing either player in this division. Names are not unique. Warnings do not reject otherwise valid registrations or infer merge policy; no same-player prohibition across the entire tournament is introduced.
- Replies contain `warnings` with stable codes and scoped IDs. Historical idempotent responses retain the warnings recorded at that command's commit; GET computes current warnings. Clients translate codes using their presentation resources when business UI is implemented.

## Preview, execution protection and atomicity

Roster preview takes the proposed player IDs and expected team revision. It stores an immutable actor/team/division-bound preview and source fingerprint, and returns `preview_id`, `affected_match_ids`, `locked_match_ids` and warnings. Preview retry is idempotent. Apply takes a new command ID plus the same player IDs/revision and `preview_id`; a preview is neither a permission grant nor a reservation.

Under the common tournament journal lock, apply rechecks actor, current scope/revision, source matches, players and preview. Source changes produce IMPACT_PREVIEW_STALE; another actor/target/pair cannot reuse the preview. Match checkout manifests, started/finished matches, accepted heads, writer epochs or protected ownership block roster changes with DEPENDENCY_LOCKED. Even a not-started checkout is locked. A proposed player cannot also occupy the opposing team in an affected match. No match/event/snapshot/ownership row is rewritten by registration CRUD.

RUNNING alone does not block independent roster edits or current-name corrections. Completed/archived tournament or archived division blocks new mutations. Team archive preserves rows/history and is blocked for any referenced match, including planning matches. Player archive requires no active team reference; no cascade deletion is performed. No restore/unarchive endpoint is supplied.

Mutation, audit actor/reason/before-after, immutable actor-bound command receipt, journal and notification outbox commit together; failure at commit rolls back all effects. Exact authenticated retry returns the original response with no new revision/cursor; payload/operation/target/scope reuse returns IDEMPOTENCY_KEY_REUSED. Preview writes evidence/receipt but does not issue a domain change notification. Stale writes return REVISION_CONFLICT; invalid doubles/fields return422 VALIDATION_FAILED. Existing T-11 authorization/CSRF errors apply.

OPEN-07 approval/substitution exceptions remain closed. T-15 rejects locked changes; it does not invent approval, revoke an offline grant or replace historical participants. Group/bracket assignment/lock owners (T-37/40/42) must integrate their future dependency guards with the same boundary before exposing those workflows. No CSV import, scoring, result correction, assignment or public registration is enabled.
