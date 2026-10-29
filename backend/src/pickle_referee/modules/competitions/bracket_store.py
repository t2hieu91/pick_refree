"""Scoped, journal-serialized bracket structure; resolution has its own owner."""
from hashlib import sha256
from uuid import UUID, uuid4
from sqlalchemy import text
from pickle_referee.shared.persistence.transactions import mutation
from pickle_referee.shared.persistence.transactions import LockRef
from pickle_referee.modules.registrations.application import _parent
from pickle_referee.modules.tournaments.application import TournamentFailure, _json
from .application import _view as group_view
from .bracket_models import (BracketView, BracketMatchView, BracketSlotView, BracketMatchDraft,
                            BracketStructureCommand, BracketTemplatePreview)
from .brackets import validate_structure
from .standings import POLICY_VERSION

TEMPLATE_VERSION = 'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1'


def stable_id(bracket, key):
    return UUID(bytes=sha256(f'bracket-v1:{bracket}:{key}'.encode()).digest()[:16], version=4)


def row(db, scope, division, id):
    value = db.execute(text('''SELECT * FROM competition_brackets
        WHERE id=:id AND tournament_id=:t AND division_id=:d FOR SHARE'''),
        {'id': id, 't': scope, 'd': division}).mappings().one_or_none()
    if value is None:
        raise TournamentFailure('FORBIDDEN', 403)
    return value


def structure_view(db, scope, division, id):
    base = row(db, scope, division, id)
    matches = []
    for match in db.execute(text('''SELECT m.id,m.lifecycle,m.match_revision,m.team_a_id,m.team_b_id,bm.round_key FROM bracket_matches bm
        JOIN matches m ON m.id=bm.match_id WHERE bm.bracket_id=:b ORDER BY bm.ordinal'''), {'b': id}).mappings():
        slots = {slot['side']: BracketSlotView(slot_id=slot['id'], source=slot['automatic_source'],
                    effective_team_id=match['team_a_id'] if slot['side'] == 'A' else match['team_b_id'])
                 for slot in db.execute(text('SELECT * FROM bracket_slots WHERE match_id=:m'), {'m': match['id']}).mappings()}
        matches.append(BracketMatchView(match_id=match['id'], round_key=match['round_key'], lifecycle=match['lifecycle'],
            match_revision=match['match_revision'], slot_a=slots['A'], slot_b=slots['B']))
    return BracketView(**base, matches=tuple(matches))


def view(db, scope, division, id):
    from .resolution import decorate
    return decorate(db, structure_view(db, scope, division, id))


