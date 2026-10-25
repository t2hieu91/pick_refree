# Wire contract v1

Source: `backend/src/pickle_referee/shared/contracts/`. `openapi.json` and `../events/v1.schema.json` are exports, not hand-maintained schemas. Application release version0.1.0, OpenAPI specification3.1.0 and wire `contract_version="1"` are distinct values.

## Active and reserved operations

| Operation | Status | Input/output and authorization |
|---|---|---|
| GET `/health`, operationId `get_health` | Implemented | Public process liveness, HealthResponse; no database/schema/readiness claim. |
| POST `/api/v1/matches/{match_id}/events:upload` | Implemented T-24 | UploadCommand → UploadResponse; authenticated Mobile actor/device/scope and persistent grant binding. Duplicate/receipt access remains authenticated. New suffix requires current authority,real anchor,resources and engine replay. Path/body match IDs must agree. |

T-24 implements the [upload verifier](sync.md); T-23 implements [checkout/grants](matches.md). OpenAPI publishes these typed routes alongside auth and management. Their implementation does not enable forced handover,correction,confirmation authority or a Mobile upload worker.

The implemented [T-15 registration API](registrations.md) adds scoped player/team management, duplicate warnings and guarded roster previews. The [T-16 referee API](referees.md) adds scoped accounts, work assignments and history; assignment grants read access only, never writer ownership. Other route families in plan§5.2 are design inventory. Their feature task must finalize DTO/path changes through the same typed source/export/regeneration workflow before using them; T-08 does not claim all future CRUD/auth/result handlers or workflows exist.

## Transport shape and application checks

- IDs use UUIDv4. Counters/sequence are strict integers in0..2^53−1 (sequence starts1), preserving exact JSON interoperability with TypeScript. UTC timestamps are explicit. Client code uses native naming adapters; wire fields/enum/version stay stable snake_case/UPPER_SNAKE_CASE.
- Candidate event_type discriminates twelve typed event/payload pairs. `GAME_SETUP_RECORDED` names the setup-record action from plan§5.4; it does not grant execution. Finished game/match is derived by the engine, not a second contradictory command. Server control/barrier events are not allowed as user scoring candidates.
- Candidates are frozen objects, including typed payloads/tuple children. Upload metadata has a separate anchor; reanchoring does not edit candidate creation fields or event_id. A batch cannot mix manifest/grant/epoch/device/generation bindings and must be ordered/contiguous. Actual accepted head, duplicate prefix and replay validity are checked under transaction locks by the Sync/Matches handler.
- Shape validation does not authorize an action or validate engine state. MatchState is a transport representation for coherent correction proposals; Scoring/Matches must validate all rules/state/timer/physical transitions against the versioned engine contract before acceptance. Setup/player membership, timeout policy, required reasons by action, Undo scope and confirmation authority remain application checks; accepting JSON is not accepting a rally/correction.
- Generic nullable reason supports optional reasons such as Replay; handlers still require a meaningful reason for actions where OPS/policy requires it. Required-nullable fields must be present on valid server wire output; generated client serializers preserve null but are not general JSON Schema validators. Backend typed validation is authoritative for invalid requests.
- AcceptedReceipt proves a historical commit and is distinct from processing_status/current_head/error. Receipt from an older generation cannot silently mark the current generation synchronized. No ACK is inferred from HTTP200 alone; future adapters must inspect receipts and keep pending evidence.
- ApiError contains version, stable code/message_key, string params, correlation UUID and nullable discriminated details (revision, sequence, policy, validation, recovery or transition). ACK statuses are not error codes. Error responses never carry raw submitted payloads, tokens or secrets.

## Error/status handoff for upload

| HTTP status | Contract codes / behavior |
|---|---|
| 401 | AUTH_REQUIRED; authenticate before sync, retain local queue. |
| 403 | FORBIDDEN; no cross-scope head/evidence disclosure. |
| 422 | VALIDATION_FAILED, UNSUPPORTED_VERSION, INVALID_TRANSITION, EVENT_ID_PAYLOAD_MISMATCH; do not retry blindly or rewrite candidate. |
| 409 | REVISION_CONFLICT, POLICY_NOT_CONFIGURED, MATCH_NOT_OFFLINE_READY, OWNERSHIP_REVOKED, MISSING_SEQUENCE, DEPENDENCY_LOCKED, RECOVERY_RECONCILIATION_REQUIRED, REANCHOR_REQUIRED, LOG_SEALED, IDEMPOTENCY_KEY_REUSED, IMPACT_PREVIEW_STALE; preserve evidence and follow the typed detail/receipt protocol. |

RESET_REQUIRED belongs to realtime recovery, not scoring ACK. Known duplicate processing may return historical receipts plus a current conflict/recovery status as plan§11.4/11.5 requires; a single HTTP status never replaces per-event receipt interpretation. Existing unimplemented paths still return FastAPI404; this document does not claim unimplemented route families have a handler.

OPEN-02/03 now use the human-approved T-09 first-to-cap definitions; unresolved OPEN-04..07/13..16 keep their gates. A schema enum/nullable field does not supply a default format, confirmation/Undo/forced-handover authority, offline expiry, branch policy or retention decision. No field enables those workflows by itself.

Export and client regeneration: [codegen instructions](../codegen/README.md). Owners/state/locks: [T-07 specification](../../docs/ownership-locking.md), [state matrix](../../docs/state-transitions.md). Runtime/compatibility scope: [T-08 evidence](../../docs/verification/T-08.md).

T-23 implements [checkout/grants](matches.md), including server-confirmed24h expiry and atomic current resource reservations. Forced handover remains OPEN. T-24 upload is implemented; Mobile automatic upload remains T-25.

For implemented upload,authenticated logical processing failures return HTTP200 UploadResponse with explicit error/status and any historical duplicate receipts. Transport/auth/shape failures use typed HTTP errors; oversized bodies413. HTTP200 alone never acknowledges a candidate.
