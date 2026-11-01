"""Admin preview/approval plus voluntary online confirmation by the same owner."""
from uuid import uuid4
from sqlalchemy import text
from pickle_referee.scoring.engine import ScoringContext, ScoringEngine, ScoringError
from .application import MatchFailure, digest, json_value, _now, MAX_COUNTER
from .handovers import HandoverService, pending_handover, row, latest
from .forced_handovers import pending_forced
from .correction_models import CorrectionView, CorrectionPreview


class CorrectionService(HandoverService):
    barrier_kind = 'IN_MATCH_CORRECTION_APPLIED'
    workflow_kind = 'CORRECTION'

    def _read(self, db, principal, match_id, request_id=None, *, manage=False):
        match=super()._read(db,principal,match_id,request_id,manage=manage)
        if request_id:
            if not self.is_correction(db,request_id):raise MatchFailure('FORBIDDEN',403)
            if principal.client=='MOBILE' and not manage:
                r=row(db,match_id,request_id)
                if principal.actor_id!=r['owner_actor_id'] or principal.device_id!=r['owner_device_id']:raise MatchFailure('FORBIDDEN',403)
        return match

    @staticmethod
    def unsealed(db, match_id):
        if db.execute(text('SELECT lifecycle FROM matches WHERE id=:m'),{'m':match_id}).scalar_one() == 'FINISHED':
            raise MatchFailure('INVALID_TRANSITION')
        if db.execute(text('SELECT 1 FROM match_result_versions WHERE match_id=:m LIMIT 1'),{'m':match_id}).first() or db.execute(text("SELECT 1 FROM accepted_match_events WHERE match_id=:m AND event_type='SUBMIT_RESULT' LIMIT 1"),{'m':match_id}).first():
            raise MatchFailure('LOG_SEALED')

    def receipt_view(self, operation, response):
        return (CorrectionPreview if operation=='CORRECTION_PREVIEW' else CorrectionView).model_validate(response)

    def view(self, db, request):
        base=super().view(db,request)
        match=db.execute(text('SELECT * FROM matches WHERE id=:m'),{'m':request['match_id']}).mappings().one()
        checkpoint=db.execute(text('SELECT * FROM match_execution_checkpoints WHERE id=:id'),{'id':base.snapshot_id}).mappings().one() if base.snapshot_id else db.execute(text('SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match['id'],'r':match['match_revision']}).mappings().one()
        grant=db.execute(text('SELECT * FROM offline_grants WHERE id=:g'),{'g':request['grant_id']}).mappings().one()
        frozen=db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:f'),{'f':grant['manifest_id']}).scalar_one()
        approval=db.execute(text("SELECT document FROM normal_handover_events WHERE request_id=:r AND action='APPROVED'"),{'r':request['id']}).scalar_one_or_none()
        preview=db.execute(text('SELECT * FROM correction_previews WHERE id=:id'),{'id':approval['preview_id']}).mappings().one() if approval else None
        before=preview['before_state'] if preview else checkpoint['full_state']
        after=preview['after_state'] if preview else before
        return CorrectionView(**base.model_dump(exclude={'score_call'}),score_call=after['score_call'],before_state=before,full_state=after,
            frozen_input=frozen,preview_id=preview['id'] if preview else None,evidence_source=preview['source'] if preview else None)

    def list(self, principal, match_id):
        with self.sessions.begin() as db:
            self._read(db,principal,match_id)
            rows=db.execute(text('''SELECT r.* FROM normal_handover_requests r JOIN in_match_corrections c ON c.request_id=r.id
                WHERE r.match_id=:m ORDER BY requested_at DESC,r.id DESC LIMIT 100'''),{'m':match_id}).mappings()
            return tuple(self.view(db,r) for r in rows if principal.client=='WEB' or (principal.actor_id==r['owner_actor_id'] and principal.device_id==r['owner_device_id']))

    def request(self, principal, match_id, command):
        def apply(unit,match):
            db=unit.session;self.unsealed(db,match_id)
            if match['match_revision']!=command.expected_revision:raise MatchFailure('REVISION_CONFLICT')
            if pending_handover(db,match_id) or pending_forced(db,match_id) or db.execute(text("SELECT 1 FROM court_move_requests r WHERE r.match_id=:m AND (SELECT action FROM court_move_events e WHERE e.request_id=r.id ORDER BY request_revision DESC LIMIT 1)='REQUESTED'"),{'m':match_id}).first():raise MatchFailure('DEPENDENCY_LOCKED')
            owner=db.execute(text('SELECT * FROM writer_ownership WHERE match_id=:m'),{'m':match_id}).mappings().one_or_none()
            grant=db.execute(text('SELECT * FROM offline_grants WHERE match_id=:m AND writer_epoch=:e'),{'m':match_id,'e':match['writer_epoch']}).mappings().one_or_none()
            generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
            if not owner or owner['state']!='OWNED' or not grant or grant['revoked_at'] or grant['expires_at']<=_now(db) or grant['capability']!='EXECUTE_MATCH' or grant['recovery_generation']!=generation:raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            assignment=db.execute(text("SELECT a.*,r.user_id,r.active FROM referee_assignments a JOIN referees r ON r.id=a.referee_id WHERE a.match_id=:m AND a.status IN ('ACCEPTED','IN_PROGRESS') FOR SHARE OF a,r"),{'m':match_id}).mappings().one_or_none()
            checkpoint=db.execute(text('SELECT full_state FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match_id,'r':match['match_revision']}).scalar_one()
            if not assignment or not assignment['active'] or assignment['user_id']!=owner['actor_id'] or checkpoint is None:raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            id=uuid4()
            db.execute(text('''INSERT INTO normal_handover_requests(id,tournament_id,division_id,match_id,requested_by,reason,owner_actor_id,owner_device_id,
                old_assignment_id,old_referee_id,target_referee_id,target_actor_id,target_read_role_id,grant_id,writer_epoch,recovery_generation)
                VALUES(:id,:t,:d,:m,:a,:why,:old,:device,:assignment,:ref,:ref,:old,NULL,:g,:e,:generation)'''),
                {'id':id,'t':match['tournament_id'],'d':match['division_id'],'m':match_id,'a':principal.actor_id,'why':command.reason,'old':owner['actor_id'],'device':owner['device_id'],'assignment':assignment['id'],'ref':assignment['referee_id'],'g':grant['id'],'e':match['writer_epoch'],'generation':generation})
            db.execute(text('INSERT INTO in_match_corrections(request_id,tournament_id,match_id) VALUES(:id,:t,:m)'),{'id':id,'t':match['tournament_id'],'m':match_id})
            request=row(db,match_id,id);self._event(unit,request,principal.actor_id,'REQUESTED',command.reason,{})
            return self.view(db,request)
        return self._execute(principal,match_id,None,command,'CORRECTION_REQUEST',apply,manage=True)

    def prepare(self, principal, match_id, request_id, command):
        with self.sessions.begin() as db:self.unsealed(db,match_id)
        return super().prepare(principal,match_id,request_id,command)

    def owner_guard(self, db, match, request):
        self.unsealed(db,match['id'])
        owner=db.execute(text('SELECT * FROM writer_ownership WHERE match_id=:m'),{'m':match['id']}).mappings().one()
        grant=db.execute(text('SELECT * FROM offline_grants WHERE id=:id'),{'id':request['grant_id']}).mappings().one()
        generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
        if owner['state']!='OWNED' or owner['actor_id']!=request['owner_actor_id'] or owner['device_id']!=request['owner_device_id'] or owner['writer_epoch']!=request['writer_epoch'] or grant['revoked_at'] or grant['expires_at']<=_now(db) or generation!=request['recovery_generation']:raise MatchFailure('OWNERSHIP_REVOKED')
        return grant

    def preview(self, principal, match_id, request_id, command):
        def apply(unit,match):
            db=unit.session;r=row(db,match_id,request_id);event=latest(db,request_id);grant=self.owner_guard(db,match,r)
            if event['action']!='PREPARED' or command.expected_request_revision!=event['request_revision'] or command.expected_revision!=match['match_revision'] or not command.evidence_source.strip():raise MatchFailure('REVISION_CONFLICT')
            frozen=db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:id'),{'id':grant['manifest_id']}).scalar_one()
            before=db.execute(text('SELECT full_state FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match_id,'r':match['match_revision']}).scalar_one()
            try:after=ScoringEngine(ScoringContext.from_dict(frozen['context'])).validate_state(command.full_state).to_dict()
            except (ScoringError,ValueError,TypeError,KeyError):raise MatchFailure('VALIDATION_FAILED',422) from None
            if after['execution']['lifecycle'] == 'FINISHED':raise MatchFailure('INVALID_TRANSITION')
            fingerprint=digest({'head':dict(match),'request_revision':event['request_revision'],'source':command.evidence_source,'before':before,'after':after})
            id=uuid4()
            db.execute(text('''INSERT INTO correction_previews(id,request_id,actor_id,request_revision,match_revision,writer_epoch,recovery_generation,source,reason,before_state,after_state,fingerprint)
                VALUES(:id,:r,:a,:rv,:mv,:e,:g,:source,:why,CAST(:before AS jsonb),CAST(:after AS jsonb),:hash)'''),
                {'id':id,'r':request_id,'a':principal.actor_id,'rv':event['request_revision'],'mv':match['match_revision'],'e':match['writer_epoch'],'g':r['recovery_generation'],'source':command.evidence_source,'why':command.reason,'before':json_value(before),'after':json_value(after),'hash':fingerprint})
            db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value)
                VALUES(:id,:t,:a,'IN_MATCH_CORRECTION_PREVIEW',:why,CAST(:before AS jsonb),CAST(:after AS jsonb))'''),
                {'id':uuid4(),'t':match['tournament_id'],'a':principal.actor_id,'why':command.reason,'before':json_value(before),'after':json_value({'preview_id':id,'state':after,'source':command.evidence_source})})
            return CorrectionPreview(id=id,request_id=request_id,request_revision=event['request_revision'],match_revision=match['match_revision'],fingerprint=fingerprint,before_state=before,after_state=after,evidence_source=command.evidence_source,reason=command.reason)
        return self._execute(principal,match_id,request_id,command,'CORRECTION_PREVIEW',apply,manage=True)

    def approve(self, principal, match_id, request_id, command):
        def apply(unit,match):
            db=unit.session;r=row(db,match_id,request_id);event=latest(db,request_id);self.owner_guard(db,match,r)
            preview=db.execute(text('SELECT * FROM correction_previews WHERE id=:id AND request_id=:r'),{'id':command.preview_id,'r':request_id}).mappings().one_or_none()
            if not preview or event['action']!='PREPARED' or command.expected_request_revision!=event['request_revision'] or command.expected_revision!=match['match_revision'] or preview['request_revision']!=event['request_revision'] or preview['match_revision']!=match['match_revision'] or preview['writer_epoch']!=match['writer_epoch'] or preview['recovery_generation']!=r['recovery_generation'] or preview['fingerprint']!=command.preview_fingerprint:raise MatchFailure('IMPACT_PREVIEW_STALE')
            if preview['after_state']['execution']['lifecycle']=='FINISHED':raise MatchFailure('INVALID_TRANSITION')
            self._event(unit,r,principal.actor_id,'APPROVED',command.reason,{'preview_id':str(preview['id']),'approved_by':str(principal.actor_id)})
            return self.view(db,r)
        return self._execute(principal,match_id,request_id,command,'CORRECTION_APPROVE',apply,manage=True)

    def accept(self, principal, match_id, request_id, command):
        with self.sessions.begin() as db:
            self._read(db,principal,match_id,request_id)
            held=tuple(db.execute(text('SELECT resource_key_id FROM execution_reservations WHERE match_id=:m AND released_at IS NULL'),{'m':match_id}).scalars())
            r=row(db,match_id,request_id)
            target=db.execute(text("SELECT id FROM resource_keys WHERE kind='REFEREE' AND resource_id=:r"),{'r':r['old_referee_id']}).scalar_one()
        def apply(unit,match):
            db=unit.session;r=row(db,match_id,request_id);event=latest(db,request_id);old=self.owner_guard(db,match,r)
            if event['action']!='APPROVED' or command.request_id!=request_id or command.expected_revision!=event['request_revision'] or command.expected_match_revision!=match['match_revision'] or command.recovery_generation!=r['recovery_generation'] or command.pending_count or not command.acceptance_confirmed or not command.physical_resources_confirmed:raise MatchFailure('REVISION_CONFLICT')
            prepared=db.execute(text("SELECT document FROM normal_handover_events WHERE request_id=:r AND action='PREPARED'"),{'r':request_id}).scalar_one()
            if str(command.snapshot_id)!=prepared['snapshot_id']:raise MatchFailure('REVISION_CONFLICT')
            approval=event['document']
            for actor in {str(r['requested_by']),approval['approved_by']}:
                disabled=db.execute(text('SELECT disabled FROM auth_users WHERE id=:a FOR SHARE'),{'a':actor}).scalar_one()
                roles=db.execute(text("SELECT division_id,match_id FROM auth_roles WHERE user_id=:a AND tournament_id=:t AND role='ADMIN' AND revoked_at IS NULL FOR SHARE"),{'a':actor,'t':r['tournament_id']}).mappings().all()
                if disabled or not any((x['division_id'] is None or x['division_id']==r['division_id']) and (x['match_id'] is None or x['match_id']==match_id) for x in roles):raise MatchFailure('FORBIDDEN',403)
            preview=db.execute(text('SELECT * FROM correction_previews WHERE id=:id AND request_id=:r'),{'id':approval['preview_id'],'r':request_id}).mappings().one()
            if preview['after_state']['execution']['lifecycle']=='FINISHED':raise MatchFailure('INVALID_TRANSITION')
            if preview['match_revision']!=match['match_revision'] or preview['writer_epoch']!=match['writer_epoch']:raise MatchFailure('IMPACT_PREVIEW_STALE')
            checkpoint=dict(db.execute(text('SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match_id,'r':match['match_revision']}).mappings().one())
            if checkpoint['full_state']!=preview['before_state']:raise MatchFailure('IMPACT_PREVIEW_STALE')
            ref=db.execute(text('SELECT * FROM referees WHERE id=:id AND active FOR SHARE'),{'id':r['old_referee_id']}).mappings().one_or_none()
            if not ref or ref['user_id']!=principal.actor_id:raise MatchFailure('FORBIDDEN',403)
            if max(match['writer_epoch'],match['head_event_seq'],match['match_revision'],old['manifest_revision'])>=MAX_COUNTER:raise MatchFailure('VALIDATION_FAILED',422)
            checkpoint['full_state']=preview['after_state']
            match=db.execute(text('UPDATE matches SET lifecycle=:life WHERE id=:m RETURNING *'),{'life':preview['after_state']['execution']['lifecycle'],'m':match_id}).mappings().one()
            return self.transfer(unit,match,r,principal,command,checkpoint,held,target,ref,old)
        return self._execute(principal,match_id,request_id,command,'CORRECTION_ACCEPT',apply,resources=held)