def template(db, scope, division, command):
    if command.template_version != TEMPLATE_VERSION or not db.execute(text('SELECT 1 FROM bracket_template_versions WHERE version=:v'), {'v': TEMPLATE_VERSION}).first():
        raise TournamentFailure('POLICY_NOT_CONFIGURED')
    if command.group_a_id == command.group_b_id:
        raise TournamentFailure('VALIDATION_FAILED', 422)
    a = group_view(db, scope, division, command.group_a_id)
    b = group_view(db, scope, division, command.group_b_id)
    if a.row_revision != command.expected_group_a_revision or b.row_revision != command.expected_group_b_revision:
        raise TournamentFailure('REVISION_CONFLICT')
    if len(a.team_ids) < 2 or len(b.team_ids) < 2:
        raise TournamentFailure('DEPENDENCY_LOCKED')
    source = {'template': TEMPLATE_VERSION, 'a': a.model_dump(mode='json'), 'b': b.model_dump(mode='json')}
    fingerprint = sha256(_json(source).encode()).hexdigest()
    ids = {key: stable_id(command.bracket_id, key) for key in ('SF1', 'SF2', 'F')}

    def slot(key, side, type, payload):
        return {'slot_id': stable_id(command.bracket_id, f'{key}:{side}'), 'source': {'type': type, 'payload': payload,
                'policy_version': POLICY_VERSION if type == 'GROUP_RANK' else TEMPLATE_VERSION, 'source_dependencies': ()}}

    nodes = (
        BracketMatchDraft(match_id=ids['SF1'], round_key='SF1', slot_a=slot('SF1', 'A', 'GROUP_RANK', {'group_id': a.id, 'rank': 1}), slot_b=slot('SF1', 'B', 'GROUP_RANK', {'group_id': b.id, 'rank': 2})),
        BracketMatchDraft(match_id=ids['SF2'], round_key='SF2', slot_a=slot('SF2', 'A', 'GROUP_RANK', {'group_id': b.id, 'rank': 1}), slot_b=slot('SF2', 'B', 'GROUP_RANK', {'group_id': a.id, 'rank': 2})),
        BracketMatchDraft(match_id=ids['F'], round_key='F', slot_a=slot('F', 'A', 'WINNER_OF_MATCH', {'source_match_id': ids['SF1']}), slot_b=slot('F', 'B', 'WINNER_OF_MATCH', {'source_match_id': ids['SF2']})),
    )
    draft = BracketStructureCommand(command_id=command.command_id, expected_revision=0, reason=command.reason,
        name=command.name, bracket_id=command.bracket_id, template_version=TEMPLATE_VERSION, matches=nodes)
    checked = validate_structure(db, scope, division, draft)
    if checked.structural_status != 'VALID':
        raise TournamentFailure('VALIDATION_FAILED', 422)
    return BracketTemplatePreview(bracket_id=command.bracket_id, template_version=TEMPLATE_VERSION,
        source_fingerprint=fingerprint, matches=nodes,
        diagnostics=tuple(d for d in checked.diagnostics if d.code != 'TEMPLATE_NOT_APPROVED'))


