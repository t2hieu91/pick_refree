"""Voluntary court relocation; keep score, history, actor and device unchanged."""
from hashlib import sha256
from uuid import uuid4, uuid5, NAMESPACE_URL
from sqlalchemy import text
from pickle_referee.shared.persistence.transactions import mutation, LockRef, release_resources, reserve_resources
from .application import MatchService, MatchFailure, json_value, _now
from .court_move_models import CourtMoveView


def request_row(db, match_id, id):
    row = db.execute(text('SELECT * FROM court_move_requests WHERE match_id=:m AND id=:id'), {'m': match_id, 'id': id}).mappings().one_or_none()
    if row is None:
        raise MatchFailure('FORBIDDEN', 403)
    return row


def request_view(db, row):
    latest = db.execute(text('SELECT action,request_revision FROM court_move_events WHERE request_id=:id ORDER BY request_revision DESC LIMIT 1'),
                        {'id': row['id']}).mappings().one()
    owner = db.execute(text("SELECT * FROM writer_ownership WHERE match_id=:m AND state='OWNED'"), {'m': row['match_id']}).mappings().one_or_none()
    body = {key: row[key] for key in CourtMoveView.model_fields if key in row}
    body['from_court_name'] = db.execute(text('SELECT name FROM courts WHERE id=:id'), {'id': row['from_court_id']}).scalar_one()
    body['target_court_name'] = db.execute(text('SELECT name FROM courts WHERE id=:id'), {'id': row['target_court_id']}).scalar_one()
    body['status'] = 'WAITING' if latest['action'] == 'REQUESTED' else latest['action']
    body['request_revision'] = latest['request_revision']
    grant = db.execute(text('SELECT revoked_at,expires_at FROM offline_grants WHERE id=:id'), {'id': row['grant_id']}).mappings().one()
    body['stale'] = bool(body['status'] == 'WAITING' and (not owner or owner['writer_epoch'] != row['writer_epoch']
        or owner['actor_id'] != row['owner_actor_id'] or owner['device_id'] != row['owner_device_id']
        or grant['revoked_at'] or grant['expires_at'] <= _now(db)))
    return CourtMoveView(**body)


def event(unit, request, actor, action, reason, document):
    revision = unit.session.execute(text('SELECT coalesce(max(request_revision),0)+1 FROM court_move_events WHERE request_id=:id'),
                                    {'id': request['id']}).scalar_one()
    unit.session.execute(text('''INSERT INTO court_move_events(id,request_id,request_revision,actor_id,action,reason,document)
        VALUES(:id,:r,:v,:a,:action,:reason,CAST(:doc AS jsonb))'''),
        {'id': uuid4(), 'r': request['id'], 'v': revision, 'a': actor, 'action': action, 'reason': reason, 'doc': json_value(document)})
    unit.record_change(request['tournament_id'], 'CourtMoveRequest', request['id'], revision, action)


