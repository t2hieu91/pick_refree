"""Official-source resolution with immutable provenance and protected targets."""
from hashlib import sha256
from uuid import UUID, uuid4
from sqlalchemy import text
from pickle_referee.modules.tournaments.application import TournamentFailure, _json
from .bracket_models import BracketSourceDependency, BracketOverrideDecision
from .standings import provisional_standings, with_decision


def _hash(value):
    return sha256(_json(value).encode()).hexdigest()


def resolution_head(db, bracket):
    return db.execute(text('''SELECT v.* FROM bracket_resolution_heads h JOIN bracket_resolution_versions v
        ON v.id=h.resolution_id WHERE h.bracket_id=:b'''), {'b': bracket}).mappings().one_or_none()


def protected(db, match, *, include_manual=True):
    row = db.execute(text('''SELECT m.*,EXISTS(SELECT 1 FROM execution_manifests f WHERE f.match_id=m.id)
        OR EXISTS(SELECT 1 FROM match_result_versions r WHERE r.match_id=m.id) AS has_history
        FROM matches m WHERE id=:m'''), {'m': match}).mappings().one()
    execution = bool(row['lifecycle'] != 'NOT_STARTED' or row['writer_epoch'] or row['head_event_seq'] or row['has_history'])
    if execution or not include_manual:
        return execution
    from .management import locked
    return locked(db, match)


def _eligible_team(db, scope, division, id):
    return db.execute(text('''SELECT r.row_revision FROM team_registrations r
        JOIN players a ON a.id=r.player1_id JOIN players b ON b.id=r.player2_id
        WHERE r.tournament_id=:t AND r.division_id=:d AND r.id=:id AND r.archived_at IS NULL
          AND a.archived_at IS NULL AND b.archived_at IS NULL'''), {'t': scope, 'd': division, 'id': id}).scalar_one_or_none()


def _rank(db, bracket, source):
    from .application import _view
    group = _view(db, bracket.tournament_id, bracket.division_id, source.payload.group_id)
    standing = with_decision(db, provisional_standings(db, group))
    document = standing.model_dump(mode='json')
    deps = []
    coherent = not db.execute(text('''SELECT 1 FROM group_pairs p JOIN matches m ON m.id=p.match_id
        WHERE p.generation_id=:g AND (m.lifecycle<>'FINISHED' OR m.team_a_id IS DISTINCT FROM p.team_a_id
            OR m.team_b_id IS DISTINCT FROM p.team_b_id)
        LIMIT 1'''), {'g': group.current_generation_id}).first()
    if standing.standing_revision is not None:
        deps.append(BracketSourceDependency(entity_type='GROUP_STANDING', entity_id=group.id, revision=standing.standing_revision))
    if standing.manual_decision:
        deps.append(BracketSourceDependency(entity_type='STANDING_DECISION', entity_id=standing.manual_decision.id,
                                           revision=standing.manual_decision.decision_revision))
    row = next((r for r in standing.rows if r.rank == source.payload.rank), None)
    team = row.team_id if standing.qualification_ready and coherent and row and source.policy_version == standing.policy_version else None
    return team, document | {'matches_coherent': coherent}, deps, 'CURRENT' if team else 'UNRESOLVED'


def _winner(db, bracket, source, parent_states):
    id = source.payload.source_match_id
    match = db.execute(text('''SELECT * FROM matches WHERE tournament_id=:t AND division_id=:d AND id=:m'''),
        {'t': bracket.tournament_id, 'd': bracket.division_id, 'm': id}).mappings().one_or_none()
    if match is None:
        return None, {'match': str(id), 'missing': True}, [], 'BLOCKED'
    current = db.execute(text('''SELECT * FROM match_result_versions WHERE match_id=:m AND is_current AND status='CONFIRMED' ''') , {'m': id}).mappings().one_or_none()
    latest = db.execute(text('SELECT id,result_version,status FROM match_result_versions WHERE match_id=:m ORDER BY result_version DESC LIMIT 1'), {'m': id}).mappings().one_or_none()
    parents = parent_states.get(id)
    document = {'match': dict(match), 'current_result': dict(current) if current else None,
                'latest_result': dict(latest) if latest else None,
                'parent_sources': [{'fingerprint': s['fingerprint'], 'state': s['state']} for s in parents] if parents else None}
    if parents and any(s['state'] != 'CURRENT' for s in parents):
        return None, document, [], 'BLOCKED'
    if (not current or not latest or current['id'] != latest['id'] or match['lifecycle'] != 'FINISHED'
            or current['winning_team_id'] not in (match['team_a_id'], match['team_b_id'])):
        return None, document, [], 'UNRESOLVED'
    deps = [BracketSourceDependency(entity_type='MATCH_RESULT', entity_id=id, revision=current['result_version'])]
    if parents:
        for slot in parents:
            deps.extend(slot['deps'])
    if source.type == 'WINNER_OF_MATCH':
        team = current['winning_team_id']
    else:
        # No loser inference for unapproved exception/cancellation policies.
        return None, document, deps, 'UNRESOLVED'
    return team, document, deps, 'CURRENT'


