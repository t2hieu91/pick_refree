"""Typed draft slot sources; unknown participants are never implicit byes."""
from typing import Annotated, Literal
from pydantic import Field, UUID4
from pickle_referee.shared.contracts.models import Counter, WireModel
from pickle_referee.modules.tournaments.models import Command, Named


class BracketSourceDependency(WireModel):
    entity_type: Literal['TEAM_REGISTRATION', 'GROUP_STANDING', 'MATCH_RESULT', 'STANDING_DECISION']
    entity_id: UUID4
    revision: Counter


class BracketSourceBase(WireModel):
    policy_version: Annotated[str, Field(min_length=1, max_length=100)] | None
    source_dependencies: Annotated[tuple[BracketSourceDependency, ...], Field(max_length=32)]


class DirectTeamPayload(WireModel):
    team_id: UUID4


class GroupRankPayload(WireModel):
    group_id: UUID4
    rank: Annotated[int, Field(strict=True, ge=1, le=128)]


class MatchSourcePayload(WireModel):
    source_match_id: UUID4


class ByePayload(WireModel):
    allocation_ref: Annotated[str, Field(min_length=1, max_length=200)]


class PolicySelectionPayload(WireModel):
    policy_id: Annotated[str, Field(min_length=1, max_length=100)]
    input_ids: Annotated[tuple[UUID4, ...], Field(max_length=128)]


class DirectTeamSource(BracketSourceBase):
    type: Literal['DIRECT_TEAM']
    payload: DirectTeamPayload


class GroupRankSource(BracketSourceBase):
    type: Literal['GROUP_RANK']
    payload: GroupRankPayload


class WinnerSource(BracketSourceBase):
    type: Literal['WINNER_OF_MATCH']
    payload: MatchSourcePayload


class LoserSource(BracketSourceBase):
    type: Literal['LOSER_OF_MATCH']
    payload: MatchSourcePayload


class ByeSource(BracketSourceBase):
    type: Literal['BYE']
    payload: ByePayload


class PolicySelectionSource(BracketSourceBase):
    type: Literal['POLICY_SELECTION']
    payload: PolicySelectionPayload


BracketSource = Annotated[DirectTeamSource | GroupRankSource | WinnerSource | LoserSource | ByeSource | PolicySelectionSource,
                          Field(discriminator='type')]


class BracketSlot(WireModel):
    slot_id: UUID4
    source: BracketSource


class BracketMatchDraft(WireModel):
    match_id: UUID4
    round_key: Annotated[str, Field(min_length=1, max_length=100)]
    slot_a: BracketSlot
    slot_b: BracketSlot


class BracketStructureCommand(Command, Named):
    bracket_id: UUID4
    template_version: Annotated[str, Field(min_length=1, max_length=100)] | None
    matches: Annotated[tuple[BracketMatchDraft, ...], Field(min_length=1, max_length=128)]


class BracketDiagnostic(WireModel):
    code: str
    severity: Literal['ERROR', 'WARNING', 'UNRESOLVED']
    match_id: UUID4 | None
    slot_id: UUID4 | None


class BracketStructurePreview(WireModel):
    bracket_id: UUID4
    structural_status: Literal['VALID', 'INVALID']
    publication_status: Literal['POLICY_NOT_CONFIGURED'] = 'POLICY_NOT_CONFIGURED'
    topological_order: tuple[UUID4, ...]
    diagnostics: tuple[BracketDiagnostic, ...]
    persisted: Literal[False] = False


class BracketTemplateCommand(Command, Named):
    bracket_id: UUID4
    template_version: Literal['TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1']
    group_a_id: UUID4
    group_b_id: UUID4
    expected_group_a_revision: Counter
    expected_group_b_revision: Counter


class BracketCreateCommand(BracketTemplateCommand):
    source_fingerprint: Annotated[str, Field(pattern='^[0-9a-f]{64}$')]


class BracketTemplatePreview(WireModel):
    bracket_id: UUID4
    source_fingerprint: str
    template_version: str
    matches: tuple[BracketMatchDraft, ...]
    diagnostics: tuple[BracketDiagnostic, ...]


class BracketSlotView(BracketSlot):
    effective_team_id: UUID4 | None = None
    resolution_state: Literal['UNRESOLVED', 'CURRENT', 'NEEDS_REVIEW', 'BLOCKED'] = 'UNRESOLVED'
    resolution_revision: Counter = 0
    candidate_team_id: UUID4 | None = None
    resolved_source_fingerprint: str | None = None
    observed_source_fingerprint: str | None = None
    source_dependencies: tuple[BracketSourceDependency, ...] = ()
    resolution_reason: str | None = None


class BracketMatchView(WireModel):
    match_id: UUID4
    round_key: str
    lifecycle: Literal['NOT_STARTED', 'IN_PROGRESS', 'FINISHED']
    match_revision: Counter
    slot_a: BracketSlotView
    slot_b: BracketSlotView


class BracketView(WireModel):
    id: UUID4
    tournament_id: UUID4
    division_id: UUID4
    name: str
    row_revision: Counter
    template_version: str
    group_a_id: UUID4
    group_b_id: UUID4
    matches: tuple[BracketMatchView, ...]
    source_fingerprint: str | None = None
    resolution_revision: Counter = 0


class BracketResolveCommand(Command):
    source_fingerprint: Annotated[str, Field(pattern='^[0-9a-f]{64}$')]
