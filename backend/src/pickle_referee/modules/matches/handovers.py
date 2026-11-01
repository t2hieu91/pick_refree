"""Admin request + current-owner freeze/ACK + recipient-device acceptance."""
from copy import deepcopy
from hashlib import sha256
from uuid import uuid4, uuid5, NAMESPACE_URL
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from pickle_referee.shared.persistence.transactions import mutation, LockRef, release_resources, reserve_resources, PersistenceConflict
from pickle_referee.shared.contracts.models import ExecutionHead
from .application import MatchService, MatchFailure, json_value, digest, _now, MAX_COUNTER
from .models import OfflinePackage, OfflineGrantView
from .handover_models import HandoverView


def pending_handover(db, match_id, *, prepared_only=False):
    actions = ('PREPARED','APPROVED') if prepared_only else ('REQUESTED','PREPARED','APPROVED')
    return db.execute(text('''SELECT r.* FROM normal_handover_requests r
        WHERE r.match_id=:m AND (SELECT action FROM normal_handover_events e
        WHERE e.request_id=r.id ORDER BY request_revision DESC LIMIT 1)=ANY(:actions)'''),
        {'m': match_id, 'actions': list(actions)}).mappings().one_or_none()


def latest(db, request_id):
    return db.execute(text('SELECT * FROM normal_handover_events WHERE request_id=:r ORDER BY request_revision DESC LIMIT 1'),
                      {'r': request_id}).mappings().one()


def row(db, match_id, request_id):
    result = db.execute(text('SELECT * FROM normal_handover_requests WHERE id=:r AND match_id=:m'),
                        {'r': request_id, 'm': match_id}).mappings().one_or_none()
    if result is None:
        raise MatchFailure('FORBIDDEN', 403)
    return result


