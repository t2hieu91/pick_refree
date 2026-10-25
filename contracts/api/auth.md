# Local authentication contract — T-11

The implemented routes are `/api/v1/auth/login`, `/refresh`, `/me`, `/logout`, and
`DELETE /devices/{device_id}`. Their source DTOs are in backend `modules/auth/models.py`;
`openapi.json` and TS/Dart clients are generated. No public signup, assignment,
offline grant, scoring write, confirmation or correction route is introduced.

## Session policy

The [human-approved policy](../../docs/decisions/DEC-T11-SESSIONS-20261025.md) is:

| Session | Absolute deadline |
|---|---|
| Web | 24 hours from login; activity does not extend it |
| Mobile access | 24 hours from issue, capped at refresh-family deadline |
| Mobile refresh family | 7 days from initial login; rotation does not extend it |

PostgreSQL UTC time enforces deadlines. Authentication checks persisted user,
session and device revocation on each request. Tokens are opaque random256-bit
secrets; database stores SHA256 digests, never their plaintext. Passwords use
salted scrypt N=131072, r=8, p=1, with bounded concurrent KDF work. Five failed
logins lock that account for15minutes; counters/cooldown survive process restart.
Errors do not disclose whether an account exists. Unknown users run the same KDF.

Mobile refresh rotates both secrets atomically and immediately invalidates the
previous access token. Reusing a consumed refresh token revokes its whole family,
including a concurrently issued replacement. Clients must serialize refresh calls;
after a lost refresh response/reuse rejection, require login rather than guessing
or retrying the old secret indefinitely. A mismatched device does not revoke the
legitimate family. A new login creates a new server-issued device ID and family.
Device IDs are binding labels, not hardware attestation; possession of both stolen
credentials and ID cannot prove the original physical device.

## Web transport

Use same-origin API paths and browser cookies (`credentials: 'same-origin'`). Login
requires an exact allowed Origin. The response contains no access/refresh token;
the server sets `pickle_session` with HttpOnly, SameSite=Strict, Path=/api/v1 and
Max-Age=86400. HTTPS mode sets Secure and rejects HTTP auth requests. Logout clears
the same cookie path and revokes its server session. Expiry is enforced server-side,
not merely through the cookie's Max-Age.

Login and `/me` return a session-bound `csrf_token`. Keep it in memory; obtain it
again from `/me` after reload. Cookie-authenticated mutations require an exact
allowed Origin and `X-CSRF-Token`. Invalid Origin, `Origin: null`, or explicit
cross-site Fetch Metadata is rejected. Do not put session secrets in URLs,
localStorage or generated-client accessToken config for Web. CORS is not an
authorization mechanism. All auth responses use `Cache-Control: no-store`.

## Mobile storage and transport integration contract

Login with `client: MOBILE` returns access/refresh secrets and a server-issued
`device_id`. Send `Authorization: Bearer <access>` plus `X-Device-Id` on authenticated
requests. Refresh sends the refresh secret and its device ID in a JSON body;
it does not use an ambient Web cookie. Do not combine cookie and bearer auth.

The Flutter feature consumer must:

- Keep the access secret in memory; store the refresh secret and its binding in
  OS secure storage scoped by server and account. Use a stable installed secure
  storage implementation at that feature's authorized integration step; no plugin
  is downloaded by T-11. Do not substitute SharedPreferences or SQLite for secrets.
- Replace refresh credentials atomically before making further refresh calls.
  If replacement fails, require login and preserve pending scoring data.
- Never log passwords, tokens, full auth DTOs or HTTP headers/bodies. Generated
  serializers and diagnostic `toString` methods are not redaction layers.
- On logout/revocation/expiry, clear auth credentials and scope caches, explain
  pending work, and preserve candidate logs/outbox/receipts for the same account's
  authorized recovery. `preserve_local_pending_data: true` is an instruction to
  the consumer; the server does not delete or inspect the device's local database.
- Refresh/relogin before upload. An API session is not an offline scoring grant.

This task supplies the storage contract and generated transport types. It does
not claim a Flutter login UI, installed secure-storage plugin, device-keystore
roundtrip or Android end-to-end auth proof. Those consumers must honor this contract.

## Scoped authorization interface

Protected backend feature routes reuse `modules.auth.api.current_principal` and
`get_auth_service` via FastAPI Depends. Authentication is only the first step.
The application must call `AuthService.authorize(db, principal, tournament, ...,
capability=...)` in the same SQLAlchemy transaction as the protected operation.
For domain mutations, acquire the T-10 tournament journal/entity locks first, then
authorize; do not commit between authorization and the mutation. The guard locks
session/user/device/grants so a concurrent revocation cannot commit across an
authorized transaction. Reuse the common lock order for later account management.

`READ`/`MANAGE` here cover scoped data access only. ADMIN grants can be scoped to
a tournament, division or match; REFEREE grants require an explicit match and
permit READ only. A division/match is checked against its actual parent IDs.
Missing objects and forbidden scopes share generic FORBIDDEN responses. Client
actor IDs, role claims or device UUIDs never supply permission. Callers must not
use these capabilities as approval for event writes, participant replacement,
official confirmation, result correction or forced handover. Those workflows add
their own assignment/epoch/revision/state/policy guards in their assigned tasks.

Device revocation is limited to the current account's devices. It revokes API
access/refresh via the persisted device flag; it does not transfer writer ownership,
release execution resources or erase offline data. No role grants itself global
multi-tournament authority. Subsequent account/assignment lifecycle belongs to T-16.

## Errors and client generation

Auth errors use the shared version1 `ApiError`: AUTH_REQUIRED401, FORBIDDEN403,
VALIDATION_FAILED422, POLICY_NOT_CONFIGURED503. KDF saturation returns429 with
Retry-After. Validation does not echo submitted inputs. Both authorization headers
and cookie/bearer combinations are checked server-side, regardless of UI state.

Logout responses have literal boolean `true` fields. Keep those constants in the
source schema. The existing generator uses TypeScript const-object union types
and narrowly adjusted Dart templates so booleans stay JSON booleans, not string
enums. Generated clients transport values; backend validators enforce the schema.
See [codegen instructions](../codegen/README.md). No generated file is hand-edited.

OPEN-04/15/16 remain open for official confirmation, correction, offline expiry and
forced handover. T-11 implements no WebSocket path; T-33 must reuse authentication,
scope and exact Origin checks when creating subscriptions.
