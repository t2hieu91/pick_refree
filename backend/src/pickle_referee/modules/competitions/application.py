"""Journal-serialized group transactions with retained generation history."""
from hashlib import sha256
from itertools import combinations
from uuid import UUID, uuid4
from sqlalchemy import text
from pickle_referee.shared.persistence.transactions import mutation
from pickle_referee.modules.tournaments.application import TournamentFailure, _json
from pickle_referee.modules.registrations.application import _parent
from .models import GroupView, GroupPairView, GroupGenerationPreview, GroupOrderPreview
from .ordering import search_order, verify_order


def retired_match(db, match_id):
    return bool(db.execute(text('''SELECT 1 FROM group_pairs p JOIN competition_groups g ON g.id=p.group_id
        WHERE p.match_id=:m AND p.generation_id IS DISTINCT FROM g.current_generation_id'''), {'m': match_id}).first())


def _group(db, scope, division, id):
    row = db.execute(text('''SELECT * FROM competition_groups
        WHERE tournament_id=:t AND division_id=:d AND id=:id FOR SHARE'''),
        {'t': scope, 'd': division, 'id': id}).mappings().one_or_none()
    if row is None:
        raise TournamentFailure('FORBIDDEN', 403)
    return row


def _view(db, scope, division, id):
    row = _group(db, scope, division, id)
    teams = tuple(db.execute(text('SELECT team_id FROM group_memberships WHERE group_id=:id ORDER BY team_id'), {'id': id}).scalars())
    pairs = tuple(GroupPairView.model_validate(x) for x in db.execute(text('''SELECT match_id,team_a_id,team_b_id
        FROM group_pairs WHERE generation_id=:g ORDER BY pair_index'''), {'g': row['current_generation_id']}).mappings())
    order = db.execute(text('''SELECT order_revision,ordered_match_ids FROM group_orders
        WHERE group_id=:id AND generation_id=:g ORDER BY order_revision DESC LIMIT 1'''),
        {'id': id, 'g': row['current_generation_id']}).mappings().one_or_none()
    return GroupView(**row, team_ids=teams, pairs=pairs, ordering_revision=order['order_revision'] if order else 0,
                     ordered_match_ids=tuple(order['ordered_match_ids']) if order else ())


def _locked(db, group_id):
    # All historical generated matches remain immutable; only unissued current generation can retire.
    return tuple(db.execute(text('''SELECT m.id FROM competition_groups g
        JOIN group_pairs p ON p.generation_id=g.current_generation_id JOIN matches m ON m.id=p.match_id
        WHERE g.id=:id AND (m.lifecycle<>'NOT_STARTED' OR m.writer_epoch>0 OR m.head_event_seq>0
          OR EXISTS(SELECT 1 FROM execution_manifests f WHERE f.match_id=m.id)
          OR EXISTS(SELECT 1 FROM referee_assignments a WHERE a.match_id=m.id AND a.status<>'CANCELLED')
          OR EXISTS(SELECT 1 FROM match_result_versions r WHERE r.match_id=m.id)) ORDER BY m.id'''), {'id': group_id}).scalars())


def _teams(db, scope, division, command, id):
    # Hash-based seeded draw is stable across runtimes, unlike a process RNG implementation.
    pool = sorted(command.team_ids)
    for team in pool:
        if not db.execute(text('''SELECT 1 FROM team_registrations r
            JOIN players a ON a.id=r.player1_id JOIN players b ON b.id=r.player2_id
            WHERE r.id=:id AND r.tournament_id=:t AND r.division_id=:d
              AND r.archived_at IS NULL AND a.archived_at IS NULL AND b.archived_at IS NULL'''),
            {'id': team, 't': scope, 'd': division}).first():
            raise TournamentFailure('FORBIDDEN', 403)
        if db.execute(text('''SELECT 1 FROM group_memberships
            WHERE division_id=:d AND team_id=:team AND group_id<>:id'''), {'d': division, 'team': team, 'id': id}).first():
            raise TournamentFailure('DEPENDENCY_LOCKED')
    if command.allocation_mode == 'RANDOM':
        pool.sort(key=lambda team: (sha256(f'{command.seed}:{team}'.encode()).digest(), team))
    return tuple(sorted(pool[:command.member_count]))


