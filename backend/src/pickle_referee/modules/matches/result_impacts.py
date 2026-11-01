"""Correction preview simulates projections in a rolled-back savepoint."""
from uuid import uuid4
from sqlalchemy import text
from pickle_referee.scoring.engine import ScoringContext, ScoringEngine, ScoringError
from pickle_referee.shared.persistence.transactions import mutation, Mutation, LockRef
from pickle_referee.modules.competitions.result_projection import affected, project
from pickle_referee.modules.competitions.application import _view as group_view
from pickle_referee.modules.competitions.standings import provisional_standings, with_decision
from pickle_referee.modules.competitions.bracket_store import view as bracket_view
from pickle_referee.modules.competitions.resolution import protected
from pickle_referee.modules.competitions.management import locked
from .application import MatchFailure, digest, json_value, MAX_COUNTER
from .results import ResultService
from .result_impact_models import ResultImpactPreview, ResultImpactContext


class ResultImpactService(ResultService):
    @staticmethod
    def team_name(db, id):
        if not id:return None
        return db.execute(text('''SELECT a.display_name||' / '||b.display_name FROM team_registrations t
            JOIN players a ON a.id=t.player1_id JOIN players b ON b.id=t.player2_id WHERE t.id=:id'''),{'id':id}).scalar_one_or_none()
    def source(self, db, match):
        review=self.view(db,match)
        if not review or review.status not in ('SUBMITTED','AWAITING_APPROVAL','CONFIRMED') or match['lifecycle']!='FINISHED':raise MatchFailure('INVALID_TRANSITION')
        checkpoint=db.execute(text('SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match['id'],'r':match['match_revision']}).mappings().one()
        frozen=db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:f'),{'f':checkpoint['manifest_id']}).scalar_one()
        return review,checkpoint,frozen

    def context(self, principal, match_id):
        with self.sessions.begin() as db:
            match=self.authorize(db,principal,match_id);_,checkpoint,frozen=self.source(db,match)
            generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
            return ResultImpactContext(full_state=checkpoint['full_state'],frozen_input=frozen,prepared_head={
                'recovery_generation':generation,'match_id':match_id,'writer_epoch':match['writer_epoch'],'event_seq':match['head_event_seq'],'match_revision':match['match_revision']})

    def dependencies(self, db, match, targets):
        groups,brackets,matches=targets;scope=match['tournament_id'];division=match['division_id']
        group_docs=[with_decision(db,provisional_standings(db,group_view(db,scope,division,id))).model_dump(mode='json') for id in sorted(groups,key=str)]
        bracket_docs=[bracket_view(db,scope,division,id).model_dump(mode='json') for id in sorted(brackets,key=str)]
        def rows(sql):return [dict(r) for r in db.execute(text(sql),{'ids':list(matches)}).mappings()]
        return {'generation':str(db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()),
            'source':self.view(db,match).model_dump(mode='json'),'groups':group_docs,'brackets':bracket_docs,
            'matches':rows('SELECT * FROM matches WHERE id=ANY(:ids) ORDER BY id'),
            'ownership':rows('SELECT * FROM writer_ownership WHERE match_id=ANY(:ids) ORDER BY match_id'),
            'schedule':rows('SELECT * FROM schedule_entries WHERE match_id=ANY(:ids) ORDER BY match_id'),
            'assignments':rows('SELECT * FROM referee_assignments WHERE match_id=ANY(:ids) ORDER BY id'),
            'result_versions':rows('SELECT * FROM match_result_versions WHERE match_id=ANY(:ids) ORDER BY match_id,result_version'),
            'reservations':rows('SELECT * FROM execution_reservations WHERE match_id=ANY(:ids) AND released_at IS NULL ORDER BY id'),
            'handover_requests':rows('SELECT r.*,e.action,e.request_revision FROM normal_handover_requests r JOIN LATERAL (SELECT action,request_revision FROM normal_handover_events WHERE request_id=r.id ORDER BY request_revision DESC LIMIT 1) e ON true WHERE r.match_id=ANY(:ids) ORDER BY r.id'),
            'forced_requests':rows('SELECT r.*,e.action,e.request_revision FROM forced_handover_requests r JOIN LATERAL (SELECT action,request_revision FROM forced_handover_events WHERE request_id=r.id ORDER BY request_revision DESC LIMIT 1) e ON true WHERE r.match_id=ANY(:ids) ORDER BY r.id'),
            'evidence':rows('SELECT match_id,count(*) AS count FROM candidate_evidence WHERE match_id=ANY(:ids) GROUP BY match_id ORDER BY match_id')}

    @staticmethod
    def proposed_result(db, match, id, state):
        current=db.execute(text('SELECT max(result_version) FROM match_result_versions WHERE match_id=:m'),{'m':match['id']}).scalar_one()
        if current>=MAX_COUNTER:raise MatchFailure('VALIDATION_FAILED',422)
        db.execute(text('UPDATE match_result_versions SET is_current=false WHERE match_id=:m AND is_current'),{'m':match['id']})
        db.execute(text('''INSERT INTO match_result_versions(id,tournament_id,division_id,match_id,result_version,status,is_current,winning_team_id,game_scores)
            VALUES(:id,:t,:d,:m,:v,'CONFIRMED',true,:winner,CAST(:scores AS jsonb))'''),
            {'id':id,'t':match['tournament_id'],'d':match['division_id'],'m':match['id'],'v':current+1,'winner':state['winner_team_id'],'scores':json_value(state['execution']['game_scores'])})

    def preview(self, principal, match_id, command):
        with self.sessions.begin() as db:
            match=self.authorize(db,principal,match_id);scope=match['tournament_id'];targets=affected(db,match)
        locks=[LockRef('match',id) for id in targets[2]]
        request_hash=digest({'match':match_id,'command':command.model_dump(mode='json')})
        with mutation(self.sessions,[scope],locks) as unit:
            db=unit.session;match=self.authorize(db,principal,match_id)
            old=db.execute(text('SELECT * FROM result_impact_previews WHERE actor_id=:a AND command_id=:c'),{'a':principal.actor_id,'c':command.command_id}).mappings().one_or_none()
            if old:
                if old['request_hash']!=request_hash:raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                return ResultImpactPreview.model_validate(old['impact'])
            if targets!=affected(db,match):raise MatchFailure('REVISION_CONFLICT')
            review,checkpoint,frozen=self.source(db,match)
            if command.expected_revision!=match['match_revision'] or command.expected_result_version!=review.result_version:raise MatchFailure('REVISION_CONFLICT')
            if len(command.evidence_source.strip())<3:raise MatchFailure('VALIDATION_FAILED',422)
            try:after=ScoringEngine(ScoringContext.from_dict(frozen['context'])).validate_state(command.full_state).to_dict()
            except (ScoringError,KeyError,TypeError,ValueError):raise MatchFailure('VALIDATION_FAILED',422) from None
            if after['execution']['lifecycle']!='FINISHED':raise MatchFailure('INVALID_TRANSITION')
            before=self.dependencies(db,match,targets);id=uuid4()
            with db.begin_nested() as simulation:
                self.proposed_result(db,match,id,after)
                shadow=Mutation(db,(scope,),tuple(locks));project(shadow,match,targets)
                projected=self.dependencies(db,match,targets)
                simulation.rollback()
            old_matches={str(m['id']):m for m in before['matches']};new_matches={str(m['id']):m for m in projected['matches']}
            targets_view=[]
            for target in sorted(targets[2]-{match_id},key=str):
                row=old_matches[str(target)];new=new_matches[str(target)]
                ownership=next((o for o in before['ownership'] if o['match_id']==target),None)
                results=[r for r in before['result_versions'] if r['match_id']==target]
                slots=[m for b in projected['brackets'] for m in b['matches'] if m['match_id']==str(target)]
                override=any(m[s].get('override_decision') for m in slots for s in ('slot_a','slot_b'))
                category='DISPUTE' if (ownership and ownership['state']=='HANDOVER_REVIEW') or (results and results[-1]['status']=='CORRECTION_REQUIRED') else 'FINISHED' if row['lifecycle']=='FINISHED' else 'IN_PROGRESS' if row['lifecycle']!='NOT_STARTED' else 'CHECKED_OUT' if row['writer_epoch'] else 'LOCKED' if locked(db,target) else 'OVERRIDE_REVIEW' if override else 'UNLOCKED'
                targets_view.append({'match_id':str(target),'classification':category,'protected':protected(db,target),
                    'before_teams':[str(row[k]) if row[k] else None for k in ('team_a_id','team_b_id')],
                    'after_teams':[str(new[k]) if new[k] else None for k in ('team_a_id','team_b_id')],
                    'before_names':[self.team_name(db,row[k]) for k in ('team_a_id','team_b_id')],
                    'after_names':[self.team_name(db,new[k]) for k in ('team_a_id','team_b_id')],
                    'schedule_recheck':True,'assignment_recheck':True})
            token=digest({'dependencies':before,'proposal':after,'reason':command.reason,'source':command.evidence_source})
            impact=ResultImpactPreview(id=id,match_id=match_id,fingerprint=token,ready_to_apply=True,before_state=checkpoint['full_state'],after_state=after,
                groups=tuple({'before':a,'after':b,'name':db.execute(text('SELECT name FROM competition_groups WHERE id=:id'),{'id':a['group_id']}).scalar_one(),
                    'rows':[{'name':self.team_name(db,r['team_id']),'wins_before':r['wins'],'wins_after':next(n['wins'] for n in b['rows'] if n['team_id']==r['team_id']),
                             'rank_before':r['rank'],'rank_after':next(n['rank'] for n in b['rows'] if n['team_id']==r['team_id'])} for r in a['rows']]}
                    for a,b in zip(before['groups'],projected['groups'])),targets=tuple(targets_view),
                evidence_source=command.evidence_source,reason=command.reason,warnings=('POLICY_B_PROTECTED_BRANCH_REVIEW',) if any(t['protected'] for t in targets_view) else ())
            proposal=command.model_dump(mode='json');proposal['full_state']=after
            db.execute(text('''INSERT INTO result_impact_previews(id,tournament_id,match_id,actor_id,command_id,request_hash,dependencies,proposal,impact,fingerprint)
                VALUES(:id,:t,:m,:a,:c,:h,CAST(:deps AS jsonb),CAST(:proposal AS jsonb),CAST(:impact AS jsonb),:token)'''),
                {'id':id,'t':scope,'m':match_id,'a':principal.actor_id,'c':command.command_id,'h':request_hash,'deps':json_value(before),'proposal':json_value(proposal),'impact':impact.model_dump_json(),'token':token})
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,after_value)
                VALUES(:id,:t,:a,'RESULT_IMPACT_PREVIEW',:why,CAST(:body AS jsonb))'''),{'id':uuid4(),'t':scope,'a':principal.actor_id,'why':command.reason,'body':impact.model_dump_json()})
            return impact
