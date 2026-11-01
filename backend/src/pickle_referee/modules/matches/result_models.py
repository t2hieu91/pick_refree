from typing import Annotated, Literal
from pydantic import Field, UUID4
from pickle_referee.shared.contracts.models import WireModel, Counter, GameScore
from .models import MatchCommand
from pydantic import AwareDatetime


class ResultConfirmation(MatchCommand):
    submission_event_id: UUID4
    expected_result_version: Counter
    review_confirmed: Annotated[bool, Field(strict=True)]


class ResultReview(WireModel):
    match_id: UUID4
    match_revision: Counter
    submission_event_id: UUID4
    submission_result_version: Counter
    result_id: UUID4
    result_version: Counter
    status: Literal['SUBMITTED','AWAITING_APPROVAL','CONFIRMED','CORRECTION_REQUIRED']
    game_scores: tuple[GameScore,...]
    winning_team_id: UUID4
    winning_side: Literal['A','B']
    confirmed_event_seq: Counter


class ResultRecord(WireModel):
    id: UUID4
    result_version: Counter
    status: str
    is_current: bool
    winning_team_id: UUID4
    game_scores: tuple[GameScore,...]
    source: Literal['SUBMISSION','CONFIRMATION','CORRECTION']
    actor_name: str | None
    reason: str | None
    evidence_source: str | None
    recorded_at: AwareDatetime | None