class CourtMoveService:
    def __init__(self, auth):
        self.auth, self.sessions, self.matches = auth, auth.sessions, MatchService(auth)

    def _read(self, db, principal, match_id, *, manage=False):
        match = self.matches.read_match(db, principal, match_id)
        if manage or principal.client == 'WEB':
            self.auth.authorize(db, principal, match['tournament_id'], division=match['division_id'], match=match_id, capability='MANAGE')
        else:
            self.matches.read_execution(db, principal, match_id)
        return match

    def list(self, principal, match_id):
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self._read(db, principal, match_id)
            rows = db.execute(text('SELECT * FROM court_move_requests WHERE match_id=:m ORDER BY requested_at DESC,id DESC LIMIT 50'), {'m': match_id}).mappings()
            return tuple(request_view(db, row) for row in rows)

    def admin(self, principal, match_id, command, request_id=None):
        with self.sessions.begin() as db:
            scope = self._read(db, principal, match_id, manage=True)['tournament_id']
        with mutation(self.sessions, [scope], [LockRef('match', match_id)]) as unit:
            db = unit.session
            match = self._read(db, principal, match_id, manage=True)
            fingerprint = sha256(json_value({'match': match_id, 'request': request_id, 'command': command.model_dump(mode='json')}).encode()).hexdigest()
            key = int.from_bytes(sha256(f'court-move:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8], 'big', signed=True)
            db.execute(text('SELECT pg_advisory_xact_lock(:key)'), {'key': key})
            previous = db.execute(text('SELECT * FROM court_move_command_receipts WHERE actor_id=:a AND command_id=:c'),
                                  {'a': principal.actor_id, 'c': command.command_id}).mappings().one_or_none()
            if previous:
                if previous['request_hash'] != fingerprint:
                    raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                return CourtMoveView.model_validate(previous['response'])
            if request_id:
                row = request_row(db, match_id, request_id)
                current = request_view(db, row)
                if command.expected_revision != current.request_revision:
                    raise MatchFailure('REVISION_CONFLICT')
                if current.status != 'WAITING':
                    raise MatchFailure('INVALID_TRANSITION')
                event(unit, row, principal.actor_id, 'CANCELLED', command.reason, {})
            else:
                from .handovers import pending_handover
                if pending_handover(db, match_id):
                    raise MatchFailure('DEPENDENCY_LOCKED')
                if command.expected_revision != match['match_revision']:
                    raise MatchFailure('REVISION_CONFLICT')
                owner = db.execute(text("SELECT * FROM writer_ownership WHERE match_id=:m AND state='OWNED'"), {'m': match_id}).mappings().one_or_none()
                grant = db.execute(text('SELECT * FROM offline_grants WHERE match_id=:m AND writer_epoch=:e'),
                                   {'m': match_id, 'e': match['writer_epoch']}).mappings().one_or_none()
                generation = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
                if (not owner or not grant or match['lifecycle'] == 'FINISHED' or grant['capability'] != 'EXECUTE_MATCH'
                        or grant['revoked_at'] or grant['expires_at'] <= _now(db) or grant['recovery_generation'] != generation):
                    raise MatchFailure('MATCH_NOT_OFFLINE_READY')
                court = db.execute(text("SELECT court_id FROM execution_reservations WHERE match_id=:m AND kind='COURT' AND released_at IS NULL"), {'m': match_id}).scalar_one_or_none()
                if court is None or court != grant['court_id'] or court == command.target_court_id:
                    raise MatchFailure('INVALID_TRANSITION')
                if not db.execute(text('SELECT 1 FROM courts WHERE id=:c AND tournament_id=:t AND archived_at IS NULL'), {'c': command.target_court_id, 't': scope}).first():
                    raise MatchFailure('FORBIDDEN', 403)
                pending = db.execute(text('''SELECT 1 FROM court_move_requests r WHERE r.match_id=:m AND
                    (SELECT action FROM court_move_events e WHERE e.request_id=r.id ORDER BY request_revision DESC LIMIT 1)='REQUESTED' '''), {'m': match_id}).first()
                if pending:
                    raise MatchFailure('DEPENDENCY_LOCKED')
                request_id = uuid4()
                db.execute(text('''INSERT INTO court_move_requests(id,tournament_id,division_id,match_id,requested_by,reason,
                    from_court_id,target_court_id,writer_epoch,grant_id,owner_actor_id,owner_device_id,match_revision_at_request)
                    VALUES(:id,:t,:d,:m,:a,:reason,:old,:new,:e,:g,:actor,:device,:rev)'''),
                    {'id': request_id, 't': scope, 'd': match['division_id'], 'm': match_id, 'a': principal.actor_id,
                     'reason': command.reason, 'old': court, 'new': command.target_court_id, 'e': match['writer_epoch'],
                     'g': grant['id'], 'actor': owner['actor_id'], 'device': owner['device_id'], 'rev': match['match_revision']})
                row = request_row(db, match_id, request_id)
                event(unit, row, principal.actor_id, 'REQUESTED', command.reason, {})
            result = request_view(db, row)
            db.execute(text('INSERT INTO court_move_command_receipts(actor_id,command_id,request_hash,response) VALUES(:a,:c,:h,CAST(:doc AS jsonb))'),
                       {'a': principal.actor_id, 'c': command.command_id, 'h': fingerprint, 'doc': result.model_dump_json()})
            db.execute(text('INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,after_value) VALUES(:id,:t,:a,:op,:reason,CAST(:doc AS jsonb))'),
                       {'id': uuid4(), 't': scope, 'a': principal.actor_id, 'op': 'COURT_MOVE_'+result.status,
                        'reason': command.reason, 'doc': result.model_dump_json()})
            return result

    def confirm(self, principal, match_id, request_id, command):
        if command.request_id != request_id:
            raise MatchFailure('VALIDATION_FAILED', 422)
        with self.sessions.begin() as db:
            self.matches.read_execution(db, principal, match_id)
            request = request_row(db, match_id, request_id)
            held = tuple(db.execute(text('SELECT resource_key_id FROM execution_reservations WHERE match_id=:m AND released_at IS NULL'), {'m': match_id}).scalars())
            target = uuid5(NAMESPACE_URL, f"pickle-referee:COURT:{request['target_court_id']}")
            db.execute(text("INSERT INTO resource_keys(id,kind,resource_id) VALUES(:id,'COURT',:c) ON CONFLICT(kind,resource_id) DO NOTHING"), {'id': target, 'c': request['target_court_id']})
            target = db.execute(text("SELECT id FROM resource_keys WHERE kind='COURT' AND resource_id=:c"), {'c': request['target_court_id']}).scalar_one()
        def work(unit, match):
            db = unit.session
            match, owner, old = self.matches._active(db, principal, match_id)
            row = request_row(db, match_id, request_id)
            if request_view(db, row).status != 'WAITING' or match['lifecycle'] == 'FINISHED' or old['capability'] != 'EXECUTE_MATCH':
                raise MatchFailure('INVALID_TRANSITION')
            if (row['writer_epoch'] != old['writer_epoch'] or row['grant_id'] != old['id']
                    or row['owner_actor_id'] != principal.actor_id or row['owner_device_id'] != principal.device_id):
                raise MatchFailure('OWNERSHIP_REVOKED')
            for key in ('recovery_generation', 'manifest_id', 'manifest_revision', 'writer_epoch', 'grant_id'):
                if getattr(command, key) != (old['id'] if key == 'grant_id' else old[key]):
                    raise MatchFailure('OWNERSHIP_REVOKED')
            if command.pending_count or not command.physical_move_confirmed or command.anchor_event_seq != match['head_event_seq']:
                raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            checkpoint = db.execute(text('SELECT * FROM match_execution_checkpoints WHERE id=:id AND match_id=:m AND match_revision=:r AND grant_id=:g'),
                                    {'id': command.snapshot_id, 'm': match_id, 'r': match['match_revision'], 'g': old['id']}).mappings().one_or_none()
            if not checkpoint or checkpoint['full_state'] is None:
                raise MatchFailure('REVISION_CONFLICT')
            actual = db.execute(text('SELECT * FROM execution_reservations WHERE match_id=:m AND released_at IS NULL'), {'m': match_id}).mappings().all()
            frozen = db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:id'), {'id': old['manifest_id']}).scalar_one()
            expected = {('COURT', str(row['from_court_id'])), ('REFEREE', frozen['referee_id'])}
            expected.update(('PLAYER', p) for team in frozen['context']['participants'].values() for p in team['player_ids'])
            if (len(actual) != 6 or {(r['kind'], str(r['resource_id'])) for r in actual} != expected
                    or any(r['writer_epoch'] != old['writer_epoch'] for r in actual)):
                raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            courts = [r for r in actual if r['kind'] == 'COURT']
            if set(held) != {r['resource_key_id'] for r in actual} or len(courts) != 1 or courts[0]['court_id'] != row['from_court_id']:
                raise MatchFailure('REVISION_CONFLICT')
            if not db.execute(text('SELECT 1 FROM courts WHERE id=:c AND tournament_id=:t AND archived_at IS NULL FOR SHARE'), {'c': row['target_court_id'], 't': match['tournament_id']}).first():
                raise MatchFailure('FORBIDDEN', 403)
            if db.execute(text('SELECT 1 FROM execution_reservations WHERE resource_key_id=:id AND released_at IS NULL'), {'id': target}).first():
                raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            keys = tuple(r['resource_key_id'] for r in actual if r['kind'] != 'COURT')+(target,)
            release_resources(unit, match['tournament_id'], match_id, held)
            db.execute(text('UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE id=:id'), {'id': old['id']})
            match = db.execute(text('UPDATE matches SET writer_epoch=writer_epoch+1,head_event_seq=head_event_seq+1,match_revision=match_revision+1 WHERE id=:m RETURNING *'), {'m': match_id}).mappings().one()
            db.execute(text('UPDATE writer_ownership SET writer_epoch=:e WHERE match_id=:m'), {'e': match['writer_epoch'], 'm': match_id})
            grant = self.matches._grant(db, match, principal, old['manifest_id'], old['manifest_revision'], 'EXECUTE_MATCH', row['target_court_id'])
            reserve_resources(unit, match['tournament_id'], match_id, match['writer_epoch'], keys)
            self.matches._barrier(db, match, grant, 'COURT_RELOCATED', {'request_id': str(request_id),
                'from_court_id': str(row['from_court_id']), 'target_court_id': str(row['target_court_id']),
                'physical_move_confirmed': True, 'previous_epoch': old['writer_epoch']})
            self.matches.save_checkpoint(db, match, grant, checkpoint['full_state'], checkpoint['ruleset_version'])
            event(unit, row, principal.actor_id, 'CONFIRMED', command.reason, {'writer_epoch': match['writer_epoch'], 'grant_id': grant['id']})
            return grant
        return self.matches._mutate(principal, match_id, 'CONFIRM_COURT_MOVE', command, work, tuple(sorted(set(held) | {target})))