def observe(db, bracket, *, unit=None):
    from .management import state as management_state
    management = management_state(db, bracket.id)
    head = resolution_head(db, bracket.id)
    stored = head['document']['slots'] if head else {}
    revision = head['resolution_revision'] if head else 0
    states, parent_states, observed, documents = {}, {}, {}, {}
    reserved = []
    for match in bracket.matches:
        frontier = 'F' if match.round_key == 'F' else 'SF'
        frozen = protected(db, match.match_id)
        for slot in (match.slot_a, match.slot_b):
            decision = management['slots'].get(str(slot.slot_id))
            team = slot.effective_team_id if frozen else UUID(decision['team_id']) if decision else None
            if team:
                reserved.append((frontier, slot.slot_id, team))
    for match in bracket.matches:
        locked = protected(db, match.match_id)
        slots = []
        for slot in (match.slot_a, match.slot_b):
            source = slot.source
            if source.type == 'GROUP_RANK':
                team, document, deps, status = _rank(db, bracket, source)
            elif source.type in ('WINNER_OF_MATCH', 'LOSER_OF_MATCH'):
                team, document, deps, status = _winner(db, bracket, source, parent_states)
            else:
                team, document, deps, status = None, {'unsupported_source': source.model_dump(mode='json')}, [], 'BLOCKED'
            if team:
                team_revision = _eligible_team(db, bracket.tournament_id, bracket.division_id, team)
                if team_revision is None:
                    team, status = None, 'BLOCKED'
                else:
                    deps.append(BracketSourceDependency(entity_type='TEAM_REGISTRATION', entity_id=team, revision=team_revision))
            deps = tuple({(d.entity_type, d.entity_id, d.revision): d for d in deps}.values())
            frontier = 'F' if match.round_key == 'F' else 'SF'
            if (team and str(slot.slot_id) not in management['slots']
                    and any(f == frontier and id != slot.slot_id and candidate == team for f, id, candidate in reserved)):
                team, status = None, 'BLOCKED'
            document = {'automatic_source': source.model_dump(mode='json'), 'input': document,
                        'team_id': team, 'status': status, 'dependencies': [d.model_dump(mode='json') for d in deps]}
            fingerprint = _hash(document)
            old = stored.get(str(slot.slot_id))
            actual = slot.effective_team_id
            automatic_team = team
            automatic_deps = deps
            override = management['slots'].get(str(slot.slot_id))
            if override:
                selected = UUID(override['team_id'])
                ready = (override['automatic_source_fingerprint'] == fingerprint
                         and _eligible_team(db, bracket.tournament_id, bracket.division_id, selected) == override['team_revision'])
                team, status = selected, 'CURRENT' if ready else 'NEEDS_REVIEW'
                deps = tuple(BracketSourceDependency.model_validate(d) for d in override['dependencies']) + (
                    BracketSourceDependency(entity_type='TEAM_REGISTRATION', entity_id=selected, revision=override['team_revision']),
                    BracketSourceDependency(entity_type='BRACKET_DECISION', entity_id=override['decision_id'], revision=override['decision_revision']))
                old = {'team_id': override['team_id'], 'fingerprint': override['automatic_source_fingerprint'],
                       'dependencies': [d.model_dump(mode='json') for d in deps]}
            current = bool(actual and old and old.get('team_id') == str(actual) and old['fingerprint'] == fingerprint and status == 'CURRENT' and team == actual)
            state = 'CURRENT' if current else 'NEEDS_REVIEW' if actual else 'BLOCKED' if status == 'BLOCKED' else 'UNRESOLVED'
            slots.append({'slot': slot, 'team': team, 'fingerprint': fingerprint, 'deps': deps,
                          'state': state, 'old': old, 'document': document, 'raw_status': status, 'actual': actual,
                          'override': override, 'automatic_team': automatic_team, 'automatic_deps': automatic_deps})
        if slots[0]['team'] and slots[0]['team'] == slots[1]['team']:
            for state in slots:
                state['team'], state['raw_status'], state['state'] = None, 'BLOCKED', 'BLOCKED'
                state['document']['duplicate_participant'] = True
                state['fingerprint'] = _hash(state['document'])
        if unit:
            unit.require_lock('match', match.match_id)
            for state in slots:
                if not locked and not (state['override'] and state['raw_status'] != 'CURRENT'):
                    state['actual'] = state['team'] if state['raw_status'] == 'CURRENT' else None
                    state['state'] = 'CURRENT' if state['actual'] else state['raw_status']
                    if not state['override']:
                        state['old'] = {'team_id': str(state['actual']) if state['actual'] else None,
                            'fingerprint': state['fingerprint'], 'dependencies': [d.model_dump(mode='json') for d in state['deps']]}
                elif state['state'] != 'CURRENT':
                    state['state'] = 'NEEDS_REVIEW' if state['actual'] else 'BLOCKED'
            a, b = slots[0]['actual'], slots[1]['actual']
            if not locked and (a != match.slot_a.effective_team_id or b != match.slot_b.effective_team_id):
                rev = db.execute(text('''UPDATE matches SET team_a_id=:a,team_b_id=:b,match_revision=match_revision+1
                    WHERE id=:m RETURNING match_revision'''), {'a': a, 'b': b, 'm': match.match_id}).scalar_one()
                unit.record_change(bracket.tournament_id, 'Match', match.match_id, rev, 'BRACKET_SOURCE_RESOLVED')
        parent_states[match.match_id] = slots
        for state in slots:
            slot, old = state['slot'], state['old']
            states[str(slot.slot_id)] = state
            observed[str(slot.slot_id)] = state['document']
            documents[str(slot.slot_id)] = {'team_id': str(state['actual']) if state['actual'] else None,
                'fingerprint': old['fingerprint'] if old else state['fingerprint'],
                'dependencies': old.get('dependencies', []) if old else [], 'state': state['state'],
                'observed_fingerprint': state['fingerprint'], 'observed_source': state['document']}
    targets = [{'id': m.match_id, 'revision': db.execute(text('SELECT match_revision FROM matches WHERE id=:m'), {'m': m.match_id}).scalar_one(),
                'protected': protected(db, m.match_id)} for m in bracket.matches]
    return states, _hash({'sources': observed, 'targets': targets}), documents, revision


