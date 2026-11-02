"""Restore quarantine and authenticated evidence review; never replays old ACKs."""
import json
from uuid import uuid4
from typing import Annotated, Any, Literal

from pydantic import Field, UUID4
from sqlalchemy import text
from fastapi import APIRouter, Depends

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.matches.application import MatchService, MatchFailure, digest, json_value
from pickle_referee.shared.contracts.canonical import candidate_fingerprint
from pickle_referee.shared.contracts.models import WireModel, CandidateEvent, AcceptedReceipt, ExecutionHead, Digest


class RecoveryIntake(WireModel):
    command_id: UUID4
    source_actor_id: UUID4
    source_device_id: UUID4
    reported_head: ExecutionHead
    candidates: Annotated[tuple[CandidateEvent, ...], Field(max_length=128)]
    receipts: Annotated[tuple[AcceptedReceipt, ...], Field(max_length=128)]


class RecoveryReview(WireModel):
    match_id: UUID4
    generation: UUID4
    held: bool
    preview_fingerprint: Digest
    state: dict[str, Any]
    evidence: tuple[dict[str, Any], ...]


class RecoveryDecision(WireModel):
    command_id: UUID4
    preview_fingerprint: Digest
    reason: Annotated[str, Field(min_length=3,max_length=2000)]
    evidence_source: Annotated[str, Field(min_length=3,max_length=2000)]
    all_affected_devices_accounted_for: Annotated[bool, Field(strict=True)]
    missing_history_acknowledged: Annotated[bool, Field(strict=True)]
    decision: Literal['RETAIN_RESTORED_STATE']


def begin_restore(engine, manifest):
    """Called only after a newly created restore target matches the backup."""
    with engine.begin() as db:
        db.execute(text('LOCK TABLE server_state,auth_sessions,offline_grants,matches IN ACCESS EXCLUSIVE MODE'))
        previous = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1 FOR UPDATE')).scalar_one()
        if str(previous) != manifest['recovery_generation']:
            raise ValueError('Restored generation differs from backup')
        generation = uuid4()
        db.execute(text('INSERT INTO recovery_restores(generation,previous_generation,backup_id,archive_sha256) VALUES(:g,:p,:b,:h)'),
                   dict(g=generation,p=previous,b=manifest['backup_id'],h=manifest['archive_sha256']))
        db.execute(text('UPDATE server_state SET recovery_generation=:g WHERE singleton=1'),dict(g=generation))
        db.execute(text('UPDATE tournament_journal_heads SET stream_id=gen_random_uuid()'))
        db.execute(text('UPDATE auth_sessions SET revoked_at=clock_timestamp() WHERE revoked_at IS NULL'))
        db.execute(text('UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE revoked_at IS NULL'))
        db.execute(text('INSERT INTO recovery_match_holds(generation,match_id) SELECT :g,id FROM matches'),dict(g=generation))
        return str(generation)


