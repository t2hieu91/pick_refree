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
