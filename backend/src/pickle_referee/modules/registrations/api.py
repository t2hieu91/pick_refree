"""Authenticated registration routes; T-11 transport owns cookie/CSRF checks."""

from typing import Annotated
from uuid import uuid4

from fastapi import APIRouter, Depends, Query, Request
from fastapi.responses import JSONResponse
from pydantic import UUID4

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.shared.contracts.models import ApiError, ErrorCode
from .application import RegistrationFailure, RegistrationService
from .models import (PlayerCreate, PlayerUpdate, PlayerView, RegistrationCommand, TeamCreate,
                     TeamRosterPreviewCommand, TeamRosterPreviewView, TeamRosterUpdate, TeamView)

Limit = Annotated[int, Query(ge=1, le=200)]


def service(auth: AuthService = Depends(get_auth_service)) -> RegistrationService:
    return RegistrationService(auth)


def install(app) -> None:
    @app.exception_handler(RegistrationFailure)
    async def registration_error(request: Request, exc: RegistrationFailure):
        body = ApiError(contract_version="1", code=ErrorCode(exc.code),
                        message_key=f"registrations.{exc.code.lower()}", params=exc.params,
                        correlation_id=uuid4(), details=None)
        return JSONResponse(status_code=exc.status, content=body.model_dump(mode="json"),
                            headers={"Cache-Control": "no-store"})

    @app.middleware("http")
    async def registration_cache(request: Request, call_next):
        response = await call_next(request)
        if "/players" in request.url.path or "/teams" in request.url.path:
            response.headers["Cache-Control"] = "no-store"
            response.headers["Pragma"] = "no-cache"
        return response

    router = APIRouter(prefix="/api/v1/tournaments/{tournament_id}", tags=["registrations"])

    @router.get("/players", response_model=tuple[PlayerView, ...], operation_id="list_players")
    def list_players(tournament_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                     include_archived: bool = False, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_players(current, tournament_id, after=after, limit=limit, include_archived=include_archived)

    @router.post("/players", response_model=PlayerView, status_code=201, operation_id="create_player")
    def create_player(tournament_id: UUID4, command: PlayerCreate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_player(current, tournament_id, command)

    @router.get("/players/{player_id}", response_model=PlayerView, operation_id="get_player")
    def get_player(tournament_id: UUID4, player_id: UUID4, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get_player(current, tournament_id, player_id)

    @router.put("/players/{player_id}", response_model=PlayerView, operation_id="update_player")
    def update_player(tournament_id: UUID4, player_id: UUID4, command: PlayerUpdate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update_player(current, tournament_id, player_id, command)

    @router.delete("/players/{player_id}", response_model=PlayerView, operation_id="archive_player")
    def archive_player(tournament_id: UUID4, player_id: UUID4, command: RegistrationCommand, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update_player(current, tournament_id, player_id, command, archive=True)

    @router.get("/divisions/{division_id}/teams", response_model=tuple[TeamView, ...], operation_id="list_teams")
    def list_teams(tournament_id: UUID4, division_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                   include_archived: bool = False, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_teams(current, tournament_id, division_id, after=after, limit=limit, include_archived=include_archived)

    @router.post("/divisions/{division_id}/teams", response_model=TeamView, status_code=201, operation_id="create_team")
    def create_team(tournament_id: UUID4, division_id: UUID4, command: TeamCreate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_team(current, tournament_id, division_id, command)

    @router.get("/divisions/{division_id}/teams/{team_id}", response_model=TeamView, operation_id="get_team")
    def get_team(tournament_id: UUID4, division_id: UUID4, team_id: UUID4, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get_team(current, tournament_id, division_id, team_id)

    @router.post("/divisions/{division_id}/teams/{team_id}/roster-preview", response_model=TeamRosterPreviewView, operation_id="preview_team_roster")
    def preview_team_roster(tournament_id: UUID4, division_id: UUID4, team_id: UUID4, command: TeamRosterPreviewCommand,
                            current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.preview_roster(current, tournament_id, division_id, team_id, command)

    @router.put("/divisions/{division_id}/teams/{team_id}", response_model=TeamView, operation_id="update_team_roster")
    def update_team_roster(tournament_id: UUID4, division_id: UUID4, team_id: UUID4, command: TeamRosterUpdate,
                           current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update_team(current, tournament_id, division_id, team_id, command)

    @router.delete("/divisions/{division_id}/teams/{team_id}", response_model=TeamView, operation_id="archive_team")
    def archive_team(tournament_id: UUID4, division_id: UUID4, team_id: UUID4, command: RegistrationCommand,
                     current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update_team(current, tournament_id, division_id, team_id, command, archive=True)

    app.include_router(router)
