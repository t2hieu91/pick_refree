"""Registration owner: scoped transactions, never writes match execution data."""

from collections.abc import Callable
from datetime import datetime
from hashlib import sha256
import json
from uuid import UUID, uuid4

from sqlalchemy import text

from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.shared.contracts.models import WireModel
from pickle_referee.shared.persistence.transactions import Mutation, mutation
from .models import (PlayerCreate, PlayerUpdate, PlayerView, RegistrationCommand,
                     RegistrationWarning, TeamCreate, TeamRosterPreviewCommand,
                     TeamRosterPreviewView, TeamRosterUpdate, TeamView)


class RegistrationFailure(Exception):
    def __init__(self, code: str, status: int = 409, params: dict[str, str] | None = None):
        self.code, self.status, self.params = code, status, params or {}
        super().__init__(code)


def _json(value) -> str:
    def encode(item):
        if isinstance(item, (UUID, datetime)):
            return str(item) if isinstance(item, UUID) else item.isoformat()
        raise TypeError("Unsupported registration evidence")
    return json.dumps(value, default=encode, ensure_ascii=False, sort_keys=True, separators=(",", ":"))


def _hash(value) -> str:
    return sha256(_json(value).encode("utf-8")).hexdigest()


def _expected(row, command: RegistrationCommand) -> None:
    if row["row_revision"] != command.expected_revision:
        raise RegistrationFailure("REVISION_CONFLICT", params={"current_revision": str(row["row_revision"])})


def _player(db, scope: UUID, id: UUID):
    row = db.execute(text("""SELECT p.*,tp.tournament_id FROM players p JOIN tournament_players tp
        ON tp.player_id=p.id WHERE tp.tournament_id=:t AND p.id=:id"""),
        {"t": scope, "id": id}).mappings().one_or_none()
    if row is None:
        raise RegistrationFailure("FORBIDDEN", 403)
    return row


def _team(db, scope: UUID, division: UUID, id: UUID):
    row = db.execute(text("""SELECT * FROM team_registrations
        WHERE tournament_id=:t AND division_id=:d AND id=:id"""),
        {"t": scope, "d": division, "id": id}).mappings().one_or_none()
    if row is None:
        raise RegistrationFailure("FORBIDDEN", 403)
    return row


def _parent(db, scope: UUID, division: UUID | None = None):
    tour = db.execute(text("SELECT lifecycle,archived_at FROM tournaments WHERE id=:t"), {"t": scope}).mappings().one()
    if tour["archived_at"] or tour["lifecycle"] == "COMPLETED":
        raise RegistrationFailure("DEPENDENCY_LOCKED")
    if division is not None:
        div = db.execute(text("SELECT archived_at FROM divisions WHERE tournament_id=:t AND id=:d"),
                         {"t": scope, "d": division}).mappings().one_or_none()
        if div is None:
            raise RegistrationFailure("FORBIDDEN", 403)
        if div["archived_at"]:
            raise RegistrationFailure("DEPENDENCY_LOCKED")


def _warnings(db, scope: UUID, division: UUID, p1: UUID, p2: UUID, exclude: UUID):
    rows = db.execute(text("""SELECT id,player1_id,player2_id FROM team_registrations
        WHERE tournament_id=:t AND division_id=:d AND archived_at IS NULL AND id<>:id
          AND (player1_id IN (:p1,:p2) OR player2_id IN (:p1,:p2)) ORDER BY id"""),
        {"t": scope, "d": division, "p1": p1, "p2": p2, "id": exclude}).mappings().all()
    pair = tuple(x["id"] for x in rows if {x["player1_id"], x["player2_id"]} == {p1, p2})
    overlap = tuple(x["id"] for x in rows)
    return tuple(RegistrationWarning(code=code, entity_ids=ids) for code, ids in
                 (("DUPLICATE_TEAM_PAIR", pair), ("PLAYER_IN_OTHER_TEAM", overlap)) if ids)


def _player_view(db, scope: UUID, id: UUID) -> PlayerView:
    row = _player(db, scope, id)
    ids = tuple(db.execute(text("""SELECT p.id FROM players p JOIN tournament_players tp ON tp.player_id=p.id
        WHERE tp.tournament_id=:t AND p.id<>:id AND p.archived_at IS NULL
        AND lower(btrim(p.display_name))=lower(btrim(:name)) ORDER BY p.id"""),
        {"t": scope, "id": id, "name": row["display_name"]}).scalars())
    return PlayerView(**row, warnings=(RegistrationWarning(code="DUPLICATE_PLAYER_NAME", entity_ids=ids),) if ids else ())


