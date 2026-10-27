"""Scoped management transactions; immutable match execution remains Matches-owned."""

from collections.abc import Callable
from datetime import datetime
from hashlib import sha256
import json
from typing import Literal
from uuid import UUID, uuid4

from sqlalchemy import text
from sqlalchemy.orm import Session

from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.shared.contracts.models import WireModel
from pickle_referee.shared.persistence.transactions import Mutation, mutation
from .models import (Command, ConfigApplyCommand, ConfigPreviewCommand, ConfigPreviewView,
                     ConfigVersionView, CourtCreate, CourtMetadataView, CourtUpdate, CourtView,
                     DivisionCreate, DivisionUpdate, DivisionView, LifecycleCommand, RULESET_VERSION,
                     TournamentCreate, TournamentUpdate, TournamentView)

Kind = Literal["Tournament", "Division", "Court"]
TABLES = {"Tournament": "tournaments", "Division": "divisions", "Court": "courts"}
VIEWS = {"Tournament": TournamentView, "Division": DivisionView, "Court": CourtMetadataView}


class TournamentFailure(Exception):
    def __init__(self, code: str, status: int = 409, params: dict[str, str] | None = None):
        self.code, self.status, self.params = code, status, params or {}
        super().__init__(code)


def _json(value) -> str:
    def encode(item):
        if isinstance(item, UUID):
            return str(item)
        if isinstance(item, datetime):
            return item.isoformat()
        raise TypeError("Unsupported management evidence value")
    return json.dumps(value, default=encode, sort_keys=True, ensure_ascii=False, separators=(",", ":"))


def _fingerprint(value) -> str:
    return sha256(_json(value).encode("utf-8")).hexdigest()


def _row(db: Session, kind: Kind, scope: UUID, id: UUID):
    where = "id=:id AND id=:scope" if kind == "Tournament" else "id=:id AND tournament_id=:scope"
    row = db.execute(text(f"SELECT * FROM {TABLES[kind]} WHERE {where}"),
                     {"id": id, "scope": scope}).mappings().one_or_none()
    if row is None:
        raise TournamentFailure("FORBIDDEN", 403)
    return row


def _view(db: Session, kind: Kind, scope: UUID, id: UUID) -> WireModel:
    return VIEWS[kind].model_validate(_row(db, kind, scope, id))


def _court_views(db: Session, scope: UUID, *, id: UUID | None = None, after: UUID | None = None,
                 limit: int = 100, include_archived: bool = False) -> tuple[CourtView, ...]:
    # A single MVCC statement binds metadata, holders and their journal position.
    rows = db.execute(text("""SELECT c.*,r.match_id AS holding_match_id,m.lifecycle AS holding_lifecycle,
        j.cursor AS availability_cursor,j.stream_id AS availability_stream_id
        FROM courts c JOIN tournament_journal_heads j ON j.tournament_id=c.tournament_id
        LEFT JOIN execution_reservations r ON r.tournament_id=c.tournament_id AND r.court_id=c.id
          AND r.kind='COURT' AND r.released_at IS NULL
        LEFT JOIN matches m ON m.id=r.match_id AND m.tournament_id=r.tournament_id
        WHERE c.tournament_id=:scope AND (CAST(:id AS uuid) IS NULL OR c.id=:id)
          AND (CAST(:after AS uuid) IS NULL OR c.id>:after)
          AND (:archived OR c.archived_at IS NULL) ORDER BY c.id LIMIT :limit"""),
        {"scope": scope, "id": id, "after": after, "limit": limit, "archived": include_archived}).mappings()
    result = []
    for item in rows:
        row = dict(item)
        lifecycle = row.pop("holding_lifecycle")
        row["availability"] = ("ARCHIVED" if row["archived_at"] else "FREE" if row["holding_match_id"] is None else
                               {"NOT_STARTED": "RESERVED", "IN_PROGRESS": "IN_USE", "FINISHED": "AWAITING_RELEASE"}[lifecycle])
        result.append(CourtView.model_validate(row))
    return tuple(result)


def _expected(row, command: Command) -> None:
    if row["row_revision"] != command.expected_revision:
        raise TournamentFailure("REVISION_CONFLICT", params={"entity_id": str(row["id"]),
                                                               "current_revision": str(row["row_revision"])})


def _parent(db: Session, scope: UUID, *, structural: bool = False) -> None:
    row = _row(db, "Tournament", scope, scope)
    if row["archived_at"] or (structural and row["lifecycle"] == "COMPLETED"):
        raise TournamentFailure("DEPENDENCY_LOCKED")


