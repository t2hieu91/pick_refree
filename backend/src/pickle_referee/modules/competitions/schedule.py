"""Manual planning serialized by the existing tournament journal lock.

Every planned-court writer takes that lock before checking all event windows;
there is no unguarded SELECT/INSERT race. Actual resource ownership is separate.
"""
from hashlib import sha256
from uuid import uuid4
from sqlalchemy import text
from pickle_referee.shared.persistence.transactions import mutation, LockRef
from pickle_referee.modules.tournaments.application import TournamentFailure, _json
from pickle_referee.modules.registrations.application import _parent
from pickle_referee.modules.referees.application import _execution_protected
from .application import retired_match
from .schedule_models import ScheduleEntryView, ScheduleConflict, SchedulePreview
from .schedule_participants import participants


def _match(db, scope, division, id):
    match = db.execute(text('SELECT * FROM matches WHERE tournament_id=:t AND division_id=:d AND id=:id'),
                       {'t': scope, 'd': division, 'id': id}).mappings().one_or_none()
    if match is None or retired_match(db, id):
        raise TournamentFailure('FORBIDDEN', 403)
    return match


def _entry(db, match, cache=None):
    row = db.execute(text('SELECT * FROM schedule_entries WHERE match_id=:m'), {'m': match['id']}).mappings().one_or_none()
    assignment = db.execute(text("SELECT referee_id,row_revision FROM referee_assignments WHERE match_id=:m AND status<>'CANCELLED'"),
                            {'m': match['id']}).mappings().one_or_none()
    return ScheduleEntryView(match_id=match['id'], tournament_id=match['tournament_id'], division_id=match['division_id'],
        match_revision=match['match_revision'], lifecycle=match['lifecycle'],
        execution_protected=bool(_execution_protected(db, match['tournament_id'], match['id'])),
        schedule_revision=row['schedule_revision'] if row else 0,
        court_id=row['court_id'] if row else None, planned_start=row['planned_start'] if row else None,
        planned_end=row['planned_end'] if row else None, playing_order=row['playing_order'] if row else 0,
        referee_id=assignment['referee_id'] if assignment else None, assignment_revision=assignment['row_revision'] if assignment else None,
        completeness='TIME_WINDOW_KNOWN' if row and row['planned_start'] and row['planned_end'] else 'TIME_WINDOW_UNKNOWN',
        participants=participants(db, match, cache), check_status='UNKNOWN', conflicts=())


def _others(db, scope, match_id, cache):
    rows = db.execute(text('''SELECT m.* FROM schedule_entries s JOIN matches m ON m.id=s.match_id
        WHERE s.tournament_id=:t AND s.match_id<>:m ORDER BY s.match_id'''), {'t': scope, 'm': match_id}).mappings()
    return tuple(_entry(db, row, cache) for row in rows if not retired_match(db, row['id']))


def assess(entry, others):
    conflicts = []
    complete = (entry.completeness == 'TIME_WINDOW_KNOWN' and entry.court_id is not None
                and entry.participants.completeness == 'KNOWN')
    for other in others:
        windows = entry.completeness == other.completeness == 'TIME_WINDOW_KNOWN'
        if windows and not (entry.planned_start < other.planned_end and other.planned_start < entry.planned_end):
            continue  # Half-open windows permit end == start.
        related = other.match_id if other.division_id == entry.division_id else None
        if entry.court_id and entry.court_id == other.court_id:
            conflicts.append(ScheduleConflict(kind='COURT', status='CONFIRMED_CONFLICT' if windows else 'UNKNOWN', related_match_id=related))
        for kind, known, candidate, other_known, other_candidate in (
            ('TEAM', entry.participants.team_ids, entry.participants.candidate_team_ids, other.participants.team_ids, other.participants.candidate_team_ids),
            ('PLAYER', entry.participants.player_ids, entry.participants.candidate_player_ids, other.participants.player_ids, other.participants.candidate_player_ids)):
            if set(known) & set(other_known):
                conflicts.append(ScheduleConflict(kind=kind, status='CONFIRMED_CONFLICT' if windows else 'UNKNOWN', related_match_id=related))
            elif set(candidate) & set(other_candidate):
                conflicts.append(ScheduleConflict(kind=kind, status='POTENTIAL_CONFLICT' if windows else 'UNKNOWN', related_match_id=related))
            elif other.participants.completeness == 'UNKNOWN':
                complete = False
        if entry.referee_id and entry.referee_id == other.referee_id:
            conflicts.append(ScheduleConflict(kind='REFEREE', status='CONFIRMED_CONFLICT' if windows else 'UNKNOWN', related_match_id=related))
    statuses = {c.status for c in conflicts}
    result = ('CONFIRMED_CONFLICT' if 'CONFIRMED_CONFLICT' in statuses else 'POTENTIAL_CONFLICT' if 'POTENTIAL_CONFLICT' in statuses
              else 'UNKNOWN' if 'UNKNOWN' in statuses or not complete else 'CHECKED_CLEAR')
    return entry.model_copy(update={'check_status': result, 'conflicts': tuple(conflicts)})


