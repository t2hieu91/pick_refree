"""Referee management adapters sharing T-11 authentication and CSRF."""

from typing import Annotated
from uuid import uuid4

from fastapi import APIRouter, Depends, Query, Request
from fastapi.responses import JSONResponse
from pydantic import UUID4

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.auth.application import AuthService, Principal
from pickle_referee.shared.contracts.models import ApiError, ErrorCode
from .application import RefereeFailure, RefereeService
from .models import (AssignmentCreate, AssignmentHistoryView, AssignmentTransition, AssignmentView,
                     RefereeCreate, RefereeUpdate, RefereeView)

Limit = Annotated[int, Query(ge=1, le=200)]


def service(auth: AuthService = Depends(get_auth_service)) -> RefereeService:
    return RefereeService(auth)


def install(app) -> None:
    @app.exception_handler(RefereeFailure)
    async def referee_error(request: Request, exc: RefereeFailure):
        body = ApiError(contract_version="1", code=ErrorCode(exc.code), params={},
                        message_key=f"referees.{exc.code.lower()}", correlation_id=uuid4(), details=None)
        return JSONResponse(status_code=exc.status, content=body.model_dump(mode="json"), headers={"Cache-Control": "no-store"})

    @app.middleware("http")
    async def referee_cache(request: Request, call_next):
        response = await call_next(request)
        if any(part in request.url.path for part in ("/referees", "/assignments", "/my-assignments", "/unassigned-matches")):
            response.headers["Cache-Control"] = "no-store"
            response.headers["Pragma"] = "no-cache"
        return response

    router = APIRouter(prefix="/api/v1/tournaments/{tournament_id}", tags=["referees"],
                       responses={401: {"model": ApiError}, 403: {"model": ApiError},
                                  409: {"model": ApiError}, 422: {"model": ApiError}, 429: {"model": ApiError}})

    @router.get("/referees", response_model=tuple[RefereeView, ...], operation_id="list_referees")
    def list_referees(tournament_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                      current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_referees(current, tournament_id, after=after, limit=limit)

    @router.post("/referees", response_model=RefereeView, status_code=201, operation_id="create_referee")
    def create_referee(tournament_id: UUID4, command: RefereeCreate,
                       current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_referee(current, tournament_id, command)

    @router.put("/referees/{referee_id}", response_model=RefereeView, operation_id="update_referee")
    def update_referee(tournament_id: UUID4, referee_id: UUID4, command: RefereeUpdate,
                       current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.update_referee(current, tournament_id, referee_id, command)

    @router.post("/assignments", response_model=AssignmentView, status_code=201, operation_id="create_assignment")
    def create_assignment(tournament_id: UUID4, command: AssignmentCreate,
                          current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.create_assignment(current, tournament_id, command)

    @router.get("/assignments/{assignment_id}", response_model=AssignmentView, operation_id="get_assignment")
    def get_assignment(tournament_id: UUID4, assignment_id: UUID4,
                       current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get_assignment(current, tournament_id, assignment_id)

    @router.post("/assignments/{assignment_id}/transition", response_model=AssignmentView, operation_id="transition_assignment")
    def transition_assignment(tournament_id: UUID4, assignment_id: UUID4, command: AssignmentTransition,
                              current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.transition(current, tournament_id, assignment_id, command)

    @router.get("/assignments/{assignment_id}/history", response_model=tuple[AssignmentHistoryView, ...], operation_id="assignment_history")
    def assignment_history(tournament_id: UUID4, assignment_id: UUID4, after_revision: Annotated[int, Query(ge=0)] = 0,
                           limit: Limit = 100, current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.history(current, tournament_id, assignment_id, after_revision=after_revision, limit=limit)

    @router.get("/divisions/{division_id}/assignments", response_model=tuple[AssignmentView, ...], operation_id="list_assignments")
    def list_assignments(tournament_id: UUID4, division_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                         current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_assignments(current, tournament_id, division_id, after=after, limit=limit)

    @router.get("/my-assignments", response_model=tuple[AssignmentView, ...], operation_id="my_assignments")
    def my_assignments(tournament_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                       current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.my_assignments(current, tournament_id, after=after, limit=limit)

    @router.get("/divisions/{division_id}/unassigned-matches", response_model=tuple[UUID4, ...], operation_id="unassigned_matches")
    def unassigned_matches(tournament_id: UUID4, division_id: UUID4, after: UUID4 | None = None, limit: Limit = 100,
                           current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.unassigned_matches(current, tournament_id, division_id, after=after, limit=limit)

    app.include_router(router)
