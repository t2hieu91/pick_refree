"""Official results recompute existing projections inside their committing unit."""
from sqlalchemy import text
from .application import _view as group_view
from .standings import provisional_standings
from .ranking import _persist_projection
from .bracket_store import structure_view
from .resolution import persist_resolution


def affected(db, match):
    groups=set(db.execute(text('''SELECT g.id FROM competition_groups g JOIN group_pairs p
        ON p.generation_id=g.current_generation_id WHERE p.match_id=:m'''),{'m':match['id']}).scalars())
    slots=db.execute(text('''SELECT bm.bracket_id,bm.match_id,s.automatic_source FROM bracket_matches bm
        JOIN competition_brackets b ON b.id=bm.bracket_id JOIN bracket_slots s ON s.match_id=bm.match_id
        WHERE b.tournament_id=:t AND b.division_id=:d'''),{'t':match['tournament_id'],'d':match['division_id']}).mappings().all()
    brackets=set();matches={match['id']};group_ids={str(g) for g in groups}
    while True:
        before=len(brackets)
        match_ids={str(m) for m in matches}
        for slot in slots:
            source=slot['automatic_source']['payload']
            if slot['match_id'] in matches or source.get('group_id') in group_ids or source.get('source_match_id') in match_ids:
                brackets.add(slot['bracket_id'])
        matches.update(s['match_id'] for s in slots if s['bracket_id'] in brackets)
        if len(brackets)==before:break
    return groups,brackets,matches


def project(unit, match, targets):
    db=unit.session;scope=match['tournament_id'];division=match['division_id']
    groups,brackets,matches=targets
    for id in matches:unit.require_lock('match',id)
    for id in sorted(groups,key=str):
        base=provisional_standings(db,group_view(db,scope,division,id))
        _persist_projection(unit,scope,division,base)
    for id in sorted(brackets,key=str):
        # Existing resolver retains protected participants and records review,
        # invalidates stale manual overrides, and never invents a tie-break.
        persist_resolution(unit,structure_view(db,scope,division,id))
