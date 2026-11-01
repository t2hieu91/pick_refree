from typing import Annotated, Any
from pydantic import Field, UUID4
from pickle_referee.shared.contracts.models import Counter, Digest, WireModel
from .models import MatchCommand
from .handover_models import HandoverView
from .forced_models import ForcedAccept


class CorrectionAccept(ForcedAccept):
    pass


class CorrectionProposal(MatchCommand):
    expected_request_revision: Counter
    evidence_source: Annotated[str,Field(min_length=3,max_length=2000)]
    full_state: dict[str,Any]


class CorrectionPreview(WireModel):
    id: UUID4
    request_id: UUID4
    request_revision: Counter
    match_revision: Counter
    fingerprint: Digest
    before_state: dict[str,Any]
    after_state: dict[str,Any]
    evidence_source: str
    reason: str


class CorrectionApproval(MatchCommand):
    expected_request_revision: Counter
    preview_id: UUID4
    preview_fingerprint: Digest


class CorrectionView(HandoverView):
    before_state: dict[str,Any]
    full_state: dict[str,Any]
    frozen_input: dict[str,Any]
    preview_id: UUID4 | None
    evidence_source: str | None
