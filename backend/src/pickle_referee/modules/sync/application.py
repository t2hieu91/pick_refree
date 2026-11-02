"""Durable intake precedes the atomic accepted suffix; ACK follows commit."""

from hashlib import sha256
from uuid import uuid4

from sqlalchemy import text

from pickle_referee.modules.matches.application import MatchFailure, MatchService, digest, json_value
from pickle_referee.shared.contracts.canonical import candidate_fingerprint, canonical_candidate_json
from pickle_referee.shared.contracts.models import (AcceptedReceipt, ApiError, ErrorCode,
    ExecutionHead, UploadResponse)
from pickle_referee.shared.persistence.transactions import LockRef, mutation


class SyncService:
    def __init__(self, matches: MatchService):
        self.matches, self.sessions = matches, matches.sessions

    def _binding(self, db, principal, command):
        if principal.client != "MOBILE" or principal.device_id is None:
            raise MatchFailure("FORBIDDEN",403)
        match = self.matches.read_match(db, principal, command.match_id)
        grant = db.execute(text("SELECT * FROM offline_grants WHERE id=:g AND match_id=:m"),
            dict(g=command.grant_id,m=command.match_id)).mappings().one_or_none()
        if (command.device_id != principal.device_id or grant is None
                or grant["actor_id"] != principal.actor_id or grant["device_id"] != principal.device_id
                or any(candidate.actor_id != principal.actor_id for candidate in command.candidates)):
            raise MatchFailure("FORBIDDEN", 403)
        if (grant["manifest_id"] != command.manifest_id or grant["manifest_revision"] != command.manifest_revision
                or grant["writer_epoch"] != command.writer_epoch
                or grant["recovery_generation"] != command.recovery_generation):
            raise MatchFailure("OWNERSHIP_REVOKED")
        return match

    def upload(self, principal, command):
        hashed = digest(command.model_dump(mode="json"))
        evidence = []
        # This transaction never publishes scoring state. Rejected suffix bodies
        # survive a later business rollback without storing credentials.
        with self.sessions.begin() as db:
            match = self._binding(db, principal, command)
            db.execute(text("""INSERT INTO upload_requests(actor_id,request_id,device_id,tournament_id,match_id,request_hash)
                VALUES(:a,:r,:d,:t,:m,:h) ON CONFLICT DO NOTHING"""),
                dict(a=principal.actor_id,r=command.request_id,d=principal.device_id,t=match["tournament_id"],m=command.match_id,h=hashed))
            previous = db.execute(text("SELECT request_hash FROM upload_requests WHERE actor_id=:a AND request_id=:r"),
                dict(a=principal.actor_id,r=command.request_id)).scalar_one()
            if previous != hashed:
                raise MatchFailure("IDEMPOTENCY_KEY_REUSED")
            for candidate in command.candidates:
                id = uuid4(); evidence.append(id)
                db.execute(text("""INSERT INTO candidate_evidence(id,tournament_id,match_id,event_id,proposed_event_seq,
                    writer_epoch,recovery_generation,fingerprint,original_body,processing_status)
                    VALUES(:id,:t,:m,:event,:seq,:e,:g,:h,CAST(:body AS jsonb),'RECEIVED')"""),
                    dict(id=id,t=match["tournament_id"],m=command.match_id,event=candidate.event_id,seq=candidate.event_seq,
                         e=candidate.writer_epoch,g=candidate.recovery_generation_at_creation,h=candidate_fingerprint(candidate),
                         body=canonical_candidate_json(candidate).decode("utf-8")))
            scope = match["tournament_id"]
        with mutation(self.sessions, (scope,), (LockRef("match",command.match_id),)) as unit:
            db = unit.session
            match = self._binding(db, principal, command)
            key = int.from_bytes(sha256(f"upload:{principal.actor_id}:{command.request_id}".encode()).digest()[:8],"big",signed=True)
            db.execute(text("SELECT pg_advisory_xact_lock(:k)"),dict(k=key))
            previous = db.execute(text("SELECT response FROM upload_results WHERE actor_id=:a AND request_id=:r"),
                dict(a=principal.actor_id,r=command.request_id)).scalar_one_or_none()
            if previous is not None:
                original = UploadResponse.model_validate(previous)
                # A committed request retried after a lost ACK is an all-duplicate
                # read: original receipts, current head, no second execution.
                generation = db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
                result = self._process(unit,principal,command,match) if original.processing_status == "ACCEPTED" or command.recovery_generation != generation else original
            else:
                result = self._process(unit, principal, command, match)
                db.execute(text("INSERT INTO upload_results(actor_id,request_id,response) VALUES(:a,:r,CAST(:body AS jsonb))"),
                    dict(a=principal.actor_id,r=command.request_id,body=result.model_dump_json()))
            accepted = {receipt.event_id for receipt in result.accepted_receipts}
            for id,candidate in zip(evidence,command.candidates):
                status = ("ACCEPTED" if result.processing_status == "ACCEPTED" else "DUPLICATE") if candidate.event_id in accepted else ("REVIEW_REQUIRED" if result.processing_status == "REVIEW_REQUIRED" else "REJECTED")
                db.execute(text("UPDATE candidate_evidence SET processing_status=:s WHERE id=:id"),dict(s=status,id=id))
        return result

    def _process(self, unit, principal, command, match):
        db, receipts, suffix = unit.session, [], []
        generation = db.execute(text("SELECT recovery_generation FROM server_state WHERE singleton=1")).scalar_one()
        head = ExecutionHead(recovery_generation=generation,match_id=match["id"],writer_epoch=match["writer_epoch"],event_seq=match["head_event_seq"],match_revision=match["match_revision"])
        def response(code=None, status="REJECTED", event_id=None):
            return UploadResponse(contract_version="1",accepted_receipts=tuple(receipts),processing_status=status,
                current_head=head,error=None if code is None else ApiError(contract_version="1",code=ErrorCode(code),params={} if event_id is None else {"event_id":str(event_id)},message_key="sync."+code.lower(),correlation_id=uuid4(),details=None))
        for candidate in command.candidates:
            old = db.execute(text("""SELECT e.* FROM accepted_match_events e JOIN sync_receipts s ON s.event_id=e.event_id
                WHERE e.event_id=:id"""),dict(id=candidate.event_id)).mappings().one_or_none()
            if old is None:
                suffix.append(candidate)
            elif old["match_id"] != command.match_id or old["fingerprint"] != candidate_fingerprint(candidate):
                return response("EVENT_ID_PAYLOAD_MISMATCH",event_id=candidate.event_id)
            elif suffix:
                return response("MISSING_SEQUENCE")
            else:
                receipts.append(self.receipt(old))
        if command.recovery_generation != generation:
            return response("RECOVERY_RECONCILIATION_REQUIRED", "REVIEW_REQUIRED")
        if not suffix:
            return response(status="DUPLICATE")
        # A revoked forced epoch stays evidence after review/completion too.
        # Duplicates above keep their original immutable receipts.
        forced = db.execute(text('SELECT 1 FROM forced_handover_requests WHERE match_id=:m AND writer_epoch>=:e LIMIT 1'),
                            {'m':command.match_id,'e':command.writer_epoch}).first()
        corrected = db.execute(text('''SELECT 1 FROM normal_handover_requests r JOIN in_match_corrections c ON c.request_id=r.id
            WHERE r.match_id=:m AND r.writer_epoch>=:e AND (SELECT action FROM normal_handover_events h WHERE h.request_id=r.id ORDER BY request_revision DESC LIMIT 1)='COMPLETED' LIMIT 1'''),
            {'m':command.match_id,'e':command.writer_epoch}).first()
        result_corrected=db.execute(text('SELECT 1 FROM result_corrections WHERE match_id=:m AND previous_epoch>=:e LIMIT 1'),{'m':command.match_id,'e':command.writer_epoch}).first()
        if forced or corrected or result_corrected:
            return response('OWNERSHIP_REVOKED','REVIEW_REQUIRED')
        from pickle_referee.modules.competitions.resolution import require_match_sources
        from pickle_referee.modules.tournaments.application import TournamentFailure
        try:require_match_sources(db,command.match_id)
        except TournamentFailure as error:
            return response(error.code,'REVIEW_REQUIRED')
        try:
            # Public Matches gate owns active owner/grant/capability and replay.
            self.matches.validate_upload_authority(db, principal, command)
            if not self._anchor_exists(db, command):
                return response("REVISION_CONFLICT")
            if command.base_match_revision != match["match_revision"] or command.anchor_event_seq != match["head_event_seq"]:
                delta = db.execute(text("SELECT event_id,writer_epoch,accepted_match_revision FROM accepted_match_events WHERE match_id=:m AND event_seq>:seq ORDER BY event_seq"),dict(m=command.match_id,seq=command.anchor_event_seq)).mappings().all()
                # Every intervening revision must be represented; control barriers,
                # corrections or an execution-only mutation cannot be bypassed.
                revisions = {r["accepted_match_revision"] for r in delta}
                safe = (bool(receipts) and [r["event_id"] for r in delta] == [r.event_id for r in receipts]
                    and all(r["writer_epoch"] == command.writer_epoch for r in delta)
                    and len(revisions) == match["match_revision"]-command.base_match_revision
                    and min(revisions,default=-1) == command.base_match_revision+1
                    and max(revisions,default=-1) == match["match_revision"])
                return response("REANCHOR_REQUIRED" if safe else "REVISION_CONFLICT", "REANCHOR_REQUIRED" if safe else "REJECTED")
            if suffix[0].event_seq != match["head_event_seq"]+1:
                return response("MISSING_SEQUENCE")
            rows = self.matches.apply_upload_suffix(unit,principal,command,suffix)
            receipts.extend(self.receipt(row) for row in rows)
            latest = self.matches.read_match(db,principal,command.match_id)
            head = head.model_copy(update={"event_seq":latest["head_event_seq"],"match_revision":latest["match_revision"]})
            return response(status="ACCEPTED")
        except MatchFailure as error:
            return response(error.code,event_id=error.event_id)

    @staticmethod
    def _anchor_exists(db, command):
        params=dict(id=command.anchor_receipt_or_snapshot_id,m=command.match_id,g=command.recovery_generation,
                    e=command.writer_epoch,f=command.manifest_id,v=command.manifest_revision,
                    r=command.base_match_revision,s=command.anchor_event_seq,grant=command.grant_id)
        checkpoint = db.execute(text("""SELECT 1 FROM match_execution_checkpoints WHERE id=:id AND match_id=:m
            AND recovery_generation=:g AND writer_epoch=:e AND manifest_id=:f AND manifest_revision=:v
            AND grant_id=:grant AND match_revision=:r AND event_seq=:s"""),params).first()
        receipt = db.execute(text("""SELECT 1 FROM accepted_match_events a JOIN sync_receipts s ON s.event_id=a.event_id
            JOIN match_execution_checkpoints c ON c.match_id=a.match_id AND c.match_revision=a.accepted_match_revision
            WHERE a.event_id=:id AND a.match_id=:m AND a.recovery_generation=:g AND a.writer_epoch=:e
            AND a.manifest_id=:f AND a.accepted_match_revision=:r AND a.event_seq=:s AND c.event_seq=:s
            AND c.manifest_revision=:v AND c.grant_id=:grant"""),params).first()
        return bool(checkpoint or receipt)

    @staticmethod
    def receipt(row):
        return AcceptedReceipt(event_id=row["event_id"],accepted_recovery_generation=row["recovery_generation"],
            match_id=row["match_id"],event_seq=row["event_seq"],writer_epoch_at_acceptance=row["writer_epoch"],
            accepted_match_revision=row["accepted_match_revision"],accepted_at=row["accepted_at"],fingerprint=row["fingerprint"])
