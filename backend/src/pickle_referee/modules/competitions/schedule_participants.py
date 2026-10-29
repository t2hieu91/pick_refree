"""Conservative participant sets from current identities and approved bracket DAGs."""
from hashlib import sha256
from sqlalchemy import text
from pickle_referee.modules.tournaments.application import _json
from .bracket_store import view as bracket_view, TEMPLATE_VERSION
from .standings import POLICY_VERSION
from .schedule_models import ScheduleParticipants


def participants(db, match, cache=None):
    cache = cache if cache is not None else {}
    scope, division, match_id = match['tournament_id'], match['division_id'], match['id']
    binding = db.execute(text('SELECT bracket_id FROM bracket_matches WHERE match_id=:m'), {'m': match_id}).scalar_one_or_none()
    source = {'match': dict(match)}
    if binding:
        if binding not in cache:
            cache[binding] = bracket_view(db, scope, division, binding)
        bracket = cache[binding]
        nodes = {m.match_id: m for m in bracket.matches}
        source['slots'] = [s.model_dump(mode='json') for s in (nodes[match_id].slot_a, nodes[match_id].slot_b)]
        memo = {}

        def resolve(id, path):
            if id in path or id not in nodes:
                return set(), set(), False, False
            if id in memo:
                return memo[id]
            results = [slot(s, path | {id}) for s in (nodes[id].slot_a, nodes[id].slot_b)]
            known = set().union(*(r[0] for r in results))
            candidates = set().union(*(r[1] for r in results))
            result = (known, candidates, all(r[2] for r in results) and len(known) == 2,
                      all(r[3] for r in results) and len(candidates) >= 2)
            memo[id] = result
            return result

        def slot(value, path):
            if value.resolution_state == 'CURRENT' and value.effective_team_id:
                return {value.effective_team_id}, {value.effective_team_id}, True, True
            item = value.source
            candidates = {value.effective_team_id} if value.effective_team_id else set()
            if item.type == 'GROUP_RANK' and item.policy_version == POLICY_VERSION:
                candidates.update(db.execute(text('''SELECT m.team_id FROM group_memberships m
                    JOIN competition_groups g ON g.id=m.group_id
                    WHERE g.id=:g AND g.tournament_id=:t AND g.division_id=:d'''),
                    {'g': item.payload.group_id, 't': scope, 'd': division}).scalars())
                covered = bool(candidates)
            elif item.type == 'WINNER_OF_MATCH' and item.policy_version == TEMPLATE_VERSION:
                parent = resolve(item.payload.source_match_id, path)
                candidates.update(parent[1])
                covered = parent[3]
            else:
                return set(), candidates, False, False
            return set(), candidates, False, covered

        known, candidates, complete, covered = resolve(match_id, set())
    else:
        known = {id for id in (match['team_a_id'], match['team_b_id']) if id}
        candidates, complete = set(known), len(known) == 2
        covered = complete
    registration = []
    candidate_players, known_players, eligible = set(), set(), set()
    for team in sorted(candidates):
        row = db.execute(text('''SELECT r.id,r.row_revision,r.player1_id,r.player2_id,r.archived_at,
            a.archived_at AS player1_archived,b.archived_at AS player2_archived
            FROM team_registrations r JOIN players a ON a.id=r.player1_id JOIN players b ON b.id=r.player2_id
            WHERE r.id=:id AND r.tournament_id=:t AND r.division_id=:d'''), {'id': team, 't': scope, 'd': division}).mappings().one_or_none()
        registration.append(dict(row) if row else {'id': team, 'missing': True})
        if row and not any(row[key] for key in ('archived_at', 'player1_archived', 'player2_archived')):
            eligible.add(team)
            candidate_players.update((row['player1_id'], row['player2_id']))
            if team in known:
                known_players.update((row['player1_id'], row['player2_id']))
    complete = complete and known <= eligible and len(known_players) == 4
    source['registrations'] = registration
    # Unknown sources without any eligible candidate cannot be advertised as checked.
    status = 'KNOWN' if complete else 'CANDIDATES' if covered and eligible else 'UNKNOWN'
    return ScheduleParticipants(team_ids=tuple(sorted(known & eligible)), player_ids=tuple(sorted(known_players)),
        candidate_team_ids=tuple(sorted(eligible)), candidate_player_ids=tuple(sorted(candidate_players)),
        completeness=status, source_fingerprint=sha256(_json(source).encode()).hexdigest())