class HandoverService:
    barrier_kind = 'NORMAL_HANDOVER_COMPLETED'
    workflow_kind = 'NORMAL'
    def __init__(self, auth):
        self.auth, self.sessions, self.matches = auth, auth.sessions, MatchService(auth)

    @staticmethod
    def is_correction(db, request_id):
        return db.execute(text('SELECT 1 FROM in_match_corrections WHERE request_id=:r'),{'r':request_id}).first() is not None

    def receipt_view(self, operation, response):
        return HandoverView.model_validate(response)

    def _read(self, db, principal, match_id, request_id=None, *, manage=False):
        match = self.matches.read_match(db, principal, match_id)
        if principal.client == 'WEB' or manage:
            self.auth.authorize(db, principal, match['tournament_id'], division=match['division_id'], match=match_id, capability='MANAGE')
        else:
            self.matches._mobile(principal)
            request = row(db, match_id, request_id) if request_id else None
            if request:
                if not ((principal.actor_id == request['owner_actor_id'] and principal.device_id == request['owner_device_id'])
                        or principal.actor_id == request['target_actor_id']):
                    raise MatchFailure('FORBIDDEN', 403)
            else:
                self.matches.read_execution(db, principal, match_id)
        return match

    def view(self, db, request):
        current = latest(db, request['id']); doc = current['document']
        old = db.execute(text('SELECT * FROM offline_grants WHERE id=:g'), {'g': request['grant_id']}).mappings().one()
        owner = db.execute(text('SELECT * FROM writer_ownership WHERE match_id=:m'), {'m': request['match_id']}).mappings().one()
        names = db.execute(text('''SELECT d.name division_name,a.display_name owner_referee_name,b.display_name target_referee_name,
            c.name court_name FROM divisions d JOIN referees a ON a.id=:old JOIN referees b ON b.id=:new
            LEFT JOIN courts c ON c.id=:court WHERE d.id=:d'''),
            {'d': request['division_id'], 'old': request['old_referee_id'], 'new': request['target_referee_id'], 'court': old['court_id']}).mappings().one()
        prepared = db.execute(text("SELECT document FROM normal_handover_events WHERE request_id=:r AND action='PREPARED'"), {'r': request['id']}).scalar_one_or_none()
        generation = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
        checkpoint = db.execute(text('SELECT full_state FROM match_execution_checkpoints WHERE id=:id'),
                                {'id': prepared['snapshot_id'] if prepared else None}).scalar_one_or_none()
        call = None
        if checkpoint:
            execution = checkpoint['execution']; scores = execution['game_scores'][-1]
            frozen = db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:id'), {'id': old['manifest_id']}).scalar_one()
            a, b = scores['team_a_score'], scores['team_b_score']
            if execution['serving_team_id'] != frozen['context']['participants']['team_a']['team_id']:
                a, b = b, a
            call = f"{a}-{b}-{execution['server_number']}"
        stale = (current['action'] in ('REQUESTED','PREPARED','APPROVED') and
                 (owner['state'] != 'OWNED' or owner['actor_id'] != request['owner_actor_id']
                  or owner['device_id'] != request['owner_device_id'] or owner['writer_epoch'] != request['writer_epoch']
                  or old['revoked_at'] is not None or old['expires_at'] <= _now(db) or generation != request['recovery_generation']))
        return HandoverView(**{k: request[k] for k in HandoverView.model_fields if k in request}, **names,
            request_revision=current['request_revision'], status=current['action'], stale=bool(stale), score_call=call,
            handover_kind='CORRECTION' if self.is_correction(db,request['id']) else 'NORMAL',
            prepared_head=ExecutionHead.model_validate(prepared['head']) if prepared else None,
            snapshot_id=prepared['snapshot_id'] if prepared else None, target_device_id=doc.get('device_id') if current['action'] == 'COMPLETED' else None)

    def _event(self, unit, request, actor, action, reason, document):
        revision = unit.session.execute(text('SELECT coalesce(max(request_revision),0)+1 FROM normal_handover_events WHERE request_id=:r'), {'r': request['id']}).scalar_one()
        unit.session.execute(text('''INSERT INTO normal_handover_events(id,request_id,request_revision,actor_id,action,reason,document)
            VALUES(:id,:r,:v,:a,:action,:why,CAST(:doc AS jsonb))'''),
            {'id': uuid4(), 'r': request['id'], 'v': revision, 'a': actor, 'action': action, 'why': reason, 'doc': json_value(document)})
        unit.record_change(request['tournament_id'], 'NormalHandover', request['id'], revision, action)
        prefix = 'IN_MATCH_CORRECTION' if self.is_correction(unit.session,request['id']) else 'NORMAL_HANDOVER'
        unit.session.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,after_value)
            VALUES(:id,:t,:a,:kind,:why,CAST(:doc AS jsonb))'''),
            {'id': uuid4(), 't': request['tournament_id'], 'a': actor, 'kind': prefix+'_'+action,
             'why': reason, 'doc': json_value({'request_id': request['id'], 'revision': revision, **document})})

    def _execute(self, principal, match_id, request_id, command, operation, apply, *, resources=(), manage=False):
        with self.sessions.begin() as db:
            scope = self._read(db, principal, match_id, request_id, manage=manage)['tournament_id']
        fingerprint_operation = 'CORRECTION:'+operation if self.workflow_kind == 'CORRECTION' else operation
        fingerprint = digest({'operation': fingerprint_operation, 'match': match_id, 'request': request_id,
                              'device': principal.device_id, 'command': command.model_dump(mode='json')})
        try:
            with mutation(self.sessions, [scope], [LockRef('match', match_id), *[LockRef('resource', k) for k in resources]]) as unit:
                db = unit.session; match = self._read(db, principal, match_id, request_id, manage=manage)
                key = int.from_bytes(sha256(f'normal-handover:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8], 'big', signed=True)
                db.execute(text('SELECT pg_advisory_xact_lock(:k)'), {'k': key})
                previous = db.execute(text('SELECT * FROM normal_handover_receipts WHERE actor_id=:a AND command_id=:c'), {'a': principal.actor_id, 'c': command.command_id}).mappings().one_or_none()
                if previous:
                    if previous['request_hash'] != fingerprint or previous['device_id'] != principal.device_id:
                        raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                    if previous['response_kind'] == 'VIEW':
                        return self.receipt_view(operation,previous['response'])
                    response = OfflinePackage.model_validate(previous['response'])
                    current_grant = db.execute(text('SELECT * FROM offline_grants WHERE id=:id'), {'id': response.grant.id}).mappings().one()
                    generation = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
                    if generation != current_grant['recovery_generation']:
                        raise MatchFailure('RESET_REQUIRED')
                    return response.model_copy(update={'grant': OfflineGrantView.model_validate({k: current_grant[k] for k in OfflineGrantView.model_fields})})
                response = apply(unit, match)
                db.execute(text('''INSERT INTO normal_handover_receipts(actor_id,command_id,device_id,request_hash,response_kind,response)
                    VALUES(:a,:c,:d,:h,:kind,CAST(:body AS jsonb))'''),
                    {'a': principal.actor_id, 'c': command.command_id, 'd': principal.device_id, 'h': fingerprint,
                     'kind': 'PACKAGE' if isinstance(response, OfflinePackage) else 'VIEW', 'body': response.model_dump_json()})
                return response
        except (PersistenceConflict, IntegrityError):
            raise MatchFailure('MATCH_NOT_OFFLINE_READY') from None

    def list(self, principal, match_id):
        with self.sessions.begin() as db:
            self._read(db, principal, match_id)
            requests = db.execute(text('SELECT * FROM normal_handover_requests WHERE match_id=:m ORDER BY requested_at DESC,id DESC LIMIT 100'), {'m': match_id}).mappings()
            return tuple(self.view(db, r) for r in requests)

    def get(self, principal, match_id, request_id):
        with self.sessions.begin() as db:
            self._read(db, principal, match_id, request_id)
            return self.view(db, row(db, match_id, request_id))

    def incoming(self, principal, after=None, limit=100):
        with self.sessions.begin() as db:
            self.auth.require_active_principal(db, principal); self.matches._mobile(principal)
            requests = db.execute(text('''SELECT r.* FROM normal_handover_requests r JOIN referees f ON f.id=r.target_referee_id
                WHERE r.target_actor_id=:a AND f.active AND (CAST(:after AS uuid) IS NULL OR r.id>:after)
                AND NOT EXISTS(SELECT 1 FROM in_match_corrections c WHERE c.request_id=r.id)
                AND EXISTS(SELECT 1 FROM auth_roles g WHERE g.user_id=:a AND g.tournament_id=r.tournament_id
                    AND g.revoked_at IS NULL AND (g.division_id IS NULL OR g.division_id=r.division_id)
                    AND (g.match_id IS NULL OR g.match_id=r.match_id)) ORDER BY r.id LIMIT :n'''),
                {'a': principal.actor_id, 'after': after, 'n': limit}).mappings()
            return tuple(self.view(db, r) for r in requests)

    def _valid_owner(self, db, principal, match_id, request):
        if self.is_correction(db,request['id']):
            from .corrections import CorrectionService
            CorrectionService.unsealed(db,match_id)
        match, owner, grant = self.matches.read_execution(db, principal, match_id)
        generation = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
        if (owner['state'] != 'OWNED' or grant['capability'] != 'EXECUTE_MATCH' or grant['revoked_at']
                or grant['expires_at'] <= _now(db) or grant['recovery_generation'] != generation
                or grant['id'] != request['grant_id'] or owner['writer_epoch'] != request['writer_epoch']
                or (match['lifecycle'] == 'FINISHED' and not self.is_correction(db,request['id']))):
            raise MatchFailure('OWNERSHIP_REVOKED')
        return match, owner, grant

    def request(self, principal, match_id, command):
        def apply(unit, match):
            db = unit.session
            if match['match_revision'] != command.expected_revision:
                raise MatchFailure('REVISION_CONFLICT')
            if pending_handover(db, match_id) or db.execute(text("SELECT 1 FROM court_move_requests r WHERE r.match_id=:m AND (SELECT action FROM court_move_events e WHERE e.request_id=r.id ORDER BY request_revision DESC LIMIT 1)='REQUESTED'"), {'m': match_id}).first():
                raise MatchFailure('DEPENDENCY_LOCKED')
            owner = db.execute(text("SELECT * FROM writer_ownership WHERE match_id=:m AND state='OWNED'"), {'m': match_id}).mappings().one_or_none()
            grant = db.execute(text('SELECT * FROM offline_grants WHERE match_id=:m AND writer_epoch=:e'), {'m': match_id, 'e': match['writer_epoch']}).mappings().one_or_none()
            generation = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
            if (not owner or not grant or grant['capability'] != 'EXECUTE_MATCH' or grant['revoked_at']
                    or grant['expires_at'] <= _now(db) or grant['recovery_generation'] != generation or match['lifecycle'] == 'FINISHED'):
                raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            assignment = db.execute(text("SELECT * FROM referee_assignments WHERE match_id=:m AND status IN ('ACCEPTED','IN_PROGRESS') FOR SHARE"), {'m': match_id}).mappings().one_or_none()
            target = db.execute(text('SELECT * FROM referees WHERE id=:id AND tournament_id=:t AND active FOR SHARE'), {'id': command.target_referee_id, 't': match['tournament_id']}).mappings().one_or_none()
            if not assignment or not target or target['user_id'] is None:
                raise MatchFailure('FORBIDDEN', 403)
            role = self.auth.grant_assignment_reader(db, principal, match['tournament_id'], match['division_id'], match_id, target['user_id'])
            id = uuid4()
            db.execute(text('''INSERT INTO normal_handover_requests(id,tournament_id,division_id,match_id,requested_by,reason,
                owner_actor_id,owner_device_id,old_assignment_id,old_referee_id,target_referee_id,target_actor_id,target_read_role_id,
                grant_id,writer_epoch,recovery_generation) VALUES(:id,:t,:d,:m,:a,:why,:old,:device,:assignment,:ref,:target,:user,:role,:grant,:epoch,:generation)'''),
                {'id': id, 't': match['tournament_id'], 'd': match['division_id'], 'm': match_id, 'a': principal.actor_id,
                 'why': command.reason, 'old': owner['actor_id'], 'device': owner['device_id'], 'assignment': assignment['id'],
                 'ref': assignment['referee_id'], 'target': target['id'], 'user': target['user_id'], 'role': role,
                 'grant': grant['id'], 'epoch': grant['writer_epoch'], 'generation': generation})
            request = row(db, match_id, id); self._event(unit, request, principal.actor_id, 'REQUESTED', command.reason, {})
            if role:
                unit.record_change(match['tournament_id'], 'AuthRole', role, 1, 'HANDOVER_READ')
            return self.view(db, request)
        return self._execute(principal, match_id, None, command, 'REQUEST', apply, manage=True)

    def cancel(self, principal, match_id, request_id, command):
        def apply(unit, match):
            db = unit.session; request = row(db, match_id, request_id); current = latest(db, request_id)
            if current['request_revision'] != command.expected_revision:
                raise MatchFailure('REVISION_CONFLICT')
            if current['action'] not in ('REQUESTED','PREPARED','APPROVED'):
                raise MatchFailure('INVALID_TRANSITION')
            if request['target_read_role_id']:
                self.auth.revoke_assignment_reader(db, principal, match['tournament_id'], match['division_id'], match_id,
                                                  request['target_actor_id'], request['target_read_role_id'])
                unit.record_change(match['tournament_id'], 'AuthRole', request['target_read_role_id'], current['request_revision']+1, 'REVOKE_HANDOVER_READ')
            self._event(unit, request, principal.actor_id, 'CANCELLED', command.reason, {})
            return self.view(db, request)
        return self._execute(principal, match_id, request_id, command, 'CANCEL', apply, manage=True)

    def prepare(self, principal, match_id, request_id, command):
        def apply(unit, match):
            db = unit.session; request = row(db, match_id, request_id)
            match, _, grant = self._valid_owner(db, principal, match_id, request)
            if command.request_id != request_id or latest(db, request_id)['action'] != 'REQUESTED':
                raise MatchFailure('INVALID_TRANSITION')
            if (not command.handover_confirmed or command.pending_count or command.expected_revision != match['match_revision']
                    or command.writer_epoch != grant['writer_epoch'] or command.anchor_event_seq != match['head_event_seq']
                    or command.grant_id != grant['id'] or command.manifest_id != grant['manifest_id']
                    or command.manifest_revision != grant['manifest_revision'] or command.recovery_generation != grant['recovery_generation']):
                raise MatchFailure('REVISION_CONFLICT')
            checkpoint = db.execute(text('SELECT * FROM match_execution_checkpoints WHERE id=:id AND match_id=:m AND match_revision=:r AND grant_id=:g'),
                {'id': command.snapshot_id, 'm': match_id, 'r': match['match_revision'], 'g': grant['id']}).mappings().one_or_none()
            if not checkpoint or checkpoint['full_state'] is None:
                raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            head = self.matches.package(db, match, grant).head.model_dump(mode='json')
            self._event(unit, request, principal.actor_id, 'PREPARED', command.reason, {'snapshot_id': str(command.snapshot_id), 'head': head})
            return self.view(db, request)
        return self._execute(principal, match_id, request_id, command, 'PREPARE', apply)

    def accept(self, principal, match_id, request_id, command):
        with self.sessions.begin() as db:
            self._read(db, principal, match_id, request_id); request = row(db, match_id, request_id)
            held = tuple(db.execute(text('SELECT resource_key_id FROM execution_reservations WHERE match_id=:m AND released_at IS NULL'), {'m': match_id}).scalars())
            target = uuid5(NAMESPACE_URL, f"pickle-referee:REFEREE:{request['target_referee_id']}")
            db.execute(text("INSERT INTO resource_keys(id,kind,resource_id) VALUES(:id,'REFEREE',:ref) ON CONFLICT(kind,resource_id) DO NOTHING"), {'id': target, 'ref': request['target_referee_id']})
            target = db.execute(text("SELECT id FROM resource_keys WHERE kind='REFEREE' AND resource_id=:ref"), {'ref': request['target_referee_id']}).scalar_one()
        def apply(unit, match):
            db = unit.session; request = row(db, match_id, request_id); prepared = latest(db, request_id)
            if self.is_correction(db,request_id):
                raise MatchFailure('INVALID_TRANSITION')
            self.matches._mobile(principal)
            if (principal.actor_id != request['target_actor_id'] or
                    (principal.actor_id == request['owner_actor_id'] and principal.device_id == request['owner_device_id'])):
                raise MatchFailure('FORBIDDEN', 403)
            if command.request_id != request_id or prepared['action'] != 'PREPARED':
                raise MatchFailure('INVALID_TRANSITION')
            if (command.pending_count or not command.acceptance_confirmed or command.expected_revision != prepared['request_revision']
                    or command.expected_match_revision != match['match_revision'] or command.recovery_generation != request['recovery_generation']
                    or str(command.snapshot_id) != prepared['document']['snapshot_id']):
                raise MatchFailure('REVISION_CONFLICT')
            if (max(match['writer_epoch'], match['head_event_seq'], match['match_revision']) >= MAX_COUNTER
                    or self.view(db, request).stale or match['lifecycle'] == 'FINISHED'):
                raise MatchFailure('OWNERSHIP_REVOKED')
            # Revalidate the original Admin approval without borrowing its session.
            admin = db.execute(text('SELECT disabled FROM auth_users WHERE id=:id FOR SHARE'), {'id': request['requested_by']}).mappings().one()
            roles = db.execute(text("SELECT division_id,match_id FROM auth_roles WHERE user_id=:a AND tournament_id=:t AND role='ADMIN' AND revoked_at IS NULL FOR SHARE"), {'a': request['requested_by'], 't': match['tournament_id']}).mappings().all()
            if admin['disabled'] or not any((r['division_id'] is None or r['division_id'] == match['division_id']) and (r['match_id'] is None or r['match_id'] == match_id) for r in roles):
                raise MatchFailure('FORBIDDEN', 403)
            ref = db.execute(text('SELECT * FROM referees WHERE id=:id AND tournament_id=:t AND active FOR SHARE'), {'id': request['target_referee_id'], 't': match['tournament_id']}).mappings().one_or_none()
            if not ref or ref['user_id'] != principal.actor_id:
                raise MatchFailure('FORBIDDEN', 403)
            old = db.execute(text('SELECT * FROM offline_grants WHERE id=:id'), {'id': request['grant_id']}).mappings().one()
            if old['manifest_revision'] >= MAX_COUNTER:
                raise MatchFailure('VALIDATION_FAILED', 422)
            checkpoint = db.execute(text('SELECT * FROM match_execution_checkpoints WHERE id=:id AND match_id=:m AND match_revision=:r'), {'id': command.snapshot_id, 'm': match_id, 'r': match['match_revision']}).mappings().one_or_none()
            if not checkpoint or str(match['head_event_seq']) != str(prepared['document']['head']['event_seq']):
                raise MatchFailure('REVISION_CONFLICT')
            return self.transfer(unit, match, request, principal, command, checkpoint, held, target, ref, old)
        return self._execute(principal, match_id, request_id, command, 'ACCEPT', apply, resources=tuple(sorted(set(held) | {target})))

    def transfer(self, unit, match, request, principal, command, checkpoint, held, target, ref, old):
        db = unit.session
        match_id = match['id']
        actual = db.execute(text('SELECT * FROM execution_reservations WHERE match_id=:m AND released_at IS NULL'), {'m': match_id}).mappings().all()
        frozen = deepcopy(db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:id'), {'id': old['manifest_id']}).scalar_one())
        expected = {('COURT', str(old['court_id'])), ('REFEREE', str(request['old_referee_id']))}
        expected.update(('PLAYER', p) for team in frozen['context']['participants'].values() for p in team['player_ids'])
        if (len(actual) != 6 or {(r['kind'], str(r['resource_id'])) for r in actual} != expected
                or any(r['writer_epoch'] != request['writer_epoch'] for r in actual) or set(held) != {r['resource_key_id'] for r in actual}):
            raise MatchFailure('MATCH_NOT_OFFLINE_READY')
        assignment = db.execute(text('SELECT * FROM referee_assignments WHERE id=:id FOR UPDATE'), {'id': request['old_assignment_id']}).mappings().one()
        if assignment['status'] not in ('ACCEPTED', 'IN_PROGRESS') or assignment['referee_id'] != request['old_referee_id']:
            raise MatchFailure('REVISION_CONFLICT')
        assignment_id, assignment_revision = assignment['id'], assignment['row_revision']
        if ref['id'] != request['old_referee_id']:
            assignment_revision = 1; assignment_id = uuid4()
            db.execute(text("UPDATE referee_assignments SET status='CANCELLED',row_revision=row_revision+1,updated_at=clock_timestamp() WHERE id=:id"), {'id': assignment['id']})
            self._assignment_event(unit, assignment['id'], assignment['row_revision']+1, 'CANCELLED', principal.actor_id, command.reason, match['tournament_id'])
            # Keep the previous scoped READ authority for immutable receipts and
            # evidence. The old EXECUTE grant is revoked below; READ is not a writer.
            status = 'IN_PROGRESS' if match['lifecycle'] != 'NOT_STARTED' else 'ACCEPTED'
            db.execute(text('''INSERT INTO referee_assignments(id,tournament_id,division_id,referee_id,match_id,planned_court_id,
                managed_read_role_id,status,row_revision) VALUES(:id,:t,:d,:ref,:m,:court,:role,:status,1)'''),
                {'id': assignment_id, 't': match['tournament_id'], 'd': match['division_id'], 'ref': ref['id'], 'm': match_id,
                 'court': old['court_id'], 'role': request['target_read_role_id'], 'status': status})
            self._assignment_event(unit, assignment_id, 1, status, principal.actor_id, command.reason, match['tournament_id'])
        frozen.update(referee_id=str(ref['id']), assignment_id=str(assignment_id), assignment_revision=assignment_revision)
        manifest_id = uuid4(); manifest_revision = old['manifest_revision']+1
        db.execute(text('''INSERT INTO execution_manifests(id,tournament_id,match_id,manifest_revision,frozen_input)
            VALUES(:id,:t,:m,:v,CAST(:body AS jsonb))'''), {'id': manifest_id, 't': match['tournament_id'], 'm': match_id, 'v': manifest_revision, 'body': json_value(frozen)})
        keys = tuple(r['resource_key_id'] for r in actual if r['kind'] != 'REFEREE')+(target,)
        release_resources(unit, match['tournament_id'], match_id, held)
        db.execute(text('UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE id=:id AND revoked_at IS NULL'), {'id': old['id']})
        match = db.execute(text('UPDATE matches SET writer_epoch=writer_epoch+1,head_event_seq=head_event_seq+1,match_revision=match_revision+1 WHERE id=:m RETURNING *'), {'m': match_id}).mappings().one()
        db.execute(text("UPDATE writer_ownership SET actor_id=:a,device_id=:d,manifest_id=:f,writer_epoch=:e,state='OWNED' WHERE match_id=:m"), {'a': principal.actor_id, 'd': principal.device_id, 'f': manifest_id, 'e': match['writer_epoch'], 'm': match_id})
        grant = self.matches._grant(db, match, principal, manifest_id, manifest_revision, 'EXECUTE_MATCH', old['court_id'])
        reserve_resources(unit, match['tournament_id'], match_id, match['writer_epoch'], keys)
        self.matches._barrier(db, match, grant, self.barrier_kind, {'request_id': str(request['id']), 'previous_epoch': old['writer_epoch']})
        self.matches.save_checkpoint(db, match, grant, checkpoint['full_state'], checkpoint['ruleset_version'])
        self._event(unit, request, principal.actor_id, 'COMPLETED', command.reason, {'device_id': str(principal.device_id), 'grant_id': str(grant['id']), 'writer_epoch': match['writer_epoch']})
        return self.matches.package(db, match, grant)

    @staticmethod
    def _assignment_event(unit, assignment_id, revision, status, actor, reason, scope):
        unit.session.execute(text('''INSERT INTO referee_assignment_history(id,tournament_id,assignment_id,actor_id,row_revision,status,reason)
            VALUES(:id,:t,:assignment,:a,:v,:status,:why)'''), {'id': uuid4(), 't': scope, 'assignment': assignment_id, 'a': actor, 'v': revision, 'status': status, 'why': reason})
        unit.record_change(scope, 'RefereeAssignment', assignment_id, revision, 'HANDOVER')
