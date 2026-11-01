"""Matches owns every execution-state mutation; other owners are read models.

Grant expiry does not release resources,transfer ownership or renew on retry.
"""

from datetime import datetime, timedelta
from hashlib import sha256
import json
from uuid import UUID, uuid4, uuid5, NAMESPACE_URL

from sqlalchemy import text
from sqlalchemy.exc import IntegrityError

from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.modules.tournaments.models import approved_profiles
from pickle_referee.scoring.engine import ENGINE_SPEC_VERSION, ScoringContext, ScoringEngine, ScoringError, ScoringHistory
from pickle_referee.shared.contracts.canonical import candidate_fingerprint, canonical_candidate_json
from pickle_referee.shared.contracts.models import ExecutionHead
from pickle_referee.shared.persistence.transactions import (LockRef, PersistenceConflict, mutation,
                                                            reserve_resources, release_resources)
from .models import (AcquireExecutionCommand, CheckoutCommand, CheckoutPreview, OfflineGrantView,
                     OfflinePackage, ReleaseExecutionCommand, MatchPreparation)

MAX_COUNTER = 9007199254740991


class MatchFailure(Exception):
    def __init__(self, code: str, status: int = 409, *, event_id=None):
        self.code, self.status = code, status
        self.event_id = event_id
        super().__init__(code)


def json_value(value):
    def encode(item):
        if isinstance(item, (UUID, datetime)):
            return str(item) if isinstance(item, UUID) else item.isoformat()
        raise TypeError("Unsupported execution evidence")
    return json.dumps(value, default=encode, ensure_ascii=False, sort_keys=True, separators=(",", ":"), allow_nan=False)


def digest(value):
    return sha256(json_value(value).encode("utf-8")).hexdigest()


def _now(db):
    return db.execute(text("SELECT clock_timestamp()")).scalar_one()