def _record(unit: Mutation, principal: Principal, scope: UUID, kind: str, id: UUID,
            command: Command, before, after: WireModel, operation: str, *, audit_context=None) -> None:
    body = after.model_dump(mode="json")
    evidence = body if audit_context is None else {"entity": body, "context": audit_context}
    unit.session.execute(text("""INSERT INTO audit_log
        (id,tournament_id,actor_id,action,reason,before_value,after_value)
        VALUES (:id,:t,:actor,:action,:reason,CAST(:before AS jsonb),CAST(:after AS jsonb))"""),
        {"id": uuid4(), "t": scope, "actor": principal.actor_id, "action": f"{kind}.{operation}",
         "reason": command.reason, "before": _json(before), "after": _json(evidence)})
    unit.record_change(scope, kind, id, body.get("row_revision", 1), operation)


def _assert_finished(db: Session, scope: UUID, division: UUID | None = None) -> None:
    pending = db.execute(text("""SELECT m.id FROM matches m WHERE m.tournament_id=:scope
        AND NOT EXISTS(SELECT 1 FROM group_pairs p JOIN competition_groups g ON g.id=p.group_id
          WHERE p.match_id=m.id AND p.generation_id IS DISTINCT FROM g.current_generation_id)
        AND (CAST(:division AS uuid) IS NULL OR m.division_id=:division)
        AND (m.lifecycle<>'FINISHED' OR NOT EXISTS(SELECT 1 FROM match_result_versions r
          WHERE r.match_id=m.id AND r.is_current AND r.status='CONFIRMED')) LIMIT 1"""),
        {"scope": scope, "division": division}).first()
    held = db.execute(text("""SELECT r.id FROM execution_reservations r JOIN matches m ON m.id=r.match_id
        WHERE r.tournament_id=:scope AND r.released_at IS NULL
          AND (CAST(:division AS uuid) IS NULL OR m.division_id=:division) LIMIT 1"""),
        {"scope": scope, "division": division}).first()
    owned = db.execute(text("""SELECT w.match_id FROM writer_ownership w JOIN matches m ON m.id=w.match_id
        WHERE w.tournament_id=:scope AND w.state IN ('OWNED','HANDOVER_REVIEW')
          AND (CAST(:division AS uuid) IS NULL OR m.division_id=:division) LIMIT 1"""),
        {"scope": scope, "division": division}).first()
    if pending or held or owned:
        raise TournamentFailure("DEPENDENCY_LOCKED")


def _config_source(db: Session, scope: UUID, division: UUID):
    row = dict(_row(db, "Division", scope, division))
    matches = db.execute(text("""SELECT m.id,m.lifecycle,m.match_revision,m.head_event_seq,m.writer_epoch,
        w.state AS ownership_state FROM matches m LEFT JOIN writer_ownership w ON w.match_id=m.id
        WHERE m.tournament_id=:t AND m.division_id=:d ORDER BY m.id"""), {"t": scope, "d": division}).mappings().all()
    manifests = db.execute(text("""SELECT x.id,x.match_id,x.manifest_revision FROM execution_manifests x
        JOIN matches m ON m.id=x.match_id WHERE m.tournament_id=:t AND m.division_id=:d ORDER BY x.id"""),
        {"t": scope, "d": division}).mappings().all()
    with_manifest = {x["match_id"] for x in manifests}
    frozen, future = [], []
    for item in matches:
        protected = (item["id"] in with_manifest or item["lifecycle"] != "NOT_STARTED"
                     or item["head_event_seq"] > 0 or item["ownership_state"] in {"OWNED", "REVOKED", "HANDOVER_REVIEW"})
        (frozen if protected else future).append(item["id"])
    fingerprint = _fingerprint({"division": row, "matches": [dict(x) for x in matches],
                                "manifests": [dict(x) for x in manifests]})
    return row, fingerprint, tuple(frozen), tuple(future)


