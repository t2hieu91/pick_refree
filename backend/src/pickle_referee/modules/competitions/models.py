"""Typed group management; a pairing is not a playing order or ranking policy."""
from typing import Annotated, Literal, Self
from pydantic import AwareDatetime, Field, UUID4, field_validator, model_validator
from pickle_referee.shared.contracts.models import Counter, WireModel
from pickle_referee.modules.tournaments.models import Command, Named


class GroupMembershipCommand(Command, Named):
    team_ids: Annotated[tuple[UUID4, ...], Field(max_length=128)]
    allocation_mode: Literal['MANUAL', 'RANDOM']
    member_count: Annotated[int, Field(strict=True, ge=0, le=128)]
    seed: Annotated[int, Field(strict=True, ge=0, le=2147483647)] | None

    @model_validator(mode='after')
    def membership(self) -> Self:
        if len(set(self.team_ids)) != len(self.team_ids) or self.member_count > len(self.team_ids):
            raise ValueError('Distinct team pool and valid member count required')
        if self.allocation_mode == 'MANUAL' and (self.seed is not None or self.member_count != len(self.team_ids)):
            raise ValueError('Manual membership must use exactly the submitted teams without a seed')
        if self.allocation_mode == 'RANDOM' and self.seed is None:
            raise ValueError('Random allocation requires a persisted seed')
        return self


class GroupCreate(GroupMembershipCommand):
    group_id: UUID4


class GroupPairView(WireModel):
    match_id: UUID4
    team_a_id: UUID4
    team_b_id: UUID4


class GroupView(WireModel):
    id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    name: str
    row_revision: Counter
    generation_revision: Counter
    current_generation_id: UUID4 | None
    team_ids: tuple[UUID4, ...]
    pairs: tuple[GroupPairView, ...]
    ordering_revision: Counter = 0
    ordered_match_ids: tuple[UUID4, ...] = ()


class GroupGenerationCommand(Command):
    expected_generation_revision: Counter
    source_fingerprint: Annotated[str, Field(pattern='^[0-9a-f]{64}$')]


class GroupGenerationPreviewCommand(Command):
    expected_generation_revision: Counter


class GroupGenerationPreview(WireModel):
    group_id: UUID4
    group_revision: Counter
    generation_revision: Counter
    source_fingerprint: str
    team_ids: tuple[UUID4, ...]
    pairs: tuple[GroupPairView, ...]
    locked_match_ids: tuple[UUID4, ...]


class GroupOrderSearchCommand(Command):
    expected_generation_revision: Counter
    seed: Annotated[int, Field(strict=True, ge=0, le=2147483647)]
    search_budget: Annotated[int, Field(strict=True, ge=1, le=1000000)]


class GroupOrderApplyCommand(GroupOrderSearchCommand):
    source_fingerprint: Annotated[str, Field(pattern='^[0-9a-f]{64}$')]
    ordered_match_ids: Annotated[tuple[UUID4, ...], Field(max_length=8128)]


class GroupOrderPreview(WireModel):
    group_id: UUID4
    group_revision: Counter
    generation_revision: Counter
    source_fingerprint: str
    status: Literal['FOUND', 'PROVEN_UNSAT', 'SEARCH_LIMIT']
    ordered_match_ids: tuple[UUID4, ...]
    steps: Counter
    exhausted_states: Counter
    seed: int
    search_budget: int
    locked_match_ids: tuple[UUID4, ...]


class GroupStandingRow(WireModel):
    team_id: UUID4
    confirmed_matches: Counter
    wins: Counter
    losses: Counter
    points_for: Counter
    points_against: Counter
    rank: Counter | None = None
    rank_range_start: Counter | None = None
    rank_range_end: Counter | None = None
    tie_group_id: UUID4 | None = None


class GroupResultSource(WireModel):
    match_id: UUID4
    current_result_id: UUID4 | None
    current_result_version: Counter | None
    latest_result_id: UUID4 | None
    latest_result_version: Counter | None
    latest_status: str | None


class StandingDecisionView(WireModel):
    id: UUID4
    decision_revision: Counter
    source_standing_revision: Counter
    source_fingerprint: str
    policy_version: str
    ordered_team_ids: tuple[UUID4, ...]
    actor_id: UUID4
    reason: str
    recorded_at: AwareDatetime
    status: Literal['CURRENT', 'NEEDS_REVIEW', 'SUPERSEDED']


class GroupStandingsView(WireModel):
    group_id: UUID4
    group_revision: Counter
    generation_id: UUID4 | None
    source_fingerprint: str
    policy_version: str | None = None
    standing_revision: Counter | None = None
    stored_standing_revision: Counter = 0
    rank_status: Literal['POLICY_NOT_CONFIGURED', 'INCOMPLETE', 'TIE_UNRESOLVED', 'CURRENT', 'NEEDS_REVIEW'] = 'POLICY_NOT_CONFIGURED'
    qualification_ready: bool = False
    manual_decision: StandingDecisionView | None = None
    completeness: Literal['INCOMPLETE', 'COMPLETE']
    expected_matches: Counter
    confirmed_matches: Counter
    review_match_ids: tuple[UUID4, ...]
    result_sources: tuple[GroupResultSource, ...]
    rows: tuple[GroupStandingRow, ...]


class StandingRefreshCommand(Command):
    expected_standing_revision: Counter
    source_fingerprint: Annotated[str, Field(pattern='^[0-9a-f]{64}$')]


class StandingDecisionCommand(StandingRefreshCommand):
    expected_decision_revision: Counter
    ordered_team_ids: Annotated[tuple[UUID4, ...], Field(min_length=1, max_length=128)]

    @field_validator('reason')
    @classmethod
    def decision_reason(cls, value: str) -> str:
        if len(value.strip()) < 3:
            raise ValueError('Decision reason requires at least three non-padding characters')
        return value
