"""Typed transport shapes. Policy/engine/transaction checks belong to handlers."""

from datetime import datetime, timedelta
from enum import StrEnum
from typing import Annotated, Literal, Self

from pydantic import AwareDatetime, BaseModel, ConfigDict, Field, UUID4, model_validator

Counter = Annotated[int, Field(strict=True, ge=0, le=9_007_199_254_740_991)]
Sequence = Annotated[int, Field(strict=True, ge=1, le=9_007_199_254_740_991)]
Text = Annotated[str, Field(strict=True, min_length=1)]
Digest = Annotated[str, Field(pattern=r"^[0-9a-f]{64}$")]


class WireModel(BaseModel):
    model_config = ConfigDict(extra="forbid", frozen=True)

    @model_validator(mode="after")
    def utc_timestamps(self) -> Self:
        for name in type(self).model_fields:
            value = getattr(self, name)
            if isinstance(value, datetime) and value.utcoffset() != timedelta(0):
                raise ValueError(f"{name} must use UTC")
        return self


class ErrorCode(StrEnum):
    AUTH_REQUIRED = "AUTH_REQUIRED"
    FORBIDDEN = "FORBIDDEN"
    VALIDATION_FAILED = "VALIDATION_FAILED"
    REVISION_CONFLICT = "REVISION_CONFLICT"
    POLICY_NOT_CONFIGURED = "POLICY_NOT_CONFIGURED"
    MATCH_NOT_OFFLINE_READY = "MATCH_NOT_OFFLINE_READY"
    OWNERSHIP_REVOKED = "OWNERSHIP_REVOKED"
    MISSING_SEQUENCE = "MISSING_SEQUENCE"
    EVENT_ID_PAYLOAD_MISMATCH = "EVENT_ID_PAYLOAD_MISMATCH"
    INVALID_TRANSITION = "INVALID_TRANSITION"
    UNSUPPORTED_VERSION = "UNSUPPORTED_VERSION"
    DEPENDENCY_LOCKED = "DEPENDENCY_LOCKED"
    RECOVERY_RECONCILIATION_REQUIRED = "RECOVERY_RECONCILIATION_REQUIRED"
    REANCHOR_REQUIRED = "REANCHOR_REQUIRED"
    LOG_SEALED = "LOG_SEALED"
    IDEMPOTENCY_KEY_REUSED = "IDEMPOTENCY_KEY_REUSED"
    IMPACT_PREVIEW_STALE = "IMPACT_PREVIEW_STALE"
    RESET_REQUIRED = "RESET_REQUIRED"


class ExecutionHead(WireModel):
    recovery_generation: UUID4
    match_id: UUID4
    writer_epoch: Sequence
    event_seq: Counter
    match_revision: Counter


class RevisionDetails(WireModel):
    kind: Literal["REVISION"]
    current_head: ExecutionHead


class SequenceDetails(WireModel):
    kind: Literal["SEQUENCE"]
    expected_event_seq: Sequence
    received_event_seq: Sequence


class PolicyDetails(WireModel):
    kind: Literal["POLICY"]
    decision_ids: tuple[Text, ...]


class ValidationIssue(WireModel):
    path: Text
    code: Text


class ValidationDetails(WireModel):
    kind: Literal["VALIDATION"]
    issues: tuple[ValidationIssue, ...]


class RecoveryDetails(WireModel):
    kind: Literal["RECOVERY"]
    current_generation: UUID4


class TransitionDetails(WireModel):
    kind: Literal["TRANSITION"]
    event_type: Text
    reason_code: Text


ErrorDetails = Annotated[
    RevisionDetails | SequenceDetails | PolicyDetails | ValidationDetails
    | RecoveryDetails | TransitionDetails,
    Field(discriminator="kind"),
]


class ApiError(WireModel):
    contract_version: Literal["1"]
    code: ErrorCode
    message_key: Annotated[str, Field(pattern=r"^[a-z][a-z0-9_.]*$")]
    params: dict[str, str]
    correlation_id: UUID4
    details: ErrorDetails | None