class TournamentService:
    def __init__(self, auth: AuthService):
        self.auth, self.sessions = auth, auth.sessions

    def _execute(self, principal: Principal, scope: UUID, command: Command, operation: str,
                 target: UUID, callback: Callable[[Mutation], WireModel], *, division: UUID | None = None,
                 authority: UUID | None = None, response_type: type[WireModel] = TournamentView) -> WireModel:
        # Existing scope heads serialize management and checkout/config races.
        scopes = [scope] if authority is None else [scope, authority]
        with mutation(self.sessions, scopes) as unit:
            db = unit.session
            self.auth.authorize(db, principal, authority or scope, division=division, capability="MANAGE")
            request_hash = _fingerprint({"scope": scope, "operation": operation, "target": target,
                                         "body": command.model_dump(mode="json")})
            lock = int.from_bytes(sha256(f"t14:{principal.actor_id}:{command.command_id}".encode()).digest()[:8],
                                  "big", signed=True)
            db.execute(text("SELECT pg_advisory_xact_lock(:key)"), {"key": lock})
            receipt = db.execute(text("""SELECT tournament_id,request_hash,response FROM tournament_command_receipts
                WHERE actor_id=:actor AND command_id=:command"""),
                {"actor": principal.actor_id, "command": command.command_id}).mappings().one_or_none()
            if receipt:
                if receipt["tournament_id"] != scope or receipt["request_hash"] != request_hash:
                    raise TournamentFailure("IDEMPOTENCY_KEY_REUSED")
                result = response_type.model_validate(receipt["response"])
            else:
                result = callback(unit)
                db.execute(text("""INSERT INTO tournament_command_receipts
                    (actor_id,command_id,tournament_id,request_hash,response)
                    VALUES (:actor,:command,:t,:hash,CAST(:response AS jsonb))"""),
                    {"actor": principal.actor_id, "command": command.command_id, "t": scope,
                     "hash": request_hash, "response": result.model_dump_json()})
        # Return only after domain/audit/receipt/journal/outbox commit.
        return result

    def list_tournaments(self, principal: Principal, *, after: UUID | None, limit: int,
                         include_archived: bool) -> tuple[TournamentView, ...]:
        with self.sessions.begin() as db:
            scopes = self.auth.management_scope_ids(db, principal)
            rows = db.execute(text("""SELECT id FROM tournaments WHERE id=ANY(CAST(:ids AS uuid[]))
                AND (CAST(:after AS uuid) IS NULL OR id>:after) AND (:archived OR archived_at IS NULL)
                ORDER BY id LIMIT :limit"""),
                {"ids": list(scopes), "after": after, "archived": include_archived, "limit": limit}).scalars().all()
            for id in rows:
                self.auth.authorize(db, principal, id)
            return tuple(_view(db, "Tournament", id, id) for id in rows)

    def get(self, principal: Principal, kind: Kind, scope: UUID, id: UUID) -> WireModel:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=id if kind == "Division" else None)
            if kind == "Court":
                rows = _court_views(db, scope, id=id, limit=1, include_archived=True)
                if not rows:
                    raise TournamentFailure("FORBIDDEN", 403)
                return rows[0]
            return _view(db, kind, scope, id)

    def list_children(self, principal: Principal, kind: Literal["Division", "Court"], scope: UUID,
                      *, after: UUID | None, limit: int, include_archived: bool) -> tuple[WireModel, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope)
            if kind == "Court":
                return _court_views(db, scope, after=after, limit=limit, include_archived=include_archived)
            ids = db.execute(text(f"""SELECT id FROM {TABLES[kind]} WHERE tournament_id=:t
                AND (CAST(:after AS uuid) IS NULL OR id>:after) AND (:archived OR archived_at IS NULL)
                ORDER BY id LIMIT :limit"""),
                {"t": scope, "after": after, "archived": include_archived, "limit": limit}).scalars()
            return tuple(_view(db, kind, scope, id) for id in ids)

    def create_tournament(self, principal: Principal, command: TournamentCreate) -> WireModel:
        scope = command.tournament_id
        def apply(unit):
            db = unit.session
            if command.expected_revision != 0:
                raise TournamentFailure("REVISION_CONFLICT", params={"current_revision": "0"})
            if db.execute(text("SELECT id FROM tournaments WHERE id=:id"), {"id": scope}).first():
                raise TournamentFailure("FORBIDDEN", 403)
            db.execute(text("""INSERT INTO tournaments
                (id,name,timezone,location,starts_at,ends_at,lifecycle,row_revision)
                VALUES (:id,:name,:timezone,:location,:starts_at,:ends_at,'DRAFT',1)"""),
                {"id": scope, **command.model_dump(include={"name", "timezone", "location", "starts_at", "ends_at"})})
            role = self.auth.grant_created_tournament(db, principal, command.authority_tournament_id, scope)
            result = _view(db, "Tournament", scope, scope)
            _record(unit, principal, scope, "Tournament", scope, command, None, result, "CREATE",
                    audit_context={"authority_tournament_id": command.authority_tournament_id,
                                   "creator_role_id": role, "creator_device_id": principal.device_id})
            unit.record_change(scope, "AuthRole", role, 1, "CREATE")
            return result
        return self._execute(principal, scope, command, "CREATE_TOURNAMENT", scope, apply,
                             authority=command.authority_tournament_id)

    def create_child(self, principal: Principal, kind: Literal["Division", "Court"], scope: UUID,
                     id: UUID, command: DivisionCreate | CourtCreate) -> WireModel:
        def apply(unit):
            db = unit.session
            _parent(db, scope, structural=True)
            if command.expected_revision != 0:
                raise TournamentFailure("REVISION_CONFLICT", params={"current_revision": "0"})
            if db.execute(text(f"SELECT id FROM {TABLES[kind]} WHERE id=:id"), {"id": id}).first():
                raise TournamentFailure("FORBIDDEN", 403)
            db.execute(text(f"INSERT INTO {TABLES[kind]}(id,tournament_id,name,row_revision) VALUES (:id,:t,:name,1)"),
                       {"id": id, "t": scope, "name": command.name})
            if kind == "Division":
                config_id = uuid4()
                db.execute(text("""INSERT INTO division_config_versions
                    (id,tournament_id,division_id,version,actor_id,source,reason)
                    VALUES (:id,:t,:d,0,:actor,'COMMAND',:reason)"""),
                    {"id": config_id, "t": scope, "d": id, "actor": principal.actor_id, "reason": command.reason})
                unit.record_change(scope, "DivisionConfigVersion", config_id, 1, "CREATE")
            result = _view(db, kind, scope, id)
            _record(unit, principal, scope, kind, id, command, None, result, "CREATE")
            return result
        return self._execute(principal, scope, command, f"CREATE_{kind}", id, apply, response_type=VIEWS[kind])

    def update(self, principal: Principal, kind: Kind, scope: UUID, id: UUID,
               command: TournamentUpdate | DivisionUpdate | CourtUpdate) -> WireModel:
        def apply(unit):
            db = unit.session
            _parent(db, scope)
            row = _row(db, kind, scope, id)
            _expected(row, command)
            if row["archived_at"]:
                raise TournamentFailure("DEPENDENCY_LOCKED")
            before = _view(db, kind, scope, id).model_dump(mode="json")
            keys = ("name", "timezone", "location", "starts_at", "ends_at") if kind == "Tournament" else ("name",)
            values = {key: getattr(command, key) for key in keys}
            db.execute(text(f"UPDATE {TABLES[kind]} SET " + ",".join(f"{key}=:{key}" for key in keys)
                            + ",row_revision=row_revision+1 WHERE id=:id"), {"id": id, **values})
            result = _view(db, kind, scope, id)
            _record(unit, principal, scope, kind, id, command, before, result, "UPDATE")
            return result
        return self._execute(principal, scope, command, f"UPDATE_{kind}", id, apply,
                             division=id if kind == "Division" else None, response_type=VIEWS[kind])

    def lifecycle(self, principal: Principal, scope: UUID, command: LifecycleCommand) -> WireModel:
        def apply(unit):
            db = unit.session
            row = _row(db, "Tournament", scope, scope)
            _expected(row, command)
            if row["archived_at"] or {"DRAFT": "PREPARING", "PREPARING": "RUNNING", "RUNNING": "COMPLETED"}.get(row["lifecycle"]) != command.lifecycle:
                raise TournamentFailure("INVALID_TRANSITION")
            if command.lifecycle == "COMPLETED":
                _assert_finished(db, scope)
            before = _view(db, "Tournament", scope, scope).model_dump(mode="json")
            db.execute(text("UPDATE tournaments SET lifecycle=:state,row_revision=row_revision+1 WHERE id=:id"),
                       {"state": command.lifecycle, "id": scope})
            result = _view(db, "Tournament", scope, scope)
            _record(unit, principal, scope, "Tournament", scope, command, before, result, "LIFECYCLE")
            return result
        return self._execute(principal, scope, command, "LIFECYCLE", scope, apply)

    def archive(self, principal: Principal, kind: Kind, scope: UUID, id: UUID, command: Command) -> WireModel:
        def apply(unit):
            db = unit.session
            row = _row(db, kind, scope, id)
            _expected(row, command)
            if row["archived_at"]:
                return _view(db, kind, scope, id)
            if kind in {"Tournament", "Division"}:
                if kind == "Tournament" and row["lifecycle"] == "RUNNING":
                    raise TournamentFailure("DEPENDENCY_LOCKED")
                _assert_finished(db, scope, id if kind == "Division" else None)
            elif db.execute(text("SELECT id FROM execution_reservations WHERE tournament_id=:t AND court_id=:id AND released_at IS NULL"),
                            {"t": scope, "id": id}).first():
                raise TournamentFailure("DEPENDENCY_LOCKED")
            before = _view(db, kind, scope, id).model_dump(mode="json")
            db.execute(text(f"UPDATE {TABLES[kind]} SET archived_at=clock_timestamp(),row_revision=row_revision+1 WHERE id=:id"), {"id": id})
            result = _view(db, kind, scope, id)
            _record(unit, principal, scope, kind, id, command, before, result, "ARCHIVE")
            return result
        return self._execute(principal, scope, command, f"ARCHIVE_{kind}", id, apply,
                             division=id if kind == "Division" else None, response_type=VIEWS[kind])

    def config_preview(self, principal: Principal, scope: UUID, division: UUID,
                       command: ConfigPreviewCommand) -> WireModel:
        def apply(unit):
            db = unit.session
            _parent(db, scope, structural=True)
            row, fingerprint, frozen, future = _config_source(db, scope, division)
            _expected(row, command)
            if row["archived_at"]:
                raise TournamentFailure("DEPENDENCY_LOCKED")
            id = uuid4()
            db.execute(text("""INSERT INTO division_config_previews
                (id,actor_id,tournament_id,division_id,expected_revision,rule_profile_id,source_hash)
                VALUES (:id,:actor,:t,:d,:rev,:profile,:hash)"""),
                {"id": id, "actor": principal.actor_id, "t": scope, "d": division,
                 "rev": command.expected_revision, "profile": command.rule_profile_id, "hash": fingerprint})
            return ConfigPreviewView(preview_id=id, tournament_id=scope, division_id=division,
                                     expected_revision=command.expected_revision, rule_profile_id=command.rule_profile_id,
                                     frozen_match_ids=frozen, future_match_ids=future)
        return self._execute(principal, scope, command, "CONFIG_PREVIEW", division, apply,
                             division=division, response_type=ConfigPreviewView)

    def config_apply(self, principal: Principal, scope: UUID, division: UUID,
                     command: ConfigApplyCommand) -> WireModel:
        def apply(unit):
            db = unit.session
            _parent(db, scope, structural=True)
            row, fingerprint, _, _ = _config_source(db, scope, division)
            _expected(row, command)
            if row["archived_at"]:
                raise TournamentFailure("DEPENDENCY_LOCKED")
            preview = db.execute(text("""SELECT * FROM division_config_previews WHERE id=:id
                AND tournament_id=:t AND division_id=:d AND actor_id=:actor"""),
                {"id": command.preview_id, "t": scope, "d": division, "actor": principal.actor_id}).mappings().one_or_none()
            if (preview is None or preview["expected_revision"] != command.expected_revision
                    or preview["source_hash"] != fingerprint or preview["rule_profile_id"] != command.rule_profile_id):
                raise TournamentFailure("IMPACT_PREVIEW_STALE")
            before = _view(db, "Division", scope, division).model_dump(mode="json")
            version, config_id = row["config_version"] + 1, uuid4()
            ruleset = RULESET_VERSION if command.rule_profile_id is not None else None
            db.execute(text("""INSERT INTO division_config_versions
                (id,tournament_id,division_id,version,rule_profile_id,ruleset_version,actor_id,source,reason)
                VALUES (:id,:t,:d,:version,:profile,:rules,:actor,'COMMAND',:reason)"""),
                {"id": config_id, "t": scope, "d": division, "version": version, "profile": command.rule_profile_id,
                 "rules": ruleset, "actor": principal.actor_id, "reason": command.reason})
            db.execute(text("""UPDATE divisions SET rule_profile_id=:profile,ruleset_version=:rules,
                config_version=:version,row_revision=row_revision+1 WHERE id=:id"""),
                {"id": division, "profile": command.rule_profile_id, "rules": ruleset, "version": version})
            result = _view(db, "Division", scope, division)
            _record(unit, principal, scope, "Division", division, command, before, result, "CONFIGURE")
            unit.record_change(scope, "DivisionConfigVersion", config_id, 1, "CREATE")
            return result
        return self._execute(principal, scope, command, "CONFIG_APPLY", division, apply,
                             division=division, response_type=DivisionView)

    def config_versions(self, principal: Principal, scope: UUID, division: UUID,
                        *, after: int, limit: int) -> tuple[ConfigVersionView, ...]:
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division)
            rows = db.execute(text("""SELECT * FROM division_config_versions
                WHERE tournament_id=:t AND division_id=:d AND version>:after ORDER BY version LIMIT :limit"""),
                {"t": scope, "d": division, "after": after, "limit": limit}).mappings()
            return tuple(ConfigVersionView.model_validate(row) for row in rows)
