"""Official-result facts and the human-approved wins-only ranking policy."""
from hashlib import sha256
from itertools import groupby
from uuid import UUID
from sqlalchemy import text
from pickle_referee.shared.contracts.models import GameScore
from pickle_referee.modules.tournaments.application import _json
from .models import GroupStandingsView, GroupStandingRow, GroupResultSource, StandingDecisionView

POLICY_VERSION = 'WINS_DESC_ADMIN_TIES_V1'


def provisional_standings(db, group):
    records = db.execute(text('''SELECT p.match_id,p.team_a_id,p.team_b_id,
        r.id AS current_result_id,r.result_version AS current_result_version,r.winning_team_id,r.game_scores,
        latest.id AS latest_result_id,latest.result_version AS latest_result_version,latest.status AS latest_status
        FROM group_pairs p
        LEFT JOIN match_result_versions r ON r.match_id=p.match_id AND r.is_current AND r.status='CONFIRMED'
        LEFT JOIN LATERAL (SELECT id,result_version,status FROM match_result_versions v WHERE v.match_id=p.match_id
            ORDER BY result_version DESC LIMIT 1) latest ON true
        WHERE p.generation_id=:g ORDER BY p.pair_index'''), {'g': group.current_generation_id}).mappings().all()
    facts = {id: dict(confirmed_matches=0, wins=0, losses=0, points_for=0, points_against=0) for id in group.team_ids}
    sources = []
    review = []
    count = 0
    for row in records:
        sources.append(GroupResultSource(**{key: row[key] for key in GroupResultSource.model_fields}))
        if row['latest_status'] == 'CORRECTION_REQUIRED' or (row['current_result_id'] and row['current_result_id'] != row['latest_result_id']):
            review.append(row['match_id'])
            continue
        if row['current_result_id'] is None:
            continue
        a, b = row['team_a_id'], row['team_b_id']
        if a not in facts or b not in facts or row['winning_team_id'] not in (a, b):
            raise RuntimeError('Official group result has inconsistent participants')
        scores = tuple(GameScore.model_validate(x) for x in row['game_scores'])
        if not scores:
            raise RuntimeError('Official group result has no game scores')
        winner = row['winning_team_id']
        for side, team in (('a', a), ('b', b)):
            facts[team]['confirmed_matches'] += 1
            facts[team]['wins' if team == winner else 'losses'] += 1
            facts[team]['points_for'] += sum(getattr(s, f'team_{side}_score') for s in scores)
            facts[team]['points_against'] += sum(getattr(s, f'team_{"b" if side == "a" else "a"}_score') for s in scores)
        count += 1
    policy = db.execute(text('SELECT document FROM ranking_policy_versions WHERE version=:v'), {'v': POLICY_VERSION}).scalar_one_or_none()
    source = {'group': group.model_dump(mode='json'), 'results': [dict(r) for r in records],
              'policy_version': POLICY_VERSION if policy else None, 'policy': policy}
    fingerprint = sha256(_json(source).encode()).hexdigest()
    expected = len(group.team_ids)*(len(group.team_ids)-1)//2
    complete = bool(group.current_generation_id and count == expected and not review)
    rows = []
    tied = False
    position = 1
    # ID ordering renders equal-win rows consistently; it never assigns their ranks.
    sorted_teams = sorted(facts, key=lambda team: (-facts[team]['wins'], team))
    for wins, bucket in groupby(sorted_teams, key=lambda team: facts[team]['wins']):
        teams = tuple(bucket)
        is_tie = len(teams) > 1
        tied |= is_tie
        tie_id = UUID(bytes=sha256(f'{fingerprint}:{wins}'.encode()).digest()[:16], version=4) if is_tie and complete and policy else None
        for team in teams:
            rows.append(GroupStandingRow(team_id=team, **facts[team],
                rank=position if complete and policy and not is_tie else None,
                rank_range_start=position if complete and policy else None,
                rank_range_end=position+len(teams)-1 if complete and policy else None, tie_group_id=tie_id))
        position += len(teams)
    return GroupStandingsView(group_id=group.id, group_revision=group.row_revision,
        generation_id=group.current_generation_id, source_fingerprint=fingerprint,
        policy_version=POLICY_VERSION if policy else None,
        rank_status=('POLICY_NOT_CONFIGURED' if not policy else 'INCOMPLETE' if not complete else 'TIE_UNRESOLVED' if tied else 'CURRENT'),
        completeness='COMPLETE' if complete else 'INCOMPLETE',
        expected_matches=expected, confirmed_matches=count, review_match_ids=tuple(review), result_sources=tuple(sources),
        rows=tuple(rows))


def standing_head(db, group_id):
    return db.execute(text('''SELECT v.* FROM group_standing_heads h
        JOIN group_standing_versions v ON v.id=h.standing_id WHERE h.group_id=:g'''), {'g': group_id}).mappings().one_or_none()


def latest_decision(db, group_id):
    return db.execute(text('''SELECT * FROM group_standing_decisions
        WHERE group_id=:g ORDER BY decision_revision DESC LIMIT 1'''), {'g': group_id}).mappings().one_or_none()


def decision_view(row, status):
    return StandingDecisionView(**{key: row[key] for key in StandingDecisionView.model_fields if key != 'status'}, status=status)


def with_decision(db, base):
    head = standing_head(db, base.group_id)
    decision = latest_decision(db, base.group_id)
    current = bool(head and head['source_fingerprint'] == base.source_fingerprint and head['policy_version'] == base.policy_version)
    changes = {'standing_revision': head['standing_revision'] if current else None,
               'stored_standing_revision': head['standing_revision'] if head else 0}
    if decision:
        valid = bool(current and decision['standing_id'] == head['id']
                     and decision['source_fingerprint'] == base.source_fingerprint and decision['policy_version'] == base.policy_version)
        changes['manual_decision'] = decision_view(decision, 'CURRENT' if valid else 'NEEDS_REVIEW')
        if valid and base.completeness == 'COMPLETE':
            by_id = {str(row.team_id): row for row in base.rows}
            changes['rows'] = tuple(by_id[str(id)].model_copy(update={'rank': index+1})
                                    for index, id in enumerate(decision['ordered_team_ids']))
            changes['rank_status'] = 'CURRENT'
        elif not valid:
            changes['rank_status'] = 'NEEDS_REVIEW'
    status = changes.get('rank_status', base.rank_status)
    changes['qualification_ready'] = bool(current and base.completeness == 'COMPLETE' and status == 'CURRENT')
    return base.model_copy(update=changes)