class RecoveryService:
    def __init__(self, auth):
        self.auth,self.sessions,self.matches=auth,auth.sessions,MatchService(auth)

    def _match(self, db, principal, match_id, *, manage=False):
        match=self.matches.read_match(db,principal,match_id)
        if manage:
            if principal.client != 'WEB':raise MatchFailure('FORBIDDEN',403)
            self.auth.authorize(db,principal,match['tournament_id'],division=match['division_id'],match=match_id,capability='MANAGE')
        db.execute(text('SELECT id FROM matches WHERE id=:m FOR UPDATE'),dict(m=match_id)).scalar_one()
        return match

    def review(self, principal, match_id):
        with self.sessions.begin() as db:
            self._match(db,principal,match_id,manage=True)
            return self._review(db,match_id)

    def _review(self, db, match_id):
        generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
        match=dict(db.execute(text('SELECT * FROM matches WHERE id=:m'),dict(m=match_id)).mappings().one())
        checkpoint=db.execute(text('SELECT full_state FROM match_execution_checkpoints WHERE match_id=:m ORDER BY match_revision DESC LIMIT 1'),dict(m=match_id)).scalar_one_or_none()
        evidence=tuple(dict(r) for r in db.execute(text('SELECT id,actor_id,device_id,fingerprint,document,comparison FROM recovery_intakes WHERE generation=:g AND match_id=:m ORDER BY received_at,id'),dict(g=generation,m=match_id)).mappings())
        restored=db.execute(text('SELECT * FROM recovery_restores WHERE generation=:g'),dict(g=generation)).mappings().one_or_none()
        if restored is None:raise MatchFailure('INVALID_TRANSITION')
        frozen=db.execute(text('SELECT frozen_input FROM execution_manifests WHERE match_id=:m ORDER BY manifest_revision DESC LIMIT 1'),dict(m=match_id)).scalar_one_or_none()
        state=dict(match=match,full_state=checkpoint,frozen_input=frozen,restore=dict(restored))
        # Changes in current state or any intake invalidate the Admin's preview.
        fingerprint=digest(dict(generation=generation,state=state,evidence=evidence))
        return RecoveryReview(match_id=match_id,generation=generation,held=db.execute(text('SELECT recovery_is_held(:m)'),dict(m=match_id)).scalar_one(),preview_fingerprint=fingerprint,state=json.loads(json_value(state)),evidence=json.loads(json_value(evidence)))

    def intake(self, principal, match_id, command):
        if command.reported_head.match_id!=match_id:
            raise MatchFailure('FORBIDDEN',403)
        fingerprint=digest(command.model_dump(mode='json'))
        with self.sessions.begin() as db:
            self._match(db,principal,match_id,manage=True)
            generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
            if generation==command.reported_head.recovery_generation or not db.execute(text('SELECT 1 FROM recovery_match_holds WHERE generation=:g AND match_id=:m'),dict(g=generation,m=match_id)).first():
                raise MatchFailure('INVALID_TRANSITION')
            previous=db.execute(text('SELECT * FROM recovery_intakes WHERE generation=:g AND actor_id=:a AND command_id=:c'),dict(g=generation,a=principal.actor_id,c=command.command_id)).mappings().one_or_none()
            if previous:
                if previous['fingerprint']!=fingerprint or previous['match_id']!=match_id:raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                return previous['comparison']
            comparison={'missing_receipts':[],'missing_events':[],'conflicts':[],'retained_events':[]}
            seen=set()
            for candidate in command.candidates:
                if candidate.match_id!=match_id or candidate.device_id!=command.source_device_id or candidate.actor_id!=command.source_actor_id or candidate.recovery_generation_at_creation!=command.reported_head.recovery_generation or candidate.event_id in seen:
                    raise MatchFailure('VALIDATION_FAILED',422)
                seen.add(candidate.event_id)
                old=db.execute(text('SELECT match_id,fingerprint,recovery_generation FROM accepted_match_events WHERE event_id=:id'),dict(id=candidate.event_id)).mappings().one_or_none()
                key='missing_events' if old is None else ('retained_events' if old['match_id']==match_id and old['fingerprint']==candidate_fingerprint(candidate) and old['recovery_generation']==candidate.recovery_generation_at_creation else 'conflicts')
                comparison[key].append(str(candidate.event_id))
            for receipt in command.receipts:
                if receipt.match_id!=match_id or receipt.accepted_recovery_generation!=command.reported_head.recovery_generation:raise MatchFailure('VALIDATION_FAILED',422)
                old=db.execute(text('SELECT e.match_id,e.fingerprint,e.recovery_generation,e.event_seq,e.writer_epoch,e.accepted_match_revision,e.accepted_at FROM accepted_match_events e JOIN sync_receipts s ON s.event_id=e.event_id WHERE e.event_id=:id'),dict(id=receipt.event_id)).mappings().one_or_none()
                if old is None:comparison['missing_receipts'].append(str(receipt.event_id))
                elif (old['match_id'],old['fingerprint'],old['recovery_generation'],old['event_seq'],old['writer_epoch'],old['accepted_match_revision'],old['accepted_at'])!=(receipt.match_id,receipt.fingerprint,receipt.accepted_recovery_generation,receipt.event_seq,receipt.writer_epoch_at_acceptance,receipt.accepted_match_revision,receipt.accepted_at):comparison['conflicts'].append(str(receipt.event_id))
            db.execute(text('''INSERT INTO recovery_intakes(id,generation,match_id,actor_id,device_id,source_actor_id,source_device_id,command_id,fingerprint,document,comparison)
                VALUES(:id,:g,:m,:a,:d,:sa,:sd,:c,:h,CAST(:body AS jsonb),CAST(:diff AS jsonb))'''),dict(id=uuid4(),g=generation,m=match_id,a=principal.actor_id,d=principal.device_id,sa=command.source_actor_id,sd=command.source_device_id,c=command.command_id,h=fingerprint,body=command.model_dump_json(),diff=json_value(comparison)))
            # Late evidence automatically invalidates an earlier decision through
            # recovery_is_held's evidence count. It never edits scoring history.
            db.execute(text('UPDATE offline_grants SET revoked_at=clock_timestamp() WHERE match_id=:m AND revoked_at IS NULL'),dict(m=match_id))
            return comparison

    def decide(self, principal, match_id, command):
        with self.sessions.begin() as db:
            match=self._match(db,principal,match_id,manage=True)
            hashed=digest(command.model_dump(mode='json'))
            previous=db.execute(text('SELECT fingerprint,document,match_id FROM recovery_decisions WHERE actor_id=:a AND command_id=:c'),dict(a=principal.actor_id,c=command.command_id)).mappings().one_or_none()
            if previous:
                if previous['fingerprint']!=hashed or previous['match_id']!=match_id:raise MatchFailure('IDEMPOTENCY_KEY_REUSED')
                return previous['document']
            view=self._review(db,match_id)
            if not command.all_affected_devices_accounted_for or not command.missing_history_acknowledged or not command.reason.strip() or not command.evidence_source.strip():raise MatchFailure('VALIDATION_FAILED',422)
            if view.preview_fingerprint!=command.preview_fingerprint:raise MatchFailure('IMPACT_PREVIEW_STALE')
            if any(e['comparison']['conflicts'] for e in view.evidence):raise MatchFailure('DEPENDENCY_LOCKED')
            doc=dict(decision=command.decision,generation=str(view.generation),match_id=str(match_id),new_scoring_authority=False,reason=command.reason,evidence_source=command.evidence_source)
            db.execute(text('''INSERT INTO recovery_decisions(id,generation,match_id,actor_id,command_id,fingerprint,evidence_count,preview_fingerprint,reason,evidence_source,document)
                VALUES(:id,:g,:m,:a,:c,:h,:n,:p,:r,:s,CAST(:body AS jsonb))'''),dict(id=uuid4(),g=view.generation,m=match_id,a=principal.actor_id,c=command.command_id,h=hashed,n=len(view.evidence),p=view.preview_fingerprint,r=command.reason,s=command.evidence_source,body=json_value(doc)))
            db.execute(text('INSERT INTO audit_log(id,tournament_id,actor_id,action,reason,before_value,after_value) VALUES(:id,:t,:a,\'RECOVERY_REVIEWED\',:r,CAST(:b AS jsonb),CAST(:v AS jsonb))'),dict(id=uuid4(),t=match['tournament_id'],a=principal.actor_id,r=command.reason,b=json_value(view.model_dump(mode='json')),v=json_value(doc)))
            return doc


def install(app):
    router=APIRouter(prefix='/api/v1/matches/{match_id}/recovery',tags=['recovery'])

    @router.post('/intake',response_model=dict[str,Any],operation_id='submit_recovery_evidence')
    def intake(match_id:UUID4,command:RecoveryIntake,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return RecoveryService(auth).intake(principal,match_id,command)

    @router.get('',response_model=RecoveryReview,operation_id='get_recovery_review')
    def review(match_id:UUID4,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return RecoveryService(auth).review(principal,match_id)

    @router.post('/decision',response_model=dict[str,Any],operation_id='decide_recovery_state')
    def decide(match_id:UUID4,command:RecoveryDecision,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return RecoveryService(auth).decide(principal,match_id,command)

    app.include_router(router)