class MatchService:
    def __init__(self, auth: AuthService):
        self.auth, self.sessions = auth, auth.sessions

    def read_match(self, db, principal: Principal, match_id: UUID):
        row = db.execute(text("SELECT * FROM matches WHERE id=:id"), {"id": match_id}).mappings().one_or_none()
        if row is None:
            raise MatchFailure("FORBIDDEN", 403)
        self.auth.authorize(db, principal, row["tournament_id"], division=row["division_id"], match=match_id)
        from pickle_referee.modules.competitions.application import retired_match
        if retired_match(db, match_id):
            raise MatchFailure("DEPENDENCY_LOCKED")
        return row

    def _mobile(self, principal):
        if principal.client != "MOBILE" or principal.device_id is None:
            raise MatchFailure("FORBIDDEN", 403)

    def _presentation(self, db, match):
        # Called only after read_match's scoped guard. This is a match projection,
        # never a player directory or a new registration-management capability.
        row = db.execute(text("""SELECT t.name AS tournament_name,d.name AS division_name,
            d.rule_profile_id,d.ruleset_version,c.id AS court_id,c.name AS court_name,s.planned_start
            FROM tournaments t JOIN divisions d ON d.tournament_id=t.id
            LEFT JOIN referee_assignments a ON a.match_id=:m AND a.status<>'CANCELLED'
            LEFT JOIN schedule_entries s ON s.match_id=:m
            LEFT JOIN courts c ON c.id=CASE WHEN s.match_id IS NOT NULL THEN s.court_id ELSE a.planned_court_id END AND c.tournament_id=t.id
            WHERE t.id=:t AND d.id=:d"""),
            dict(m=match['id'],t=match['tournament_id'],d=match['division_id'])).mappings().one()
        players = {}
        for label in ('a','b'):
            players['players_'+label] = db.execute(text("""SELECT p.id,p.display_name,p.short_name
                FROM team_registrations r JOIN players p ON p.id IN (r.player1_id,r.player2_id)
                WHERE r.id=:team AND r.tournament_id=:t AND r.division_id=:d
                ORDER BY CASE WHEN p.id=r.player1_id THEN 0 ELSE 1 END"""),
                dict(team=match['team_'+label+'_id'],t=match['tournament_id'],d=match['division_id'])).mappings().all()
        return MatchPreparation(match_id=match['id'],tournament_id=match['tournament_id'],
            division_id=match['division_id'],lifecycle=match['lifecycle'],
            team_a_id=match['team_a_id'],team_b_id=match['team_b_id'],**row,**players)

    def preparation(self, principal, match_id):
        self._mobile(principal)
        with self.sessions.begin() as db:
            match = self.read_match(db, principal, match_id)
            return self._presentation(db, match)

    def _source(self, db, principal, match):
        from pickle_referee.modules.competitions.resolution import require_match_sources
        bracket_source = require_match_sources(db, match['id'])
        self._mobile(principal)
        scope, division = match["tournament_id"], match["division_id"]
        parent = db.execute(text("SELECT * FROM tournaments WHERE id=:t FOR SHARE"), {"t": scope}).mappings().one()
        config = db.execute(text("SELECT * FROM divisions WHERE id=:d AND tournament_id=:t FOR SHARE"), {"d": division, "t": scope}).mappings().one()
        if parent["archived_at"] or parent["lifecycle"] == "COMPLETED" or config["archived_at"]:
            raise MatchFailure("DEPENDENCY_LOCKED")
        assignment = db.execute(text("""SELECT a.*,r.user_id,r.active FROM referee_assignments a
            JOIN referees r ON r.id=a.referee_id AND r.tournament_id=a.tournament_id
            WHERE a.match_id=:m AND a.tournament_id=:t AND a.status<>'CANCELLED' FOR SHARE OF a,r"""),
            {"m": match["id"], "t": scope}).mappings().one_or_none()
        if assignment is None or assignment["user_id"] != principal.actor_id or not assignment["active"]:
            raise MatchFailure("FORBIDDEN", 403)
        if assignment["status"] not in ("ACCEPTED", "IN_PROGRESS"):
            raise MatchFailure("MATCH_NOT_OFFLINE_READY")
        profiles = [p for p in approved_profiles() if p.rule_profile_id == config["rule_profile_id"] and p.ruleset_version == config["ruleset_version"]]
        if len(profiles) != 1:
            raise MatchFailure("POLICY_NOT_CONFIGURED")
        participants = {}
        for label, team in (("team_a", match["team_a_id"]), ("team_b", match["team_b_id"])):
            row = db.execute(text("""SELECT * FROM team_registrations WHERE id=:id
                AND tournament_id=:t AND division_id=:d AND archived_at IS NULL FOR SHARE"""),
                {"id": team, "t": scope, "d": division}).mappings().one_or_none()
            if row is None:
                raise MatchFailure("MATCH_NOT_OFFLINE_READY")
            players = [row["player1_id"], row["player2_id"]]
            active = db.execute(text("SELECT id FROM players WHERE id IN (:a,:b) AND archived_at IS NULL FOR SHARE"), {"a": players[0], "b": players[1]}).all()
            if len(active) != 2:
                raise MatchFailure("MATCH_NOT_OFFLINE_READY")
            participants[label] = dict(team_id=str(team), player_ids=list(map(str, players)), membership_revision=row["row_revision"])
        if len({p for team in participants.values() for p in team["player_ids"]}) != 4:
            raise MatchFailure("MATCH_NOT_OFFLINE_READY")
        profile = profiles[0].model_dump(mode="json", exclude={"rule_profile_id", "ruleset_version"})
        profile["profile_id"] = profiles[0].rule_profile_id
        context = dict(profile=profile, participants=participants)
        ScoringContext.from_dict(context)
        source = dict(tournament_id=str(scope), division_id=str(division), match_id=str(match["id"]),
                    config_version=config["config_version"], ruleset_version=config["ruleset_version"],
                    engine_spec_version=ENGINE_SPEC_VERSION, context=context,
                    assignment_id=str(assignment["id"]), assignment_revision=assignment["row_revision"],
                    referee_id=str(assignment["referee_id"]),
                    planned_court_id=str(assignment["planned_court_id"]) if assignment["planned_court_id"] else None,
                    presentation=self._presentation(db, match).model_dump(mode="json"))
        if bracket_source is not None:
            source['bracket_source'] = bracket_source
        scheduled = db.execute(text('SELECT * FROM schedule_entries WHERE match_id=:m'), {'m': match['id']}).mappings().one_or_none()
        if scheduled:
            source['planned_court_id'] = str(scheduled['court_id']) if scheduled['court_id'] else None
            source['schedule_source'] = dict(scheduled)
        return source

    def preview(self, principal, match_id):
        with self.sessions.begin() as db:
            match = self.read_match(db, principal, match_id)
            source = self._source(db, principal, match)
            return CheckoutPreview(match_id=match_id, match_revision=match["match_revision"], source_fingerprint=digest(source), source=source)

    def read_execution(self, db, principal, match_id):
        self._mobile(principal)
        match = self.read_match(db, principal, match_id)
        owner = db.execute(text("SELECT * FROM writer_ownership WHERE match_id=:m"), {"m": match_id}).mappings().one_or_none()
        if owner is None or owner["actor_id"] != principal.actor_id or owner["device_id"] != principal.device_id:
            raise MatchFailure("FORBIDDEN", 403)
        grant = db.execute(text("SELECT * FROM offline_grants WHERE match_id=:m AND writer_epoch=:e"), {"m": match_id, "e": owner["writer_epoch"]}).mappings().one_or_none()
        if grant is None:
            raise MatchFailure("MATCH_NOT_OFFLINE_READY")
        return match, owner, grant

    def package(self, db, match, grant):
        manifest = db.execute(text("SELECT * FROM execution_manifests WHERE id=:id"), {"id": grant["manifest_id"]}).mappings().one()
        checkpoint = db.execute(text("SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r"), {"m": match["id"], "r": match["match_revision"]}).mappings().one()
        generation = db.execute(text("SELECT recovery_generation FROM server_state WHERE singleton=1")).scalar_one()
        return OfflinePackage(head=ExecutionHead(recovery_generation=generation, match_id=match["id"], writer_epoch=match["writer_epoch"], event_seq=match["head_event_seq"], match_revision=match["match_revision"]),
            grant=OfflineGrantView.model_validate({k: grant[k] for k in OfflineGrantView.model_fields}),
            manifest=dict(id=str(manifest["id"]), manifest_revision=manifest["manifest_revision"], frozen_input=manifest["frozen_input"]),
            snapshot_id=checkpoint["id"], full_state=checkpoint["full_state"], setup_required=checkpoint["full_state"] is None)

    def get_package(self, principal, match_id):
        with self.sessions.begin() as db:
            match, _, grant = self.read_execution(db, principal, match_id)
            return self.package(db, match, grant)

    def _mutate(self, principal, match_id, operation, command, work, resources=()):
        # Journal scope/entity/resource order is the existing T10 public protocol.
        with self.sessions.begin() as db:
            match = self.read_match(db, principal, match_id)
            scope = match["tournament_id"]
        hashed = digest(dict(operation=operation, match_id=match_id, device_id=principal.device_id, command=command.model_dump(mode="json")))
        try:
            with mutation(self.sessions, (scope,), [LockRef("match", match_id), *[LockRef("resource", key) for key in resources]]) as unit:
                db = unit.session
                match = self.read_match(db, principal, match_id)
                self._mobile(principal)
                key = int.from_bytes(sha256(f"match-command:{principal.actor_id}:{command.command_id}".encode()).digest()[:8], "big", signed=True)
                db.execute(text("SELECT pg_advisory_xact_lock(:key)"), {"key": key})
                previous = db.execute(text("SELECT * FROM match_command_receipts WHERE actor_id=:a AND command_id=:c"), {"a": principal.actor_id, "c": command.command_id}).mappings().one_or_none()
                if previous:
                    if previous["request_hash"] != hashed:
                        raise MatchFailure("IDEMPOTENCY_KEY_REUSED")
                    result = OfflinePackage.model_validate(previous["response"])
                    current_grant = db.execute(text("SELECT * FROM offline_grants WHERE id=:id"), {"id": result.grant.id}).mappings().one()
                    generation = db.execute(text("SELECT recovery_generation FROM server_state WHERE singleton=1")).scalar_one()
                    if current_grant["recovery_generation"] != generation:
                        raise MatchFailure("RESET_REQUIRED")
                    # Keep the original issuance/expiry and checkpoint. Never
                    # resurrect an apparently unrevoked grant from cached JSON.
                    result = result.model_copy(update={"grant": OfflineGrantView.model_validate(
                        {key: current_grant[key] for key in OfflineGrantView.model_fields})})
                else:
                    if match["match_revision"] != command.expected_revision:
                        raise MatchFailure("REVISION_CONFLICT")
                    if max(match["match_revision"], match["head_event_seq"], match["writer_epoch"]) >= MAX_COUNTER:
                        raise MatchFailure("VALIDATION_FAILED", 422)
                    grant = work(unit, match)
                    match = self.read_match(db, principal, match_id)
                    result = self.package(db, match, grant)
                    db.execute(text("""INSERT INTO match_command_receipts(actor_id,command_id,device_id,tournament_id,match_id,request_hash,response)
                        VALUES(:a,:c,:d,:t,:m,:h,CAST(:body AS jsonb))"""), dict(a=principal.actor_id,c=command.command_id,d=principal.device_id,t=scope,m=match_id,h=hashed,body=result.model_dump_json()))
                    unit.record_change(scope, "Match", match_id, match["match_revision"], operation)
                    db.execute(text("""INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                        VALUES(:id,:t,:a,:op,:why,CAST(:before AS jsonb),CAST(:after AS jsonb))"""),
                        dict(id=uuid4(),t=scope,a=principal.actor_id,op=operation,why=command.reason,before=json_value(dict(match_revision=command.expected_revision)),after=json_value(dict(match_revision=match["match_revision"],writer_epoch=match["writer_epoch"],head_event_seq=match["head_event_seq"],grant_id=grant["id"]))))
            return result
        except (PersistenceConflict, IntegrityError):
            raise MatchFailure("MATCH_NOT_OFFLINE_READY") from None

    def _grant(self, db, match, principal, manifest_id, revision, capability, court=None):
        generation = db.execute(text("SELECT recovery_generation FROM server_state WHERE singleton=1")).scalar_one()
        now = _now(db)
        return db.execute(text("""INSERT INTO offline_grants(id,tournament_id,match_id,recovery_generation,manifest_id,
            manifest_revision,writer_epoch,actor_id,device_id,capability,court_id,issued_at,expires_at)
            VALUES(:id,:t,:m,:g,:f,:v,:e,:a,:d,:cap,:court,:now,:expiry) RETURNING *"""),
            dict(id=uuid4(),t=match["tournament_id"],m=match["id"],g=generation,f=manifest_id,v=revision,e=match["writer_epoch"],a=principal.actor_id,d=principal.device_id,cap=capability,court=court,now=now,expiry=now+timedelta(hours=24))).mappings().one()

    def save_checkpoint(self, db, match, grant, state, ruleset_version):
        id = uuid4()
        db.execute(text("""INSERT INTO match_execution_checkpoints(id,tournament_id,match_id,recovery_generation,
            manifest_id,grant_id,manifest_revision,writer_epoch,event_seq,match_revision,engine_spec_version,ruleset_version,full_state)
            VALUES(:id,:t,:m,:g,:f,:grant,:v,:e,:seq,:rev,:engine,:rules,CAST(:state AS jsonb))"""),
            dict(id=id,t=match["tournament_id"],m=match["id"],g=grant["recovery_generation"],f=grant["manifest_id"],grant=grant["id"],v=grant["manifest_revision"],e=match["writer_epoch"],seq=match["head_event_seq"],rev=match["match_revision"],engine=ENGINE_SPEC_VERSION,rules=ruleset_version,state=None if state is None else json_value(state)))
        db.execute(text("""INSERT INTO match_state_snapshots(match_id,tournament_id,head_event_seq,match_revision,engine_spec_version,ruleset_version,snapshot)
            VALUES(:m,:t,:seq,:rev,:engine,:rules,CAST(:body AS jsonb)) ON CONFLICT(match_id) DO UPDATE SET
            head_event_seq=EXCLUDED.head_event_seq,match_revision=EXCLUDED.match_revision,engine_spec_version=EXCLUDED.engine_spec_version,
            ruleset_version=EXCLUDED.ruleset_version,snapshot=EXCLUDED.snapshot"""),
            dict(m=match["id"],t=match["tournament_id"],seq=match["head_event_seq"],rev=match["match_revision"],engine=ENGINE_SPEC_VERSION,rules=ruleset_version,body=json_value(dict(snapshot_id=id,full_state=state))))
        return id

    def checkout(self, principal, match_id, command: CheckoutCommand):
        def work(unit, match):
            db = unit.session
            source = self._source(db, principal, match)
            if digest(source) != command.source_fingerprint:
                raise MatchFailure("REVISION_CONFLICT")
            if match["lifecycle"] != "NOT_STARTED" or match["writer_epoch"] or db.execute(text("SELECT 1 FROM execution_manifests WHERE match_id=:m"), {"m": match_id}).first():
                raise MatchFailure("OWNERSHIP_REVOKED")
            manifest = uuid4()
            db.execute(text("INSERT INTO execution_manifests(id,tournament_id,match_id,manifest_revision,frozen_input) VALUES(:id,:t,:m,1,CAST(:body AS jsonb))"), dict(id=manifest,t=match["tournament_id"],m=match_id,body=json_value(source)))
            match = db.execute(text("UPDATE matches SET writer_epoch=1,match_revision=match_revision+1 WHERE id=:id RETURNING *"), {"id": match_id}).mappings().one()
            db.execute(text("""INSERT INTO writer_ownership(match_id,tournament_id,writer_epoch,state,actor_id,device_id,manifest_id)
                VALUES(:m,:t,1,'OWNED',:a,:d,:f) ON CONFLICT(match_id) DO UPDATE SET writer_epoch=1,state='OWNED',actor_id=:a,device_id=:d,manifest_id=:f"""), dict(m=match_id,t=match["tournament_id"],a=principal.actor_id,d=principal.device_id,f=manifest))
            grant = self._grant(db, match, principal, manifest, 1, "SETUP_ONLY")
            self.save_checkpoint(db, match, grant, None, source["ruleset_version"])
            return grant
        return self._mutate(principal, match_id, "CHECKOUT", command, work)

    def _active(self, db, principal, match_id):
        match, owner, grant = self.read_execution(db, principal, match_id)
        generation = db.execute(text("SELECT recovery_generation FROM server_state WHERE singleton=1")).scalar_one()
        if owner["state"] != "OWNED" or grant["revoked_at"] or grant["expires_at"] <= _now(db) or grant["recovery_generation"] != generation:
            raise MatchFailure("OWNERSHIP_REVOKED")
        from .handovers import pending_handover
        if pending_handover(db, match_id, prepared_only=True):
            raise MatchFailure("DEPENDENCY_LOCKED")
        return match, owner, grant

    def _barrier(self, db, match, grant, event_type, payload):
        id, now = uuid4(), _now(db)
        db.execute(text("""INSERT INTO accepted_match_events(event_id,tournament_id,match_id,event_seq,writer_epoch,
            manifest_id,recovery_generation,event_type,payload_version,payload,fingerprint,accepted_match_revision,client_created_at,accepted_at)
            VALUES(:id,:t,:m,:seq,:e,:f,:g,:kind,'1',CAST(:body AS jsonb),:hash,:rev,:now,:now)"""),
            dict(id=id,t=match["tournament_id"],m=match["id"],seq=match["head_event_seq"],e=match["writer_epoch"],f=grant["manifest_id"],g=grant["recovery_generation"],kind=event_type,body=json_value(payload),hash=digest(dict(event_id=id,event_type=event_type,payload=payload)),rev=match["match_revision"],now=now))
        db.execute(text("INSERT INTO sync_receipts(event_id,issued_at) VALUES(:id,:now)"), dict(id=id,now=now))

    def acquire(self, principal, match_id, command: AcquireExecutionCommand):
        # Technical resource-key registration commits before the common lock set;
        # it creates no ownership/reservation or public mutation on failure.
        with self.sessions.begin() as db:
            match = self.read_match(db, principal, match_id)
            source = self._source(db, principal, match)
            players = [UUID(p) for team in source["context"]["participants"].values() for p in team["player_ids"]]
            identities = [("COURT", command.court_id), ("REFEREE", UUID(source["referee_id"]))] + [("PLAYER", p) for p in players]
            keys = []
            for kind, resource in sorted(identities, key=lambda item: (item[1].int,item[0])):
                key = uuid5(NAMESPACE_URL, f"pickle-referee:{kind}:{resource}")
                db.execute(text("INSERT INTO resource_keys(id,kind,resource_id) VALUES(:id,:kind,:resource) ON CONFLICT(kind,resource_id) DO NOTHING"), dict(id=key,kind=kind,resource=resource))
                keys.append(db.execute(text("SELECT id FROM resource_keys WHERE kind=:kind AND resource_id=:id"), dict(kind=kind,id=resource)).scalar_one())
        def work(unit, match):
            db = unit.session
            match, _, old = self._active(db, principal, match_id)
            source_now = self._source(db, principal, match)
            manifest = db.execute(text("SELECT frozen_input FROM execution_manifests WHERE id=:id"), {"id": old["manifest_id"]}).scalar_one()
            source_at_preflight = source
            # Additive display data must not invalidate a pre-T28 frozen source.
            # Do not backfill or rewrite that historical manifest.
            if "presentation" not in manifest:
                source_now = {k: v for k, v in source_now.items() if k != "presentation"}
                source_at_preflight = {k: v for k, v in source.items() if k != "presentation"}
            if digest(source_now) != digest(manifest) or digest(source_now) != digest(source_at_preflight):
                raise MatchFailure("REVISION_CONFLICT")
            if old["capability"] != "SETUP_ONLY" or match["lifecycle"] != "NOT_STARTED":
                raise MatchFailure("INVALID_TRANSITION")
            for field in ("recovery_generation","manifest_id","manifest_revision","grant_id","writer_epoch"):
                expected = old["id"] if field == "grant_id" else old[field]
                if getattr(command, field) != expected:
                    raise MatchFailure("OWNERSHIP_REVOKED")
            if command.pending_count or command.anchor_event_seq != match["head_event_seq"]:
                raise MatchFailure("MISSING_SEQUENCE")
            if source_now["planned_court_id"] and source_now["planned_court_id"] != str(command.court_id):
                raise MatchFailure("MATCH_NOT_OFFLINE_READY")
            if not db.execute(text("SELECT id FROM courts WHERE id=:id AND tournament_id=:t AND archived_at IS NULL FOR SHARE"), dict(id=command.court_id,t=match["tournament_id"])).first():
                raise MatchFailure("FORBIDDEN", 403)
            snapshot = db.execute(text("SELECT snapshot FROM match_state_snapshots WHERE match_id=:m"), {"m": match_id}).scalar_one()
            state = snapshot["full_state"]
            if state is None or state["execution"]["game_phase"] != "READY" or not match["head_event_seq"]:
                raise MatchFailure("MATCH_NOT_OFFLINE_READY")
            db.execute(text("UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE id=:id"), {"id": old["id"]})
            match = db.execute(text("UPDATE matches SET writer_epoch=writer_epoch+1,head_event_seq=head_event_seq+1,match_revision=match_revision+1 WHERE id=:id RETURNING *"), {"id": match_id}).mappings().one()
            db.execute(text("UPDATE writer_ownership SET writer_epoch=:e WHERE match_id=:m"), dict(e=match["writer_epoch"],m=match_id))
            grant = self._grant(db, match, principal, old["manifest_id"], old["manifest_revision"], "EXECUTE_MATCH", command.court_id)
            reserve_resources(unit, match["tournament_id"], match_id, match["writer_epoch"], keys)
            self._barrier(db, match, grant, "EXECUTION_GRANTED", dict(previous_epoch=old["writer_epoch"],grant_id=grant["id"]))
            self.save_checkpoint(db, match, grant, state, source_now["ruleset_version"])
            return grant
        return self._mutate(principal, match_id, "ACQUIRE_EXECUTION", command, work, keys)

    def release(self, principal, match_id, command: ReleaseExecutionCommand):
        with self.sessions.begin() as db:
            self.read_execution(db, principal, match_id)
            keys = tuple(db.execute(text("SELECT resource_key_id FROM execution_reservations WHERE match_id=:m AND released_at IS NULL"), {"m": match_id}).scalars())
        def work(unit, match):
            db = unit.session
            match, owner, grant = self.read_execution(db, principal, match_id)
            if not command.physical_release_confirmed or match["lifecycle"] != "FINISHED" or owner["state"] != "OWNED":
                raise MatchFailure("INVALID_TRANSITION")
            release_resources(unit, match["tournament_id"], match_id, keys)
            if grant["revoked_at"] is None:
                db.execute(text("UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE id=:id"), {"id": grant["id"]})
            db.execute(text("UPDATE writer_ownership SET state='REVOKED' WHERE match_id=:m"), {"m": match_id})
            match = db.execute(text("UPDATE matches SET match_revision=match_revision+1,head_event_seq=head_event_seq+1 WHERE id=:id RETURNING *"), {"id": match_id}).mappings().one()
            snapshot = db.execute(text("SELECT * FROM match_state_snapshots WHERE match_id=:m"), {"m": match_id}).mappings().one()
            self._barrier(db, match, grant, "RESOURCES_RELEASED", dict(physical_release_confirmed=True))
            self.save_checkpoint(db, match, grant, snapshot["snapshot"]["full_state"], snapshot["ruleset_version"])
            return db.execute(text("SELECT * FROM offline_grants WHERE id=:id"), {"id": grant["id"]}).mappings().one()
        return self._mutate(principal, match_id, "RELEASE_EXECUTION", command, work, keys)

    def validate_upload_authority(self, db, principal, command):
        """Public gate for a new suffix; historical duplicate reads bypass expiry."""
        from pickle_referee.modules.competitions.resolution import require_match_sources
        from pickle_referee.modules.tournaments.application import TournamentFailure
        try:require_match_sources(db,command.match_id)
        except TournamentFailure as error:raise MatchFailure(error.code) from None
        match, owner, grant = self._active(db,principal,command.match_id)
        if (match["writer_epoch"] != command.writer_epoch or grant["id"] != command.grant_id
                or owner["manifest_id"] != command.manifest_id
                or grant["manifest_revision"] != command.manifest_revision):
            raise MatchFailure("OWNERSHIP_REVOKED")
        if db.execute(text("SELECT 1 FROM match_result_versions WHERE match_id=:m LIMIT 1"),dict(m=command.match_id)).first():
            raise MatchFailure("LOG_SEALED")
        if grant["capability"] == "EXECUTE_MATCH":
            frozen = db.execute(text("SELECT frozen_input FROM execution_manifests WHERE id=:id"),dict(id=grant["manifest_id"])).scalar_one()
            expected = {("COURT",str(grant["court_id"])),("REFEREE",frozen["referee_id"])}
            expected.update(("PLAYER",p) for team in frozen["context"]["participants"].values() for p in team["player_ids"])
            actual = db.execute(text("SELECT kind,resource_id,writer_epoch FROM execution_reservations WHERE match_id=:m AND released_at IS NULL"),dict(m=command.match_id)).mappings().all()
            if ({(r["kind"],str(r["resource_id"])) for r in actual} != expected
                    or len(actual)!=6 or any(r["writer_epoch"]!=command.writer_epoch for r in actual)):
                raise MatchFailure("MATCH_NOT_OFFLINE_READY")
        return match,grant

    def replay_history(self, db, match, grant, engine):
        base = db.execute(text('''SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND grant_id=:g
            AND writer_epoch=:e ORDER BY event_seq,match_revision LIMIT 1'''),
            {'m':match['id'],'g':grant['id'],'e':grant['writer_epoch']}).mappings().one_or_none()
        if not base or base['full_state'] is None or base['engine_spec_version'] != ENGINE_SPEC_VERSION:
            raise MatchFailure('RECOVERY_RECONCILIATION_REQUIRED')
        history = ScoringHistory(engine, base['full_state'])
        seq = base['event_seq']
        rows = db.execute(text('''SELECT * FROM accepted_match_events WHERE match_id=:m AND writer_epoch=:e
            AND event_seq>:s AND event_seq<=:head ORDER BY event_seq'''),
            {'m':match['id'],'e':grant['writer_epoch'],'s':seq,'head':match['head_event_seq']}).mappings()
        for row in rows:
            if row['event_seq'] != seq+1:
                raise MatchFailure('MISSING_SEQUENCE')
            history.append({'event_id':str(row['event_id']),'event_type':row['event_type'],
                            'payload':row['payload'],'client_created_at':row['client_created_at'].isoformat()})
            seq += 1
        if seq != match['head_event_seq']:
            raise MatchFailure('MISSING_SEQUENCE')
        return history

    def apply_upload_suffix(self, unit, principal, command, suffix):
        """Replay everything before writes; caller's common transaction owns ACK."""
        unit.require_lock("match",command.match_id)
        db = unit.session
        match,grant = self.validate_upload_authority(db,principal,command)
        if (match["match_revision"] != command.base_match_revision
                or match["head_event_seq"] != command.anchor_event_seq
                or not suffix or suffix[0].event_seq != match["head_event_seq"]+1):
            raise MatchFailure("REVISION_CONFLICT")
        if match["match_revision"] >= MAX_COUNTER:
            raise MatchFailure("VALIDATION_FAILED",422)
        frozen = db.execute(text("SELECT frozen_input FROM execution_manifests WHERE id=:id"),dict(id=grant["manifest_id"])).scalar_one()
        checkpoint = db.execute(text("SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r"),dict(m=command.match_id,r=match["match_revision"])).mappings().one()
        if checkpoint["engine_spec_version"] != ENGINE_SPEC_VERSION or checkpoint["ruleset_version"] != frozen["ruleset_version"]:
            raise MatchFailure("UNSUPPORTED_VERSION")
        engine = ScoringEngine(ScoringContext.from_dict(frozen["context"]))
        state = checkpoint["full_state"]
        history = None
        if any(candidate.event_type in ('UNDO_APPLIED','SUBMIT_RESULT') for candidate in suffix):
            try:
                history = self.replay_history(db, match, grant, engine)
            except ScoringError as error:
                raise MatchFailure(error.code) from None
            if history.state.to_dict() != state:
                raise MatchFailure('RECOVERY_RECONCILIATION_REQUIRED')
        for index,candidate in enumerate(suffix):
            if any(c.event_type=='SUBMIT_RESULT' for c in suffix[:index]):
                raise MatchFailure('LOG_SEALED',event_id=candidate.event_id)
            if candidate.event_type=='SUBMIT_RESULT' and candidate.payload.confirmed_event_seq != candidate.event_seq-1:
                raise MatchFailure('REVISION_CONFLICT',event_id=candidate.event_id)
            if (candidate.event_seq != match["head_event_seq"]+1+index
                    or candidate.actor_id != principal.actor_id or candidate.device_id != principal.device_id
                    or candidate.grant_id != grant["id"] or candidate.writer_epoch != grant["writer_epoch"]
                    or candidate.manifest_id != grant["manifest_id"]
                    or candidate.manifest_revision != grant["manifest_revision"]
                    or candidate.recovery_generation_at_creation != grant["recovery_generation"]):
                raise MatchFailure("OWNERSHIP_REVOKED")
            base = db.execute(text("""SELECT 1 FROM match_execution_checkpoints WHERE match_id=:m AND grant_id=:g
                AND writer_epoch=:e AND match_revision=:r AND event_seq=:s AND recovery_generation=:generation"""),
                dict(m=command.match_id,g=grant["id"],e=command.writer_epoch,r=candidate.base_match_revision_at_creation,
                     s=candidate.anchor_event_seq_at_creation,generation=command.recovery_generation)).first()
            if (not base or candidate.anchor_event_seq_at_creation>=candidate.event_seq
                    or candidate.base_match_revision_at_creation>match["match_revision"]):
                raise MatchFailure("REVISION_CONFLICT")
            if grant["capability"] == "SETUP_ONLY" and candidate.event_type != "GAME_SETUP_RECORDED":
                raise MatchFailure("MATCH_NOT_OFFLINE_READY")
            try:
                action = candidate.model_dump(mode="json",include={"event_id","event_type","payload","client_created_at"})
                if state is None:
                    if candidate.event_type != "GAME_SETUP_RECORDED":
                        raise MatchFailure("MATCH_NOT_OFFLINE_READY")
                    state = engine.ready(action["payload"]["setup"]).to_dict()
                else:
                    transition = history.append(action) if history else engine.apply(state,action)
                    if transition.error is not None:
                        raise MatchFailure(transition.error,event_id=candidate.event_id)
                    state = transition.state.to_dict()
            except ScoringError as error:
                raise MatchFailure(error.code,event_id=candidate.event_id) from None
        # Expiry is checked against the server clock again after bounded replay.
        self.validate_upload_authority(db,principal,command)
        revision = match["match_revision"]+1
        rows = []
        for candidate in suffix:
            row = db.execute(text("""INSERT INTO accepted_match_events(event_id,tournament_id,match_id,event_seq,
                writer_epoch,manifest_id,recovery_generation,event_type,payload_version,payload,fingerprint,
                accepted_match_revision,client_created_at)
                VALUES(:id,:t,:m,:s,:e,:f,:g,:kind,:v,CAST(:body AS jsonb),:hash,:r,:created) RETURNING *"""),
                dict(id=candidate.event_id,t=match["tournament_id"],m=command.match_id,s=candidate.event_seq,e=candidate.writer_epoch,
                     f=candidate.manifest_id,g=command.recovery_generation,kind=candidate.event_type,v=candidate.payload_version,
                     body=json_value(candidate.payload.model_dump(mode="json")),hash=candidate_fingerprint(candidate),
                     r=revision,created=candidate.client_created_at)).mappings().one()
            db.execute(text("INSERT INTO sync_receipts(event_id) VALUES(:id)"),dict(id=candidate.event_id))
            db.execute(text("INSERT INTO accepted_candidate_documents(event_id,original_body) VALUES(:id,CAST(:body AS jsonb))"),
                dict(id=candidate.event_id,body=canonical_candidate_json(candidate).decode("utf-8")))
            rows.append(row)
        match = db.execute(text("""UPDATE matches SET head_event_seq=:s,match_revision=:r,lifecycle=:life
            WHERE id=:id RETURNING *"""),dict(id=command.match_id,s=suffix[-1].event_seq,r=revision,life=state["execution"]["lifecycle"])).mappings().one()
        self.save_checkpoint(db,match,grant,state,frozen["ruleset_version"])
        if suffix[-1].event_type=='SUBMIT_RESULT':
            candidate=suffix[-1]
            result_id=uuid4()
            version=db.execute(text('SELECT coalesce(max(result_version),0)+1 FROM match_result_versions WHERE match_id=:m'),{'m':command.match_id}).scalar_one()
            db.execute(text('''INSERT INTO match_result_versions(id,tournament_id,division_id,match_id,result_version,status,is_current,winning_team_id,game_scores)
                VALUES(:id,:t,:d,:m,:v,'SUBMITTED',false,:winner,CAST(:scores AS jsonb))'''),
                {'id':result_id,'t':match['tournament_id'],'d':match['division_id'],'m':command.match_id,'v':version,'winner':state['winner_team_id'],'scores':json_value(state['execution']['game_scores'])})
            db.execute(text('''INSERT INTO match_submissions(event_id,tournament_id,match_id,result_id,writer_epoch,confirmed_event_seq,actor_id,device_id)
                VALUES(:id,:t,:m,:r,:e,:seq,:a,:device)'''),
                {'id':candidate.event_id,'t':match['tournament_id'],'m':command.match_id,'r':result_id,'e':command.writer_epoch,'seq':candidate.payload.confirmed_event_seq,'a':principal.actor_id,'device':principal.device_id})
            unit.record_change(match['tournament_id'],'MatchResult',result_id,version,'SUBMITTED')
        db.execute(text("""INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
            VALUES(:id,:t,:a,'ACCEPT_UPLOAD_SUFFIX','Validated candidate suffix',CAST(:before AS jsonb),CAST(:after AS jsonb))"""),
            dict(id=uuid4(),t=match["tournament_id"],a=principal.actor_id,
                 before=json_value(dict(match_revision=command.base_match_revision,event_seq=command.anchor_event_seq)),
                 after=json_value(dict(match_revision=revision,event_seq=match["head_event_seq"],event_ids=[c.event_id for c in suffix]))))
        unit.record_change(match["tournament_id"],"Match",command.match_id,revision,"ACCEPT_UPLOAD_SUFFIX")
        return rows
