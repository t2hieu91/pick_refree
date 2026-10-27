"""Scoped draft validation only; no match creation, resolution or BYE progression."""
from collections import defaultdict
from heapq import heappop, heappush
from sqlalchemy import text
from pickle_referee.modules.tournaments.application import _json
from .bracket_models import BracketDiagnostic, BracketStructurePreview
from .standings import POLICY_VERSION


def validate_structure(db, scope, division, command):
    diagnostics = []

    def note(code, severity='ERROR', match=None, slot=None):
        diagnostics.append(BracketDiagnostic(code=code, severity=severity, match_id=match, slot_id=slot))

    nodes = {node.match_id: node for node in command.matches}
    if len(nodes) != len(command.matches):
        note('DUPLICATE_MATCH_ID')
    slots = set()
    edges = {id: set() for id in nodes}
    occurrences = defaultdict(list)
    for node in command.matches:
        for slot in (node.slot_a, node.slot_b):
            if slot.slot_id in slots:
                note('DUPLICATE_SLOT_ID', match=node.match_id, slot=slot.slot_id)
            slots.add(slot.slot_id)
            source = slot.source
            identity = _json({'type': source.type, 'payload': source.payload.model_dump(mode='json')})
            occurrences[identity].append((node.match_id, slot.slot_id))
            expected_dependency = None
            if source.type == 'DIRECT_TEAM':
                id = source.payload.team_id
                found = db.execute(text('''SELECT r.row_revision FROM team_registrations r
                    JOIN players a ON a.id=r.player1_id JOIN players b ON b.id=r.player2_id
                    WHERE r.tournament_id=:t AND r.division_id=:d AND r.id=:id AND r.archived_at IS NULL
                      AND a.archived_at IS NULL AND b.archived_at IS NULL'''), {'t': scope, 'd': division, 'id': id}).first()
                if not found:
                    note('SOURCE_OUTSIDE_SCOPE_OR_INELIGIBLE', match=node.match_id, slot=slot.slot_id)
                expected_dependency = ('TEAM_REGISTRATION', id)
            elif source.type == 'GROUP_RANK':
                id = source.payload.group_id
                found = db.execute(text('''SELECT count(m.team_id) AS members FROM competition_groups g
                    LEFT JOIN group_memberships m ON m.group_id=g.id
                    WHERE g.tournament_id=:t AND g.division_id=:d AND g.id=:id GROUP BY g.id'''),
                    {'t': scope, 'd': division, 'id': id}).scalar_one_or_none()
                if found is None:
                    note('SOURCE_OUTSIDE_SCOPE_OR_INELIGIBLE', match=node.match_id, slot=slot.slot_id)
                elif source.payload.rank > found:
                    note('RANK_OUT_OF_RANGE', match=node.match_id, slot=slot.slot_id)
                if source.policy_version != POLICY_VERSION:
                    note('RANK_POLICY_UNBOUND', 'UNRESOLVED', node.match_id, slot.slot_id)
                expected_dependency = ('GROUP_STANDING', id)
                note('DYNAMIC_SOURCE_NOT_RESOLVED', 'UNRESOLVED', node.match_id, slot.slot_id)
            elif source.type in ('WINNER_OF_MATCH', 'LOSER_OF_MATCH'):
                id = source.payload.source_match_id
                if id in nodes:
                    edges[id].add(node.match_id)
                    if id == node.match_id:
                        note('SELF_REFERENCE', match=node.match_id, slot=slot.slot_id)
                    note('FUTURE_RESULT_NOT_AVAILABLE', 'UNRESOLVED', node.match_id, slot.slot_id)
                elif not db.execute(text('SELECT 1 FROM matches WHERE tournament_id=:t AND division_id=:d AND id=:id'),
                                    {'t': scope, 'd': division, 'id': id}).first():
                    note('SOURCE_OUTSIDE_SCOPE_OR_INELIGIBLE', match=node.match_id, slot=slot.slot_id)
                expected_dependency = ('MATCH_RESULT', id)
                note('DYNAMIC_SOURCE_NOT_RESOLVED', 'UNRESOLVED', node.match_id, slot.slot_id)
            elif source.type == 'BYE':
                note('BYE_POLICY_NOT_APPROVED', 'UNRESOLVED', node.match_id, slot.slot_id)
            else:
                note('SELECTION_POLICY_NOT_APPROVED', 'UNRESOLVED', node.match_id, slot.slot_id)
                for id in source.payload.input_ids:
                    found = any(db.execute(text(f'''SELECT 1 FROM {table}
                        WHERE tournament_id=:t AND division_id=:d AND id=:id'''),
                        {'t': scope, 'd': division, 'id': id}).first()
                        for table in ('team_registrations', 'competition_groups', 'matches'))
                    if not found:
                        note('SOURCE_OUTSIDE_SCOPE_OR_INELIGIBLE', match=node.match_id, slot=slot.slot_id)
            if expected_dependency and not any((d.entity_type, d.entity_id) == expected_dependency for d in source.source_dependencies):
                note('SOURCE_VERSION_UNBOUND', 'UNRESOLVED', node.match_id, slot.slot_id)
            seen_dependencies = set()
            for dependency in source.source_dependencies:
                key = (dependency.entity_type, dependency.entity_id)
                if key in seen_dependencies:
                    note('DUPLICATE_DEPENDENCY', match=node.match_id, slot=slot.slot_id)
                seen_dependencies.add(key)
                if dependency.entity_type == 'TEAM_REGISTRATION':
                    query = '''SELECT row_revision FROM team_registrations WHERE tournament_id=:t AND division_id=:d AND id=:id'''
                elif dependency.entity_type == 'GROUP_STANDING':
                    query = '''SELECT v.standing_revision FROM group_standing_heads h
                        JOIN group_standing_versions v ON v.id=h.standing_id
                        WHERE v.tournament_id=:t AND v.division_id=:d AND v.group_id=:id'''
                elif dependency.entity_type == 'STANDING_DECISION':
                    query = '''SELECT decision_revision FROM group_standing_decisions
                        WHERE tournament_id=:t AND division_id=:d AND id=:id'''
                else:
                    query = '''SELECT r.result_version FROM match_result_versions r
                        WHERE r.tournament_id=:t AND r.division_id=:d AND r.match_id=:id AND r.is_current
                        AND r.status='CONFIRMED' AND NOT EXISTS(SELECT 1 FROM match_result_versions n
                          WHERE n.match_id=r.match_id AND n.result_version>r.result_version)'''
                version = db.execute(text(query), {'t': scope, 'd': division, 'id': dependency.entity_id}).scalar_one_or_none()
                if version is None or version != dependency.revision:
                    note('SOURCE_VERSION_NOT_CURRENT', 'UNRESOLVED', node.match_id, slot.slot_id)
    indegree = {id: 0 for id in nodes}
    for successors in edges.values():
        for id in successors:
            indegree[id] += 1
    ready = []
    for id, count in indegree.items():
        if count == 0:
            heappush(ready, id)
    ordered = []
    while ready:
        id = heappop(ready)
        ordered.append(id)
        for successor in sorted(edges[id]):
            indegree[successor] -= 1
            if indegree[successor] == 0:
                heappush(ready, successor)
    if len(ordered) != len(nodes):
        note('CYCLE')

    def reaches(start, target):
        pending, seen = list(edges[start]), set()
        while pending:
            current = pending.pop()
            if current == target:
                return True
            if current not in seen:
                seen.add(current)
                pending.extend(edges[current])
        return False

    for same_source in occurrences.values():
        for index, (a, slot_a) in enumerate(same_source):
            for b, slot_b in same_source[index+1:]:
                if a == b or nodes[a].round_key == nodes[b].round_key or not (reaches(a, b) or reaches(b, a)):
                    note('DUPLICATE_COMPETING_SOURCE', match=b, slot=slot_b)
                else:
                    note('SOURCE_REUSED_ON_PATH', 'WARNING', b, slot_b)
    note('TEMPLATE_NOT_APPROVED', 'UNRESOLVED')
    return BracketStructurePreview(bracket_id=command.bracket_id,
        structural_status='INVALID' if any(d.severity == 'ERROR' for d in diagnostics) else 'VALID',
        topological_order=tuple(ordered), diagnostics=tuple(diagnostics))
