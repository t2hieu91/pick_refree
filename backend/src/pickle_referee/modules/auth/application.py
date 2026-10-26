"""Persistent sessions and scoped authorization for application callers.

Domain mutations must call authorize inside their own transaction. Authentication
alone never grants permission to a tournament, match or scoring command.
"""

from dataclasses import dataclass, field
from datetime import datetime, timedelta
import json
from threading import BoundedSemaphore
from typing import Literal
from uuid import UUID, uuid4

from sqlalchemy import text
from sqlalchemy.orm import Session, sessionmaker

from .models import LoginCommand, LoginResponse, ScopeGrant, SessionView
from .security import csrf_token, digest, password_hash, password_matches, secret

_PASSWORD_WORK = BoundedSemaphore(2)
_DUMMY_HASH = "scrypt:131072:8:1:" + "00" * 16 + ":" + "00" * 32


class AuthFailure(Exception):
    def __init__(self, status: int = 401, code: str = "AUTH_REQUIRED"):
        self.status = status
        self.code = code
        super().__init__(code)


@dataclass(frozen=True)
class Principal:
    session_id: UUID
    actor_id: UUID
    device_id: UUID | None
    client: Literal["WEB", "MOBILE"]
    access_hash: str = field(repr=False)
    csrf: str | None = field(repr=False)


def _now(db: Session) -> datetime:
    return db.execute(text("SELECT clock_timestamp()")).scalar_one()


def _active(db: Session, session_id: UUID, *, lock: bool = False):
    row = db.execute(text("""SELECT s.* FROM auth_sessions s
        JOIN auth_users u ON u.id=s.user_id
        LEFT JOIN auth_devices d ON d.id=s.device_id AND d.user_id=s.user_id
        WHERE s.id=:id AND NOT u.disabled AND s.revoked_at IS NULL AND s.auth_epoch=u.auth_epoch
          AND (s.kind='WEB' OR (d.id IS NOT NULL AND d.revoked_at IS NULL))"""
        + (" FOR UPDATE OF s" if lock else "")), {"id": session_id}).mappings().one_or_none()
    if row is None or row["family_expires_at"] <= _now(db):
        raise AuthFailure()
    return row


