"""Forced review is not permission to resume scoring from an unverified head."""
from typing import Annotated, Any, Literal
from pydantic import Field, UUID4
from pickle_referee.shared.contracts.models import Counter, Digest, WireModel
from .models import MatchCommand
from .handover_models import HandoverAccept, HandoverView


class ForcedReconciliation(MatchCommand):
    expected_request_revision: Counter
    evidence_fingerprint: Digest
    evidence_source: Annotated[str, Field(min_length=3,max_length=2000)]
    physical_state_confirmed: Annotated[bool, Field(strict=True)]
    full_state: dict[str, Any]


class ForcedAccept(HandoverAccept):
    physical_resources_confirmed: Annotated[bool, Field(strict=True)]


class ForcedHandoverView(HandoverView):
    status: Literal['REVIEW','PREPARED','COMPLETED']
    handover_kind: Literal['FORCED'] = 'FORCED'
    evidence_count: Counter
    evidence_fingerprint: Digest
    evidence_source: str | None
    full_state: dict[str, Any]
    frozen_input: dict[str, Any]


class HandoverEvidence(WireModel):
    id: UUID4
    original_body: dict[str, Any]
    fingerprint: Digest
    processing_status: str
