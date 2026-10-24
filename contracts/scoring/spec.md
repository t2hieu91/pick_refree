# Scoring oracle v2 — first to selected cap

Scope: T-09 golden **data**, not an engine, executable test suite or claim that scoring/sync works. [Latest human decision](../../docs/decisions/DEC-T09-FIRST-TO-CAP-20261024.md): doubles Side-out, one game; each match selects11,15 or21, win_by=1 and cap=target. First to that number wins, including11–10,15–14 or21–20. This is a user-defined local scoring variant, superseding the previous win-by2/no-cap choice and the standard-margin default in requirement9.8 for this scope. Bo3/Bo5, Rally scoring and exceptional results are not enabled.

Authority: [requirement§9/AC-12..20](../../requirement.md), [plan§4/5.5/11](../../plan.md), then the selected profile. Source law checked2026-10-24: [official2026 rulebook](https://usapickleball.org/docs/rules/USAP-Official-Rulebook.pdf), [official summary](https://usapickleball.org/rules/summary/). No rulebook text/assets were copied into the repository. Rule references below identify facts used to author values, not an assertion of sanctioned-tournament certification.

| Oracle rule ID | Source / expectation |
|---|---|
| R-POINT | USAP4.A; requirement9.3: only serving team gains a point from an ordinary rally. |
| R-ORDER | USAP5.B.2/5.B.5/5.B.6; AC-12..16: opener uses S2; subsequent turns use S1 then S2. |
| R-POSITION | USAP5.B.1..3; requirement9.4: own-score parity determines starting-server position, side-out begins with right player; receiver is on the corresponding service side. |
| R-WIN | Latest human decision overrides the standard-margin default: one game first to selected11/15/21, no extra margin, no score beyond the selected cap. |
| R-TIMEOUT | USAP21.A/21.A.5; SCR-01..05: quota2 for11/15, quota3 for21,60 seconds; no automatic resume. |
| R-ENDS | USAP21.B.1/4/5/7; SCR-08..12: one midgame change at6/8/11 for target11/15/21, confirmed physical swap, same score/server; late correction retains play state. |
| R-REPLAY | requirement9.3/AC-20: replay leaves scoring state unchanged. |
| R-UNDO-GATE | plan5.5/11.8.2; OPEN-15: no authority/boundary selected; preserve log and state when policy absent. |
| R-ATOMIC | SYNC/CONS and plan11.5/11.10: commit, receipt and journal invariants, not sport rules. |

## Full state and identity

Fixtures provide stable UUIDv4 aliases for two teams/four players. Every snapshot materializes the entire state defined by [state.schema.json](state.schema.json), state_version2 and explicit profile_id: typed execution, physical/timer/end-change metadata and winner. Expected refs resolve to **whole snapshots**, never merge a patch with the implementation's output. Immutable fixture context contains participants, rule profile and versions; it is part of every case's input, not an implicit fallback to a different profile.

`execution` uses the current T-08 MatchState shape. Schema reference points to exported OpenAPI components; T-09 does not edit the T-08 contract. `timer`, end-change flags, winner and score-call view supplement the execution transport projection for engine/adapter parity. Future engines must expose/map these fields explicitly; transport MatchState alone does not contain full timer recovery metadata. An engine/DTO adapter may not drop these fields to pass parity; contract expansion, if required by implementation, must be explicitly assigned.

Setup records starting server for both teams, first serving team and physical end. A player's RIGHT/LEFT is relative to their team looking at the net; team_a_right_player_id plus the fixed roster determines both players' nominal positions. Tactical movement is not state. Fixtures additionally list both nominal sides and receiver ID so all four positions can be compared. Physical END_A/END_B and presentation rotation are separate.

For a serving-team point the same player continues with the same ordinal; that team's nominal sides change. Receiving-team points/positions do not change. Losing S1 changes server to partner without swapping positions; losing S2 produces side-out. On side-out, choose the opponent currently on RIGHT as S1. In the opening turn there is only S2. Score call orders serving-team score, receiving-team score, ordinal; it does not permanently order teamA/teamB.

All rally fixture steps mean a completed ordinary rally between serves. Pause/timeout/change-ends pending states reject scoring until confirmed continuation. TIMER_OBSERVED and presentation/locale operations are **fixture application stimuli**, not new MatchEvents. Timer calculations take an explicit observation instant; they never read an implicit engine clock. Reaching60 seconds emits a reminder, not TIMEOUT_ENDED. End-change pending is raised once, physical ends change only on confirmation; late-detection seed represents an already missed change, not permission to score through a visible pending gate.

At the first cap-reaching rally in each selected one-game profile, lifecycle/game_phase become FINISHED and winner is set. Active server/receiver/ordinal and next score call become null (last rally remains in history); nominal positions/physical ends remain reconstructible. No additional rally is accepted. Local finished is not submit/confirmed/standing/branch readiness. No first/next-game operation is allowed for this selected one-game match.

## Data files and coverage

- [Active profile catalog](fixtures/index.json): only ACTIVE entries are current golden inputs; never glob all JSON as current profiles. [11](fixtures/single-game-first-to-11.json), [15](fixtures/single-game-first-to-15.json) and [21](fixtures/single-game-first-to-21.json) have full snapshots and exact first-to-cap boundaries, post-finish rejection, unchanged Side-out traces/positions, profile end-change and timeout quotas. The11 profile also retains Replay, pause, late change, timer reminder and policy-guard cases. A11–10 state is FINISHED, never a playable deuce seed.
- [Sync vectors](../fixtures/sync/cases.json): source-defined anchors101..110 and failure scenarios mapping all29 plan11.14 items. Expected logs use an immutable seeded prefix plus explicit suffix IDs; they do not omit/replace accepted history. The seed is test input, not a fabricated production receipt.
- [Scenario map](../fixtures/sync/README.md): active invariants versus policy-conditional success and guard cases. Conditional rows must not silently become production permissions or be reported as runtime PASS.

Expected values were authored from the source rules and explicit literal cases; serialization of those literals is not an engine-generated oracle. No production engine exists in T-09. Golden data is protected after creation: a future mismatch requires inspecting implementation/source/contract and assigned scope, never rewriting expected values from observed output.

## Deferred gates and verification limits

Only one-game first-to-cap profiles11/15/21 are current. Multi-game success assertions remain excluded. Standard win-by2 AC-17 expectations are historical and not active acceptance values under the new decision. OPEN-04/15/16 are not closed: active fixtures expect POLICY_NOT_CONFIGURED for unapproved confirmation/Undo/correction/forced authority. Historical-barrier and idempotency invariants can be tested against supplied committed snapshots without choosing who may authorize that barrier. Conditional protocol scenarios state their assumptions; neither TEST_ONLY nor a preauthorized synthetic snapshot is a user approval.

Replay is a scored-action no-op. A successful Undo expectation can only be activated after its target/boundary policy is approved; today the golden guard preserves state/queue/audit and there is no active successful Undo fixture. Likewise production confirmation, protected-descendant correction A/B and forced-handover success are gated, with invariant scenarios documented for the task that obtains approval. No signatures, super-admin role or default expiry are invented.

T-09 checks data/schema/source/reference consistency. Python/Dart parity, real SQLite/PostgreSQL crash/race/durability, offline device operation and business authorization require the assigned later implementations. These checks are not replaced by JSON/schema validation, the user's Android launch, screenshots or generated client builds.

## Superseded oracle

The prior [single-game11 win-by2 fixture](fixtures/single-game-11.json), [v1 schema](state-v1.schema.json) and [old sync case data](../fixtures/sync/cases-win-by-two-v1.json) retain their pre-change bytes. They are SUPERSEDED in the catalog and never active operational rules. Hashes in the catalog identify the retained data; old verification applies only to that old definition. Active first-to-cap data was authored from the new human rule, not by copying engine results or relabeling deuce outputs. No engine/app logic or T-08 wire schemas were modified.
