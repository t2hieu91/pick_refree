# Checkout and execution grants (T-23)

All routes require an authenticated Mobile session and current scoped authority. Offline read/prepare is distinct from execution authority. Responses use Cache-Control:no-store and typed ApiError.

- GET /api/v1/matches/{match_id}/preparation: scoped Mobile match read with tournament/division/court names and the two ordered player rosters (IDs, display/short names). Uses the existing match READ guard; it does not expose a player directory or grant MANAGE. Missing teams, court, rules, round or planned time remain null/empty rather than invented. Round/time have no current scheduling source.
- New checkout sources include this read model under `presentation`, outside the strict engine `context`. It participates in the source fingerprint and freezes with each new manifest. Existing manifests are returned unchanged; clients must mark old packages without presentation as incomplete for named preparation.

- GET /api/v1/matches/{match_id}/offline-preview: source fingerprint/current revision for assigned referee.
- POST /api/v1/matches/{match_id}/offline-package: CheckoutCommand freezes source,binds owner/device and issues SETUP_ONLY. Full state is null until explicit accepted setup; no default toss/server/end choices.
- GET same path: current package/grant/checkpoint; reading does not renew authority.
- POST /api/v1/matches/{match_id}/execution:acquire: exact current binding/head/revision,pending_count0 and accepted READY setup required. Atomic six-resource reservation,old grant revocation,new epoch/control barrier and EXECUTE_MATCH grant.
- POST /api/v1/matches/{match_id}/execution:release: accepted FINISHED plus owner physical-release confirmation required; explicit revocation/release/control barrier.

Grants last24h from server UTC issuance. Expiry neither renews nor releases resources. Command retries are bound to actor,device and content; cached packages expose current revocation metadata without changing original issuance. API session duration is separate. Local queue remains available for reconciliation; no forced authority,Undo/correction or Mobile upload worker is enabled here. See approved expiry decision and T23 verification report.

## Normal handover (T-26)

Approved workflow `M7-T26-NORMAL-HANDOVER-20261030`: Admin chooses an active tournament referee; the current Mobile owner durably freezes new local commands, synchronizes/ACKs the entire queue, then consents online. The receiving referee explicitly accepts on an authenticated registered Mobile device. Selecting the same referee supports changing devices; accepting on the unchanged owner/device is rejected. This is separate from forced offline intervention and official results.

- GET/POST `/api/v1/matches/{match_id}/handovers`: recent requests / Admin request (`HandoverRequest`, expected match revision and reason).
- GET `.../handovers/{request_id}`: scoped Admin, original owner/device or selected recipient may inspect the request.
- POST `.../{request_id}/prepare`: original owner consent (`HandoverPrepare`) with exact grant/manifest/generation/checkpoint/head and pending_count0. App persists the freeze and exact retry intent before posting. PREPARED blocks new server-accepted scoring, while duplicate accepted events keep their original receipts. No authority/resource transfer happens yet.
- GET `/api/v1/normal-handovers/incoming`: recipient-only, active scoped READ authority, UUID pagination (up to200). Receipt recovery may include completed requests; an acceptance receipt is bound to the exact receiving device.
- POST `.../{request_id}/accept`: selected recipient consent (`HandoverAccept`) with prepared request/head/checkpoint revisions and pending_count0. Recheck the original Admin's current authority, source grant/epoch/assignment, recipient and all resource holdings in the transaction. Cancel/recreate the referee assignment when changing referee, preserve both histories, create a new immutable manifest with unchanged participants/rules, swap reservations atomically, revoke old EXECUTE grant, increment epoch/sequence/revision, append NORMAL_HANDOVER_COMPLETED and return the original new package on exact retry.
- POST `.../{request_id}/cancel`: Admin reason/request revision; cancellation revokes only a READ role created for that pending request. The old Mobile device only unfreezes after authenticated cancellation readback and matching current grant/accepted head/empty queue.

The selected recipient receives a managed match READ role when Admin requests the handover; this does not permit checkout or scoring before the transfer. The previous referee's existing match READ scope remains for immutable receipt/evidence access, while its EXECUTE grant is revoked. No privilege is copied to another match. A new recipient writer is enabled only after its package, accepted anchor, assignment cache and cleared retry intent commit in one SQLite transaction. Old anchors/candidates/outbox/history are retained. Lost responses or restart never create another command or renew a grant. A normal handover and a pending court relocation cannot overlap. Expiry/stale heartbeat does not perform a transfer, unfreeze a client or release resources.

Web: Dashboard or **Schedule, courts and referees** → select match → **Normal handover** → recipient/reason → request (or cancel). Mobile: preparation/scoring **Normal handover** for the old owner; task list **Incoming handovers** for recipient consent/retry. Both languages describe the actual consent/frozen state; these controls do not implement T-27 forced handover or correction.
