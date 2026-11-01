from typing import Annotated, Any
from pydantic import Field, UUID4
from pickle_referee.shared.contracts.models import WireModel, Counter, Digest, ExecutionHead
from .models import MatchCommand


class ResultImpactCommand(MatchCommand):
    expected_result_version: Counter
    evidence_source: Annotated[str,Field(min_length=3,max_length=2000)]
    full_state: dict[str,Any]


class ResultImpactContext(WireModel):
    full_state: dict[str,Any]
    frozen_input: dict[str,Any]
    prepared_head: ExecutionHead


class ResultImpactPreview(WireModel):
    id: UUID4
    match_id: UUID4
    fingerprint: Digest
    ready_to_apply: bool
    before_state: dict[str,Any]
    after_state: dict[str,Any]
    groups: tuple[dict[str,Any],...]
    targets: tuple[dict[str,Any],...]
    evidence_source: str
    reason: str
    warnings: tuple[str,...]


class ResultImpactApply(MatchCommand):
    preview_id: UUID4
    impact_fingerprint: Digest
    review_confirmed: Annotated[bool,Field(strict=True)]