def decorate(db, bracket):
    from .management import locked
    states, fingerprint, _, revision = observe(db, bracket)
    matches = []
    for match in bracket.matches:
        slots = []
        for slot in (match.slot_a, match.slot_b):
            state = states[str(slot.slot_id)]
            old = state['old']
            slots.append(slot.model_copy(update={'candidate_team_id': state['team'], 'resolution_state': state['state'],
                'resolution_revision': revision, 'resolved_source_fingerprint': old['fingerprint'] if old else None,
                'observed_source_fingerprint': state['fingerprint'],
                'source_dependencies': tuple(BracketSourceDependency.model_validate(d) for d in old.get('dependencies', [])) if old else (),
                'override_decision': BracketOverrideDecision.model_validate(state['override']) if state['override'] else None,
                'resolution_reason': None if state['state'] == 'CURRENT' else 'SOURCE_NOT_CURRENT_OR_TARGET_PROTECTED'}))
        matches.append(match.model_copy(update={'slot_a': slots[0], 'slot_b': slots[1],
                                               'management_locked': locked(db, match.match_id),
                                               'execution_protected': protected(db, match.match_id, include_manual=False)}))
    return bracket.model_copy(update={'matches': tuple(matches), 'source_fingerprint': fingerprint, 'resolution_revision': revision})


def apply_resolution(unit, bracket, command):
    db = unit.session
    _, fingerprint, _, revision = observe(db, bracket)
    if bracket.row_revision != command.expected_revision:
        raise TournamentFailure('REVISION_CONFLICT')
    if fingerprint != command.source_fingerprint:
        raise TournamentFailure('IMPACT_PREVIEW_STALE')
    persist_resolution(unit, bracket)


def persist_resolution(unit, bracket):
    db = unit.session
    _, after_fingerprint, document, revision = observe(db, bracket, unit=unit)
    id = uuid4()
    db.execute(text('''INSERT INTO bracket_resolution_versions(id,bracket_id,resolution_revision,source_fingerprint,document)
        VALUES (:id,:b,:r,:fp,CAST(:doc AS jsonb))'''), {'id': id, 'b': bracket.id, 'r': revision+1,
        'fp': after_fingerprint, 'doc': _json({'slots': document})})
    db.execute(text('''INSERT INTO bracket_resolution_heads(bracket_id,resolution_id) VALUES (:b,:id)
        ON CONFLICT(bracket_id) DO UPDATE SET resolution_id=excluded.resolution_id'''), {'b': bracket.id, 'id': id})
    db.execute(text('UPDATE competition_brackets SET row_revision=row_revision+1 WHERE id=:b'), {'b': bracket.id})
    unit.record_change(bracket.tournament_id, 'BracketResolution', id, revision+1, 'RESOLVE')


def require_match_sources(db, match_id):
    found = db.execute(text('''SELECT b.id,b.tournament_id,b.division_id FROM bracket_matches bm
        JOIN competition_brackets b ON b.id=bm.bracket_id WHERE bm.match_id=:m'''), {'m': match_id}).mappings().one_or_none()
    if found:
        from .bracket_store import view
        bracket = view(db, found['tournament_id'], found['division_id'], found['id'])
        match = next(m for m in bracket.matches if m.match_id == match_id)
        if any(s.resolution_state != 'CURRENT' or s.effective_team_id is None for s in (match.slot_a, match.slot_b)):
            raise TournamentFailure('DEPENDENCY_LOCKED')
        return {'bracket_id': str(bracket.id), 'bracket_revision': bracket.row_revision,
                'resolution_revision': bracket.resolution_revision,
                'slots': [s.model_dump(mode='json') for s in (match.slot_a, match.slot_b)]}
    return None
