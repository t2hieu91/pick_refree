"""Assignments are work tracking, not permission to write match events."""

from typing import Annotated, Literal

from pydantic import AwareDatetime, Field, UUID4, field_validator

from pickle_referee.shared.contracts.models import Counter, WireModel
from pickle_referee.modules.auth.models import Username

AssignmentStatus = Literal["WAITING", "ACCEPTED", "IN_PROGRESS", "COMPLETED", "CANCELLED"]


class RefereeCommand(WireModel):
    command_id: UUID4
    expected_revision: Counter
    reason: Annotated[str, Field(strict=True, min_length=3, max_length=1000)]

    @field_validator("reason")
    @classmethod
    def meaningful_reason(cls, value: str) -> str:
        if not value.strip():
            raise ValueError("Meaningful reason required")
        return value


class RefereeName(WireModel):
    display_name: Annotated[str, Field(strict=True, min_length=1, max_length=200)]

    @field_validator("display_name")
    @classmethod
    def meaningful_name(cls, value: str) -> str:
        if not value.strip():
            raise ValueError("Meaningful display name required")
        return value


class RefereeCreate(RefereeCommand, RefereeName):
    referee_id: UUID4
    user_id: UUID4
    username: Username
    password: Annotated[str, Field(min_length=15, max_length=128, repr=False)]


class RefereeUpdate(RefereeCommand, RefereeName):
    active: bool


class RefereeView(RefereeName):
    id: UUID4
    tournament_id: UUID4
    user_id: UUID4 | None
    active: bool
    row_revision: Counter


class AssignmentCreate(RefereeCommand):
    assignment_id: UUID4
    referee_id: UUID4
    match_id: UUID4
    planned_court_id: UUID4 | None


class AssignmentTransition(RefereeCommand):
    status: AssignmentStatus


class AssignmentWarning(WireModel):
    code: Literal["SCHEDULE_WINDOW_UNKNOWN", "CONTACT_STATUS_UNKNOWN", "AWAITING_ACCEPTANCE",
                  "OTHER_OUTSTANDING_ASSIGNMENTS", "ACTIVE_OTHER_MATCH"]
    related_match_ids: tuple[UUID4, ...]


class AssignmentView(WireModel):
    id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    referee_id: UUID4
    match_id: UUID4
    planned_court_id: UUID4 | None
    status: AssignmentStatus
    row_revision: Counter
    created_at: AwareDatetime
    updated_at: AwareDatetime
    warnings: tuple[AssignmentWarning, ...]


class AssignmentHistoryView(WireModel):
    id: UUID4
    assignment_id: UUID4
    actor_id: UUID4
    row_revision: Counter
    status: AssignmentStatus
    reason: str
    recorded_at: AwareDatetime