class TeamSnapshot(WireModel):
    team_id: UUID4
    player_ids: Annotated[tuple[UUID4, ...], Field(min_length=2, max_length=2)]
    membership_revision: Counter

    @model_validator(mode="after")
    def distinct_players(self) -> Self:
        if len(set(self.player_ids)) != 2:
            raise ValueError("A doubles team needs two distinct players")
        return self


class ParticipantsSnapshot(WireModel):
    team_a: TeamSnapshot
    team_b: TeamSnapshot

    @model_validator(mode="after")
    def distinct_participants(self) -> Self:
        if self.team_a.team_id == self.team_b.team_id:
            raise ValueError("Opponents must be distinct")
        if len(set(self.team_a.player_ids + self.team_b.player_ids)) != 4:
            raise ValueError("A match needs four distinct players")
        return self


class GameSetup(WireModel):
    game_number: Sequence
    starting_server_a: UUID4
    starting_server_b: UUID4
    first_serving_team_id: UUID4
    team_a_end: Literal["END_A", "END_B"]


class GameScore(WireModel):
    game_number: Sequence
    team_a_score: Counter
    team_b_score: Counter


class MatchState(WireModel):
    """Coherent transport state, not a substitute for engine validation."""

    lifecycle: Literal["NOT_STARTED", "IN_PROGRESS", "FINISHED"]
    game_phase: Literal["SETUP", "READY", "PLAYING", "FINISHED"]
    interruption: Literal[
        "NONE", "PAUSED", "TIMEOUT", "CHANGE_ENDS_PENDING", "BETWEEN_GAMES"
    ]
    game_setup: GameSetup
    game_scores: tuple[GameScore, ...]
    serving_team_id: UUID4 | None
    server_player_id: UUID4 | None
    receiver_player_id: UUID4 | None
    server_number: Annotated[int, Field(strict=True, ge=1, le=2)] | None
    team_a_right_player_id: UUID4 | None
    team_b_right_player_id: UUID4 | None
    team_a_end: Literal["END_A", "END_B"]
    timeouts_used_a: Counter
    timeouts_used_b: Counter


class RallyPayload(WireModel):
    winning_team_id: UUID4


class SetupPayload(WireModel):
    setup: GameSetup


class ReasonPayload(WireModel):
    reason: Text | None


class TimeoutStartPayload(WireModel):
    team_id: UUID4
    started_at: AwareDatetime


class TimerEndPayload(WireModel):
    start_event_id: UUID4
    ended_at: AwareDatetime


class EndChangePayload(WireModel):
    game_number: Sequence
    team_a_end_before: Literal["END_A", "END_B"]
    team_a_end_after: Literal["END_A", "END_B"]
    reason: Text


class UndoPayload(WireModel):
    target_event_id: UUID4
    reason: Text | None


class CorrectionPayload(WireModel):
    state: MatchState
    reason: Text
    evidence_refs: Annotated[tuple[UUID4, ...], Field(min_length=1)]


class SubmitPayload(WireModel):
    confirmed_event_seq: Counter
    game_scores: tuple[GameScore, ...]
    winning_team_id: UUID4


class CandidateBase(WireModel):
    event_id: UUID4
    recovery_generation_at_creation: UUID4
    match_id: UUID4
    manifest_id: UUID4
    manifest_revision: Sequence
    grant_id: UUID4
    event_seq: Sequence
    writer_epoch: Sequence
    device_id: UUID4
    actor_id: UUID4
    payload_version: Literal["1"]
    base_match_revision_at_creation: Counter
    anchor_event_seq_at_creation: Counter
    client_created_at: AwareDatetime


class SetupCandidate(CandidateBase):
    event_type: Literal["GAME_SETUP_RECORDED"]
    payload: SetupPayload


class StartCandidate(CandidateBase):
    event_type: Literal["GAME_STARTED"]
    payload: SetupPayload