class BracketService:
    def __init__(self, auth):
        self.auth, self.sessions = auth, auth.sessions

    def get(self, principal, scope, division, id):
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return view(db, scope, division, id)

    def list(self, principal, scope, division, after, limit):
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            ids = db.execute(text('''SELECT id FROM competition_brackets WHERE tournament_id=:t AND division_id=:d
                AND (CAST(:after AS uuid) IS NULL OR id>:after) ORDER BY id LIMIT :n'''), {'t': scope, 'd': division, 'after': after, 'n': limit}).scalars()
            return tuple(view(db, scope, division, id) for id in ids)

    def preview(self, principal, scope, division, command):
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return template(db, scope, division, command)

    def execute(self, principal, scope, division, id, command, operation, apply, locks=()):
        with mutation(self.sessions, [scope], locks) as unit:
            db = unit.session
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            fingerprint = sha256(_json({'t': scope, 'd': division, 'b': id, 'op': operation,
                                       'command': command.model_dump(mode='json')}).encode()).hexdigest()
            key = int.from_bytes(sha256(f'competition:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8], 'big', signed=True)
            db.execute(text('SELECT pg_advisory_xact_lock(:key)'), {'key': key})
            receipt = db.execute(text('''SELECT request_hash,response FROM competition_command_receipts
                WHERE actor_id=:a AND command_id=:c'''), {'a': principal.actor_id, 'c': command.command_id}).mappings().one_or_none()
            if receipt:
                if receipt['request_hash'] != fingerprint:
                    raise TournamentFailure('IDEMPOTENCY_KEY_REUSED')
                return BracketView.model_validate(receipt['response'])
            _parent(db, scope, division)
            before = None if operation == 'CREATE_BRACKET' else view(db, scope, division, id).model_dump(mode='json')
            result = apply(unit)
            db.execute(text('INSERT INTO bracket_versions(bracket_id,row_revision,document) VALUES (:b,:r,CAST(:v AS jsonb))'),
                       {'b': id, 'r': result.row_revision, 'v': result.model_dump_json()})
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                VALUES (:id,:t,:a,:op,:reason,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
                {'id': uuid4(), 't': scope, 'a': principal.actor_id, 'op': operation, 'reason': command.reason,
                 'before': _json(before), 'after': result.model_dump_json()})
            db.execute(text('''INSERT INTO competition_command_receipts(actor_id,command_id,tournament_id,request_hash,response)
                VALUES (:a,:c,:t,:h,CAST(:r AS jsonb))'''), {'a': principal.actor_id, 'c': command.command_id,
                't': scope, 'h': fingerprint, 'r': result.model_dump_json()})
            unit.record_change(scope, 'Bracket', id, result.row_revision, operation)
            return result

    def create(self, principal, scope, division, command):
        def apply(unit):
            db = unit.session
            if command.expected_revision != 0:
                raise TournamentFailure('REVISION_CONFLICT')
            if db.execute(text('SELECT 1 FROM competition_brackets WHERE id=:b'), {'b': command.bracket_id}).first():
                raise TournamentFailure('FORBIDDEN', 403)
            preview = template(db, scope, division, command)
            if preview.source_fingerprint != command.source_fingerprint:
                raise TournamentFailure('IMPACT_PREVIEW_STALE')
            for node in preview.matches:
                if db.execute(text('SELECT 1 FROM matches WHERE id=:m'), {'m': node.match_id}).first():
                    raise TournamentFailure('FORBIDDEN', 403)
            db.execute(text('''INSERT INTO competition_brackets(id,tournament_id,division_id,name,template_version,
                group_a_id,group_b_id,row_revision) VALUES (:b,:t,:d,:name,:v,:a,:bb,1)'''),
                {'b': command.bracket_id, 't': scope, 'd': division, 'name': command.name, 'v': TEMPLATE_VERSION,
                 'a': command.group_a_id, 'bb': command.group_b_id})
            for index, node in enumerate(preview.matches):
                db.execute(text('''INSERT INTO matches(id,tournament_id,division_id,lifecycle,match_revision,head_event_seq,writer_epoch)
                    VALUES (:m,:t,:d,'NOT_STARTED',0,0,0)'''), {'m': node.match_id, 't': scope, 'd': division})
                db.execute(text('''INSERT INTO bracket_matches(tournament_id,division_id,bracket_id,match_id,round_key,ordinal)
                    VALUES (:t,:d,:b,:m,:key,:i)'''), {'t': scope, 'd': division, 'b': command.bracket_id, 'm': node.match_id, 'key': node.round_key, 'i': index})
                for side, slot in (('A', node.slot_a), ('B', node.slot_b)):
                    db.execute(text('''INSERT INTO bracket_slots(id,bracket_id,match_id,side,automatic_source)
                        VALUES (:id,:b,:m,:side,CAST(:source AS jsonb))'''), {'id': slot.slot_id, 'b': command.bracket_id,
                        'm': node.match_id, 'side': side, 'source': slot.source.model_dump_json()})
                unit.record_change(scope, 'Match', node.match_id, 0, 'BRACKET_CREATED')
            return view(db, scope, division, command.bracket_id)
        return self.execute(principal, scope, division, command.bracket_id, command, 'CREATE_BRACKET', apply)

    def resolve(self, principal, scope, division, id, command):
        from .resolution import apply_resolution
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            base = structure_view(db, scope, division, id)
            locks = tuple(LockRef('match', m.match_id) for m in base.matches)
        def apply(unit):
            apply_resolution(unit, structure_view(unit.session, scope, division, id), command)
            return view(unit.session, scope, division, id)
        return self.execute(principal, scope, division, id, command, 'RESOLVE_BRACKET', apply, locks)

    def change_preview(self, principal, scope, division, id, command):
        from .management import preview
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return preview(db, view(db, scope, division, id), command)[0]

    def change(self, principal, scope, division, id, command):
        from .management import apply as apply_change
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            base = structure_view(db, scope, division, id)
            locks = tuple(LockRef('match', m.match_id) for m in base.matches)
        def apply(unit):
            apply_change(unit, view(unit.session, scope, division, id), command, principal.actor_id)
            return view(unit.session, scope, division, id)
        return self.execute(principal, scope, division, id, command, 'MANAGE_BRACKET', apply, locks)