def preview(db, scope, division, id, command):
    cache = {}
    match = _match(db, scope, division, id)
    current = _entry(db, match, cache)
    if command.expected_revision != current.schedule_revision or command.expected_match_revision != current.match_revision:
        raise TournamentFailure('REVISION_CONFLICT')
    if current.execution_protected:
        raise TournamentFailure('DEPENDENCY_LOCKED')
    if command.court_id and not db.execute(text('SELECT 1 FROM courts WHERE tournament_id=:t AND id=:c AND archived_at IS NULL'),
                                         {'t': scope, 'c': command.court_id}).first():
        raise TournamentFailure('FORBIDDEN', 403)
    values = command.model_dump(include={'court_id', 'planned_start', 'planned_end', 'playing_order'})
    values['completeness'] = 'TIME_WINDOW_KNOWN' if command.planned_start and command.planned_end else 'TIME_WINDOW_UNKNOWN'
    others = _others(db, scope, id, cache)
    proposed = assess(current.model_copy(update=values), others)
    body = command.model_dump(mode='json', exclude={'command_id', 'source_fingerprint'})
    fingerprint = sha256(_json({'current': current.model_dump(mode='json'), 'others': [o.model_dump(mode='json') for o in others],
                                'command': body}).encode()).hexdigest()
    hard = any(c.kind == 'COURT' and c.status == 'CONFIRMED_CONFLICT' for c in proposed.conflicts)
    return SchedulePreview(source_fingerprint=fingerprint, can_apply=not hard, proposed=proposed)


def apply(unit, scope, division, id, command, actor):
    db = unit.session
    unit.require_lock('match', id)
    result = preview(db, scope, division, id, command)
    if command.source_fingerprint != result.source_fingerprint:
        raise TournamentFailure('IMPACT_PREVIEW_STALE')
    if not result.can_apply:
        raise TournamentFailure('DEPENDENCY_LOCKED')
    if command.expected_revision >= 9007199254740991:
        raise TournamentFailure('REVISION_CONFLICT')
    revision = command.expected_revision+1
    values = command.model_dump(include={'court_id', 'planned_start', 'planned_end', 'playing_order'})
    db.execute(text('''INSERT INTO schedule_entries(match_id,tournament_id,division_id,court_id,planned_start,planned_end,playing_order,schedule_revision)
        VALUES(:m,:t,:d,:court_id,:planned_start,:planned_end,:playing_order,:r)
        ON CONFLICT(match_id) DO UPDATE SET court_id=excluded.court_id,planned_start=excluded.planned_start,
            planned_end=excluded.planned_end,playing_order=excluded.playing_order,schedule_revision=excluded.schedule_revision'''),
        values | {'m': id, 't': scope, 'd': division, 'r': revision})
    unit.record_change(scope, 'ScheduleEntry', id, revision, 'PLAN')
    saved = result.proposed.model_copy(update={'schedule_revision': revision})
    db.execute(text('INSERT INTO schedule_versions(match_id,schedule_revision,actor_id,reason,document) VALUES(:m,:r,:a,:reason,CAST(:doc AS jsonb))'),
               {'m': id, 'r': revision, 'a': actor, 'reason': command.reason,
                'doc': _json({'entry': saved.model_dump(mode='json'), 'validated_source_fingerprint': command.source_fingerprint})})
    return saved


class ScheduleService:
    def __init__(self, auth):
        self.auth, self.sessions = auth, auth.sessions

    def list(self, principal, scope, division, after, limit):
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            matches = db.execute(text('''SELECT * FROM matches WHERE tournament_id=:t AND division_id=:d
                AND (CAST(:after AS uuid) IS NULL OR id>:after) ORDER BY id'''), {'t': scope, 'd': division, 'after': after}).mappings()
            cache, result = {}, []
            for match in matches:
                if retired_match(db, match['id']):
                    continue
                entry = _entry(db, match, cache)
                result.append(assess(entry, _others(db, scope, match['id'], cache)))
                if len(result) == limit:
                    break
            return tuple(result)

    def preview(self, principal, scope, division, id, command):
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            _parent(db, scope, division)
            return preview(db, scope, division, id, command)

    def save(self, principal, scope, division, id, command):
        with mutation(self.sessions, [scope], [LockRef('match', id)]) as unit:
            db = unit.session
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            fingerprint = sha256(_json({'t': scope, 'd': division, 'm': id, 'operation': 'PLAN_MATCH',
                                        'command': command.model_dump(mode='json')}).encode()).hexdigest()
            key = int.from_bytes(sha256(f'competition:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8], 'big', signed=True)
            db.execute(text('SELECT pg_advisory_xact_lock(:key)'), {'key': key})
            receipt = db.execute(text('SELECT request_hash,response FROM competition_command_receipts WHERE actor_id=:a AND command_id=:c'),
                                 {'a': principal.actor_id, 'c': command.command_id}).mappings().one_or_none()
            if receipt:
                if receipt['request_hash'] != fingerprint:
                    raise TournamentFailure('IDEMPOTENCY_KEY_REUSED')
                return ScheduleEntryView.model_validate(receipt['response'])
            _parent(db, scope, division)
            before = _entry(db, _match(db, scope, division, id)).model_dump(mode='json')
            result = apply(unit, scope, division, id, command, principal.actor_id)
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                VALUES(:id,:t,:a,'PLAN_MATCH',:reason,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
                {'id': uuid4(), 't': scope, 'a': principal.actor_id, 'reason': command.reason, 'before': _json(before), 'after': result.model_dump_json()})
            db.execute(text('INSERT INTO competition_command_receipts(actor_id,command_id,tournament_id,request_hash,response) VALUES(:a,:c,:t,:h,CAST(:doc AS jsonb))'),
                       {'a': principal.actor_id, 'c': command.command_id, 't': scope, 'h': fingerprint, 'doc': result.model_dump_json()})
            return result
