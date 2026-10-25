"""Management HTTP adapter, sharing T-11 cookie/bearer and CSRF dependencies."""

from typing import Annotated
from uuid import uuid4

from fastapi import APIRouter, Depends, Query, Request
from fastapi.responses import JSONResponse
from pydantic import UUID4

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.shared.contracts.models import ApiError, ErrorCode
from .application import TournamentFailure, TournamentService
from .models import (Command, ConfigApplyCommand, ConfigPreviewCommand, ConfigPreviewView,
                     ConfigVersionView, CourtCreate, CourtMetadataView, CourtUpdate, CourtView,
                     DivisionCreate, DivisionUpdate, DivisionView, LifecycleCommand,
                     RuleProfileView, TournamentCreate, TournamentUpdate, TournamentView,
                     approved_profiles)

Limit = Annotated[int, Query(ge=1, le=200)]


def service(auth: AuthService = Depends(get_auth_service)) -> TournamentService:
    return TournamentService(auth)


def install(app) -> None:
    @app.exception_handler(TournamentFailure)
    async def management_error(request: Request, exc: TournamentFailure):
        body = ApiError(contract_version="1", code=ErrorCode(exc.code),
                        message_key=f"tournaments.{exc.code.lower()}", params=exc.params,
                        correlation_id=uuid4(), details=None)
        return JSONResponse(status_code=exc.status, content=body.model_dump(mode="json"),
                            headers={"Cache-Control": "no-store"})

    router = APIRouter(prefix="/api/v1", tags=["tournaments"], responses={
        401: {"model": ApiError}, 403: {"model": ApiError}, 409: {"model": ApiError},
        422: {"model": ApiError}, 503: {"model": ApiError}})

    @router.get("/rule-profiles", response_model=tuple[RuleProfileView, ...], operation_id="list_rule_profiles")
    def profiles(current: Principal = Depends(current_principal)):
        return approved_profiles()

    @router.get("/tournaments", response_model=tuple[TournamentView, ...], operation_id="list_tournaments")
    def list_tournaments(after: UUID4 | None = None, limit: Limit = 100, include_archived: bool = False,
                         current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_tournaments(current, after=after, limit=limit, include_archived=include_archived)

    @router.post("/tournaments", response_model=TournamentView, status_code=201, operation_id="create_tournament")
    def create_tournament(command: TournamentCreate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_tournament(current, command)

    @router.get("/tournaments/{tournament_id}", response_model=TournamentView, operation_id="get_tournament")
    def get_tournament(tournament_id: UUID4, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get(current, "Tournament", tournament_id, tournament_id)

    @router.put("/tournaments/{tournament_id}", response_model=TournamentView, operation_id="update_tournament")
    def update_tournament(tournament_id: UUID4, command: TournamentUpdate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update(current, "Tournament", tournament_id, tournament_id, command)

    @router.delete("/tournaments/{tournament_id}", response_model=TournamentView, operation_id="archive_tournament")
    def archive_tournament(tournament_id: UUID4, command: Command, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.archive(current, "Tournament", tournament_id, tournament_id, command)

    @router.post("/tournaments/{tournament_id}/lifecycle", response_model=TournamentView, operation_id="change_tournament_lifecycle")
    def lifecycle(tournament_id: UUID4, command: LifecycleCommand, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.lifecycle(current, tournament_id, command)

    @router.get("/tournaments/{tournament_id}/divisions", response_model=tuple[DivisionView, ...], operation_id="list_divisions")
    def list_divisions(tournament_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                       include_archived: bool = False, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_children(current, "Division", tournament_id, after=after, limit=limit, include_archived=include_archived)

    @router.post("/tournaments/{tournament_id}/divisions", response_model=DivisionView, status_code=201, operation_id="create_division")
    def create_division(tournament_id: UUID4, command: DivisionCreate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_child(current, "Division", tournament_id, command.division_id, command)

    @router.get("/tournaments/{tournament_id}/divisions/{division_id}", response_model=DivisionView, operation_id="get_division")
    def get_division(tournament_id: UUID4, division_id: UUID4, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get(current, "Division", tournament_id, division_id)

    @router.put("/tournaments/{tournament_id}/divisions/{division_id}", response_model=DivisionView, operation_id="update_division")
    def update_division(tournament_id: UUID4, division_id: UUID4, command: DivisionUpdate,
                        current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update(current, "Division", tournament_id, division_id, command)

    @router.delete("/tournaments/{tournament_id}/divisions/{division_id}", response_model=DivisionView, operation_id="archive_division")
    def archive_division(tournament_id: UUID4, division_id: UUID4, command: Command,
                         current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.archive(current, "Division", tournament_id, division_id, command)

    @router.post("/tournaments/{tournament_id}/divisions/{division_id}/config-preview", response_model=ConfigPreviewView, operation_id="preview_division_config")
    def preview_config(tournament_id: UUID4, division_id: UUID4, command: ConfigPreviewCommand,
                       current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.config_preview(current, tournament_id, division_id, command)

    @router.post("/tournaments/{tournament_id}/divisions/{division_id}/config", response_model=DivisionView, operation_id="apply_division_config")
    def apply_config(tournament_id: UUID4, division_id: UUID4, command: ConfigApplyCommand,
                     current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.config_apply(current, tournament_id, division_id, command)

    @router.get("/tournaments/{tournament_id}/divisions/{division_id}/config-versions", response_model=tuple[ConfigVersionView, ...], operation_id="list_division_config_versions")
    def config_versions(tournament_id: UUID4, division_id: UUID4,
                        after_version: Annotated[int, Query(ge=-1, le=9_007_199_254_740_991)] = -1,
                        limit: Limit = 100, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.config_versions(current, tournament_id, division_id, after=after_version, limit=limit)

    @router.get("/tournaments/{tournament_id}/courts", response_model=tuple[CourtView, ...], operation_id="list_courts")
    def list_courts(tournament_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                    include_archived: bool = False, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_children(current, "Court", tournament_id, after=after, limit=limit, include_archived=include_archived)

    @router.post("/tournaments/{tournament_id}/courts", response_model=CourtMetadataView, status_code=201, operation_id="create_court")
    def create_court(tournament_id: UUID4, command: CourtCreate, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_child(current, "Court", tournament_id, command.court_id, command)

    @router.get("/tournaments/{tournament_id}/courts/{court_id}", response_model=CourtView, operation_id="get_court")
    def get_court(tournament_id: UUID4, court_id: UUID4, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get(current, "Court", tournament_id, court_id)

    @router.put("/tournaments/{tournament_id}/courts/{court_id}", response_model=CourtMetadataView, operation_id="update_court")
    def update_court(tournament_id: UUID4, court_id: UUID4, command: CourtUpdate,
                     current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update(current, "Court", tournament_id, court_id, command)

    @router.delete("/tournaments/{tournament_id}/courts/{court_id}", response_model=CourtMetadataView, operation_id="archive_court")
    def archive_court(tournament_id: UUID4, court_id: UUID4, command: Command,
                      current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.archive(current, "Court", tournament_id, court_id, command)

    app.include_router(router)

    @app.middleware("http")
    async def management_no_cache(request: Request, call_next):
        response = await call_next(request)
        if request.url.path.startswith("/api/v1/tournaments") or request.url.path == "/api/v1/rule-profiles":
            response.headers["Cache-Control"] = "no-store"
            response.headers["Pragma"] = "no-cache"
        return response
