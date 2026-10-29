"""Explicit source-bound manual decisions and per-match management locks."""
from copy import deepcopy
from datetime import timezone
from uuid import UUID, uuid4
from sqlalchemy import text
from pickle_referee.modules.tournaments.application import TournamentFailure, _json
from .bracket_models import BracketChangePreview


def head(db, bracket_id):
    return db.execute(text('''SELECT v.* FROM bracket_management_heads h JOIN bracket_management_versions v
        ON v.id=h.decision_id WHERE h.bracket_id=:b'''), {'b': bracket_id}).mappings().one_or_none()


def state(db, bracket_id):
    value = head(db, bracket_id)
    return deepcopy(value['document']) if value else {'slots': {}, 'locks': []}


def locked(db, match_id):
    return bool(db.execute(text('''SELECT 1 FROM bracket_matches m JOIN bracket_management_heads h
        ON h.bracket_id=m.bracket_id JOIN bracket_management_versions v ON v.id=h.decision_id
        WHERE m.match_id=:m AND v.document->'locks' ? CAST(:m AS text)'''), {'m': match_id}).first())


def preview(db, bracket, command):
    from .resolution import observe, protected, _eligible_team, _hash
    if command.expected_revision != bracket.row_revision:
        raise TournamentFailure('REVISION_CONFLICT')
    values, source_fp, _, _ = observe(db, bracket)
    current = state(db, bracket.id)
    slots = {s.slot_id: (m, s) for m in bracket.matches for s in (m.slot_a, m.slot_b)}
    targets = [command.slot_id] if command.slot_id else []
    if command.other_slot_id:
        targets.append(command.other_slot_id)
    if any(id not in slots for id in targets):
        raise TournamentFailure('FORBIDDEN', 403)
    matches = {slots[id][0].match_id for id in targets}
    if command.match_id:
        if command.match_id not in {m.match_id for m in bracket.matches}:
            raise TournamentFailure('FORBIDDEN', 403)
        matches.add(command.match_id)
    for id in matches:
        if protected(db, id, include_manual=False) or (command.operation != 'UNLOCK' and str(id) in current['locks']):
            raise TournamentFailure('DEPENDENCY_LOCKED')
    proposed = {str(id): v['actual'] or (v['team'] if v['raw_status'] == 'CURRENT' else None) for id, v in
                ((UUID(key), value) for key, value in values.items())}
    changes = {}
    if command.operation == 'ASSIGN':
        changes[command.slot_id] = command.team_id
    elif command.operation == 'SWAP':
        a, b = (proposed[str(id)] for id in targets)
        if not a or not b or a == b:
            raise TournamentFailure('DEPENDENCY_LOCKED')
        changes = {targets[0]: b, targets[1]: a}
    elif command.operation == 'REBASE':
        old = current['slots'].get(str(command.slot_id))
        if old is None:
            raise TournamentFailure('DEPENDENCY_LOCKED')
        changes[command.slot_id] = UUID(old['team_id'])
    elif command.operation == 'REMOVE':
        if str(command.slot_id) not in current['slots']:
            raise TournamentFailure('DEPENDENCY_LOCKED')
        proposed[str(command.slot_id)] = values[str(command.slot_id)]['automatic_team']
    for id, team in changes.items():
        if _eligible_team(db, bracket.tournament_id, bracket.division_id, team) is None:
            raise TournamentFailure('FORBIDDEN', 403)
        proposed[str(id)] = team
    warnings = []
    by_round = {}
    for match in bracket.matches:
        teams = [proposed[str(s.slot_id)] for s in (match.slot_a, match.slot_b)]
        seen = by_round.setdefault(match.round_key if match.round_key == 'F' else 'SF', set())
        for team in teams:
            if team and team in seen:
                raise TournamentFailure('VALIDATION_FAILED', 422)
            if team:
                seen.add(team)
        if match.round_key != 'F' and all(teams):
            groups = db.execute(text('SELECT group_id FROM group_memberships WHERE division_id=:d AND team_id IN (:a,:b)'),
                                {'d': bracket.division_id, 'a': teams[0], 'b': teams[1]}).scalars().all()
            if len(groups) == 2 and groups[0] == groups[1]:
                warnings.append('SAME_GROUP_BEFORE_FINAL')
    body = command.model_dump(mode='json', exclude={'command_id', 'impact_fingerprint'})
    impact = _hash({'bracket': bracket.model_dump(mode='json'), 'management': current, 'sources': source_fp,
                    'command': body, 'proposed': proposed})
    result = BracketChangePreview(bracket_id=bracket.id, expected_revision=bracket.row_revision,
        impact_fingerprint=impact, affected_slot_ids=tuple(targets), affected_match_ids=tuple(sorted(matches)),
        warnings=tuple(sorted(set(warnings))), proposed_team_ids=proposed)
    return result, changes, values, current


def apply(unit, bracket, command, actor):
    from .resolution import _eligible_team, persist_resolution
    db = unit.session
    impact, changes, values, document = preview(db, bracket, command)
    if impact.impact_fingerprint != command.impact_fingerprint:
        raise TournamentFailure('IMPACT_PREVIEW_STALE')
    for id in impact.affected_match_ids:
        unit.require_lock('match', id)
    id = uuid4()
    old = head(db, bracket.id)
    revision = old['management_revision']+1 if old else 1
    now = db.execute(text('SELECT clock_timestamp()')).scalar_one().astimezone(timezone.utc).isoformat()
    for slot_id, team in changes.items():
        value = values[str(slot_id)]
        document['slots'][str(slot_id)] = {'decision_id': str(id), 'actor_id': str(actor), 'reason': command.reason,
            'decided_at': now, 'team_id': str(team), 'decision_revision': revision,
            'team_revision': _eligible_team(db, bracket.tournament_id, bracket.division_id, team),
            'automatic_source_fingerprint': value['fingerprint'],
            'dependencies': [d.model_dump(mode='json') for d in value['automatic_deps']]}
    if command.operation == 'REMOVE':
        del document['slots'][str(command.slot_id)]
    if command.operation == 'LOCK':
        document['locks'] = sorted(set(document['locks']) | {str(command.match_id)})
    if command.operation == 'UNLOCK':
        document['locks'] = [m for m in document['locks'] if m != str(command.match_id)]
    db.execute(text('''INSERT INTO bracket_management_versions(id,bracket_id,management_revision,actor_id,reason,document)
        VALUES(:id,:b,:r,:a,:reason,CAST(:doc AS jsonb))'''),
        {'id': id, 'b': bracket.id, 'r': revision, 'a': actor, 'reason': command.reason, 'doc': _json(document)})
    db.execute(text('''INSERT INTO bracket_management_heads(bracket_id,decision_id) VALUES(:b,:id)
        ON CONFLICT(bracket_id) DO UPDATE SET decision_id=excluded.decision_id'''), {'b': bracket.id, 'id': id})
    persist_resolution(unit, bracket)
    unit.record_change(bracket.tournament_id, 'BracketManagement', id, revision, command.operation)
