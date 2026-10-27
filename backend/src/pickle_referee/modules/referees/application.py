"""Atomic referee work tracking; execution stays with Matches/checkout owners."""

from datetime import datetime
from hashlib import sha256
import json
from uuid import UUID, uuid4

from sqlalchemy import text

from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.shared.persistence.transactions import mutation
from .models import (AssignmentCreate, AssignmentHistoryView, AssignmentTransition, AssignmentView,
                     AssignmentWarning, RefereeCommand, RefereeCreate, RefereeUpdate, RefereeView)


class RefereeFailure(Exception):
    def __init__(self, code: str, status: int = 409):
        self.code, self.status = code, status
        super().__init__(code)


def _json(value):
    def encode(item):
        if isinstance(item, UUID):
            return str(item)
        if isinstance(item, datetime):
            return item.isoformat()
        raise TypeError("Unsupported referee evidence")
    return json.dumps(value, default=encode, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def _ref(db, scope, id):
    row = db.execute(text("SELECT * FROM referees WHERE tournament_id=:t AND id=:id"), {"t": scope, "id": id}).mappings().one_or_none()
    if row is None:
        raise RefereeFailure("FORBIDDEN", 403)
    return row


def _assignment(db, scope, id):
    row = db.execute(text("SELECT * FROM referee_assignments WHERE tournament_id=:t AND id=:id"), {"t": scope, "id": id}).mappings().one_or_none()
    if row is None:
        raise RefereeFailure("FORBIDDEN", 403)
    return row


def _match(db, scope, id):
    row = db.execute(text("SELECT * FROM matches WHERE tournament_id=:t AND id=:id"), {"t": scope, "id": id}).mappings().one_or_none()
    if row is None:
        raise RefereeFailure("FORBIDDEN", 403)
    from pickle_referee.modules.competitions.application import retired_match
    if retired_match(db, id):
        raise RefereeFailure("DEPENDENCY_LOCKED")
    return row


def _expected(row, command):
    if row["row_revision"] != command.expected_revision:
        raise RefereeFailure("REVISION_CONFLICT")


def _parent(db, scope, division=None):
    row = db.execute(text("SELECT archived_at,lifecycle FROM tournaments WHERE id=:t"), {"t": scope}).mappings().one()
    if row["archived_at"] or row["lifecycle"] == "COMPLETED":
        raise RefereeFailure("DEPENDENCY_LOCKED")
    if division is not None:
        row = db.execute(text("SELECT archived_at FROM divisions WHERE tournament_id=:t AND id=:d"), {"t": scope, "d": division}).mappings().one()
        if row["archived_at"]:
            raise RefereeFailure("DEPENDENCY_LOCKED")


def _execution_protected(db, scope, match):
    row = _match(db, scope, match)
    return (row["lifecycle"] != "NOT_STARTED" or row["writer_epoch"] > 0 or row["head_event_seq"] > 0
            or db.execute(text("SELECT 1 FROM execution_manifests WHERE match_id=:m"), {"m": match}).first()
            or db.execute(text("SELECT 1 FROM writer_ownership WHERE match_id=:m AND state<>'UNASSIGNED'"), {"m": match}).first()
            or db.execute(text("SELECT 1 FROM execution_reservations WHERE match_id=:m AND released_at IS NULL"), {"m": match}).first())


def _view(db, scope, id):
    row = _assignment(db, scope, id)
    warnings = [AssignmentWarning(code="SCHEDULE_WINDOW_UNKNOWN", related_match_ids=()),
                AssignmentWarning(code="CONTACT_STATUS_UNKNOWN", related_match_ids=())]
    if row["status"] == "WAITING":
        warnings.append(AssignmentWarning(code="AWAITING_ACCEPTANCE", related_match_ids=()))
    other = tuple(db.execute(text("""SELECT match_id FROM referee_assignments
        WHERE tournament_id=:t AND referee_id=:r AND id<>:id AND status IN ('WAITING','ACCEPTED','IN_PROGRESS')
        ORDER BY match_id"""), {"t": scope, "r": row["referee_id"], "id": id}).scalars())
    held = tuple(db.execute(text("""SELECT match_id FROM execution_reservations WHERE tournament_id=:t
        AND referee_id=:r AND match_id<>:m AND released_at IS NULL ORDER BY match_id"""),
        {"t": scope, "r": row["referee_id"], "m": row["match_id"]}).scalars())
    for code, matches in (("OTHER_OUTSTANDING_ASSIGNMENTS", other), ("ACTIVE_OTHER_MATCH", held)):
        if matches:
            # Never disclose another division's match IDs through a division grant.
            warnings.append(AssignmentWarning(code=code, related_match_ids=()))
    body = {key: row[key] for key in AssignmentView.model_fields if key != "warnings"}
    return AssignmentView(**body, warnings=tuple(warnings))


class RefereeService:
    def __init__(self, auth: AuthService):
        self.auth, self.sessions = auth, auth.sessions

    def _authorize_assignment(self, db, principal, scope, row, *, owner_only=False):
        self.auth.require_active_principal(db, principal)
        ref = _ref(db, scope, row["referee_id"])
        if ref["user_id"] == principal.actor_id and ref["active"]:
            return
        if owner_only:
            raise RefereeFailure("FORBIDDEN", 403)
        self.auth.authorize(db, principal, scope, division=row["division_id"], capability="MANAGE")

    def _execute(self, principal, scope, division, command, target, operation, response_type, apply,
                 *, owner_assignment=None, credential_proof=None):
        with mutation(self.sessions, [scope]) as unit:
            db = unit.session
            if owner_assignment is None:
                self.auth.authorize(db, principal, scope, division=division, capability="MANAGE")
            else:
                self._authorize_assignment(db, principal, scope, _assignment(db, scope, owner_assignment), owner_only=True)
            body = command.model_dump(mode="json", exclude={"password"})
            fingerprint = sha256(_json({"scope": scope, "division": division, "target": target,
                                       "operation": operation, "body": body, "credential_proof": credential_proof}).encode()).hexdigest()
            key = int.from_bytes(sha256(f"referees:{principal.actor_id}:{command.command_id}".encode()).digest()[:8], "big", signed=True)
            db.execute(text("SELECT pg_advisory_xact_lock(:key)"), {"key": key})
            previous = db.execute(text("SELECT request_hash,response FROM referee_command_receipts WHERE actor_id=:a AND command_id=:c"),
                                  {"a": principal.actor_id, "c": command.command_id}).mappings().one_or_none()
            if previous:
                if previous["request_hash"] != fingerprint:
                    raise RefereeFailure("IDEMPOTENCY_KEY_REUSED")
                result = response_type.model_validate(previous["response"])
            else:
                _parent(db, scope, division)
                result = apply(unit)
                db.execute(text("""INSERT INTO referee_command_receipts(actor_id,command_id,tournament_id,request_hash,response)
                    VALUES (:a,:c,:t,:h,CAST(:r AS jsonb))"""),
                    {"a": principal.actor_id, "c": command.command_id, "t": scope, "h": fingerprint, "r": result.model_dump_json()})
        return result

    @staticmethod
    def _record(unit, principal, scope, command, before, result, kind, operation):
        unit.session.execute(text("""INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
            VALUES (:id,:t,:a,:action,:reason,CAST(:b AS jsonb),CAST(:v AS jsonb))"""),
            {"id": uuid4(), "t": scope, "a": principal.actor_id, "action": f"{kind}.{operation}",
             "reason": command.reason, "b": _json(before), "v": result.model_dump_json()})
        unit.record_change(scope, kind, result.id, result.row_revision, operation)
        if kind == "RefereeAssignment":
            unit.session.execute(text("""INSERT INTO referee_assignment_history
                (id,tournament_id,assignment_id,actor_id,row_revision,status,reason)
                VALUES (:id,:t,:assignment,:a,:rev,:status,:reason)"""),
                {"id": uuid4(), "t": scope, "assignment": result.id, "a": principal.actor_id,
                 "rev": result.row_revision, "status": result.status, "reason": command.reason})

    def list_referees(self, principal: Principal, scope: UUID, *, after, limit) -> tuple[RefereeView, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, capability="MANAGE")
            rows = db.execute(text("""SELECT * FROM referees WHERE tournament_id=:t
                AND (CAST(:after AS uuid) IS NULL OR id>:after) ORDER BY id LIMIT :limit"""),
                {"t": scope, "after": after, "limit": limit}).mappings()
            return tuple(RefereeView.model_validate(row) for row in rows)

    def create_referee(self, principal: Principal, scope: UUID, command: RefereeCreate) -> RefereeView:
        # Recheck inside mutation too; unprivileged callers cannot consume KDF work.
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, capability="MANAGE")
        encoded = self.auth.prepare_referee_password(command.password, principal.actor_id, command.command_id)
        def apply(unit):
            db = unit.session
            if command.expected_revision != 0:
                raise RefereeFailure("REVISION_CONFLICT")
            if db.execute(text("SELECT id FROM referees WHERE id=:id"), {"id": command.referee_id}).first():
                raise RefereeFailure("FORBIDDEN", 403)
            self.auth.provision_referee_account(db, principal, scope, command.user_id, command.username, encoded)
            db.execute(text("""INSERT INTO referees(id,tournament_id,display_name,row_revision,user_id)
                VALUES (:id,:t,:name,1,:u)"""), {"id": command.referee_id, "t": scope, "name": command.display_name, "u": command.user_id})
            result = RefereeView.model_validate(_ref(db, scope, command.referee_id))
            self._record(unit, principal, scope, command, None, result, "Referee", "CREATE")
            unit.record_change(scope, "AuthUser", command.user_id, 1, "CREATE_REFEREE")
            return result
        return self._execute(principal, scope, None, command, command.referee_id, "CREATE_REFEREE", RefereeView, apply, credential_proof=encoded)

    def update_referee(self, principal: Principal, scope: UUID, id: UUID, command: RefereeUpdate) -> RefereeView:
        def apply(unit):
            db = unit.session; row = _ref(db, scope, id); _expected(row, command)
            if row["active"] != command.active:
                busy = db.execute(text("""SELECT 1 FROM referee_assignments WHERE tournament_id=:t AND referee_id=:r
                    AND status IN ('WAITING','ACCEPTED','IN_PROGRESS') UNION ALL
                    SELECT 1 FROM execution_reservations WHERE tournament_id=:t AND referee_id=:r AND released_at IS NULL"""),
                    {"t": scope, "r": id}).first()
                owned = db.execute(text("""SELECT 1 FROM writer_ownership WHERE tournament_id=:t AND actor_id=:u
                    AND state IN ('OWNED','HANDOVER_REVIEW')"""), {"t": scope, "u": row["user_id"]}).first()
                if busy or owned:
                    raise RefereeFailure("DEPENDENCY_LOCKED")
                if row["user_id"] is not None:
                    self.auth.set_referee_account_active(db, principal, scope, row["user_id"], command.active)
                    unit.record_change(scope, "AuthUser", row["user_id"], row["row_revision"] + 1, "ACTIVITY")
            db.execute(text("UPDATE referees SET display_name=:name,active=:active,row_revision=row_revision+1 WHERE id=:id"),
                       {"id": id, "name": command.display_name, "active": command.active})
            result = RefereeView.model_validate(_ref(db, scope, id))
            self._record(unit, principal, scope, command, dict(row), result, "Referee", "UPDATE")
            return result
        return self._execute(principal, scope, None, command, id, "UPDATE_REFEREE", RefereeView, apply)

    def create_assignment(self, principal: Principal, scope: UUID, command: AssignmentCreate) -> AssignmentView:
        with self.sessions.begin() as db:
            match = _match(db, scope, command.match_id); division = match["division_id"]
        def apply(unit):
            db = unit.session
            if command.expected_revision != 0:
                raise RefereeFailure("REVISION_CONFLICT")
            if _execution_protected(db, scope, command.match_id):
                raise RefereeFailure("DEPENDENCY_LOCKED")
            ref = _ref(db, scope, command.referee_id)
            if not ref["active"] or ref["user_id"] is None:
                raise RefereeFailure("POLICY_NOT_CONFIGURED")
            if command.planned_court_id is not None and not db.execute(text("SELECT 1 FROM courts WHERE id=:id AND tournament_id=:t AND archived_at IS NULL"),
                                                                                    {"id": command.planned_court_id, "t": scope}).first():
                raise RefereeFailure("FORBIDDEN", 403)
            if db.execute(text("SELECT 1 FROM referee_assignments WHERE id=:id OR (match_id=:m AND status<>'CANCELLED')"),
                          {"id": command.assignment_id, "m": command.match_id}).first():
                raise RefereeFailure("REVISION_CONFLICT")
            role = self.auth.grant_assignment_reader(db, principal, scope, division, command.match_id, ref["user_id"])
            db.execute(text("""INSERT INTO referee_assignments
                (id,tournament_id,division_id,referee_id,match_id,planned_court_id,status,row_revision,managed_read_role_id)
                VALUES (:id,:t,:d,:r,:m,:court,'WAITING',1,:role)"""),
                {"id": command.assignment_id, "t": scope, "d": division, "r": command.referee_id,
                 "m": command.match_id, "court": command.planned_court_id, "role": role})
            result = _view(db, scope, command.assignment_id)
            self._record(unit, principal, scope, command, None, result, "RefereeAssignment", "CREATE")
            if role:
                unit.record_change(scope, "AuthRole", role, 1, "ASSIGNMENT_READ")
            return result
        return self._execute(principal, scope, division, command, command.assignment_id, "CREATE_ASSIGNMENT", AssignmentView, apply)

    def transition(self, principal: Principal, scope: UUID, id: UUID, command: AssignmentTransition) -> AssignmentView:
        with self.sessions.begin() as db:
            division = _assignment(db, scope, id)["division_id"]
        cancelling = command.status == "CANCELLED"
        def apply(unit):
            db = unit.session; row = _assignment(db, scope, id); _expected(row, command)
            match = _match(db, scope, row["match_id"])
            if cancelling:
                if row["status"] not in {"WAITING", "ACCEPTED"} or _execution_protected(db, scope, row["match_id"]):
                    raise RefereeFailure("DEPENDENCY_LOCKED")
                if row["managed_read_role_id"]:
                    user = _ref(db, scope, row["referee_id"])["user_id"]
                    self.auth.revoke_assignment_reader(db, principal, scope, division, row["match_id"], user, row["managed_read_role_id"])
                    unit.record_change(scope, "AuthRole", row["managed_read_role_id"], row["row_revision"] + 1, "REVOKE_ASSIGNMENT_READ")
            elif command.status == "ACCEPTED":
                if row["status"] != "WAITING":
                    raise RefereeFailure("INVALID_TRANSITION")
            elif command.status == "IN_PROGRESS":
                if row["status"] != "ACCEPTED" or match["lifecycle"] != "IN_PROGRESS":
                    raise RefereeFailure("INVALID_TRANSITION")
                user = _ref(db, scope, row["referee_id"])["user_id"]
                if not db.execute(text("SELECT 1 FROM writer_ownership WHERE match_id=:m AND actor_id=:u AND state='OWNED'"),
                                  {"m": row["match_id"], "u": user}).first():
                    raise RefereeFailure("MATCH_NOT_OFFLINE_READY")
            elif command.status == "COMPLETED":
                if row["status"] != "IN_PROGRESS" or match["lifecycle"] != "FINISHED":
                    raise RefereeFailure("INVALID_TRANSITION")
            else:
                raise RefereeFailure("INVALID_TRANSITION")
            db.execute(text("UPDATE referee_assignments SET status=:s,row_revision=row_revision+1,updated_at=clock_timestamp() WHERE id=:id"),
                       {"s": command.status, "id": id})
            result = _view(db, scope, id)
            self._record(unit, principal, scope, command, dict(row), result, "RefereeAssignment", "TRANSITION")
            return result
        return self._execute(principal, scope, division, command, id, "TRANSITION_ASSIGNMENT", AssignmentView, apply,
                             owner_assignment=None if cancelling else id)

    def get_assignment(self, principal: Principal, scope: UUID, id: UUID) -> AssignmentView:
        with self.sessions.begin() as db:
            row = _assignment(db, scope, id); self._authorize_assignment(db, principal, scope, row)
            return _view(db, scope, id)

    def list_assignments(self, principal: Principal, scope: UUID, division: UUID, *, after, limit) -> tuple[AssignmentView, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability="MANAGE")
            ids = db.execute(text("SELECT id FROM referee_assignments WHERE tournament_id=:t AND division_id=:d AND (CAST(:a AS uuid) IS NULL OR id>:a) ORDER BY id LIMIT :n"),
                             {"t": scope, "d": division, "a": after, "n": limit}).scalars()
            return tuple(_view(db, scope, id) for id in ids)

    def my_assignments(self, principal: Principal, scope: UUID, *, after, limit) -> tuple[AssignmentView, ...]:
        with self.sessions.begin() as db:
            self.auth.require_active_principal(db, principal)
            ids = db.execute(text("""SELECT a.id FROM referee_assignments a JOIN referees r ON r.id=a.referee_id
                WHERE a.tournament_id=:t AND r.user_id=:u AND (CAST(:a AS uuid) IS NULL OR a.id>:a)
                ORDER BY a.id LIMIT :n"""), {"t": scope, "u": principal.actor_id, "a": after, "n": limit}).scalars()
            return tuple(_view(db, scope, id) for id in ids)

    def history(self, principal: Principal, scope: UUID, id: UUID, *, after_revision, limit) -> tuple[AssignmentHistoryView, ...]:
        with self.sessions.begin() as db:
            row = _assignment(db, scope, id); self._authorize_assignment(db, principal, scope, row)
            rows = db.execute(text("""SELECT id,assignment_id,actor_id,row_revision,status,reason,recorded_at
                FROM referee_assignment_history WHERE tournament_id=:t AND assignment_id=:id
                AND row_revision>:a ORDER BY row_revision LIMIT :n"""),
                {"t": scope, "id": id, "a": after_revision, "n": limit}).mappings()
            return tuple(AssignmentHistoryView.model_validate(row) for row in rows)

    def unassigned_matches(self, principal: Principal, scope: UUID, division: UUID, *, after, limit) -> tuple[UUID, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability="MANAGE")
            return tuple(db.execute(text("""SELECT m.id FROM matches m WHERE m.tournament_id=:t AND m.division_id=:d
                AND m.lifecycle='NOT_STARTED' AND (CAST(:a AS uuid) IS NULL OR m.id>:a)
                AND NOT EXISTS(SELECT 1 FROM group_pairs p JOIN competition_groups g ON g.id=p.group_id
                    WHERE p.match_id=m.id AND p.generation_id IS DISTINCT FROM g.current_generation_id)
                AND NOT EXISTS(SELECT 1 FROM referee_assignments a WHERE a.match_id=m.id AND a.status<>'CANCELLED')
                ORDER BY m.id LIMIT :n"""), {"t": scope, "d": division, "a": after, "n": limit}).scalars())
