"""Checkout DTOs; no invented GameSetup before a referee records it."""

from typing import Annotated, Any, Literal

from pydantic import AwareDatetime, Field, UUID4, field_validator

from pickle_referee.shared.contracts.models import Counter, Digest, ExecutionHead, Sequence, WireModel


class MatchCommand(WireModel):
    command_id: UUID4
    expected_revision: Counter
    reason: Annotated[str, Field(strict=True, min_length=3, max_length=1000)]

    @field_validator("reason")
    @classmethod
    def meaningful(cls, value: str) -> str:
        if not value.strip():
            raise ValueError("Meaningful reason required")
        return value


class CheckoutCommand(MatchCommand):
    source_fingerprint: Digest


class AcquireExecutionCommand(MatchCommand):
    recovery_generation: UUID4
    manifest_id: UUID4
    manifest_revision: Sequence
    grant_id: UUID4
    writer_epoch: Sequence
    anchor_event_seq: Counter
    pending_count: Counter
    court_id: UUID4


class ReleaseExecutionCommand(MatchCommand):
    physical_release_confirmed: Annotated[bool, Field(strict=True)]


class CheckoutPreview(WireModel):
    match_id: UUID4
    match_revision: Counter
    source_fingerprint: Digest
    source: dict[str, Any]


class PreparationPlayer(WireModel):
    id: UUID4
    display_name: str
    short_name: str | None


class MatchPreparation(WireModel):
    match_id: UUID4
    tournament_id: UUID4
    tournament_name: str
    division_id: UUID4
    division_name: str
    lifecycle: str
    round_name: str | None = None
    planned_start: AwareDatetime | None = None
    court_id: UUID4 | None
    court_name: str | None
    team_a_id: UUID4 | None
    team_b_id: UUID4 | None
    players_a: tuple[PreparationPlayer, ...]
    players_b: tuple[PreparationPlayer, ...]
    rule_profile_id: str | None
    ruleset_version: str | None


class OfflineGrantView(WireModel):
    id: UUID4
    recovery_generation: UUID4
    match_id: UUID4
    manifest_id: UUID4
    manifest_revision: Sequence
    writer_epoch: Sequence
    actor_id: UUID4
    device_id: UUID4
    capability: Literal["SETUP_ONLY", "EXECUTE_MATCH"]
    court_id: UUID4 | None
    issued_at: AwareDatetime
    expires_at: AwareDatetime
    revoked_at: AwareDatetime | None


class OfflinePackage(WireModel):
    contract_version: Literal["1"] = "1"
    state_version: Literal["2"] = "2"
    head: ExecutionHead
    grant: OfflineGrantView
    manifest: dict[str, Any]
    snapshot_id: UUID4
    full_state: dict[str, Any] | None
    setup_required: bool
