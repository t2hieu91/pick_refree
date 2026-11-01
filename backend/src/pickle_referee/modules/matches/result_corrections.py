"""Policy B: correct the finished source and quarantine protected descendants."""
from uuid import uuid4
from sqlalchemy import text
from pickle_referee.scoring.engine import ScoringEngine, ScoringContext, ScoringError
from pickle_referee.shared.persistence.transactions import mutation, LockRef
from pickle_referee.modules.competitions.result_projection import affected, project
from .result_impacts import ResultImpactService
from .result_models import ResultReview
from .application import MatchFailure, MAX_COUNTER, digest, json_value


class ResultCorrectionService(ResultImpactService):
    def apply(self, principal, match_id, command):
        with self.sessions.begin() as db:
            match=self.authorize(db,principal,match_id);scope=match['tournament_id'];targets=affected(db,match)
        fingerprint=digest({'operation':'APPLY_RESULT_CORRECTION','match':match_id,'command':command.model_dump(mode='json')})
        with mutation(self.sessions,[scope],[LockRef('match',id) for id in targets[2]]) as unit:
            db=unit.session;match=self.authorize(db,principal,match_id)
            receipt=db.execute(text('SELECT * FROM result_command_receipts WHERE actor_id=:a AND command_id=:c'),{'a':principal.actor_id,'c':command.command_id}).mappings().one_or_none()
            if receipt:
                if receipt['request_hash']!=fingerprint:raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                return ResultReview.model_validate(receipt['response'])
            preview=db.execute(text('SELECT * FROM result_impact_previews WHERE id=:id AND match_id=:m AND actor_id=:a'),{'id':command.preview_id,'m':match_id,'a':principal.actor_id}).mappings().one_or_none()
            if not preview:raise MatchFailure('FORBIDDEN',403)
            if not command.review_confirmed:raise MatchFailure('VALIDATION_FAILED',422)
            if targets!=affected(db,match) or command.expected_revision!=match['match_revision'] or preview['fingerprint']!=command.impact_fingerprint or command.reason!=preview['proposal']['reason']:raise MatchFailure('IMPACT_PREVIEW_STALE')
            if digest(self.dependencies(db,match,targets))!=digest(preview['dependencies']):raise MatchFailure('IMPACT_PREVIEW_STALE')
            before,checkpoint,frozen=self.source(db,match);state=preview['proposal']['full_state']
            try:state=ScoringEngine(ScoringContext.from_dict(frozen['context'])).validate_state(state).to_dict()
            except (ScoringError,KeyError,ValueError,TypeError):raise MatchFailure('VALIDATION_FAILED',422) from None
            if state['execution']['lifecycle']!='FINISHED':raise MatchFailure('INVALID_TRANSITION')
            old=db.execute(text('SELECT * FROM offline_grants WHERE id=:id'),{'id':checkpoint['grant_id']}).mappings().one()
            if max(match['writer_epoch'],match['head_event_seq'],match['match_revision'],old['manifest_revision'])>=MAX_COUNTER:raise MatchFailure('VALIDATION_FAILED',422)
            self.proposed_result(db,match,command.preview_id,state)
            previous_epoch=match['writer_epoch'];manifest_id=uuid4();grant_id=uuid4()
            db.execute(text('''INSERT INTO execution_manifests(id,tournament_id,match_id,manifest_revision,frozen_input)
                VALUES(:id,:t,:m,:v,CAST(:frozen AS jsonb))'''),{'id':manifest_id,'t':scope,'m':match_id,'v':old['manifest_revision']+1,'frozen':json_value(frozen)})
            db.execute(text('UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE match_id=:m AND revoked_at IS NULL'),{'m':match_id})
            match=db.execute(text('''UPDATE matches SET writer_epoch=writer_epoch+1,head_event_seq=head_event_seq+1,match_revision=match_revision+1
                WHERE id=:m RETURNING *'''),{'m':match_id}).mappings().one()
            # A terminal reference has matching epoch/snapshot but no write power.
            # Retain original issuance/expiry; never renew authority or reserve anew.
            grant=db.execute(text('''INSERT INTO offline_grants(id,tournament_id,match_id,recovery_generation,manifest_id,manifest_revision,
                writer_epoch,actor_id,device_id,capability,court_id,issued_at,expires_at,revoked_at)
                SELECT :id,tournament_id,match_id,(SELECT recovery_generation FROM server_state WHERE singleton=1),:f,manifest_revision+1,:e,actor_id,device_id,capability,court_id,
                    issued_at,expires_at,clock_timestamp() FROM offline_grants WHERE id=:old RETURNING *'''),
                {'id':grant_id,'f':manifest_id,'e':match['writer_epoch'],'old':old['id']}).mappings().one()
            db.execute(text('UPDATE writer_ownership SET writer_epoch=:e,manifest_id=:f WHERE match_id=:m'),{'e':match['writer_epoch'],'f':manifest_id,'m':match_id})
            self.matches._barrier(db,match,grant,'RESULT_CORRECTION_APPLIED',{'preview_id':str(command.preview_id),'previous_result_id':str(before.result_id),'result_id':str(command.preview_id)})
            self.matches.save_checkpoint(db,match,grant,state,frozen['ruleset_version'])
            project(unit,match,targets)
            after=self.view(db,match)
            db.execute(text('''INSERT INTO result_corrections(preview_id,tournament_id,match_id,actor_id,previous_result_id,result_id,previous_epoch,writer_epoch,impact)
                VALUES(:id,:t,:m,:a,:old,:id,:e,:new,CAST(:impact AS jsonb))'''),
                {'id':command.preview_id,'t':scope,'m':match_id,'a':principal.actor_id,'old':before.result_id,'e':previous_epoch,'new':match['writer_epoch'],'impact':json_value(preview['impact'])})
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                VALUES(:id,:t,:a,'RESULT_CORRECTION_APPLIED',:why,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
                {'id':uuid4(),'t':scope,'a':principal.actor_id,'why':command.reason,'before':before.model_dump_json(),'after':json_value({'result':after.model_dump(mode='json'),'impact':preview['impact'],'evidence_source':preview['proposal']['evidence_source']})})
            unit.record_change(scope,'MatchResult',after.result_id,after.result_version,'CORRECTED')
            unit.record_change(scope,'Match',match_id,match['match_revision'],'RESULT_CORRECTION_APPLIED')
            db.execute(text('INSERT INTO result_command_receipts(actor_id,command_id,request_hash,response) VALUES(:a,:c,:h,CAST(:body AS jsonb))'),{'a':principal.actor_id,'c':command.command_id,'h':fingerprint,'body':after.model_dump_json()})
            return after
