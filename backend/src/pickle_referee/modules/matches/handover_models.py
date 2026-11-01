"""Normal handover consent is separate from forced intervention and results."""
from datetime import timezone
from typing import Annotated, Literal
from pydantic import AwareDatetime, Field, UUID4, field_validator
from pickle_referee.shared.contracts.models import WireModel, Counter, Sequence, ExecutionHead
from .models import MatchCommand


class HandoverRequest(MatchCommand):
    target_referee_id: UUID4


class HandoverPrepare(MatchCommand):
    request_id: UUID4
    recovery_generation: UUID4
    manifest_id: UUID4
    manifest_revision: Sequence
    grant_id: UUID4
    writer_epoch: Sequence
    anchor_event_seq: Counter
    snapshot_id: UUID4
    pending_count: Annotated[int, Field(strict=True, ge=0)]
    handover_confirmed: Annotated[bool, Field(strict=True)]


class HandoverAccept(MatchCommand):
    request_id: UUID4
    recovery_generation: UUID4
    expected_match_revision: Counter
    snapshot_id: UUID4
    pending_count: Annotated[int, Field(strict=True, ge=0)]
    acceptance_confirmed: Annotated[bool, Field(strict=True)]


class HandoverView(WireModel):
    id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    division_name: str
    match_id: UUID4
    owner_actor_id: UUID4
    owner_device_id: UUID4
    owner_referee_name: str
    target_referee_id: UUID4
    target_actor_id: UUID4
    target_referee_name: str
    requested_by: UUID4
    reason: str
    requested_at: AwareDatetime
    request_revision: Sequence
    writer_epoch: Sequence
    status: Literal['REQUESTED', 'PREPARED', 'APPROVED', 'CANCELLED', 'COMPLETED']
    handover_kind: Literal['NORMAL','CORRECTION'] = 'NORMAL'
    stale: bool
    court_name: str | None
    score_call: str | None
    prepared_head: ExecutionHead | None
    snapshot_id: UUID4 | None
    target_device_id: UUID4 | None

    @field_validator('requested_at')
    @classmethod
    def utc(cls, value):
        return value.astimezone(timezone.utc)