def _team_view(db, scope: UUID, division: UUID, id: UUID) -> TeamView:
    row = _team(db, scope, division, id)
    return TeamView(**row, warnings=_warnings(db, scope, division, row["player1_id"], row["player2_id"], id))


def _source(db, scope: UUID, division: UUID, id: UUID):
    row = _team(db, scope, division, id)
    # Journal head is already held. Checkout/match owners must take the same boundary.
    matches = db.execute(text("""SELECT m.id,m.lifecycle,m.match_revision,m.head_event_seq,m.writer_epoch,
        w.state AS ownership_state, EXISTS(SELECT 1 FROM execution_manifests x WHERE x.match_id=m.id) AS has_manifest
        FROM matches m LEFT JOIN writer_ownership w ON w.match_id=m.id
        WHERE m.tournament_id=:t AND m.division_id=:d AND (m.team_a_id=:id OR m.team_b_id=:id)
        ORDER BY m.id"""), {"t": scope, "d": division, "id": id}).mappings().all()
    locked = tuple(x["id"] for x in matches if x["has_manifest"] or x["lifecycle"] != "NOT_STARTED"
                   or x["head_event_seq"] > 0 or x["writer_epoch"] > 0
                   or x["ownership_state"] not in (None, "UNASSIGNED"))
    return row, matches, locked


