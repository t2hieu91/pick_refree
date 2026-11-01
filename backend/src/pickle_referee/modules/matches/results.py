"""Submission is evidence; only a scoped Web Admin makes it official."""
from hashlib import sha256
from uuid import uuid4
from sqlalchemy import text
from pickle_referee.shared.persistence.transactions import mutation, LockRef
from .application import MatchService, MatchFailure, digest, json_value, MAX_COUNTER
from .result_models import ResultReview, ResultRecord
from .forced_models import HandoverEvidence


class ResultService:
    def __init__(self, auth):
        self.auth,self.sessions,self.matches=auth,auth.sessions,MatchService(auth)

    def authorize(self, db, principal, match_id):
        match=self.matches.read_match(db,principal,match_id)
        if principal.client!='WEB':raise MatchFailure('FORBIDDEN',403)
        self.auth.authorize(db,principal,match['tournament_id'],division=match['division_id'],match=match_id,capability='MANAGE')
        return match

    def view(self, db, match):
        sub=db.execute(text('''SELECT s.*,v.result_version FROM match_submissions s JOIN match_result_versions v ON v.id=s.result_id
            WHERE s.match_id=:m ORDER BY v.result_version DESC LIMIT 1'''),{'m':match['id']}).mappings().one_or_none()
        if not sub:return None
        result=db.execute(text('SELECT * FROM match_result_versions WHERE match_id=:m ORDER BY result_version DESC LIMIT 1'),{'m':match['id']}).mappings().one()
        return ResultReview(match_id=match['id'],match_revision=match['match_revision'],submission_event_id=sub['event_id'],
            submission_result_version=sub['result_version'],result_id=result['id'],result_version=result['result_version'],status=result['status'],
            game_scores=result['game_scores'],winning_team_id=result['winning_team_id'],winning_side='A' if result['winning_team_id']==match['team_a_id'] else 'B',confirmed_event_seq=sub['confirmed_event_seq'])

    def get(self, principal, match_id):
        with self.sessions.begin() as db:return self.view(db,self.authorize(db,principal,match_id))

    def history(self, principal, match_id, after, limit):
        with self.sessions.begin() as db:
            self.authorize(db,principal,match_id)
            rows=db.execute(text('''SELECT v.*,CASE WHEN r.result_id IS NOT NULL THEN 'CORRECTION'
                WHEN c.result_id IS NOT NULL THEN 'CONFIRMATION' ELSE 'SUBMISSION' END AS source,
                coalesce(ur.username,uc.username,us.username) AS actor_name,coalesce(p.proposal->>'reason',c.reason) AS reason,
                p.proposal->>'evidence_source' AS evidence_source,coalesce(r.applied_at,c.confirmed_at,s.submitted_at) AS recorded_at
                FROM match_result_versions v LEFT JOIN result_corrections r ON r.result_id=v.id
                LEFT JOIN result_impact_previews p ON p.id=r.preview_id LEFT JOIN result_confirmations c ON c.result_id=v.id
                LEFT JOIN match_submissions s ON s.result_id=v.id LEFT JOIN auth_users ur ON ur.id=r.actor_id
                LEFT JOIN auth_users uc ON uc.id=c.actor_id LEFT JOIN auth_users us ON us.id=s.actor_id
                WHERE v.match_id=:m AND v.result_version>:after ORDER BY v.result_version LIMIT :limit'''),{'m':match_id,'after':after,'limit':limit}).mappings()
            return tuple(ResultRecord(**{k:r[k] for k in ResultRecord.model_fields}) for r in rows)

    def evidence(self, principal, match_id, after, limit):
        with self.sessions.begin() as db:
            self.authorize(db,principal,match_id)
            return tuple(HandoverEvidence(**dict(r)) for r in db.execute(text('''SELECT id,original_body,fingerprint,processing_status FROM candidate_evidence
                WHERE match_id=:m AND processing_status IN ('REVIEW_REQUIRED','REJECTED') AND (CAST(:after AS uuid) IS NULL OR id>:after)
                ORDER BY id LIMIT :limit'''),{'m':match_id,'after':after,'limit':limit}).mappings())

    def confirm(self, principal, match_id, command):
        from pickle_referee.modules.competitions.result_projection import affected, project
        with self.sessions.begin() as db:
            match=self.authorize(db,principal,match_id);scope=match['tournament_id'];targets=affected(db,match)
        fingerprint=digest({'operation':'CONFIRM_RESULT','match_id':match_id,'command':command.model_dump(mode='json')})
        with mutation(self.sessions,[scope],[LockRef('match',id) for id in targets[2]]) as unit:
            db=unit.session;match=self.authorize(db,principal,match_id)
            key=int.from_bytes(sha256(f'result:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8],'big',signed=True)
            db.execute(text('SELECT pg_advisory_xact_lock(:key)'),{'key':key})
            receipt=db.execute(text('SELECT * FROM result_command_receipts WHERE actor_id=:a AND command_id=:c'),{'a':principal.actor_id,'c':command.command_id}).mappings().one_or_none()
            if receipt:
                if receipt['request_hash']!=fingerprint:raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                return ResultReview.model_validate(receipt['response'])
            if affected(db,match)!=targets:raise MatchFailure('REVISION_CONFLICT')
            before=self.view(db,match)
            if not before or before.status not in ('SUBMITTED','AWAITING_APPROVAL') or match['lifecycle']!='FINISHED':raise MatchFailure('INVALID_TRANSITION')
            if not command.review_confirmed:raise MatchFailure('VALIDATION_FAILED',422)
            if command.expected_revision!=match['match_revision'] or command.expected_result_version!=before.result_version or command.submission_event_id!=before.submission_event_id:raise MatchFailure('REVISION_CONFLICT')
            if db.execute(text('SELECT 1 FROM match_result_versions WHERE match_id=:m AND is_current'),{'m':match_id}).first():raise MatchFailure('INVALID_TRANSITION')
            id=uuid4();version=before.result_version+1
            if max(version,match['match_revision']+1,match['head_event_seq']+1)>MAX_COUNTER:raise MatchFailure('VALIDATION_FAILED',422)
            db.execute(text('''INSERT INTO match_result_versions(id,tournament_id,division_id,match_id,result_version,status,is_current,winning_team_id,game_scores)
                VALUES(:id,:t,:d,:m,:v,'CONFIRMED',true,:winner,CAST(:scores AS jsonb))'''),
                {'id':id,'t':scope,'d':match['division_id'],'m':match_id,'v':version,'winner':before.winning_team_id,'scores':json_value([g.model_dump(mode='json') for g in before.game_scores])})
            db.execute(text('''INSERT INTO result_confirmations(result_id,submission_event_id,tournament_id,match_id,actor_id,reason)
                VALUES(:id,:s,:t,:m,:a,:why)'''),{'id':id,'s':before.submission_event_id,'t':scope,'m':match_id,'a':principal.actor_id,'why':command.reason})
            checkpoint=db.execute(text('SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match_id,'r':match['match_revision']}).mappings().one()
            grant=db.execute(text('SELECT * FROM offline_grants WHERE match_id=:m AND writer_epoch=:e'),{'m':match_id,'e':match['writer_epoch']}).mappings().one()
            match=db.execute(text('UPDATE matches SET match_revision=match_revision+1,head_event_seq=head_event_seq+1 WHERE id=:m RETURNING *'),{'m':match_id}).mappings().one()
            self.matches._barrier(db,match,grant,'RESULT_CONFIRMED',{'result_id':str(id),'result_version':version,'submission_event_id':str(before.submission_event_id)})
            self.matches.save_checkpoint(db,match,grant,checkpoint['full_state'],checkpoint['ruleset_version'])
            project(unit,match,targets)
            after=self.view(db,match)
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                VALUES(:id,:t,:a,'CONFIRM_RESULT',:why,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
                {'id':uuid4(),'t':scope,'a':principal.actor_id,'why':command.reason,'before':before.model_dump_json(),'after':after.model_dump_json()})
            unit.record_change(scope,'MatchResult',id,version,'CONFIRMED')
            unit.record_change(scope,'Match',match_id,match['match_revision'],'RESULT_CONFIRMED')
            db.execute(text('INSERT INTO result_command_receipts(actor_id,command_id,request_hash,response) VALUES(:a,:c,:h,CAST(:body AS jsonb))'),
                {'a':principal.actor_id,'c':command.command_id,'h':fingerprint,'body':after.model_dump_json()})
            return after
