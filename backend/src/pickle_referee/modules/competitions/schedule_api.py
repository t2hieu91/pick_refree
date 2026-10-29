"""Scoped manual planning, using existing session and CSRF dependencies."""
from typing import Annotated
from fastapi import APIRouter, Depends, Query
from pydantic import UUID4
from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.auth.application import Principal
from pickle_referee.shared.contracts.models import ApiError
from .schedule import ScheduleService
from .schedule_models import SchedulePlanCommand, ScheduleApplyCommand, SchedulePreview, ScheduleEntryView


def service(auth=Depends(get_auth_service)):
    return ScheduleService(auth)


def install(app):
    router = APIRouter(prefix='/api/v1/tournaments/{tournament_id}/divisions/{division_id}/schedule', tags=['competitions'],
                       responses={status: {'model': ApiError} for status in (401, 403, 409, 422, 503)})

    @router.get('', response_model=tuple[ScheduleEntryView, ...], operation_id='list_schedule_matches')
    def rows(tournament_id: UUID4, division_id: UUID4, after: UUID4 | None = None,
             limit: Annotated[int, Query(ge=1, le=200)] = 100,
             current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list(current, tournament_id, division_id, after, limit)

    @router.post('/{match_id}/preview', response_model=SchedulePreview, operation_id='preview_match_schedule')
    def preview(tournament_id: UUID4, division_id: UUID4, match_id: UUID4, command: SchedulePlanCommand,
                current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.preview(current, tournament_id, division_id, match_id, command)

    @router.post('/{match_id}', response_model=ScheduleEntryView, operation_id='plan_match_schedule')
    def save(tournament_id: UUID4, division_id: UUID4, match_id: UUID4, command: ScheduleApplyCommand,
             current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.save(current, tournament_id, division_id, match_id, command)

    app.include_router(router)
