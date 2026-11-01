"""One-game Side-out first-to-cap transitions, independent of application IO.

The caller owns event identity/deduplication, authorization, revisions and audit.
All clocks and setup choices are explicit inputs; transport projections are whole
states, including physical ends and timer recovery metadata.
"""

from collections.abc import Mapping
from copy import deepcopy
from dataclasses import dataclass
from datetime import datetime
import re
from types import MappingProxyType
from typing import Any, Literal
from uuid import UUID

ENGINE_SPEC_VERSION = "SIDEOUT_FIRST_TO_CAP_ENGINE_V1"
ErrorCode = Literal["VALIDATION_FAILED", "INVALID_TRANSITION", "POLICY_NOT_CONFIGURED", "UNSUPPORTED_VERSION"]
_MAX_COUNTER = 9007199254740991
_PROFILES = {f"SINGLE_GAME_{target}_SIDEOUT_FIRST_TO_CAP": target for target in (11, 15, 21)}
_EXECUTION_KEYS = {"lifecycle", "game_phase", "interruption", "game_setup", "game_scores",
                   "serving_team_id", "server_player_id", "receiver_player_id", "server_number",
                   "team_a_right_player_id", "team_b_right_player_id", "team_a_end",
                   "timeouts_used_a", "timeouts_used_b"}


class ScoringError(ValueError):
    def __init__(self, code: ErrorCode = "VALIDATION_FAILED", message: str = "Invalid scoring input"):
        self.code = code
        super().__init__(message)


def _require(condition: bool, code: ErrorCode = "VALIDATION_FAILED") -> None:
    if not condition:
        raise ScoringError(code)


def _map(value: object, keys: set[str] | None = None) -> dict[str, Any]:
    _require(isinstance(value, Mapping) and all(isinstance(key, str) for key in value))
    result = dict(value)
    if keys is not None:
        _require(set(result) == keys)
    return result


def _integer(value: object, minimum: int = 0, maximum: int = _MAX_COUNTER) -> int:
    _require(type(value) is int and minimum <= value <= maximum)
    return value


def _uuid(value: object) -> str:
    _require(isinstance(value, str))
    try:
        parsed = UUID(value)
    except ValueError:
        raise ScoringError() from None
    _require(parsed.version == 4 and str(parsed) == value)
    return value


def _reason(value: object, *, nullable: bool = False) -> None:
    _require((nullable and value is None) or
             (isinstance(value, str) and 1 <= len(value) <= 1000 and bool(value.strip())))


def _utc(value: object) -> datetime:
    _require(isinstance(value, str) and bool(re.fullmatch(
        r"\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d{1,6})?(?:Z|\+00:00)", value)))
    try:
        parsed = datetime.fromisoformat(value)
    except ValueError:
        raise ScoringError() from None
    # Some runtimes normalize ISO 24:00 into the next day. The wire contract
    # uses strict RFC3339 calendar/time fields, not normalized rollover input.
    _require((parsed.year, parsed.month, parsed.day, parsed.hour, parsed.minute, parsed.second) ==
             (int(value[:4]), int(value[5:7]), int(value[8:10]),
              int(value[11:13]), int(value[14:16]), int(value[17:19])))
    return parsed


def _stamp(value: object) -> str:
    return _utc(value).isoformat().replace("+00:00", "Z")


def _freeze(value):
    if isinstance(value, Mapping):
        _require(all(isinstance(key, str) for key in value))
        return MappingProxyType({key: _freeze(item) for key, item in value.items()})
    if isinstance(value, (list, tuple)):
        return tuple(_freeze(item) for item in value)
    _require(value is None or type(value) in (str, int, bool))
    return value


def _thaw(value):
    if isinstance(value, Mapping):
        return {key: _thaw(item) for key, item in value.items()}
    if isinstance(value, tuple):
        return [_thaw(item) for item in value]
    return value


