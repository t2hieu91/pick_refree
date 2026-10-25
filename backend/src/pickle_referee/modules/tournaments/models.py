"""Typed management commands and projections; no localized wire values."""

from typing import Annotated, Literal, Self
from zoneinfo import ZoneInfo, ZoneInfoNotFoundError

from pydantic import AwareDatetime, Field, UUID4, field_validator, model_validator

from pickle_referee.shared.contracts.models import Counter, WireModel

Name = Annotated[str, Field(strict=True, min_length=1, max_length=200)]
ProfileID = Literal["SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP", "SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP",
                    "SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP"]
Lifecycle = Literal["DRAFT", "PREPARING", "RUNNING", "COMPLETED"]
RULESET_VERSION = "T09_FIRST_TO_CAP_V1"


class Command(WireModel):
    command_id: UUID4
    expected_revision: Counter
    reason: Annotated[str, Field(strict=True, min_length=3, max_length=1000)]

    @field_validator("reason")
    @classmethod
    def meaningful_reason(cls, value: str) -> str:
        if not value.strip():
            raise ValueError("Reason must be meaningful")
        return value


class Named(WireModel):
    name: Name

    @field_validator("name")
    @classmethod
    def meaningful_name(cls, value: str) -> str:
        if not value.strip():
            raise ValueError("Name must be meaningful")
        return value


class TournamentFields(Named):
    timezone: Annotated[str, Field(min_length=1, max_length=100)]
    location: Annotated[str, Field(min_length=1, max_length=500)] | None
    starts_at: AwareDatetime | None
    ends_at: AwareDatetime | None

    @field_validator("timezone")
    @classmethod
    def iana_timezone(cls, value: str) -> str:
        try:
            ZoneInfo(value)
        except (ZoneInfoNotFoundError, ValueError):
            raise ValueError("Explicit IANA timezone required") from None
        return value

    @model_validator(mode="after")
    def date_range(self) -> Self:
        if self.starts_at and self.ends_at and self.ends_at < self.starts_at:
            raise ValueError("End precedes start")
        return self


class TournamentCreate(Command, TournamentFields):
    tournament_id: UUID4
    authority_tournament_id: UUID4


class TournamentUpdate(Command, TournamentFields):
    pass


class LifecycleCommand(Command):
    lifecycle: Lifecycle


class DivisionCreate(Command, Named):
    division_id: UUID4


class DivisionUpdate(Command, Named):
    pass


class CourtCreate(Command, Named):
    court_id: UUID4


class CourtUpdate(Command, Named):
    pass


class ConfigPreviewCommand(Command):
    rule_profile_id: ProfileID | None


class ConfigApplyCommand(ConfigPreviewCommand):
    preview_id: UUID4


class TournamentView(TournamentFields):
    id: UUID4
    lifecycle: Lifecycle
    row_revision: Counter
    archived_at: AwareDatetime | None


class DivisionView(Named):
    id: UUID4
    tournament_id: UUID4
    row_revision: Counter
    archived_at: AwareDatetime | None
    rule_profile_id: ProfileID | None
    ruleset_version: str | None
    config_version: Counter


class CourtMetadataView(Named):
    id: UUID4
    tournament_id: UUID4
    row_revision: Counter
    archived_at: AwareDatetime | None


class CourtView(CourtMetadataView):
    availability_cursor: Counter
    availability_stream_id: UUID4
    availability: Literal["FREE", "RESERVED", "IN_USE", "AWAITING_RELEASE", "ARCHIVED"]
    holding_match_id: UUID4 | None


class ConfigVersionView(WireModel):
    id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    version: Counter
    rule_profile_id: ProfileID | None
    ruleset_version: str | None
    actor_id: UUID4 | None
    source: Literal["MIGRATION", "COMMAND"]
    reason: str
    recorded_at: AwareDatetime


class ConfigPreviewView(WireModel):
    preview_id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    expected_revision: Counter
    rule_profile_id: ProfileID | None
    frozen_match_ids: tuple[UUID4, ...]
    future_match_ids: tuple[UUID4, ...]


class RuleProfileView(WireModel):
    rule_profile_id: ProfileID
    ruleset_version: str
    scoring: str
    games_to_win: Counter
    target_score: Counter
    win_by: Counter
    score_cap: Counter
    standard_timeouts_per_team: Counter
    standard_timeout_seconds: Counter
    change_ends_at: Counter


def approved_profiles() -> tuple[RuleProfileView, ...]:
    """Exact current T-09 definitions; future rules add versions rather than edit this one."""
    return tuple(RuleProfileView(
        rule_profile_id=f"SINGLE_GAME_{target}_SIDEOUT_FIRST_TO_CAP", ruleset_version=RULESET_VERSION,
        scoring="SIDE_OUT_DOUBLES", games_to_win=1, target_score=target, win_by=1, score_cap=target,
        standard_timeouts_per_team=timeouts, standard_timeout_seconds=60, change_ends_at=end,
    ) for target, timeouts, end in ((11, 2, 6), (15, 2, 8), (21, 3, 11)))
