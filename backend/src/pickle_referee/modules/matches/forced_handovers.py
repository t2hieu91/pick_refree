"""Scoped Admin revocation, evidence-backed review and explicit device acceptance."""
from hashlib import sha256
from uuid import uuid4, uuid5, NAMESPACE_URL
from sqlalchemy import text
from sqlalchemy.exc import IntegrityError
from pickle_referee.shared.persistence.transactions import mutation, LockRef, PersistenceConflict
from pickle_referee.shared.contracts.models import ExecutionHead
from pickle_referee.scoring.engine import ScoringContext, ScoringEngine, ScoringError
from .application import MatchFailure, digest, json_value, _now, MAX_COUNTER
from .handovers import HandoverService, pending_handover
from .models import OfflinePackage, OfflineGrantView
from .forced_models import ForcedHandoverView, HandoverEvidence


def pending_forced(db, match_id):
    return db.execute(text("""SELECT r.* FROM forced_handover_requests r WHERE r.match_id=:m
        AND (SELECT action FROM forced_handover_events e WHERE e.request_id=r.id ORDER BY request_revision DESC LIMIT 1)<>'COMPLETED'"""), {'m':match_id}).mappings().one_or_none()


class ForcedHandoverService(HandoverService):
    barrier_kind = 'FORCED_HANDOVER_COMPLETED'

    @staticmethod
    def row(db, match_id, request_id):
        r=db.execute(text('SELECT * FROM forced_handover_requests WHERE id=:r AND match_id=:m'),{'r':request_id,'m':match_id}).mappings().one_or_none()
        if r is None: raise MatchFailure('FORBIDDEN',403)
        return r

    @staticmethod
    def latest(db, request_id):
        return db.execute(text('SELECT * FROM forced_handover_events WHERE request_id=:r ORDER BY request_revision DESC LIMIT 1'),{'r':request_id}).mappings().one()

    def _read(self, db, principal, match_id, request_id=None, *, manage=False):
        match=self.matches.read_match(db,principal,match_id)
        if manage or principal.client=='WEB':
            self.auth.authorize(db,principal,match['tournament_id'],division=match['division_id'],match=match_id,capability='MANAGE')
        else:
            self.matches._mobile(principal)
            if request_id:
                r=self.row(db,match_id,request_id)
                if not (principal.actor_id==r['target_actor_id'] or
                        (principal.actor_id==r['owner_actor_id'] and principal.device_id==r['owner_device_id'])):
                    raise MatchFailure('FORBIDDEN',403)
        return match

    @staticmethod
    def evidence_rows(db, request):
        # Include rejected attempts as evidence too; never turn a candidate into an accepted event.
        return db.execute(text("""SELECT id,original_body,fingerprint,processing_status FROM candidate_evidence
            WHERE match_id=:m AND writer_epoch<=:epoch AND processing_status NOT IN ('ACCEPTED','DUPLICATE') ORDER BY id"""),
            {'m':request['match_id'],'epoch':request['writer_epoch']}).mappings().all()

    def view(self, db, r):
        event=self.latest(db,r['id']);doc=event['document']
        approval=db.execute(text("SELECT document FROM forced_handover_events WHERE request_id=:r AND action IN ('REVIEW','PREPARED') ORDER BY request_revision DESC LIMIT 1"),{'r':r['id']}).scalar_one()
        checkpoint=db.execute(text('SELECT * FROM match_execution_checkpoints WHERE id=:id'),{'id':approval['snapshot_id']}).mappings().one()
        grant=db.execute(text('SELECT * FROM offline_grants WHERE id=:id'),{'id':r['grant_id']}).mappings().one()
        names=db.execute(text('''SELECT d.name division_name,a.display_name owner_referee_name,b.display_name target_referee_name,c.name court_name
            FROM divisions d JOIN referees a ON a.id=:old JOIN referees b ON b.id=:new LEFT JOIN courts c ON c.id=:court WHERE d.id=:d'''),
            {'d':r['division_id'],'old':r['old_referee_id'],'new':r['target_referee_id'],'court':grant['court_id']}).mappings().one()
        rows=self.evidence_rows(db,r);fingerprint=digest([dict(x) for x in rows])
        generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
        head=ExecutionHead(recovery_generation=checkpoint['recovery_generation'],match_id=r['match_id'],writer_epoch=checkpoint['writer_epoch'],event_seq=checkpoint['event_seq'],match_revision=checkpoint['match_revision'])
        state=checkpoint['full_state']
        frozen=db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:f'),{'f':grant['manifest_id']}).scalar_one()
        return ForcedHandoverView(**{k:r[k] for k in ForcedHandoverView.model_fields if k in r},**names,
            status=event['action'],request_revision=event['request_revision'],stale=generation!=r['recovery_generation'],
            score_call=state['score_call'],prepared_head=head,snapshot_id=checkpoint['id'],full_state=state,frozen_input=frozen,
            evidence_count=len(rows),evidence_fingerprint=fingerprint,evidence_source=approval.get('evidence_source'),
            target_device_id=doc.get('device_id') if event['action']=='COMPLETED' else None)

    def _event(self, unit, request, actor, action, reason, document):
        db=unit.session
        revision=db.execute(text('SELECT coalesce(max(request_revision),0)+1 FROM forced_handover_events WHERE request_id=:r'),{'r':request['id']}).scalar_one()
        db.execute(text('''INSERT INTO forced_handover_events(id,request_id,request_revision,actor_id,action,reason,document)
            VALUES(:id,:r,:v,:a,:kind,:why,CAST(:doc AS jsonb))'''),{'id':uuid4(),'r':request['id'],'v':revision,'a':actor,'kind':action,'why':reason,'doc':json_value(document)})
        unit.record_change(request['tournament_id'],'ForcedHandover',request['id'],revision,action)
        db.execute(text('''INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,after_value)
            VALUES(:id,:t,:a,:kind,:why,CAST(:doc AS jsonb))'''),{'id':uuid4(),'t':request['tournament_id'],'a':actor,'kind':'FORCED_HANDOVER_'+action,'why':reason,'doc':json_value({'request_id':request['id'],'revision':revision,**document})})

    def _execute(self, principal, match_id, request_id, command, operation, apply, *, resources=(), manage=False):
        with self.sessions.begin() as db:scope=self._read(db,principal,match_id,request_id,manage=manage)['tournament_id']
        fingerprint=digest({'operation':operation,'match':match_id,'request':request_id,'device':principal.device_id,'command':command.model_dump(mode='json')})
        try:
            with mutation(self.sessions,[scope],[LockRef('match',match_id),*[LockRef('resource',k) for k in resources]]) as unit:
                db=unit.session;match=self._read(db,principal,match_id,request_id,manage=manage)
                key=int.from_bytes(sha256(f'forced-handover:{principal.actor_id}:{command.command_id}'.encode()).digest()[:8],'big',signed=True)
                db.execute(text('SELECT pg_advisory_xact_lock(:k)'),{'k':key})
                old=db.execute(text('SELECT * FROM forced_handover_receipts WHERE actor_id=:a AND command_id=:c'),{'a':principal.actor_id,'c':command.command_id}).mappings().one_or_none()
                if old:
                    if old['request_hash']!=fingerprint or old['device_id']!=principal.device_id:raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                    if old['response_kind']=='VIEW':return ForcedHandoverView.model_validate(old['response'])
                    package=OfflinePackage.model_validate(old['response'])
                    grant=db.execute(text('SELECT * FROM offline_grants WHERE id=:g'),{'g':package.grant.id}).mappings().one()
                    if grant['recovery_generation']!=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one():raise MatchFailure('RESET_REQUIRED')
                    return package.model_copy(update={'grant':OfflineGrantView.model_validate({k:grant[k] for k in OfflineGrantView.model_fields})})
                result=apply(unit,match)
                db.execute(text('''INSERT INTO forced_handover_receipts(actor_id,command_id,device_id,request_hash,response_kind,response)
                    VALUES(:a,:c,:d,:h,:k,CAST(:body AS jsonb))'''),{'a':principal.actor_id,'c':command.command_id,'d':principal.device_id,'h':fingerprint,'k':'PACKAGE' if isinstance(result,OfflinePackage) else 'VIEW','body':result.model_dump_json()})
                return result
        except (PersistenceConflict,IntegrityError):raise MatchFailure('MATCH_NOT_OFFLINE_READY') from None

    def list(self, principal, match_id):
        with self.sessions.begin() as db:
            self._read(db,principal,match_id)
            rows=db.execute(text('SELECT * FROM forced_handover_requests WHERE match_id=:m ORDER BY requested_at DESC,id DESC LIMIT 100'),{'m':match_id}).mappings()
            return tuple(self.view(db,r) for r in rows if principal.client=='WEB' or principal.actor_id==r['target_actor_id'] or (principal.actor_id==r['owner_actor_id'] and principal.device_id==r['owner_device_id']))

    def get(self, principal, match_id, request_id):
        with self.sessions.begin() as db:
            self._read(db,principal,match_id,request_id)
            return self.view(db,self.row(db,match_id,request_id))

    def incoming(self, principal, after=None, limit=100):
        with self.sessions.begin() as db:
            self.auth.require_active_principal(db,principal);self.matches._mobile(principal)
            rows=db.execute(text('''SELECT r.* FROM forced_handover_requests r JOIN referees f ON f.id=r.target_referee_id
                WHERE r.target_actor_id=:a AND f.active AND (CAST(:after AS uuid) IS NULL OR r.id>:after) ORDER BY r.id LIMIT :n'''),{'a':principal.actor_id,'after':after,'n':limit}).mappings()
            result=[]
            for r in rows:
                self._read(db,principal,r['match_id'],r['id']);result.append(self.view(db,r))
            return tuple(result)

    def evidence(self, principal, match_id, request_id):
        with self.sessions.begin() as db:
            self._read(db,principal,match_id,request_id,manage=True)
            return tuple(HandoverEvidence(**r) for r in self.evidence_rows(db,self.row(db,match_id,request_id)))

    @staticmethod
    def bump(db, match, *, epoch=False, lifecycle=None):
        if max(match['writer_epoch'],match['head_event_seq'],match['match_revision'])>=MAX_COUNTER:raise MatchFailure('VALIDATION_FAILED',422)
        return db.execute(text('''UPDATE matches SET writer_epoch=writer_epoch+:b,head_event_seq=head_event_seq+1,
            match_revision=match_revision+1,lifecycle=coalesce(:life,lifecycle) WHERE id=:m RETURNING *'''),{'b':int(epoch),'life':lifecycle,'m':match['id']}).mappings().one()

    def force(self, principal, match_id, command):
        def apply(unit,match):
            db=unit.session
            if match['match_revision']!=command.expected_revision:raise MatchFailure('REVISION_CONFLICT')
            if pending_forced(db,match_id) or pending_handover(db,match_id) or db.execute(text("SELECT 1 FROM court_move_requests r WHERE r.match_id=:m AND (SELECT action FROM court_move_events e WHERE e.request_id=r.id ORDER BY request_revision DESC LIMIT 1)='REQUESTED'"),{'m':match_id}).first():raise MatchFailure('DEPENDENCY_LOCKED')
            owner=db.execute(text('SELECT * FROM writer_ownership WHERE match_id=:m'),{'m':match_id}).mappings().one_or_none()
            grant=db.execute(text('SELECT * FROM offline_grants WHERE match_id=:m AND writer_epoch=:e'),{'m':match_id,'e':match['writer_epoch']}).mappings().one_or_none()
            generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
            recovery_reviewed=bool(db.execute(text('''SELECT 1 FROM recovery_match_holds h
                WHERE h.generation=:g AND h.match_id=:m AND NOT recovery_is_held(:m)'''),{'g':generation,'m':match_id}).first())
            if not owner or owner['state']!='OWNED' or not grant or grant['capability']!='EXECUTE_MATCH' or match['lifecycle']=='FINISHED':raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            if (grant['revoked_at'] or grant['recovery_generation']!=generation) and not (recovery_reviewed and grant['recovery_generation']!=generation):raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            if db.execute(text('SELECT 1 FROM match_result_versions WHERE match_id=:m LIMIT 1'),{'m':match_id}).first():raise MatchFailure('LOG_SEALED')
            assignment=db.execute(text("SELECT * FROM referee_assignments WHERE match_id=:m AND status IN ('ACCEPTED','IN_PROGRESS') FOR SHARE"),{'m':match_id}).mappings().one_or_none()
            ref=db.execute(text('SELECT * FROM referees WHERE id=:id AND tournament_id=:t AND active FOR SHARE'),{'id':command.target_referee_id,'t':match['tournament_id']}).mappings().one_or_none()
            checkpoint=db.execute(text('SELECT * FROM match_execution_checkpoints WHERE match_id=:m AND match_revision=:r'),{'m':match_id,'r':match['match_revision']}).mappings().one()
            if not assignment or not ref or ref['user_id'] is None or checkpoint['full_state'] is None:raise MatchFailure('MATCH_NOT_OFFLINE_READY')
            role=self.auth.grant_assignment_reader(db,principal,match['tournament_id'],match['division_id'],match_id,ref['user_id'])
            updated=self.bump(db,match,epoch=True)
            db.execute(text("UPDATE writer_ownership SET state='HANDOVER_REVIEW',writer_epoch=:e WHERE match_id=:m"),{'e':updated['writer_epoch'],'m':match_id})
            db.execute(text('UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE id=:g AND revoked_at IS NULL'),{'g':grant['id']})
            # A recovery-reviewed match reuses the existing controlled handover,
            # but its new control history belongs to the CURRENT generation.
            grant=dict(grant,recovery_generation=generation)
            id=uuid4()
            db.execute(text('''INSERT INTO forced_handover_requests(id,tournament_id,division_id,match_id,requested_by,reason,owner_actor_id,owner_device_id,
                old_assignment_id,old_referee_id,target_referee_id,target_actor_id,target_read_role_id,grant_id,writer_epoch,review_epoch,recovery_generation)
                VALUES(:id,:t,:d,:m,:a,:why,:old,:device,:assignment,:ref,:target,:user,:role,:grant,:epoch,:review,:generation)'''),
                {'id':id,'t':match['tournament_id'],'d':match['division_id'],'m':match_id,'a':principal.actor_id,'why':command.reason,'old':owner['actor_id'],'device':owner['device_id'],'assignment':assignment['id'],'ref':assignment['referee_id'],'target':ref['id'],'user':ref['user_id'],'role':role,'grant':grant['id'],'epoch':match['writer_epoch'],'review':updated['writer_epoch'],'generation':generation})
            self.matches._barrier(db,updated,grant,'FORCED_HANDOVER_REVIEW',{'request_id':str(id),'previous_epoch':match['writer_epoch']})
            snapshot=self.matches.save_checkpoint(db,updated,grant,checkpoint['full_state'],checkpoint['ruleset_version'])
            request=self.row(db,match_id,id)
            self._event(unit,request,principal.actor_id,'REVIEW',command.reason,{'snapshot_id':str(snapshot),'last_acked_snapshot_id':str(checkpoint['id'])})
            return self.view(db,request)
        return self._execute(principal,match_id,None,command,'FORCE',apply,manage=True)

    def reconcile(self, principal, match_id, request_id, command):
        def apply(unit,match):
            db=unit.session;r=self.row(db,match_id,request_id);event=self.latest(db,request_id)
            self.review_guard(db,match,r)
            if event['action'] not in ('REVIEW','PREPARED') or command.expected_request_revision!=event['request_revision'] or command.expected_revision!=match['match_revision'] or not command.physical_state_confirmed or not command.evidence_source.strip():raise MatchFailure('REVISION_CONFLICT')
            if command.evidence_fingerprint!=self.view(db,r).evidence_fingerprint:raise MatchFailure('IMPACT_PREVIEW_STALE')
            old=db.execute(text('SELECT * FROM offline_grants WHERE id=:g'),{'g':r['grant_id']}).mappings().one()
            old=dict(old,recovery_generation=r['recovery_generation'])
            frozen=db.execute(text('SELECT frozen_input FROM execution_manifests WHERE id=:f'),{'f':old['manifest_id']}).scalar_one()
            try:state=ScoringEngine(ScoringContext.from_dict(frozen['context'])).validate_state(command.full_state).to_dict()
            except (ScoringError,TypeError,ValueError,KeyError):raise MatchFailure('VALIDATION_FAILED',422) from None
            match=self.bump(db,match,lifecycle=state['execution']['lifecycle'])
            self.matches._barrier(db,match,old,'FORCED_STATE_RECONCILED',{'request_id':str(request_id),'evidence_source':command.evidence_source})
            snapshot=self.matches.save_checkpoint(db,match,old,state,frozen['ruleset_version'])
            self._event(unit,r,principal.actor_id,'PREPARED',command.reason,{'snapshot_id':str(snapshot),'evidence_source':command.evidence_source,'evidence_fingerprint':command.evidence_fingerprint,'approved_by':str(principal.actor_id)})
            return self.view(db,r)
        return self._execute(principal,match_id,request_id,command,'RECONCILE',apply,manage=True)

    @staticmethod
    def review_guard(db,match,r):
        generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
        owner=db.execute(text('SELECT * FROM writer_ownership WHERE match_id=:m'),{'m':match['id']}).mappings().one()
        if generation!=r['recovery_generation'] or owner['state']!='HANDOVER_REVIEW' or owner['writer_epoch']!=r['review_epoch'] or match['writer_epoch']!=r['review_epoch']:raise MatchFailure('OWNERSHIP_REVOKED')

    def accept(self, principal, match_id, request_id, command):
        with self.sessions.begin() as db:
            self._read(db,principal,match_id,request_id);r=self.row(db,match_id,request_id)
            held=tuple(db.execute(text('SELECT resource_key_id FROM execution_reservations WHERE match_id=:m AND released_at IS NULL'),{'m':match_id}).scalars())
            target=uuid5(NAMESPACE_URL,f"pickle-referee:REFEREE:{r['target_referee_id']}")
            db.execute(text("INSERT INTO resource_keys(id,kind,resource_id) VALUES(:id,'REFEREE',:r) ON CONFLICT(kind,resource_id) DO NOTHING"),{'id':target,'r':r['target_referee_id']})
            target=db.execute(text("SELECT id FROM resource_keys WHERE kind='REFEREE' AND resource_id=:r"),{'r':r['target_referee_id']}).scalar_one()
        def apply(unit,match):
            db=unit.session;r=self.row(db,match_id,request_id);event=self.latest(db,request_id);doc=event['document']
            if principal.actor_id!=r['target_actor_id'] or (principal.actor_id==r['owner_actor_id'] and principal.device_id==r['owner_device_id']):raise MatchFailure('FORBIDDEN',403)
            self.review_guard(db,match,r)
            if event['action']!='PREPARED' or command.request_id!=request_id or command.expected_revision!=event['request_revision'] or command.expected_match_revision!=match['match_revision'] or command.recovery_generation!=r['recovery_generation'] or str(command.snapshot_id)!=doc['snapshot_id'] or command.pending_count or not command.acceptance_confirmed or not command.physical_resources_confirmed:raise MatchFailure('REVISION_CONFLICT')
            if self.view(db,r).evidence_fingerprint!=doc['evidence_fingerprint']:raise MatchFailure('IMPACT_PREVIEW_STALE')
            for actor in {r['requested_by'],doc['approved_by']}:
                admin=db.execute(text('SELECT disabled FROM auth_users WHERE id=:a FOR SHARE'),{'a':actor}).scalar_one()
                roles=db.execute(text("SELECT division_id,match_id FROM auth_roles WHERE user_id=:a AND tournament_id=:t AND role='ADMIN' AND revoked_at IS NULL FOR SHARE"),{'a':actor,'t':r['tournament_id']}).mappings().all()
                if admin or not any((x['division_id'] is None or x['division_id']==r['division_id']) and (x['match_id'] is None or x['match_id']==match_id) for x in roles):raise MatchFailure('FORBIDDEN',403)
            ref=db.execute(text('SELECT * FROM referees WHERE id=:r AND tournament_id=:t AND active FOR SHARE'),{'r':r['target_referee_id'],'t':r['tournament_id']}).mappings().one_or_none()
            if not ref or ref['user_id']!=principal.actor_id:raise MatchFailure('FORBIDDEN',403)
            old=db.execute(text('SELECT * FROM offline_grants WHERE id=:g'),{'g':r['grant_id']}).mappings().one()
            if max(match['writer_epoch'],match['head_event_seq'],match['match_revision'],old['manifest_revision'])>=MAX_COUNTER:raise MatchFailure('VALIDATION_FAILED',422)
            checkpoint=db.execute(text('SELECT * FROM match_execution_checkpoints WHERE id=:id AND match_id=:m AND match_revision=:r'),{'id':command.snapshot_id,'m':match_id,'r':match['match_revision']}).mappings().one_or_none()
            if not checkpoint:raise MatchFailure('REVISION_CONFLICT')
            return self.transfer(unit,match,r,principal,command,checkpoint,held,target,ref,old)
        return self._execute(principal,match_id,request_id,command,'ACCEPT',apply,resources=tuple(sorted(set(held)|{target})))
