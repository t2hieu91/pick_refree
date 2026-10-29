"""Scoped group management through the existing cookie/bearer and CSRF guard."""
from typing import Annotated
from fastapi import APIRouter, Depends, Query
from pydantic import UUID4
from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.auth.application import Principal
from pickle_referee.shared.contracts.models import ApiError
from .application import CompetitionService
from .bracket_models import (BracketStructureCommand, BracketStructurePreview, BracketTemplateCommand,
                             BracketTemplatePreview, BracketCreateCommand, BracketView, BracketResolveCommand,
                             BracketChangeCommand, BracketChangeApply, BracketChangePreview)
from .bracket_store import BracketService
from .models import (GroupView, GroupCreate, GroupMembershipCommand, GroupGenerationCommand,
                     GroupGenerationPreview, GroupGenerationPreviewCommand, GroupOrderSearchCommand,
                     GroupOrderApplyCommand, GroupOrderPreview, GroupStandingsView,
                     StandingRefreshCommand, StandingDecisionCommand, StandingDecisionView)


def service(auth=Depends(get_auth_service)):
    return CompetitionService(auth)


def bracket_service(auth=Depends(get_auth_service)):
    return BracketService(auth)


def install(app):
    router = APIRouter(prefix='/api/v1/tournaments/{tournament_id}/divisions/{division_id}/groups', tags=['competitions'],
                       responses={status: {'model': ApiError} for status in (401, 403, 409, 422, 503)})

    @router.get('', response_model=tuple[GroupView, ...], operation_id='list_groups')
    def list_groups(tournament_id: UUID4, division_id: UUID4, after: UUID4 | None = None,
                    limit: Annotated[int, Query(ge=1, le=200)] = 100,
                    current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.list_groups(current, tournament_id, division_id, after, limit)

    @router.post('', response_model=GroupView, status_code=201, operation_id='create_group')
    def create_group(tournament_id: UUID4, division_id: UUID4, command: GroupCreate,
                     current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.membership(current, tournament_id, division_id, command.group_id, command, create=True)

    @router.get('/{group_id}', response_model=GroupView, operation_id='get_group')
    def get_group(tournament_id: UUID4, division_id: UUID4, group_id: UUID4,
                  current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.get(current, tournament_id, division_id, group_id)

    @router.put('/{group_id}', response_model=GroupView, operation_id='update_group_membership')
    def membership(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: GroupMembershipCommand,
                   current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.membership(current, tournament_id, division_id, group_id, command)

    @router.post('/{group_id}/generation-preview', response_model=GroupGenerationPreview, operation_id='preview_group_generation')
    def preview(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: GroupGenerationPreviewCommand,
                current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.preview(current, tournament_id, division_id, group_id, command)

    @router.post('/{group_id}/generations', response_model=GroupView, operation_id='apply_group_generation')
    def generate(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: GroupGenerationCommand,
                 current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.generate(current, tournament_id, division_id, group_id, command)

    @router.post('/{group_id}/order-preview', response_model=GroupOrderPreview, operation_id='preview_group_order')
    def order_preview(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: GroupOrderSearchCommand,
                      current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.preview_order(current, tournament_id, division_id, group_id, command)

    @router.post('/{group_id}/orders', response_model=GroupView, operation_id='apply_group_order')
    def order_apply(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: GroupOrderApplyCommand,
                    current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.apply_order(current, tournament_id, division_id, group_id, command)

    @router.get('/{group_id}/standings', response_model=GroupStandingsView, operation_id='get_group_standings')
    def standings(tournament_id: UUID4, division_id: UUID4, group_id: UUID4,
                  current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.standings(current, tournament_id, division_id, group_id)

    @router.post('/{group_id}/standings-refresh', response_model=GroupStandingsView, operation_id='refresh_group_standings')
    def refresh_standings(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: StandingRefreshCommand,
                          current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.refresh_standings(current, tournament_id, division_id, group_id, command)

    @router.post('/{group_id}/standing-decisions', response_model=GroupStandingsView, operation_id='decide_group_standings')
    def decide_standings(tournament_id: UUID4, division_id: UUID4, group_id: UUID4, command: StandingDecisionCommand,
                         current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.decide_standings(current, tournament_id, division_id, group_id, command)

    @router.get('/{group_id}/standing-decisions', response_model=tuple[StandingDecisionView, ...], operation_id='group_standing_decisions')
    def decisions(tournament_id: UUID4, division_id: UUID4, group_id: UUID4,
                  after: Annotated[int, Query(ge=0, le=9007199254740991)] = 0,
                  limit: Annotated[int, Query(ge=1, le=200)] = 100,
                  current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.standing_decisions(current, tournament_id, division_id, group_id, after, limit)

    app.include_router(router)
    structural = APIRouter(prefix='/api/v1/tournaments/{tournament_id}/divisions/{division_id}/brackets', tags=['competitions'],
                           responses={status: {'model': ApiError} for status in (401, 403, 409, 422, 503)})

    @structural.post('/structure-preview', response_model=BracketStructurePreview, operation_id='preview_bracket_structure')
    def bracket_preview(tournament_id: UUID4, division_id: UUID4, command: BracketStructureCommand,
                        current: Principal = Depends(current_principal), app_service=Depends(service)):
        return app_service.preview_bracket_structure(current, tournament_id, division_id, command)

    @structural.get('', response_model=tuple[BracketView, ...], operation_id='list_brackets')
    def list_brackets(tournament_id: UUID4, division_id: UUID4, after: UUID4 | None = None,
                      limit: Annotated[int, Query(ge=1, le=200)] = 100,
                      current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.list(current, tournament_id, division_id, after, limit)

    @structural.post('/template-preview', response_model=BracketTemplatePreview, operation_id='preview_bracket_template')
    def preview_template(tournament_id: UUID4, division_id: UUID4, command: BracketTemplateCommand,
                         current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.preview(current, tournament_id, division_id, command)

    @structural.post('', response_model=BracketView, status_code=201, operation_id='create_bracket')
    def create_bracket(tournament_id: UUID4, division_id: UUID4, command: BracketCreateCommand,
                       current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.create(current, tournament_id, division_id, command)

    @structural.get('/{bracket_id}', response_model=BracketView, operation_id='get_bracket')
    def get_bracket(tournament_id: UUID4, division_id: UUID4, bracket_id: UUID4,
                    current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.get(current, tournament_id, division_id, bracket_id)

    @structural.post('/{bracket_id}/resolve', response_model=BracketView, operation_id='resolve_bracket')
    def resolve(tournament_id: UUID4, division_id: UUID4, bracket_id: UUID4, command: BracketResolveCommand,
                current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.resolve(current, tournament_id, division_id, bracket_id, command)

    @structural.post('/{bracket_id}/change-preview', response_model=BracketChangePreview, operation_id='preview_bracket_change')
    def change_preview(tournament_id: UUID4, division_id: UUID4, bracket_id: UUID4, command: BracketChangeCommand,
                       current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.change_preview(current, tournament_id, division_id, bracket_id, command)

    @structural.post('/{bracket_id}/changes', response_model=BracketView, operation_id='change_bracket')
    def change(tournament_id: UUID4, division_id: UUID4, bracket_id: UUID4, command: BracketChangeApply,
               current: Principal = Depends(current_principal), app_service=Depends(bracket_service)):
        return app_service.change(current, tournament_id, division_id, bracket_id, command)

    app.include_router(structural)
    from .schedule_api import install as install_schedule
    install_schedule(app)