class RegistrationService:
    def __init__(self, auth: AuthService):
        self.auth, self.sessions = auth, auth.sessions

    def _execute(self, principal: Principal, scope: UUID, division: UUID | None,
                 command: RegistrationCommand, target: UUID, operation: str,
                 response_type: type[WireModel], apply: Callable[[Mutation], WireModel]) -> WireModel:
        with mutation(self.sessions, [scope]) as unit:
            db = unit.session
            self.auth.authorize(db, principal, scope, division=division, capability="MANAGE")
            request_hash = _hash({"scope": scope, "division": division, "target": target,
                                  "operation": operation, "command": command.model_dump(mode="json")})
            key = int.from_bytes(sha256(f"registration:{principal.actor_id}:{command.command_id}".encode()).digest()[:8], "big", signed=True)
            db.execute(text("SELECT pg_advisory_xact_lock(:key)"), {"key": key})
            receipt = db.execute(text("""SELECT request_hash,response FROM registration_command_receipts
                WHERE actor_id=:a AND command_id=:c"""), {"a": principal.actor_id, "c": command.command_id}).mappings().one_or_none()
            if receipt:
                if receipt["request_hash"] != request_hash:
                    raise RegistrationFailure("IDEMPOTENCY_KEY_REUSED")
                result = response_type.model_validate(receipt["response"])
            else:
                _parent(db, scope, division)
                result = apply(unit)
                db.execute(text("""INSERT INTO registration_command_receipts
                    (actor_id,command_id,tournament_id,request_hash,response)
                    VALUES (:a,:c,:t,:h,CAST(:r AS jsonb))"""),
                    {"a": principal.actor_id, "c": command.command_id, "t": scope, "h": request_hash, "r": result.model_dump_json()})
        return result

    @staticmethod
    def _record(unit, principal, scope, command, before, result, kind, operation):
        unit.session.execute(text("""INSERT INTO audit_log
            (id,tournament_id,actor_id,action,reason,before_value,after_value)
            VALUES (:id,:t,:a,:action,:reason,CAST(:before AS jsonb),CAST(:after AS jsonb))"""),
            {"id": uuid4(), "t": scope, "a": principal.actor_id, "action": f"{kind}.{operation}",
             "reason": command.reason, "before": _json(before), "after": result.model_dump_json()})
        unit.record_change(scope, kind, result.id, result.row_revision, operation)

    def get_player(self, principal: Principal, scope: UUID, id: UUID) -> PlayerView:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, capability="MANAGE")
            return _player_view(db, scope, id)

    def list_players(self, principal: Principal, scope: UUID, *, after, limit, include_archived) -> tuple[PlayerView, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, capability="MANAGE")
            ids = db.execute(text("""SELECT p.id FROM players p JOIN tournament_players tp ON tp.player_id=p.id
                WHERE tp.tournament_id=:t AND (CAST(:after AS uuid) IS NULL OR p.id>:after)
                  AND (:archived OR p.archived_at IS NULL) ORDER BY p.id LIMIT :limit"""),
                {"t": scope, "after": after, "archived": include_archived, "limit": limit}).scalars()
            return tuple(_player_view(db, scope, id) for id in ids)

    def create_player(self, principal: Principal, scope: UUID, command: PlayerCreate) -> PlayerView:
        def apply(unit):
            db = unit.session
            if command.expected_revision != 0:
                raise RegistrationFailure("REVISION_CONFLICT")
            if db.execute(text("SELECT id FROM players WHERE id=:id"), {"id": command.player_id}).first():
                raise RegistrationFailure("FORBIDDEN", 403)
            db.execute(text("INSERT INTO players(id,display_name,short_name,row_revision) VALUES (:id,:name,:short,1)"),
                       {"id": command.player_id, "name": command.display_name, "short": command.short_name})
            db.execute(text("INSERT INTO tournament_players(tournament_id,player_id) VALUES (:t,:p)"),
                       {"t": scope, "p": command.player_id})
            result = _player_view(db, scope, command.player_id)
            self._record(unit, principal, scope, command, None, result, "Player", "CREATE")
            return result
        return self._execute(principal, scope, None, command, command.player_id, "CREATE_PLAYER", PlayerView, apply)

    def update_player(self, principal: Principal, scope: UUID, id: UUID, command: PlayerUpdate | RegistrationCommand,
                      *, archive: bool = False) -> PlayerView:
        def apply(unit):
            db = unit.session
            row = _player(db, scope, id)
            _expected(row, command)
            # Profiles shared by future linking workflows require a multi-scope command.
            if row["archived_at"] or db.execute(text("SELECT 1 FROM tournament_players WHERE player_id=:id AND tournament_id<>:t"),
                                                 {"id": id, "t": scope}).first():
                raise RegistrationFailure("DEPENDENCY_LOCKED")
            if archive:
                if db.execute(text("SELECT 1 FROM team_registrations WHERE (player1_id=:id OR player2_id=:id) AND archived_at IS NULL LIMIT 1"), {"id": id}).first():
                    raise RegistrationFailure("DEPENDENCY_LOCKED")
                db.execute(text("UPDATE players SET archived_at=clock_timestamp(),row_revision=row_revision+1 WHERE id=:id"), {"id": id})
            else:
                db.execute(text("UPDATE players SET display_name=:name,short_name=:short,row_revision=row_revision+1 WHERE id=:id"),
                           {"id": id, "name": command.display_name, "short": command.short_name})
            result = _player_view(db, scope, id)
            self._record(unit, principal, scope, command, dict(row), result, "Player", "ARCHIVE" if archive else "UPDATE")
            return result
        return self._execute(principal, scope, None, command, id, "ARCHIVE_PLAYER" if archive else "UPDATE_PLAYER", PlayerView, apply)

    def list_teams(self, principal: Principal, scope: UUID, division: UUID, *, after, limit, include_archived) -> tuple[TeamView, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability="MANAGE")
            if not db.execute(text("SELECT id FROM divisions WHERE tournament_id=:t AND id=:d"), {"t": scope, "d": division}).first():
                raise RegistrationFailure("FORBIDDEN", 403)
            ids = db.execute(text("""SELECT id FROM team_registrations WHERE tournament_id=:t AND division_id=:d
                AND (CAST(:after AS uuid) IS NULL OR id>:after) AND (:archived OR archived_at IS NULL)
                ORDER BY id LIMIT :limit"""), {"t": scope, "d": division, "after": after, "archived": include_archived, "limit": limit}).scalars()
            return tuple(_team_view(db, scope, division, id) for id in ids)

    def get_team(self, principal: Principal, scope: UUID, division: UUID, id: UUID) -> TeamView:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability="MANAGE")
            return _team_view(db, scope, division, id)

    @staticmethod
    def _eligible_players(db, scope, command):
        for id in (command.player1_id, command.player2_id):
            if _player(db, scope, id)["archived_at"]:
                raise RegistrationFailure("DEPENDENCY_LOCKED")

    def create_team(self, principal: Principal, scope: UUID, division: UUID, command: TeamCreate) -> TeamView:
        def apply(unit):
            db = unit.session
            if command.expected_revision != 0:
                raise RegistrationFailure("REVISION_CONFLICT")
            self._eligible_players(db, scope, command)
            if db.execute(text("SELECT id FROM team_registrations WHERE id=:id"), {"id": command.team_id}).first():
                raise RegistrationFailure("FORBIDDEN", 403)
            db.execute(text("""INSERT INTO team_registrations(id,tournament_id,division_id,player1_id,player2_id,row_revision)
                VALUES (:id,:t,:d,:p1,:p2,1)"""), {"id": command.team_id, "t": scope, "d": division,
                                                "p1": command.player1_id, "p2": command.player2_id})
            result = _team_view(db, scope, division, command.team_id)
            self._record(unit, principal, scope, command, None, result, "TeamRegistration", "CREATE")
            return result
        return self._execute(principal, scope, division, command, command.team_id, "CREATE_TEAM", TeamView, apply)

    def preview_roster(self, principal: Principal, scope: UUID, division: UUID, id: UUID,
                       command: TeamRosterPreviewCommand) -> TeamRosterPreviewView:
        def apply(unit):
            db = unit.session
            row, matches, locked = _source(db, scope, division, id)
            _expected(row, command)
            if row["archived_at"]:
                raise RegistrationFailure("DEPENDENCY_LOCKED")
            self._eligible_players(db, scope, command)
            preview = uuid4()
            db.execute(text("""INSERT INTO registration_roster_previews
                (id,actor_id,tournament_id,division_id,team_id,source_hash,player1_id,player2_id)
                VALUES (:id,:a,:t,:d,:team,:h,:p1,:p2)"""),
                {"id": preview, "a": principal.actor_id, "t": scope, "d": division, "team": id,
                 "h": _hash({"team": dict(row), "matches": [dict(x) for x in matches]}),
                 "p1": command.player1_id, "p2": command.player2_id})
            return TeamRosterPreviewView(preview_id=preview, team_id=id, row_revision=row["row_revision"],
                                         affected_match_ids=tuple(x["id"] for x in matches), locked_match_ids=locked,
                                         warnings=_warnings(db, scope, division, command.player1_id, command.player2_id, id))
        return self._execute(principal, scope, division, command, id, "PREVIEW_ROSTER", TeamRosterPreviewView, apply)

    def update_team(self, principal: Principal, scope: UUID, division: UUID, id: UUID,
                    command: TeamRosterUpdate | RegistrationCommand, *, archive: bool = False) -> TeamView:
        def apply(unit):
            db = unit.session
            row, matches, locked = _source(db, scope, division, id)
            _expected(row, command)
            if row["archived_at"] or locked or (archive and matches):
                raise RegistrationFailure("DEPENDENCY_LOCKED", params={"workflow": "APPROVAL_REQUIRED"})
            if archive and db.execute(text('SELECT 1 FROM group_memberships WHERE team_id=:id'), {'id': id}).first():
                raise RegistrationFailure("DEPENDENCY_LOCKED")
            if archive:
                db.execute(text("UPDATE team_registrations SET archived_at=clock_timestamp(),row_revision=row_revision+1 WHERE id=:id"), {"id": id})
            else:
                self._eligible_players(db, scope, command)
                preview = db.execute(text("""SELECT * FROM registration_roster_previews WHERE id=:p AND actor_id=:a
                    AND tournament_id=:t AND division_id=:d AND team_id=:id"""),
                    {"p": command.preview_id, "a": principal.actor_id, "t": scope, "d": division, "id": id}).mappings().one_or_none()
                source_hash = _hash({"team": dict(row), "matches": [dict(x) for x in matches]})
                if preview is None or preview["source_hash"] != source_hash or (
                        preview["player1_id"], preview["player2_id"]) != (command.player1_id, command.player2_id):
                    raise RegistrationFailure("IMPACT_PREVIEW_STALE")
                # Two opposing future teams must still identify four different people.
                conflict = db.execute(text("""SELECT 1 FROM matches m JOIN team_registrations opponent ON
                    opponent.id=CASE WHEN m.team_a_id=:id THEN m.team_b_id ELSE m.team_a_id END
                    WHERE m.tournament_id=:t AND m.division_id=:d AND (m.team_a_id=:id OR m.team_b_id=:id)
                    AND (opponent.player1_id IN (:p1,:p2) OR opponent.player2_id IN (:p1,:p2)) LIMIT 1"""),
                    {"id": id, "t": scope, "d": division, "p1": command.player1_id, "p2": command.player2_id}).first()
                if conflict:
                    raise RegistrationFailure("DEPENDENCY_LOCKED")
                db.execute(text("UPDATE team_registrations SET player1_id=:p1,player2_id=:p2,row_revision=row_revision+1 WHERE id=:id"),
                           {"id": id, "p1": command.player1_id, "p2": command.player2_id})
            result = _team_view(db, scope, division, id)
            self._record(unit, principal, scope, command, dict(row), result, "TeamRegistration", "ARCHIVE" if archive else "UPDATE_ROSTER")
            return result
        return self._execute(principal, scope, division, command, id, "ARCHIVE_TEAM" if archive else "UPDATE_ROSTER", TeamView, apply)
