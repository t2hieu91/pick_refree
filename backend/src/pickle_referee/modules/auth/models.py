"""Auth wire contracts, independently versioned from offline grants."""

from typing import Annotated, Literal

from pydantic import AwareDatetime, Field, UUID4

from pickle_referee.shared.contracts.models import WireModel

Username = Annotated[str, Field(pattern=r"^[a-z0-9][a-z0-9_.-]{2,63}$")]
Secret = Annotated[str, Field(min_length=40, max_length=128, pattern=r"^[A-Za-z0-9_-]+$")]


class LoginCommand(WireModel):
    username: Username
    password: Annotated[str, Field(min_length=15, max_length=128, repr=False)]
    client: Literal["WEB", "MOBILE"]
    device_label: Annotated[str, Field(min_length=1, max_length=100)] = "Mobile"


class RefreshCommand(WireModel):
    refresh_token: Annotated[Secret, Field(repr=False)]
    device_id: UUID4


class ScopeGrant(WireModel):
    tournament_id: UUID4
    division_id: UUID4 | None
    match_id: UUID4 | None
    role: Literal["ADMIN", "REFEREE"]


class SessionView(WireModel):
    actor_id: UUID4
    device_id: UUID4 | None
    client: Literal["WEB", "MOBILE"]
    access_expires_at: AwareDatetime
    family_expires_at: AwareDatetime
    csrf_token: str | None
    grants: tuple[ScopeGrant, ...]


class LoginResponse(WireModel):
    session: SessionView
    access_token: Annotated[Secret | None, Field(repr=False)]
    refresh_token: Annotated[Secret | None, Field(repr=False)]


class LogoutResponse(WireModel):
    revoked: Literal[True] = True
    preserve_local_pending_data: Literal[True] = True