def _source(db, row):
    teams = db.execute(text('''SELECT r.id,r.row_revision,r.player1_id,r.player2_id,r.archived_at
        FROM group_memberships g JOIN team_registrations r ON r.id=g.team_id
        WHERE g.group_id=:id ORDER BY r.id'''), {'id': row['id']}).mappings().all()
    source = {'group_id': row['id'], 'row_revision': row['row_revision'],
              'generation_revision': row['generation_revision'], 'teams': [dict(x) for x in teams]}
    if any(x['archived_at'] for x in teams):
        raise TournamentFailure('DEPENDENCY_LOCKED')
    return teams, sha256(_json(source).encode()).hexdigest(), source


def _pair_id(group, fingerprint, a, b):
    return UUID(bytes=sha256(f'{group}:{fingerprint}:{a}:{b}'.encode()).digest()[:16], version=4)


class CompetitionService:
    def __init__(self, auth):
        self.auth, self.sessions = auth, auth.sessions

    def _execute(self, principal, scope, division, id, command, operation, apply):
        with mutation(self.sessions, [scope]) as unit:
            db = unit.session
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            fingerprint = sha256(_json({'t': scope, 'd': division, 'id': id, 'operation': operation,
                                       'command': command.model_dump(mode='json')}).encode()).hexdigest()
            key = int.from_bytes(sha256(f'competition:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8], 'big', signed=True)
            db.execute(text('SELECT pg_advisory_xact_lock(:key)'), {'key': key})
            old = db.execute(text('''SELECT request_hash,response FROM competition_command_receipts
                WHERE actor_id=:a AND command_id=:c'''), {'a': principal.actor_id, 'c': command.command_id}).mappings().one_or_none()
            if old:
                if old['request_hash'] != fingerprint:
                    raise TournamentFailure('IDEMPOTENCY_KEY_REUSED')
                return GroupView.model_validate(old['response'])
            _parent(db, scope, division)
            before = None if operation == 'CREATE' else _view(db, scope, division, id).model_dump(mode='json')
            result = apply(db, unit)
            db.execute(text('INSERT INTO group_versions(group_id,row_revision,document) VALUES (:id,:rev,CAST(:doc AS jsonb))'),
                       {'id': id, 'rev': result.row_revision, 'doc': result.model_dump_json()})
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                VALUES (:id,:t,:a,:action,:reason,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
                {'id': uuid4(), 't': scope, 'a': principal.actor_id, 'action': 'Group.'+operation,
                 'reason': command.reason, 'before': _json(before),
                 'after': _json({'group': result.model_dump(mode='json'), 'input': command.model_dump(mode='json')})})
            db.execute(text('''INSERT INTO competition_command_receipts(actor_id,command_id,tournament_id,request_hash,response)
                VALUES (:a,:c,:t,:h,CAST(:r AS jsonb))'''),
                {'a': principal.actor_id, 'c': command.command_id, 't': scope, 'h': fingerprint, 'r': result.model_dump_json()})
            unit.record_change(scope, 'Group', id, result.row_revision, operation)
            return result

    def list_groups(self, principal, scope, division, after, limit):
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            ids = db.execute(text('''SELECT id FROM competition_groups WHERE tournament_id=:t AND division_id=:d
                AND (CAST(:after AS uuid) IS NULL OR id>:after) ORDER BY id LIMIT :limit'''),
                {'t': scope, 'd': division, 'after': after, 'limit': limit}).scalars()
            return tuple(_view(db, scope, division, id) for id in ids)

    def get(self, principal, scope, division, id):
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return _view(db, scope, division, id)

    def standings(self, principal, scope, division, id):
        from .standings import provisional_standings, with_decision
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return with_decision(db, provisional_standings(db, _view(db, scope, division, id)))

    def refresh_standings(self, principal, scope, division, id, command):
        from .ranking import execute_standing
        return execute_standing(self, principal, scope, division, id, command)

    def decide_standings(self, principal, scope, division, id, command):
        from .ranking import execute_standing
        return execute_standing(self, principal, scope, division, id, command, decide=True)

    def standing_decisions(self, principal, scope, division, id, after, limit):
        from .ranking import decision_history
        from .standings import provisional_standings
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return decision_history(db, provisional_standings(db, _view(db, scope, division, id)), after, limit)

    def preview_bracket_structure(self, principal, scope, division, command):
        from .brackets import validate_structure
        with self.sessions.begin() as db:
            db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ'))
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            return validate_structure(db, scope, division, command)

    def membership(self, principal, scope, division, id, command, *, create=False):
        def apply(db, unit):
            if create:
                if command.expected_revision != 0:
                    raise TournamentFailure('REVISION_CONFLICT')
                if db.execute(text('SELECT id FROM competition_groups WHERE id=:id'), {'id': id}).first():
                    raise TournamentFailure('FORBIDDEN', 403)
            else:
                row = _group(db, scope, division, id)
                if row['row_revision'] != command.expected_revision:
                    raise TournamentFailure('REVISION_CONFLICT')
                if _locked(db, id):
                    raise TournamentFailure('DEPENDENCY_LOCKED')
            teams = _teams(db, scope, division, command, id)
            if create:
                db.execute(text('''INSERT INTO competition_groups(id,tournament_id,division_id,name,row_revision)
                    VALUES (:id,:t,:d,:name,1)'''), {'id': id, 't': scope, 'd': division, 'name': command.name})
            else:
                db.execute(text('''UPDATE competition_groups SET name=:name,row_revision=row_revision+1,
                    current_generation_id=NULL WHERE id=:id'''), {'id': id, 'name': command.name})
                db.execute(text('DELETE FROM group_memberships WHERE group_id=:id'), {'id': id})
            for team in teams:
                db.execute(text('INSERT INTO group_memberships(tournament_id,division_id,group_id,team_id) VALUES (:t,:d,:id,:team)'),
                           {'t': scope, 'd': division, 'id': id, 'team': team})
            return _view(db, scope, division, id)
        return self._execute(principal, scope, division, id, command, 'CREATE' if create else 'MEMBERSHIP', apply)

    def preview(self, principal, scope, division, id, command):
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            row = _group(db, scope, division, id)
            if row['row_revision'] != command.expected_revision or row['generation_revision'] != command.expected_generation_revision:
                raise TournamentFailure('REVISION_CONFLICT')
            teams, fingerprint, _ = _source(db, row)
            ids = tuple(x['id'] for x in teams)
            return GroupGenerationPreview(group_id=id, group_revision=row['row_revision'],
                generation_revision=row['generation_revision'], source_fingerprint=fingerprint, team_ids=ids,
                pairs=tuple(GroupPairView(match_id=_pair_id(id, fingerprint, a, b), team_a_id=a, team_b_id=b) for a, b in combinations(ids, 2)),
                locked_match_ids=_locked(db, id))

    def generate(self, principal, scope, division, id, command):
        def apply(db, unit):
            row = _group(db, scope, division, id)
            if row['row_revision'] != command.expected_revision or row['generation_revision'] != command.expected_generation_revision:
                raise TournamentFailure('REVISION_CONFLICT')
            teams, fingerprint, source = _source(db, row)
            if fingerprint != command.source_fingerprint:
                raise TournamentFailure('IMPACT_PREVIEW_STALE')
            if len(teams) < 2 or _locked(db, id):
                raise TournamentFailure('DEPENDENCY_LOCKED')
            pairs = tuple(combinations((x['id'] for x in teams), 2))
            if len(pairs) != len(teams)*(len(teams)-1)//2 or len(set(pairs)) != len(pairs):
                raise RuntimeError('Invalid round-robin generation')
            gen = uuid4()
            db.execute(text('''INSERT INTO group_generations(id,group_id,generation_revision,group_revision,source)
                VALUES (:gen,:id,:rev,:gr,CAST(:source AS jsonb))'''),
                {'gen': gen, 'id': id, 'rev': row['generation_revision']+1, 'gr': row['row_revision'], 'source': _json(source)})
            for index, (a, b) in enumerate(pairs):
                match = _pair_id(id, fingerprint, a, b)
                db.execute(text('''INSERT INTO matches(id,tournament_id,division_id,team_a_id,team_b_id,lifecycle,
                    match_revision,head_event_seq,writer_epoch) VALUES (:m,:t,:d,:a,:b,'NOT_STARTED',0,0,0)'''),
                    {'m': match, 't': scope, 'd': division, 'a': a, 'b': b})
                db.execute(text('''INSERT INTO group_pairs(generation_id,group_id,tournament_id,division_id,match_id,team_a_id,team_b_id,pair_index)
                    VALUES (:gen,:id,:t,:d,:m,:a,:b,:i)'''),
                    {'gen': gen, 'id': id, 't': scope, 'd': division, 'm': match, 'a': a, 'b': b, 'i': index})
                unit.record_change(scope, 'Match', match, 0, 'GROUP_GENERATED')
            db.execute(text('''UPDATE competition_groups SET current_generation_id=:gen,
                generation_revision=generation_revision+1,row_revision=row_revision+1 WHERE id=:id'''), {'gen': gen, 'id': id})
            return _view(db, scope, division, id)
        return self._execute(principal, scope, division, id, command, 'GENERATE', apply)

    @staticmethod
    def _order_source(db, scope, division, id, command):
        row = _view(db, scope, division, id)
        if row.row_revision != command.expected_revision or row.generation_revision != command.expected_generation_revision:
            raise TournamentFailure('REVISION_CONFLICT')
        if not row.current_generation_id or not row.pairs:
            raise TournamentFailure('DEPENDENCY_LOCKED')
        fingerprint = sha256(_json(row.model_dump(mode='json')).encode()).hexdigest()
        return row, fingerprint

    def preview_order(self, principal, scope, division, id, command):
        with self.sessions.begin() as db:
            self.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
            row, fingerprint = self._order_source(db, scope, division, id, command)
            status, ids, steps, exhausted = search_order(row.pairs, command.seed, command.search_budget)
            return GroupOrderPreview(group_id=id, group_revision=row.row_revision, generation_revision=row.generation_revision,
                source_fingerprint=fingerprint, status=status, ordered_match_ids=ids, steps=steps,
                exhausted_states=exhausted, seed=command.seed, search_budget=command.search_budget,
                locked_match_ids=_locked(db, id))

    def apply_order(self, principal, scope, division, id, command):
        def apply(db, unit):
            row, fingerprint = self._order_source(db, scope, division, id, command)
            if fingerprint != command.source_fingerprint:
                raise TournamentFailure('IMPACT_PREVIEW_STALE')
            if _locked(db, id):
                raise TournamentFailure('DEPENDENCY_LOCKED')
            # Application verifies the entire permutation/constraint independently of search.
            if not verify_order(row.pairs, command.ordered_match_ids):
                raise TournamentFailure('VALIDATION_FAILED', 422)
            rev = db.execute(text('SELECT coalesce(max(order_revision),0)+1 FROM group_orders WHERE group_id=:id'), {'id': id}).scalar_one()
            db.execute(text('''INSERT INTO group_orders(id,group_id,generation_id,order_revision,source_group_revision,
                seed,search_budget,ordered_match_ids) VALUES (:oid,:id,:gen,:rev,:gr,:seed,:budget,CAST(:ids AS jsonb))'''),
                {'oid': uuid4(), 'id': id, 'gen': row.current_generation_id, 'rev': rev, 'gr': row.row_revision,
                 'seed': command.seed, 'budget': command.search_budget, 'ids': _json(command.ordered_match_ids)})
            db.execute(text('UPDATE competition_groups SET row_revision=row_revision+1 WHERE id=:id'), {'id': id})
            return _view(db, scope, division, id)
        return self._execute(principal, scope, division, id, command, 'ORDER', apply)