class AuthService:
    def __init__(self, sessions: sessionmaker[Session]):
        self.sessions = sessions

    def _view(self, db: Session, row, csrf: str | None) -> SessionView:
        grants = db.execute(text("""SELECT tournament_id,division_id,match_id,role
            FROM auth_roles WHERE user_id=:id AND revoked_at IS NULL
            ORDER BY tournament_id,division_id NULLS FIRST,match_id NULLS FIRST,role"""),
            {"id": row["user_id"]}).mappings().all()
        return SessionView(actor_id=row["user_id"], device_id=row["device_id"],
                           client=row["kind"], access_expires_at=row["access_expires_at"],
                           family_expires_at=row["family_expires_at"], csrf_token=csrf,
                           grants=tuple(ScopeGrant(**g) for g in grants))

    def login(self, command: LoginCommand) -> LoginResponse:
        # Bound memory work (2x128MiB), and persist account throttling across restarts.
        if not _PASSWORD_WORK.acquire(timeout=1):
            raise AuthFailure(429)
        try:
            with self.sessions.begin() as db:
                user = db.execute(text("SELECT * FROM auth_users WHERE username=:name FOR UPDATE"),
                                  {"name": command.username}).mappings().one_or_none()
                valid = password_matches(command.password,
                                         user["password_hash"] if user else _DUMMY_HASH)
                now = _now(db)
                if (user is None or not valid or user["disabled"]
                        or (user["locked_until"] is not None and user["locked_until"] > now)):
                    if user:
                        db.execute(text("""UPDATE auth_users SET
                            failed_attempts=CASE WHEN locked_until<=:now THEN 1 ELSE failed_attempts+1 END,
                            locked_until=CASE WHEN locked_until>:now THEN locked_until
                              WHEN failed_attempts>=4 AND (locked_until IS NULL OR locked_until>:now)
                              THEN :until ELSE NULL END WHERE id=:id"""),
                            {"id": user["id"], "now": now, "until": now + timedelta(minutes=15)})
                    result = None
                else:
                    db.execute(text("UPDATE auth_users SET failed_attempts=0,locked_until=NULL WHERE id=:id"),
                               {"id": user["id"]})
                    access, refresh = secret(), secret() if command.client == "MOBILE" else None
                    sid, device = uuid4(), uuid4() if refresh else None
                    if device:
                        db.execute(text("INSERT INTO auth_devices(id,user_id,label) VALUES (:id,:user,:label)"),
                                   {"id": device, "user": user["id"], "label": command.device_label})
                    expires = now + timedelta(hours=24)
                    family = now + timedelta(days=7) if refresh else expires
                    row = db.execute(text("""INSERT INTO auth_sessions
                        (id,user_id,device_id,kind,access_hash,access_expires_at,family_expires_at,auth_epoch)
                        VALUES (:id,:user,:device,:kind,:hash,:expires,:family,:epoch) RETURNING *"""),
                        {"id": sid, "user": user["id"], "device": device, "kind": command.client,
                         "hash": digest(access), "expires": expires, "family": family,
                         "epoch": user["auth_epoch"]}).mappings().one()
                    if refresh:
                        db.execute(text("INSERT INTO auth_refresh_tokens(token_hash,session_id) VALUES (:hash,:id)"),
                                   {"hash": digest(refresh), "id": sid})
                    result = LoginResponse(session=self._view(db, row, csrf_token(access) if not refresh else None),
                                           access_token=access, refresh_token=refresh)
            # Fail after commit so throttle counters cannot roll back with the HTTP error.
            if result is None:
                raise AuthFailure()
            return result
        finally:
            _PASSWORD_WORK.release()

    def authenticate(self, access: str, client: Literal["WEB", "MOBILE"],
                     device: UUID | None = None) -> Principal:
        if not 40 <= len(access) <= 128 or not access.isascii():
            raise AuthFailure()
        with self.sessions() as db:
            sid = db.execute(text("SELECT id FROM auth_sessions WHERE access_hash=:hash"),
                             {"hash": digest(access)}).scalar_one_or_none()
            if sid is None:
                raise AuthFailure()
            row = _active(db, sid)
            if (row["kind"] != client or row["device_id"] != device
                    or row["access_expires_at"] <= _now(db)):
                raise AuthFailure()
            return Principal(sid, row["user_id"], device, client, digest(access),
                             csrf_token(access) if client == "WEB" else None)

    def me(self, principal: Principal) -> SessionView:
        with self.sessions() as db:
            row = self._validate_principal(db, principal)
            return self._view(db, row, principal.csrf)

    def _validate_principal(self, db: Session, principal: Principal, *, lock: bool = False):
        row = _active(db, principal.session_id, lock=lock)
        if (row["user_id"] != principal.actor_id or row["device_id"] != principal.device_id
                or row["access_hash"] != principal.access_hash
                or row["kind"] != principal.client or row["access_expires_at"] <= _now(db)):
            raise AuthFailure()
        return row

    def refresh(self, token: str, device: UUID) -> LoginResponse:
        reused = False
        with self.sessions.begin() as db:
            sid = db.execute(text("SELECT session_id FROM auth_refresh_tokens WHERE token_hash=:hash"),
                             {"hash": digest(token)}).scalar_one_or_none()
            if sid is None:
                raise AuthFailure()
            row = _active(db, sid, lock=True)
            if row["kind"] != "MOBILE" or row["device_id"] != device:
                raise AuthFailure()
            previous = db.execute(text("SELECT used_at FROM auth_refresh_tokens WHERE token_hash=:hash"),
                                  {"hash": digest(token)}).one()
            now = _now(db)
            if previous.used_at is not None:
                db.execute(text("UPDATE auth_sessions SET revoked_at=:now WHERE id=:id"), {"now": now, "id": sid})
                reused = True
                result = None
            else:
                access, refresh = secret(), secret()
                db.execute(text("UPDATE auth_refresh_tokens SET used_at=:now WHERE token_hash=:hash"),
                           {"now": now, "hash": digest(token)})
                row = db.execute(text("""UPDATE auth_sessions SET access_hash=:hash,
                    access_expires_at=:expires WHERE id=:id RETURNING *"""),
                    {"id": sid, "hash": digest(access),
                     "expires": min(now + timedelta(hours=24), row["family_expires_at"])}).mappings().one()
                db.execute(text("INSERT INTO auth_refresh_tokens(token_hash,session_id) VALUES (:hash,:id)"),
                           {"hash": digest(refresh), "id": sid})
                result = LoginResponse(session=self._view(db, row, None), access_token=access, refresh_token=refresh)
        if reused:
            raise AuthFailure()
        assert result is not None
        return result

    def logout(self, principal: Principal) -> None:
        with self.sessions.begin() as db:
            self._validate_principal(db, principal, lock=True)
            db.execute(text("UPDATE auth_sessions SET revoked_at=clock_timestamp() WHERE id=:id"),
                       {"id": principal.session_id})

    def revoke_device(self, principal: Principal, device: UUID) -> None:
        with self.sessions.begin() as db:
            self._validate_principal(db, principal)
            # Revoke only own devices. Lock device before sessions consistently.
            row = db.execute(text("SELECT id FROM auth_devices WHERE id=:id AND user_id=:user FOR UPDATE"),
                             {"id": device, "user": principal.actor_id}).first()
            if row is None:
                raise AuthFailure(403, "FORBIDDEN")
            db.execute(text("UPDATE auth_devices SET revoked_at=clock_timestamp() WHERE id=:id"), {"id": device})
            # The device flag invalidates every linked session/refresh on read.
            # Do not acquire other session locks while holding a device lock.

    def authorize(self, db: Session, principal: Principal, tournament: UUID, *,
                  division: UUID | None = None, match: UUID | None = None,
                  capability: Literal["READ", "MANAGE"] = "READ") -> None:
        """Public application guard. Same db transaction as the protected operation.

        REFEREE is read-only here: assignments and writer capabilities belong to
        T-16/23. No role here can confirm/correct or change a scoring history.
        """
        if capability not in {"READ", "MANAGE"} or (match is not None and division is None):
            raise AuthFailure(403, "FORBIDDEN")
        self._validate_principal(db, principal, lock=True)
        # Row locks keep revocation/disable from committing during an authorized mutation.
        user = db.execute(text("SELECT disabled FROM auth_users WHERE id=:id FOR SHARE"),
                          {"id": principal.actor_id}).one()
        if user.disabled:
            raise AuthFailure()
        if principal.device_id:
            device = db.execute(text("SELECT id FROM auth_devices WHERE id=:id AND revoked_at IS NULL FOR SHARE"),
                                {"id": principal.device_id}).first()
            if device is None:
                raise AuthFailure()
        scope_ok = db.execute(text("SELECT id FROM tournaments WHERE id=:t"), {"t": tournament}).first()
        if division:
            scope_ok = db.execute(text("SELECT id FROM divisions WHERE id=:d AND tournament_id=:t"),
                                  {"t": tournament, "d": division}).first()
        if match:
            scope_ok = db.execute(text("SELECT id FROM matches WHERE id=:m AND division_id=:d AND tournament_id=:t"),
                                  {"t": tournament, "d": division, "m": match}).first()
        grants = db.execute(text("""SELECT * FROM auth_roles WHERE user_id=:user
            AND tournament_id=:t AND revoked_at IS NULL FOR SHARE"""),
            {"user": principal.actor_id, "t": tournament}).mappings().all()
        for grant in grants:
            if (scope_ok and (capability == "READ" or grant["role"] == "ADMIN")
                    and (grant["division_id"] is None or grant["division_id"] == division)
                    and (grant["match_id"] is None or grant["match_id"] == match)):
                return
        raise AuthFailure(403, "FORBIDDEN")

    def require_active_principal(self, db: Session, principal: Principal) -> None:
        """Validate a transaction-bound identity; this does not grant scope access."""
        self._validate_principal(db, principal, lock=True)

    def authorize_observation(self, db: Session, principal: Principal, tournament: UUID) -> None:
        """Read-only P0 full-tournament Admin projection, including RR snapshots.

        No row lock is acquired in a READ ONLY transaction. This guard grants no
        mutation authority; streaming consumers revalidate on every read batch.
        """
        self._validate_principal(db, principal)
        if not db.execute(text("""SELECT 1 FROM auth_roles r JOIN tournaments t ON t.id=r.tournament_id
            WHERE r.user_id=:u AND r.tournament_id=:t AND r.role='ADMIN'
              AND r.division_id IS NULL AND r.match_id IS NULL AND r.revoked_at IS NULL"""),
            {'u':principal.actor_id,'t':tournament}).first():
            raise AuthFailure(403, 'FORBIDDEN')

    @staticmethod
    def prepare_referee_password(password: str, actor: UUID, command: UUID) -> str:
        """Bounded KDF before domain locks; command salt preserves credential retry.

        The salt is public, domain-separated and unique to actor/UUID command.
        Fingerprints bind the slow salted verifier, never a fast plaintext hash.
        """
        if not _PASSWORD_WORK.acquire(timeout=1):
            raise AuthFailure(429)
        try:
            salt = bytes.fromhex(digest(f"referee-account:v1:{actor}:{command}"))[:16]
            return password_hash(password, salt)
        finally:
            _PASSWORD_WORK.release()

    def provision_referee_account(self, db: Session, principal: Principal, tournament: UUID,
                                  user: UUID, username: str, encoded: str) -> None:
        """Public account creation interface; only explicitly new scoped accounts."""
        self.authorize(db, principal, tournament, capability="MANAGE")
        key = int.from_bytes(bytes.fromhex(digest(f"auth-username:{username}"))[:8], "big", signed=True)
        db.execute(text("SELECT pg_advisory_xact_lock(:key)"), {"key": key})
        if db.execute(text("SELECT id FROM auth_users WHERE id=:id OR username=:name"),
                      {"id": user, "name": username}).first():
            raise AuthFailure(409, "REVISION_CONFLICT")
        db.execute(text("INSERT INTO auth_users(id,username,password_hash) VALUES (:id,:name,:hash)"),
                   {"id": user, "name": username, "hash": encoded})
        db.execute(text("INSERT INTO auth_referee_accounts(user_id,tournament_id) VALUES (:id,:t)"),
                   {"id": user, "t": tournament})

    def set_referee_account_active(self, db: Session, principal: Principal, tournament: UUID,
                                  user: UUID, active: bool) -> None:
        self.authorize(db, principal, tournament, capability="MANAGE")
        if not db.execute(text("SELECT 1 FROM auth_referee_accounts WHERE user_id=:u AND tournament_id=:t"),
                          {"u": user, "t": tournament}).first():
            raise AuthFailure(403, "FORBIDDEN")
        # A later elevated/shared account requires a separate authority workflow.
        if db.execute(text("""SELECT 1 FROM auth_roles WHERE user_id=:u AND revoked_at IS NULL
            AND (role='ADMIN' OR tournament_id<>:t)"""), {"u": user, "t": tournament}).first():
            raise AuthFailure(403, "FORBIDDEN")
        db.execute(text("UPDATE auth_users SET disabled=:disabled,auth_epoch=auth_epoch+1 WHERE id=:u"),
                   {"u": user, "disabled": not active})
        # Epoch invalidates old sessions even after reactivation, without locking
        # every session after user locks and inverting the existing lock order.

    def grant_assignment_reader(self, db: Session, principal: Principal, tournament: UUID,
                                division: UUID, match: UUID, user: UUID) -> UUID | None:
        self.authorize(db, principal, tournament, division=division, match=match, capability="MANAGE")
        if not db.execute(text("""SELECT 1 FROM auth_referee_accounts a JOIN auth_users u ON u.id=a.user_id
            WHERE a.user_id=:u AND a.tournament_id=:t AND NOT u.disabled"""), {"u": user, "t": tournament}).first():
            raise AuthFailure(403, "FORBIDDEN")
        row = db.execute(text("""SELECT id,revoked_at FROM auth_roles WHERE user_id=:u
            AND tournament_id=:t AND division_id=:d AND match_id=:m AND role='REFEREE' FOR UPDATE"""),
            {"u": user, "t": tournament, "d": division, "m": match}).mappings().one_or_none()
        if row and row["revoked_at"] is None:
            return None  # An external active read grant is not owned by this assignment.
        role = row["id"] if row else uuid4()
        if row:
            db.execute(text("UPDATE auth_roles SET revoked_at=NULL WHERE id=:id"), {"id": role})
        else:
            db.execute(text("""INSERT INTO auth_roles(id,user_id,tournament_id,division_id,match_id,role)
                VALUES (:id,:u,:t,:d,:m,'REFEREE')"""),
                {"id": role, "u": user, "t": tournament, "d": division, "m": match})
        return role

    def revoke_assignment_reader(self, db: Session, principal: Principal, tournament: UUID,
                                 division: UUID, match: UUID, user: UUID, role: UUID) -> None:
        self.authorize(db, principal, tournament, division=division, match=match, capability="MANAGE")
        db.execute(text("""UPDATE auth_roles SET revoked_at=clock_timestamp() WHERE id=:id
            AND user_id=:u AND tournament_id=:t AND division_id=:d AND match_id=:m AND role='REFEREE'
            AND revoked_at IS NULL"""), {"id": role, "u": user, "t": tournament, "d": division, "m": match})

    def management_scope_ids(self, db: Session, principal: Principal) -> tuple[UUID, ...]:
        """Full tournament Admin scopes only, never an unscoped system role."""
        self._validate_principal(db, principal, lock=True)
        return tuple(db.execute(text("""SELECT tournament_id FROM auth_roles
            WHERE user_id=:id AND role='ADMIN' AND division_id IS NULL AND match_id IS NULL
              AND revoked_at IS NULL ORDER BY tournament_id FOR SHARE"""),
            {"id": principal.actor_id}).scalars())

    def grant_created_tournament(self, db: Session, principal: Principal,
                                 authority: UUID, tournament: UUID) -> UUID:
        """P0 Admin creates a new scope; this never grants access to an existing scope.

        Called only in the creator's domain transaction, with both scope journals
        locked, after inserting the new DRAFT tournament. Auth owns the role row;
        the caller records the role change/audit in that same transaction.
        """
        self.authorize(db, principal, authority, capability="MANAGE")
        row = db.execute(text("SELECT lifecycle,row_revision FROM tournaments WHERE id=:id"),
                         {"id": tournament}).one_or_none()
        if (row is None or tournament == authority or row.lifecycle != "DRAFT" or row.row_revision != 1
                or db.execute(text("SELECT id FROM auth_roles WHERE tournament_id=:id"), {"id": tournament}).first()):
            raise AuthFailure(403, "FORBIDDEN")
        role = uuid4()
        db.execute(text("INSERT INTO auth_roles(id,user_id,tournament_id,role) VALUES (:id,:user,:t,'ADMIN')"),
                   {"id": role, "user": principal.actor_id, "t": tournament})
        return role