@dataclass(frozen=True, slots=True)
class ScoringContext:
    profile_id: str
    target_score: int
    team_a_id: str
    team_b_id: str
    players_a: tuple[str, str]
    players_b: tuple[str, str]
    membership_revision_a: int
    membership_revision_b: int

    def __post_init__(self) -> None:
        _require(isinstance(self.profile_id, str) and self.profile_id in _PROFILES, "UNSUPPORTED_VERSION")
        _require(type(self.target_score) is int and self.target_score == _PROFILES[self.profile_id])
        _require(type(self.players_a) is tuple and type(self.players_b) is tuple and
                 len(self.players_a) == len(self.players_b) == 2)
        for value in (self.team_a_id, self.team_b_id, *self.players_a, *self.players_b):
            _uuid(value)
        _require(self.team_a_id != self.team_b_id and len(set((*self.players_a, *self.players_b))) == 4)
        _integer(self.membership_revision_a)
        _integer(self.membership_revision_b)

    @property
    def timeout_quota(self) -> int:
        return 3 if self.target_score == 21 else 2

    @property
    def change_ends_at(self) -> int:
        return {11: 6, 15: 8, 21: 11}[self.target_score]

    @classmethod
    def from_dict(cls, value: Mapping[str, object]) -> "ScoringContext":
        body = _map(value, {"profile", "participants"})
        profile = _map(body["profile"], {"profile_id", "scoring", "games_to_win", "target_score", "win_by",
                                         "score_cap", "standard_timeouts_per_team", "standard_timeout_seconds", "change_ends_at"})
        _require(isinstance(profile["profile_id"], str) and profile["profile_id"] in _PROFILES, "UNSUPPORTED_VERSION")
        target = _PROFILES[profile["profile_id"]]
        for key in ("games_to_win", "target_score", "win_by", "score_cap", "standard_timeouts_per_team", "standard_timeout_seconds", "change_ends_at"):
            _integer(profile[key])
        _require(profile == {"profile_id": profile["profile_id"], "scoring": "SIDE_OUT_DOUBLES", "games_to_win": 1,
                             "target_score": target, "win_by": 1, "score_cap": target,
                             "standard_timeouts_per_team": 3 if target == 21 else 2,
                             "standard_timeout_seconds": 60, "change_ends_at": {11: 6, 15: 8, 21: 11}[target]})
        participants = _map(body["participants"], {"team_a", "team_b"})
        teams = [_map(participants[key], {"team_id", "player_ids", "membership_revision"}) for key in ("team_a", "team_b")]
        for team in teams:
            _require(isinstance(team["player_ids"], list) and len(team["player_ids"]) == 2)
        return cls(profile["profile_id"], target, teams[0]["team_id"], teams[1]["team_id"],
                   tuple(teams[0]["player_ids"]), tuple(teams[1]["player_ids"]),
                   teams[0]["membership_revision"], teams[1]["membership_revision"])


@dataclass(frozen=True, slots=True)
class EngineState:
    _data: Mapping[str, Any]

    def __post_init__(self) -> None:
        object.__setattr__(self, "_data", _freeze(_map(self._data)))

    def to_dict(self) -> dict[str, Any]:
        return _thaw(self._data)


@dataclass(frozen=True, slots=True)
class UndoFrame:
    """Resolved by a trusted history adapter, never supplied by an upload body."""
    event_id: str
    before: EngineState
    after: EngineState


@dataclass(frozen=True, slots=True)
class TimerView:
    remaining_seconds: int | None
    warning: bool
    auto_resume: Literal[False] = False

    def to_dict(self) -> dict[str, object]:
        return {"remaining_seconds": self.remaining_seconds, "warning": self.warning, "auto_resume": False}


@dataclass(frozen=True, slots=True)
class TransitionResult:
    state: EngineState
    error: ErrorCode | None = None
    timer_view: TimerView | None = None

    def to_dict(self) -> dict[str, object]:
        return {"state": self.state.to_dict(), "error": self.error,
                "timer_view": self.timer_view.to_dict() if self.timer_view else None}


class ScoringHistory:
    """A single game/epoch prefix; control actions end the Undo segment."""
    def __init__(self, engine: 'ScoringEngine', state):
        self.engine = engine
        self.state = engine.validate_state(state)
        self.frames: list[UndoFrame] = []

    def append(self, action):
        kind = action['event_type']
        frame = self.frames[-1] if self.frames else None
        before = self.state
        result = self.engine.apply(before, action, undo_frame=frame if kind == 'UNDO_APPLIED' else None)
        if result.error:
            raise ScoringError(result.error)
        if kind == 'RALLY_WON':
            self.frames.append(UndoFrame(action['event_id'], before, result.state))
        elif kind == 'UNDO_APPLIED':
            self.frames.pop()
        elif kind != 'REPLAY_RECORDED':
            self.frames.clear()
        self.state = result.state
        return result