class RallyCandidate(CandidateBase):
    event_type: Literal["RALLY_WON"]
    payload: RallyPayload


class ReplayCandidate(CandidateBase):
    event_type: Literal["REPLAY_RECORDED"]
    payload: ReasonPayload


class TimeoutStartCandidate(CandidateBase):
    event_type: Literal["TIMEOUT_STARTED"]
    payload: TimeoutStartPayload


class TimeoutEndCandidate(CandidateBase):
    event_type: Literal["TIMEOUT_ENDED"]
    payload: TimerEndPayload


class PauseStartCandidate(CandidateBase):
    event_type: Literal["PAUSE_STARTED"]
    payload: ReasonPayload


class PauseEndCandidate(CandidateBase):
    event_type: Literal["PAUSE_ENDED"]
    payload: TimerEndPayload


class EndChangeCandidate(CandidateBase):
    event_type: Literal["END_CHANGE_CONFIRMED"]
    payload: EndChangePayload


class UndoCandidate(CandidateBase):
    event_type: Literal["UNDO_APPLIED"]
    payload: UndoPayload


class CorrectionCandidate(CandidateBase):
    event_type: Literal["STATE_CORRECTION_APPLIED"]
    payload: CorrectionPayload


class SubmitCandidate(CandidateBase):
    event_type: Literal["SUBMIT_RESULT"]
    payload: SubmitPayload


CandidateEvent = Annotated[
    SetupCandidate | StartCandidate | RallyCandidate | ReplayCandidate
    | TimeoutStartCandidate | TimeoutEndCandidate | PauseStartCandidate
    | PauseEndCandidate | EndChangeCandidate | UndoCandidate
    | CorrectionCandidate | SubmitCandidate,
    Field(discriminator="event_type"),
]


class UploadCommand(WireModel):
    request_id: UUID4
    contract_version: Literal["1"]
    recovery_generation: UUID4
    match_id: UUID4
    manifest_id: UUID4
    manifest_revision: Sequence
    grant_id: UUID4
    writer_epoch: Sequence
    device_id: UUID4
    base_match_revision: Counter
    anchor_event_seq: Counter
    anchor_receipt_or_snapshot_id: UUID4
    candidates: Annotated[tuple[CandidateEvent, ...], Field(min_length=1)]

    @model_validator(mode="after")
    def single_binding_and_order(self) -> Self:
        previous = None
        for candidate in self.candidates:
            for name in ("match_id", "manifest_id", "manifest_revision", "grant_id",
                         "writer_epoch", "device_id"):
                if getattr(candidate, name) != getattr(self, name):
                    raise ValueError(f"candidate {name} differs from upload binding")
            if candidate.recovery_generation_at_creation != self.recovery_generation:
                raise ValueError("Recovery evidence uses a separate intake protocol")
            if previous is not None and candidate.event_seq != previous + 1:
                raise ValueError("Upload candidates must have contiguous increasing sequence")
            previous = candidate.event_seq
        return self


class AcceptedReceipt(WireModel):
    event_id: UUID4
    accepted_recovery_generation: UUID4
    match_id: UUID4
    event_seq: Sequence
    writer_epoch_at_acceptance: Sequence
    accepted_match_revision: Counter
    accepted_at: AwareDatetime
    fingerprint: Digest


class ProcessingStatus(StrEnum):
    ACCEPTED = "ACCEPTED"
    DUPLICATE = "DUPLICATE"
    REANCHOR_REQUIRED = "REANCHOR_REQUIRED"
    REJECTED = "REJECTED"
    REVIEW_REQUIRED = "REVIEW_REQUIRED"


class UploadResponse(WireModel):
    contract_version: Literal["1"]
    accepted_receipts: tuple[AcceptedReceipt, ...]
    processing_status: ProcessingStatus
    current_head: ExecutionHead | None
    error: ApiError | None


class HealthResponse(WireModel):
    status: Literal["ok"]
    service: Literal["backend"]
