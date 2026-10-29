from typing import Any, Literal
from pydantic import AwareDatetime, UUID4
from pickle_referee.shared.contracts.models import WireModel, Counter


class DashboardMatch(WireModel):
    id: UUID4
    division_id: UUID4
    division_name: str
    court_id: UUID4 | None
    court_name: str | None
    referee_id: UUID4 | None
    referee_name: str | None
    team_a: tuple[str, ...]
    team_b: tuple[str, ...]
    lifecycle: Literal['NOT_STARTED','IN_PROGRESS','FINISHED']
    interruption: str
    game_scores: tuple[dict[str, int], ...]
    score_call: str | None
    match_revision: Counter
    head_event_seq: Counter
    writer_epoch: Counter
    last_accepted_at: AwareDatetime | None
    last_device_seen_at: AwareDatetime | None
    source_status: Literal['UNKNOWN','RECENT','STALE']
    official_status: Literal['NOT_SUBMITTED','PENDING','CONFIRMED']
    review_warning: bool
    planned_court_id: UUID4 | None = None
    planned_court_name: str | None = None
    actual_court_id: UUID4 | None = None
    actual_court_name: str | None = None
    court_held: bool = False
    planned_start: AwareDatetime | None = None
    planned_end: AwareDatetime | None = None
    schedule_revision: Counter = 0


class DashboardSnapshot(WireModel):
    contract_version: Literal['1'] = '1'
    tournament_id: UUID4
    timezone: str
    stream_id: UUID4
    recovery_generation: UUID4
    snapshot_cursor: Counter
    observed_at: AwareDatetime
    presence_stale_seconds: int | None = None
    matches: tuple[DashboardMatch, ...]


class JournalChange(WireModel):
    entity_type: str
    entity_id: UUID4
    revision: Counter
    operation: str


class JournalEnvelope(WireModel):
    stream_id: UUID4
    cursor: Counter
    changes: tuple[JournalChange, ...]


class JournalReplay(WireModel):
    tournament_id: UUID4
    stream_id: UUID4
    recovery_generation: UUID4
    caught_up_cursor: Counter
    observed_at: AwareDatetime
    events: tuple[JournalEnvelope, ...]


class MatchHistory(WireModel):
    match_id: UUID4
    stream_id: UUID4
    recovery_generation: UUID4
    snapshot_cursor: Counter
    match_revision: Counter
    head_event_seq: Counter
    events: tuple[dict[str, Any], ...]


class PresenceCommand(WireModel):
    recovery_generation: UUID4
    grant_id: UUID4
    writer_epoch: Counter


class PresenceView(WireModel):
    match_id: UUID4
    presence_revision: Counter
    last_seen_at: AwareDatetime
