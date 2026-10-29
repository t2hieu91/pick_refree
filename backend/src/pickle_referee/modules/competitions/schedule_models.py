"""Manual planned windows; absent end times never imply a duration policy."""
from datetime import timezone
from typing import Literal, Self
from pydantic import AwareDatetime, UUID4, field_validator, model_validator
from pickle_referee.shared.contracts.models import WireModel, Counter, Digest
from pickle_referee.modules.tournaments.models import Command

CheckStatus = Literal['CHECKED_CLEAR', 'CONFIRMED_CONFLICT', 'POTENTIAL_CONFLICT', 'UNKNOWN']


class ScheduleWindow(WireModel):
    court_id: UUID4 | None
    planned_start: AwareDatetime | None
    planned_end: AwareDatetime | None
    playing_order: Counter

    @field_validator('planned_start', 'planned_end')
    @classmethod
    def utc(cls, value):
        return value.astimezone(timezone.utc) if value else None

    @model_validator(mode='after')
    def interval(self) -> Self:
        if self.planned_end and (not self.planned_start or self.planned_end <= self.planned_start):
            raise ValueError('Known windows require start < end')
        return self


class SchedulePlanCommand(Command, ScheduleWindow):
    expected_match_revision: Counter


class ScheduleApplyCommand(SchedulePlanCommand):
    source_fingerprint: Digest


class ScheduleParticipants(WireModel):
    team_ids: tuple[UUID4, ...]
    player_ids: tuple[UUID4, ...]
    candidate_team_ids: tuple[UUID4, ...]
    candidate_player_ids: tuple[UUID4, ...]
    completeness: Literal['KNOWN', 'CANDIDATES', 'UNKNOWN']
    source_fingerprint: Digest


class ScheduleConflict(WireModel):
    kind: Literal['COURT', 'TEAM', 'PLAYER', 'REFEREE']
    status: CheckStatus
    related_match_id: UUID4 | None


class ScheduleEntryView(ScheduleWindow):
    match_id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    schedule_revision: Counter
    match_revision: Counter
    lifecycle: Literal['NOT_STARTED', 'IN_PROGRESS', 'FINISHED']
    execution_protected: bool
    referee_id: UUID4 | None
    assignment_revision: Counter | None
    completeness: Literal['TIME_WINDOW_KNOWN', 'TIME_WINDOW_UNKNOWN']
    participants: ScheduleParticipants
    check_status: CheckStatus
    conflicts: tuple[ScheduleConflict, ...]


class SchedulePreview(WireModel):
    source_fingerprint: Digest
    can_apply: bool
    proposed: ScheduleEntryView
