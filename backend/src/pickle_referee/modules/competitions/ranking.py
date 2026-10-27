"""Versioned machine projections and append-only, source-bound Admin decisions."""
from hashlib import sha256
from uuid import uuid4
from sqlalchemy import text
from pickle_referee.shared.persistence.transactions import mutation
from pickle_referee.modules.registrations.application import _parent
from pickle_referee.modules.tournaments.application import TournamentFailure, _json
from .models import GroupStandingsView
from .standings import provisional_standings, with_decision, standing_head, latest_decision, decision_view


def _persist_projection(unit, scope, division, base):
    db = unit.session
    head = standing_head(db, base.group_id)
    if head and head['source_fingerprint'] == base.source_fingerprint:
        return head
    revision = head['standing_revision']+1 if head else 1
    id = uuid4()
    document = base.model_copy(update={'standing_revision': revision, 'stored_standing_revision': revision,
        'qualification_ready': base.completeness == 'COMPLETE' and base.rank_status == 'CURRENT'})
    db.execute(text('''INSERT INTO group_standing_versions(id,tournament_id,division_id,group_id,
        standing_revision,policy_version,source_fingerprint,document)
        VALUES (:id,:t,:d,:g,:rev,:policy,:source,CAST(:doc AS jsonb))'''),
        {'id': id, 't': scope, 'd': division, 'g': base.group_id, 'rev': revision,
         'policy': base.policy_version, 'source': base.source_fingerprint, 'doc': document.model_dump_json()})
    db.execute(text('''INSERT INTO group_standing_heads(group_id,standing_id) VALUES (:g,:id)
        ON CONFLICT(group_id) DO UPDATE SET standing_id=excluded.standing_id'''), {'g': base.group_id, 'id': id})
    unit.record_change(scope, 'StandingProjection', base.group_id, revision, 'REFRESH')
    return standing_head(db, base.group_id)


def execute_standing(service, principal, scope, division, group_id, command, *, decide=False):
    from .application import _view
    operation = 'DECIDE_STANDING' if decide else 'REFRESH_STANDING'
    with mutation(service.sessions, [scope]) as unit:
        db = unit.session
        service.auth.authorize(db, principal, scope, division=division, capability='MANAGE')
        fingerprint = sha256(_json({'t': scope, 'd': division, 'g': group_id, 'operation': operation,
                                   'command': command.model_dump(mode='json')}).encode()).hexdigest()
        key = int.from_bytes(sha256(f'competition:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8], 'big', signed=True)
        db.execute(text('SELECT pg_advisory_xact_lock(:key)'), {'key': key})
        receipt = db.execute(text('''SELECT request_hash,response FROM competition_command_receipts
            WHERE actor_id=:a AND command_id=:c'''), {'a': principal.actor_id, 'c': command.command_id}).mappings().one_or_none()
        if receipt:
            if receipt['request_hash'] != fingerprint:
                raise TournamentFailure('IDEMPOTENCY_KEY_REUSED')
            return GroupStandingsView.model_validate(receipt['response'])
        _parent(db, scope, division)
        group = _view(db, scope, division, group_id)
        base = provisional_standings(db, group)
        before = with_decision(db, base)
        if group.row_revision != command.expected_revision or before.stored_standing_revision != command.expected_standing_revision:
            raise TournamentFailure('REVISION_CONFLICT')
        if base.source_fingerprint != command.source_fingerprint:
            raise TournamentFailure('IMPACT_PREVIEW_STALE')
        if base.policy_version is None:
            raise TournamentFailure('POLICY_NOT_CONFIGURED')
        if decide:
            head, old = standing_head(db, group_id), latest_decision(db, group_id)
            revision = old['decision_revision'] if old else 0
            if command.expected_decision_revision != revision:
                raise TournamentFailure('REVISION_CONFLICT')
            if head is None or head['source_fingerprint'] != base.source_fingerprint:
                raise TournamentFailure('IMPACT_PREVIEW_STALE')
            if base.completeness != 'COMPLETE' or (base.rank_status != 'TIE_UNRESOLVED' and before.rank_status != 'NEEDS_REVIEW'):
                raise TournamentFailure('DEPENDENCY_LOCKED')
            ordered = command.ordered_team_ids
            rows = {row.team_id: row for row in base.rows}
            if len(ordered) != len(rows) or set(ordered) != set(rows) or len(set(ordered)) != len(ordered):
                raise TournamentFailure('VALIDATION_FAILED', 422)
            if any(rows[a].wins < rows[b].wins for a, b in zip(ordered, ordered[1:])):
                raise TournamentFailure('VALIDATION_FAILED', 422)
            id = uuid4()
            db.execute(text('''INSERT INTO group_standing_decisions(id,tournament_id,division_id,group_id,
                decision_revision,standing_id,source_standing_revision,source_fingerprint,policy_version,
                ordered_team_ids,actor_id,reason)
                VALUES (:id,:t,:d,:g,:rev,:standing,:sr,:source,:policy,CAST(:ids AS jsonb),:actor,:reason)'''),
                {'id': id, 't': scope, 'd': division, 'g': group_id, 'rev': revision+1, 'standing': head['id'],
                 'sr': head['standing_revision'], 'source': base.source_fingerprint, 'policy': base.policy_version,
                 'ids': _json(ordered), 'actor': principal.actor_id, 'reason': command.reason})
            unit.record_change(scope, 'StandingDecision', id, revision+1, 'DECIDE')
        else:
            _persist_projection(unit, scope, division, base)
        result = with_decision(db, base)
        db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
            VALUES (:id,:t,:actor,:op,:reason,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
            {'id': uuid4(), 't': scope, 'actor': principal.actor_id, 'op': 'Group.'+operation,
             'reason': command.reason, 'before': before.model_dump_json(), 'after': result.model_dump_json()})
        db.execute(text('''INSERT INTO competition_command_receipts(actor_id,command_id,tournament_id,request_hash,response)
            VALUES (:a,:c,:t,:h,CAST(:r AS jsonb))'''),
            {'a': principal.actor_id, 'c': command.command_id, 't': scope, 'h': fingerprint, 'r': result.model_dump_json()})
        return result


def decision_history(db, base, after, limit):
    latest = latest_decision(db, base.group_id)
    head = standing_head(db, base.group_id)
    rows = db.execute(text('''SELECT * FROM group_standing_decisions WHERE group_id=:g
        AND decision_revision>:after ORDER BY decision_revision LIMIT :limit'''),
        {'g': base.group_id, 'after': after, 'limit': limit}).mappings()
    return tuple(decision_view(row, 'SUPERSEDED' if latest and row['id'] != latest['id'] else
        'CURRENT' if head and row['standing_id'] == head['id'] and row['source_fingerprint'] == base.source_fingerprint else 'NEEDS_REVIEW') for row in rows)
