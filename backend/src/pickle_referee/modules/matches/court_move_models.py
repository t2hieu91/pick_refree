"""No Admin may confirm a move or take over an offline writer."""
from datetime import timezone
from typing import Annotated, Literal
from pydantic import AwareDatetime, Field, UUID4, field_validator
from pickle_referee.shared.contracts.models import WireModel, Counter, Sequence
from .models import MatchCommand


class CourtMoveRequest(MatchCommand):
    target_court_id: UUID4


class CourtMoveConfirm(MatchCommand):
    request_id: UUID4
    recovery_generation: UUID4
    manifest_id: UUID4
    manifest_revision: Sequence
    grant_id: UUID4
    writer_epoch: Sequence
    anchor_event_seq: Counter
    snapshot_id: UUID4
    pending_count: Annotated[int, Field(strict=True, ge=0)]
    physical_move_confirmed: Annotated[bool, Field(strict=True)]


class CourtMoveView(WireModel):
    id: UUID4
    match_id: UUID4
    from_court_id: UUID4
    from_court_name: str
    target_court_id: UUID4
    target_court_name: str
    writer_epoch: Sequence
    match_revision_at_request: Counter
    request_revision: Sequence
    requested_by: UUID4
    reason: str
    requested_at: AwareDatetime
    status: Literal['WAITING', 'CANCELLED', 'CONFIRMED']
    stale: bool

    @field_validator('requested_at')
    @classmethod
    def utc(cls, value):
        return value.astimezone(timezone.utc)