def bootstrap_admin(sessions: sessionmaker[Session], username: str, password: str,
                    tournament: UUID, *, name: str | None = None, timezone: str | None = None) -> UUID:
    """Local first-user entrypoint only; no global admin or subsequent account API."""
    from zoneinfo import ZoneInfo
    from .models import Username
    from pydantic import TypeAdapter
    from pickle_referee.shared.persistence.transactions import mutation

    TypeAdapter(Username).validate_python(username)
    if (name is None) != (timezone is None):
        raise ValueError("New tournament needs both name and IANA timezone")
    if timezone:
        ZoneInfo(timezone)
    encoded = password_hash(password)  # Do expensive work before DB locks.
    actor, role = uuid4(), uuid4()
    with mutation(sessions, [tournament]) as unit:
        db = unit.session
        # Serializes concurrent first-admin attempts across different tournaments.
        db.execute(text("SELECT pg_advisory_xact_lock(110025)"))
        if db.execute(text("SELECT id FROM auth_users LIMIT 1")).first():
            raise ValueError("First admin already exists; use account/assignment workflow")
        exists = db.execute(text("SELECT id FROM tournaments WHERE id=:id"), {"id": tournament}).first()
        if exists is None:
            if not name or not timezone:
                raise ValueError("Tournament missing; supply explicit new tournament name/timezone")
            db.execute(text("""INSERT INTO tournaments(id,name,timezone,lifecycle,row_revision)
                VALUES (:id,:name,:tz,'DRAFT',1)"""), {"id": tournament, "name": name, "tz": timezone})
            unit.record_change(tournament, "Tournament", tournament, 1, "CREATE")
        elif name is not None:
            raise ValueError("Do not overwrite an existing tournament")
        db.execute(text("INSERT INTO auth_users(id,username,password_hash) VALUES (:id,:name,:hash)"),
                   {"id": actor, "name": username, "hash": encoded})
        db.execute(text("INSERT INTO auth_roles(id,user_id,tournament_id,role) VALUES (:id,:user,:t,'ADMIN')"),
                   {"id": role, "user": actor, "t": tournament})
        db.execute(text("""INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,after_value)
            VALUES (:id,:t,:actor,'BOOTSTRAP_ADMIN','Explicit local first administrator',CAST(:value AS jsonb))"""),
            {"id": uuid4(), "t": tournament, "actor": actor,
             "value": json.dumps({"actor_id": str(actor), "role": "ADMIN", "tournament_id": str(tournament)})})
        unit.record_change(tournament, "AuthRole", role, 1, "CREATE")
    return actor
