"""Registration wire types; current names never replace frozen match names."""

from typing import Annotated, Literal, Self

from pydantic import AwareDatetime, Field, UUID4, field_validator, model_validator

from pickle_referee.shared.contracts.models import Counter, WireModel


class RegistrationCommand(WireModel):
    command_id: UUID4
    expected_revision: Counter
    reason: Annotated[str, Field(strict=True, min_length=3, max_length=1000)]

    @field_validator("reason")
    @classmethod
    def meaningful_reason(cls, value: str) -> str:
        if not value.strip():
            raise ValueError("Meaningful reason required")
        return value


class PlayerFields(WireModel):
    display_name: Annotated[str, Field(strict=True, min_length=1, max_length=200)]
    short_name: Annotated[str, Field(strict=True, min_length=1, max_length=80)] | None

    @field_validator("display_name", "short_name")
    @classmethod
    def meaningful_name(cls, value: str | None) -> str | None:
        if value is not None and not value.strip():
            raise ValueError("Meaningful name required")
        return value


class PlayerCreate(RegistrationCommand, PlayerFields):
    player_id: UUID4


class PlayerUpdate(RegistrationCommand, PlayerFields):
    pass


class RegistrationWarning(WireModel):
    code: Literal["DUPLICATE_PLAYER_NAME", "DUPLICATE_TEAM_PAIR", "PLAYER_IN_OTHER_TEAM"]
    entity_ids: tuple[UUID4, ...]


class PlayerView(PlayerFields):
    id: UUID4
    tournament_id: UUID4
    row_revision: Counter
    archived_at: AwareDatetime | None
    warnings: tuple[RegistrationWarning, ...]


class TeamRoster(WireModel):
    player1_id: UUID4
    player2_id: UUID4

    @model_validator(mode="after")
    def distinct(self) -> Self:
        if self.player1_id == self.player2_id:
            raise ValueError("Doubles requires two distinct players")
        return self


class TeamCreate(RegistrationCommand, TeamRoster):
    team_id: UUID4


class TeamRosterPreviewCommand(RegistrationCommand, TeamRoster):
    pass


class TeamRosterUpdate(TeamRosterPreviewCommand):
    preview_id: UUID4


class TeamView(TeamRoster):
    id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    row_revision: Counter
    archived_at: AwareDatetime | None
    warnings: tuple[RegistrationWarning, ...]


class TeamRosterPreviewView(WireModel):
    preview_id: UUID4
    team_id: UUID4
    row_revision: Counter
    affected_match_ids: tuple[UUID4, ...]
    locked_match_ids: tuple[UUID4, ...]
    warnings: tuple[RegistrationWarning, ...]