class ScoringEngine:
    def __init__(self, context: ScoringContext):
        self._context = context

    @property
    def context(self) -> ScoringContext:
        return self._context

    def _roster(self, team: str) -> tuple[str, str]:
        _require(team in (self.context.team_a_id, self.context.team_b_id))
        return self.context.players_a if team == self.context.team_a_id else self.context.players_b

    def _partner(self, team: str, player: str) -> str:
        roster = self._roster(team)
        _require(player in roster)
        return roster[1] if player == roster[0] else roster[0]

    def _setup(self, value: object) -> dict[str, Any]:
        setup = _map(value, {"game_number", "starting_server_a", "starting_server_b", "first_serving_team_id", "team_a_end"})
        _integer(setup["game_number"], 1)
        _require(setup["starting_server_a"] in self.context.players_a and setup["starting_server_b"] in self.context.players_b
                 and setup["first_serving_team_id"] in (self.context.team_a_id, self.context.team_b_id)
                 and setup["team_a_end"] in ("END_A", "END_B"))
        return setup

    def _project(self, state: dict[str, Any]) -> None:
        e = state["execution"]
        ar, br = e["team_a_right_player_id"], e["team_b_right_player_id"]
        state["positions"] = {"team_a_right": ar, "team_a_left": self._partner(self.context.team_a_id, ar),
                              "team_b_right": br, "team_b_left": self._partner(self.context.team_b_id, br)}
        if e["lifecycle"] == "FINISHED":
            for key in ("serving_team_id", "server_player_id", "receiver_player_id", "server_number"):
                e[key] = None
            state["score_call"] = None
            return
        a_serves = e["serving_team_id"] == self.context.team_a_id
        right = e["server_player_id"] == (ar if a_serves else br)
        opponent = self.context.team_b_id if a_serves else self.context.team_a_id
        other_right = br if a_serves else ar
        e["receiver_player_id"] = other_right if right else self._partner(opponent, other_right)
        score = e["game_scores"][0]
        a, b = score["team_a_score"], score["team_b_score"]
        state["score_call"] = f"{a if a_serves else b}-{b if a_serves else a}-{e['server_number']}"

    def ready(self, setup: Mapping[str, object]) -> EngineState:
        setup = deepcopy(self._setup(setup))
        _require(setup["game_number"] == 1, "INVALID_TRANSITION")
        first_a = setup["first_serving_team_id"] == self.context.team_a_id
        state = {"state_version": "2", "profile_id": self.context.profile_id, "execution": {
            "lifecycle": "NOT_STARTED", "game_phase": "READY", "interruption": "NONE", "game_setup": setup,
            "game_scores": [{"game_number": 1, "team_a_score": 0, "team_b_score": 0}],
            "serving_team_id": setup["first_serving_team_id"],
            "server_player_id": setup["starting_server_a"] if first_a else setup["starting_server_b"],
            "receiver_player_id": None, "server_number": 2,
            "team_a_right_player_id": setup["starting_server_a"], "team_b_right_player_id": setup["starting_server_b"],
            "team_a_end": setup["team_a_end"], "timeouts_used_a": 0, "timeouts_used_b": 0},
            "timer": None, "end_change": {"threshold": self.context.change_ends_at, "pending": False, "completed": False},
            "winner_team_id": None, "score_call": None, "positions": {}}
        self._project(state)
        return self.validate_state(state)

    def validate_state(self, value: EngineState | Mapping[str, object]) -> EngineState:
        state = value.to_dict() if isinstance(value, EngineState) else deepcopy(_map(value))
        _map(state, {"state_version", "profile_id", "execution", "timer", "end_change", "winner_team_id", "score_call", "positions"})
        _require(state["state_version"] == "2" and state["profile_id"] == self.context.profile_id, "UNSUPPORTED_VERSION")
        e = _map(state["execution"], _EXECUTION_KEYS)
        setup = self._setup(e["game_setup"])
        _require(setup["game_number"] == 1)
        _require(isinstance(e["game_scores"], list) and len(e["game_scores"]) == 1)
        score = _map(e["game_scores"][0], {"game_number", "team_a_score", "team_b_score"})
        _require(_integer(score["game_number"], 1) == 1)
        a, b = (_integer(score[key], 0, self.context.target_score) for key in ("team_a_score", "team_b_score"))
        for key in ("timeouts_used_a", "timeouts_used_b"):
            _integer(e[key], 0, self.context.timeout_quota)
        end = _map(state["end_change"], {"threshold", "pending", "completed"})
        _require(_integer(end["threshold"]) == self.context.change_ends_at and type(end["pending"]) is bool
                 and type(end["completed"]) is bool and not (end["pending"] and end["completed"]))
        _require((max(a, b) >= self.context.change_ends_at) == (end["pending"] or end["completed"]))
        expected_end = ("END_B" if setup["team_a_end"] == "END_A" else "END_A") if end["completed"] else setup["team_a_end"]
        _require(e["team_a_end"] == expected_end)
        for side, points, team in (("a", a, self.context.team_a_id), ("b", b, self.context.team_b_id)):
            starter = setup[f"starting_server_{side}"]
            _require(e[f"team_{side}_right_player_id"] == (starter if points % 2 == 0 else self._partner(team, starter)))
        if e["lifecycle"] == "FINISHED":
            _require(e["game_phase"] == "FINISHED" and e["interruption"] == "NONE" and state["timer"] is None)
            _require((a == self.context.target_score) != (b == self.context.target_score))
            _require(state["winner_team_id"] == (self.context.team_a_id if a == self.context.target_score else self.context.team_b_id))
            _require(all(e[key] is None for key in ("serving_team_id", "server_player_id", "receiver_player_id", "server_number")))
        else:
            _require(a < self.context.target_score and b < self.context.target_score and state["winner_team_id"] is None)
            _require(e["lifecycle"] in ("NOT_STARTED", "IN_PROGRESS"))
            _require(e["game_phase"] in ("SETUP", "READY") if e["lifecycle"] == "NOT_STARTED" else e["game_phase"] == "PLAYING")
            _require(e["serving_team_id"] in (self.context.team_a_id, self.context.team_b_id))
            _require(e["server_player_id"] in self._roster(e["serving_team_id"]))
            _integer(e["server_number"], 1, 2)
            if e["lifecycle"] == "NOT_STARTED":
                _require(a == b == e["timeouts_used_a"] == e["timeouts_used_b"] == 0 and e["interruption"] == "NONE")
                _require(e["serving_team_id"] == setup["first_serving_team_id"] and e["server_number"] == 2
                         and e["server_player_id"] == (setup["starting_server_a"] if e["serving_team_id"] == self.context.team_a_id else setup["starting_server_b"]))
        _require(e["interruption"] in ("NONE", "TIMEOUT", "PAUSED", "CHANGE_ENDS_PENDING"))
        _require(end["pending"] == (e["interruption"] == "CHANGE_ENDS_PENDING"))
        if e["interruption"] == "NONE":
            _require(state["timer"] is None)
        else:
            _require(e["lifecycle"] == "IN_PROGRESS")
            timer = _map(state["timer"], {"kind", "team_id", "start_event_id", "started_at", "duration_seconds"})
            _uuid(timer["start_event_id"])
            _utc(timer["started_at"])
            kind = {"TIMEOUT": "STANDARD", "PAUSED": "PAUSE", "CHANGE_ENDS_PENDING": "END_CHANGE"}[e["interruption"]]
            _require(timer["kind"] == kind)
            if kind == "STANDARD":
                _require(timer["team_id"] in (self.context.team_a_id, self.context.team_b_id))
                _require(e["timeouts_used_a" if timer["team_id"] == self.context.team_a_id else "timeouts_used_b"] > 0)
            else:
                _require(timer["team_id"] is None)
            _require(timer["duration_seconds"] is None if kind == "PAUSE" else _integer(timer["duration_seconds"]) == 60)
        positions = _map(state["positions"], {"team_a_right", "team_a_left", "team_b_right", "team_b_left"})
        projected = deepcopy(state)
        self._project(projected)
        _require(positions == projected["positions"] and state["score_call"] == projected["score_call"]
                 and e["receiver_player_id"] == projected["execution"]["receiver_player_id"])
        return EngineState(_freeze(state))

    def _action(self, value: Mapping[str, object]) -> dict[str, Any]:
        action = _map(value)
        _require({"event_type", "payload"} <= set(action) <= {"event_type", "payload", "event_id", "client_created_at"})
        kind = action["event_type"]
        _require(isinstance(kind, str))
        payload = _map(action["payload"])
        if "event_id" in action:
            _uuid(action["event_id"])
        if "client_created_at" in action:
            _utc(action["client_created_at"])
        if kind in ("GAME_SETUP_RECORDED", "GAME_STARTED"):
            _map(payload, {"setup"}); self._setup(payload["setup"])
        elif kind == "RALLY_WON":
            _map(payload, {"winning_team_id"}); _uuid(payload["winning_team_id"])
        elif kind == "TIMEOUT_STARTED":
            _map(payload, {"team_id", "started_at"}); _uuid(payload["team_id"]); _utc(payload["started_at"])
        elif kind in ("TIMEOUT_ENDED", "PAUSE_ENDED"):
            _map(payload, {"start_event_id", "ended_at"}); _uuid(payload["start_event_id"]); _utc(payload["ended_at"])
        elif kind in ("REPLAY_RECORDED", "PAUSE_STARTED"):
            _map(payload, {"reason"}); _reason(payload["reason"], nullable=kind == "REPLAY_RECORDED")
        elif kind == "END_CHANGE_CONFIRMED":
            _map(payload, {"game_number", "team_a_end_before", "team_a_end_after", "reason"})
            _integer(payload["game_number"], 1); _reason(payload["reason"])
            _require(payload["team_a_end_before"] in ("END_A", "END_B") and payload["team_a_end_after"] in ("END_A", "END_B"))
        elif kind == "UNDO_APPLIED":
            _map(payload, {"target_event_id", "reason"}); _uuid(payload["target_event_id"]); _reason(payload["reason"], nullable=True)
        elif kind == 'SUBMIT_RESULT':
            _map(payload, {'confirmed_event_seq','game_scores','winning_team_id'})
            _integer(payload['confirmed_event_seq'], 0)
            _uuid(payload['winning_team_id'])
        elif kind != "STATE_CORRECTION_APPLIED":
            raise ScoringError()
        return action

    @staticmethod
    def _timer(action, kind, team, instant):
        _require("event_id" in action)
        return {"kind": kind, "team_id": team, "start_event_id": action["event_id"],
                "started_at": _stamp(instant), "duration_seconds": None if kind == "PAUSE" else 60}

    def apply(self, state: EngineState | Mapping[str, object], action: Mapping[str, object], *, undo_frame: UndoFrame | None = None) -> TransitionResult:
        before = self.validate_state(state)
        out = before.to_dict()
        try:
            command = self._action(action)
            kind, payload = command["event_type"], command["payload"]
            e = out["execution"]
            if kind == 'UNDO_APPLIED':
                _reason(payload['reason'])
                _require(undo_frame is not None and undo_frame.event_id == payload['target_event_id'], 'INVALID_TRANSITION')
                restored = self.validate_state(undo_frame.before)
                target_after = self.validate_state(undo_frame.after).to_dict()
                _require(before.to_dict() == target_after, 'INVALID_TRANSITION')
                previous = restored.to_dict()['execution']
                _require(e['lifecycle'] == previous['lifecycle'] == 'IN_PROGRESS'
                         and e['game_phase'] == previous['game_phase'] == 'PLAYING'
                         and e['interruption'] == previous['interruption'] == 'NONE'
                         and e['game_setup'] == previous['game_setup'], 'INVALID_TRANSITION')
                return TransitionResult(restored)
            if kind == 'SUBMIT_RESULT':
                _require(e['lifecycle']=='FINISHED' and e['game_phase']=='FINISHED', 'INVALID_TRANSITION')
                _require(payload['game_scores']==e['game_scores'] and payload['winning_team_id']==out['winner_team_id'])
                return TransitionResult(before)
            if kind == "STATE_CORRECTION_APPLIED":
                raise ScoringError("POLICY_NOT_CONFIGURED")
            if kind in ("GAME_SETUP_RECORDED", "GAME_STARTED"):
                _require(e["lifecycle"] == "NOT_STARTED", "INVALID_TRANSITION")
                _require(payload["setup"]["game_number"] == 1, "INVALID_TRANSITION")
                if kind == "GAME_SETUP_RECORDED":
                    return TransitionResult(self.ready(payload["setup"]))
                _require(e["game_phase"] == "READY" and payload["setup"] == e["game_setup"], "INVALID_TRANSITION")
                e["lifecycle"], e["game_phase"] = "IN_PROGRESS", "PLAYING"
            else:
                _require(e["lifecycle"] == "IN_PROGRESS" and e["game_phase"] == "PLAYING", "INVALID_TRANSITION")
                if kind in ("RALLY_WON", "REPLAY_RECORDED", "TIMEOUT_STARTED", "PAUSE_STARTED"):
                    _require(e["interruption"] == "NONE", "INVALID_TRANSITION")
                if kind == "RALLY_WON":
                    winner = payload["winning_team_id"]
                    _require(winner in (self.context.team_a_id, self.context.team_b_id))
                    serving = e["serving_team_id"]
                    if winner == serving:
                        side = "a" if winner == self.context.team_a_id else "b"
                        score = e["game_scores"][0]; score[f"team_{side}_score"] += 1
                        e[f"team_{side}_right_player_id"] = self._partner(winner, e[f"team_{side}_right_player_id"])
                        if score[f"team_{side}_score"] == self.context.target_score:
                            e["lifecycle"], e["game_phase"] = "FINISHED", "FINISHED"
                            out["winner_team_id"], out["timer"] = winner, None
                        elif not out["end_change"]["completed"] and score[f"team_{side}_score"] >= self.context.change_ends_at:
                            _require("client_created_at" in command)
                            out["end_change"]["pending"] = True
                            e["interruption"] = "CHANGE_ENDS_PENDING"
                            out["timer"] = self._timer(command, "END_CHANGE", None, command["client_created_at"])
                    elif e["server_number"] == 1:
                        e["server_number"] = 2
                        e["server_player_id"] = self._partner(serving, e["server_player_id"])
                    else:
                        e["serving_team_id"], e["server_number"] = winner, 1
                        e["server_player_id"] = e["team_a_right_player_id"] if winner == self.context.team_a_id else e["team_b_right_player_id"]
                elif kind == "TIMEOUT_STARTED":
                    team = payload["team_id"]
                    _require(team in (self.context.team_a_id, self.context.team_b_id))
                    key = "timeouts_used_a" if team == self.context.team_a_id else "timeouts_used_b"
                    _require(e[key] < self.context.timeout_quota, "INVALID_TRANSITION")
                    e[key] += 1; e["interruption"] = "TIMEOUT"
                    out["timer"] = self._timer(command, "STANDARD", team, payload["started_at"])
                elif kind == "PAUSE_STARTED":
                    _require("client_created_at" in command)
                    e["interruption"] = "PAUSED"
                    out["timer"] = self._timer(command, "PAUSE", None, command["client_created_at"])
                elif kind in ("TIMEOUT_ENDED", "PAUSE_ENDED"):
                    expected = "TIMEOUT" if kind == "TIMEOUT_ENDED" else "PAUSED"
                    _require(e["interruption"] == expected and out["timer"] is not None, "INVALID_TRANSITION")
                    timer = out["timer"]
                    _require(payload["start_event_id"] == timer["start_event_id"], "INVALID_TRANSITION")
                    _require(_utc(payload["ended_at"]) >= _utc(timer["started_at"]), "INVALID_TRANSITION")
                    e["interruption"], out["timer"] = "NONE", None
                elif kind == "END_CHANGE_CONFIRMED":
                    _require(e["interruption"] == "CHANGE_ENDS_PENDING" and out["end_change"]["pending"], "INVALID_TRANSITION")
                    _require(payload["game_number"] == 1 and payload["team_a_end_before"] == e["team_a_end"]
                             and payload["team_a_end_after"] != e["team_a_end"], "INVALID_TRANSITION")
                    e["team_a_end"] = payload["team_a_end_after"]
                    e["interruption"], out["timer"] = "NONE", None
                    out["end_change"]["pending"], out["end_change"]["completed"] = False, True
        except ScoringError as exc:
            return TransitionResult(before, exc.code)
        self._project(out)
        return TransitionResult(self.validate_state(out))

    def observe_timer(self, state: EngineState | Mapping[str, object], at: str) -> TransitionResult:
        before = self.validate_state(state)
        try:
            observed = _utc(at)
            timer = before.to_dict()["timer"]
            if timer is None:
                return TransitionResult(before)
            elapsed = observed - _utc(timer["started_at"])
            micros = (elapsed.days * 86400 + elapsed.seconds) * 1000000 + elapsed.microseconds
            _require(micros >= 0)
            duration = timer["duration_seconds"]
            remaining = None if duration is None else max(0, (duration * 1000000 - micros + 999999) // 1000000)
            return TransitionResult(before, timer_view=TimerView(remaining, remaining is not None and remaining <= 15))
        except ScoringError as exc:
            return TransitionResult(before, exc.code)
