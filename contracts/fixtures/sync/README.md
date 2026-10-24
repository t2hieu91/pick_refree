# Sync oracle data v2 and policy gates

Source: [plan11.5/11.14](../../../plan.md), SYNC/CONS in [requirement](../../../requirement.md). [cases.json](cases.json) is golden **scenario data**, not a runner or runtime PASS. Its stimuli include local transaction/crash, authentication and server scheduling operations; those are not new API event types. Future integration scenarios execute the actual implementations with these inputs and compare observable state, not a mock implementation of the oracle.

## Data resolution

Scoring snapshot refs resolve against [current first-to11 fixture](../../scoring/fixtures/single-game-first-to-11.json). MatchState plus auxiliary timer/end-change/winner fields is the whole scoring expectation. Each sync record provides initial snapshot, pending queue, stimulus, accepted prefix/suffix, head/revision/epoch, receipts, local/server scoring state, result/version, branch readiness, retained evidence, reservations and Dashboard freshness. Local pending state may legitimately differ from the server state.

`SEED_PREFIX_*` identifies an immutable synthetic accepted prefix, supplied with its snapshot as integration setup. Expected suffix lists compare changes relative to that prefix, not deletion/replacement of the previous log. A future recovery/replay test needs the full seeded history; a snapshot reference alone does not prove full replay from event1. This dataset specifies delta/protocol behavior rather than fabricating100 arbitrary historical events. Historical barrier is an already committed input, not a choice of forced-handover authority.

E101..E110 are full typed candidates. A/B/C are full UploadCommand bodies from plan11.5.4: A accepts101..105 at revision41 and loses response; B carries the unchanged creation data with old upload anchor, obtains original receipts/REANCHOR_REQUIRED and no suffix acceptance; C uses a newly saved real anchor and new request_id, accepts106..110 at revision42. Each batch gets a single commit revision; creation revisions remain40. Source-derived canonical fingerprints in R101..R110 come from specified sorted UTF-8 JSON, not server output.

`receipts` are full AcceptedReceipt-shaped data for that detailed protocol example. `receipt_labels` for submit/setup/upgrade are **semantic expected facts**, not complete wire AcceptedReceipt objects or an already exported command receipt schema. `control_event_labels` describe seeded/generated control identities and boundaries; they are not allowed upload candidate kinds. T-23/24/26/27/45 must finalize their wire schemas through the contract/export process before client implementation. Do not claim a label passed the full wire schema or synthesize a valid grant from it.

## Scenario coverage (plan11.14 item = SY number)

| Cases | Expected invariants |
|---|---|
| SY-01/02 | Local transaction failure/commit-before-redraw: exact committed queue/state/counter; restart does not add event. |
| SY-03/04 | Lost ACK, duplicate prefix/reanchor/suffix: immutable receipt, ordered anchor progression and one effect per event. |
| SY-05/06/07/16 | Historical barrier, revoked source and changed event identity: retain receipts/evidence, reject new old-epoch writes, no last-write-wins. |
| SY-08/09 | Gap/order/non-prefix duplicate/two workers; bad middle suffix rolls back all new events. SY-08 aggregate final state applies only to the identical-worker branch; rejection branches explicitly keep HEAD100. |
| SY-10 | Epoch barrier continues global sequence; old queue is never renumbered. Positive next-game fixture excluded by selected one-game profile. |
| SY-11 | OPEN-15 guard active; preserve history/receipt. Successful Undo fixture remains deferred until boundary/permission is approved. |
| SY-12/13 | Submit seal/idempotency is separate from official confirmation. OPEN-04 guard is active; exactly-once confirmation success is only a conditional invariant. |
| SY-14/15 | OPEN-15 guard; preserve downstream checkout/physical history. Correction-first/checkout-first safety described, no choice of correction A/B or invented approval. |
| SY-17/18 | API session expiry is not offline-grant revocation; supplied valid grant is an explicit fixture precondition, never inferred from null expiry. Denied auth/scope/device/CSRF/Origin does not expose head or accept data. |
| SY-19/20/21/22/26 | Outbox duplicates do not replay business, cursor is commit-ordered, snapshot/replay is gap-free, reset does not delete queue, REST r10 cannot overwrite r11/tombstone. |
| SY-23/24/25 | WebSocket health does not prove phone freshness; locale/rotation do not change domain data; unsupported state version retains evidence and blocks unsafe action. |
| SY-27/28 | Pending setup prevents execution upgrade; ACK then one atomic barrier/grant/reservation, lost response retry one effect. One active execution holder per resource; no heartbeat/planned-end auto release. Forced policy still gated OPEN-16. |
| SY-29 | Old-generation receipts retain historical value but do not advance current anchor/mark SYNCED; use recovery intake, not normal replay/renumbering. |

This maps all29 source scenarios without pretending all are executable active-policy success cases. Preconditions that require approval cannot be made true by a test config. Conditional expectations must remain marked; when an applicable decision is obtained, author the missing successful workflow fixtures under explicit scope rather than taking engine output as expected.

Verification in T-09 covers JSON/schema, typed detailed requests/receipts and source/data inspection. It cannot certify real database durability, locking, successful Undo/official confirmation/correction/forced handover, Python/Dart engine parity or complete history replay. Those checks need their assigned handlers/engines/databases and still-open decisions. The user's Android emulator launch proves only the reported app launch, not these protocol invariants.

## First-to-cap revision

The main detailed request/receipt example uses the current11-point profile. FINISHED200 and submit/confirm seed references now use d11win (11–10 finished), not the retired12–10 win-by2 result. Sequences, immutable candidate creation data, fingerprints, receipts and non-scoring protocol outcomes are unchanged. profile_variants identify the15/21 scoring data and their terminal seeds; complete runtime integration for every target is still required when implementations exist. [Historical sync data](cases-win-by-two-v1.json) remains byte-identical and SUPERSEDED; do not load it as an active profile. See the [catalog](../../scoring/fixtures/index.json) and [latest human decision](../../../docs/decisions/DEC-T09-FIRST-TO-CAP-20261024.md).
