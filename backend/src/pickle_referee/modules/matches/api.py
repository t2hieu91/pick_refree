"""Authenticated checkout routes; no forced handover or default GameSetup."""

from uuid import uuid4

from fastapi import APIRouter, Depends, Query
from fastapi.responses import JSONResponse
from pydantic import UUID4

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.shared.contracts.models import ApiError, ErrorCode
from .application import MatchFailure, MatchService
from .models import AcquireExecutionCommand, CheckoutCommand, CheckoutPreview, OfflinePackage, ReleaseExecutionCommand, MatchPreparation
from .models import MatchCommand
from .court_move_models import CourtMoveRequest, CourtMoveConfirm, CourtMoveView
from .court_moves import CourtMoveService
from .handover_models import HandoverRequest, HandoverPrepare, HandoverAccept, HandoverView
from .handovers import HandoverService
from .forced_handovers import ForcedHandoverService
from .forced_models import ForcedHandoverView, ForcedReconciliation, ForcedAccept, HandoverEvidence
from .corrections import CorrectionService
from .correction_models import CorrectionView, CorrectionProposal, CorrectionPreview, CorrectionApproval, CorrectionAccept
from .results import ResultService
from .result_models import ResultReview, ResultConfirmation, ResultRecord
from .result_impacts import ResultImpactService
from .result_impact_models import ResultImpactCommand, ResultImpactContext, ResultImpactPreview
from .result_impact_models import ResultImpactApply
from .result_corrections import ResultCorrectionService


def service(auth=Depends(get_auth_service)):
    return MatchService(auth)


def install(app):
    from pickle_referee.shared.persistence.transactions import RecoveryRequired

    @app.exception_handler(RecoveryRequired)
    async def recovery_failure(request, error):
        return JSONResponse(status_code=409, content=ApiError(contract_version='1',code=ErrorCode.RECOVERY_RECONCILIATION_REQUIRED,params={},message_key='sync.recovery_reconciliation_required',correlation_id=uuid4(),details=None).model_dump(mode='json'),headers={'Cache-Control':'no-store'})

    @app.exception_handler(MatchFailure)
    async def failure(request, error):
        body = ApiError(contract_version="1",code=ErrorCode(error.code),params={},message_key=f"matches.{error.code.lower()}",correlation_id=uuid4(),details=None)
        return JSONResponse(status_code=error.status,content=body.model_dump(mode="json"),headers={"Cache-Control":"no-store"})

    @app.middleware("http")
    async def no_cache(request, call_next):
        response = await call_next(request)
        if request.url.path.startswith("/api/v1/matches/"):
            response.headers["Cache-Control"] = "no-store"
            response.headers["Pragma"] = "no-cache"
        return response

    router = APIRouter(prefix="/api/v1/matches/{match_id}",tags=["matches"],responses={401:{"model":ApiError},403:{"model":ApiError},409:{"model":ApiError},422:{"model":ApiError}})

    @router.get('/result',response_model=ResultReview|None,operation_id='get_match_result_review')
    def result_review(match_id: UUID4,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultService(auth).get(principal,match_id)

    @router.get('/result/history',response_model=tuple[ResultRecord,...],operation_id='get_result_history')
    def result_history(match_id:UUID4,after:int=Query(default=0,ge=0),limit:int=Query(default=50,ge=1,le=200),principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultService(auth).history(principal,match_id,after,limit)

    @router.get('/result/evidence',response_model=tuple[HandoverEvidence,...],operation_id='get_result_evidence')
    def result_evidence(match_id:UUID4,after:UUID4|None=None,limit:int=Query(default=50,ge=1,le=200),principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultService(auth).evidence(principal,match_id,after,limit)

    @router.get('/result/correction-context',response_model=ResultImpactContext,operation_id='get_result_correction_context')
    def result_context(match_id: UUID4,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultImpactService(auth).context(principal,match_id)

    @router.post('/result/correction-preview',response_model=ResultImpactPreview,operation_id='preview_result_correction')
    def result_preview(match_id: UUID4,command:ResultImpactCommand,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultImpactService(auth).preview(principal,match_id,command)

    @router.post('/result/corrections',response_model=ResultReview,operation_id='apply_result_correction')
    def result_correction(match_id:UUID4,command:ResultImpactApply,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultCorrectionService(auth).apply(principal,match_id,command)

    @router.post('/result/confirm',response_model=ResultReview,operation_id='confirm_match_result')
    def confirm_result(match_id: UUID4,command:ResultConfirmation,principal=Depends(current_principal),auth=Depends(get_auth_service)):
        return ResultService(auth).confirm(principal,match_id,command)

    @router.get("/offline-preview",response_model=CheckoutPreview,operation_id="preview_offline_checkout")
    def preview(match_id: UUID4, principal=Depends(current_principal), app_service=Depends(service)):
        return app_service.preview(principal, match_id)

    @router.get("/preparation",response_model=MatchPreparation,operation_id="get_match_preparation")
    def preparation(match_id: UUID4, principal=Depends(current_principal), app_service=Depends(service)):
        return app_service.preparation(principal, match_id)

    @router.post("/offline-package",response_model=OfflinePackage,operation_id="checkout_offline_match")
    def checkout(match_id: UUID4, command: CheckoutCommand, principal=Depends(current_principal), app_service=Depends(service)):
        return app_service.checkout(principal, match_id, command)

    @router.get("/offline-package",response_model=OfflinePackage,operation_id="get_offline_package")
    def package(match_id: UUID4, principal=Depends(current_principal), app_service=Depends(service)):
        return app_service.get_package(principal, match_id)

    @router.post("/execution:acquire",response_model=OfflinePackage,operation_id="acquire_match_execution")
    def acquire(match_id: UUID4, command: AcquireExecutionCommand, principal=Depends(current_principal), app_service=Depends(service)):
        return app_service.acquire(principal, match_id, command)

    @router.post("/execution:release",response_model=OfflinePackage,operation_id="release_match_execution")
    def release(match_id: UUID4, command: ReleaseExecutionCommand, principal=Depends(current_principal), app_service=Depends(service)):
        return app_service.release(principal, match_id, command)

    def court_moves(auth=Depends(get_auth_service)):
        return CourtMoveService(auth)

    @router.get('/court-moves', response_model=tuple[CourtMoveView, ...], operation_id='list_court_moves')
    def list_moves(match_id: UUID4, principal=Depends(current_principal), app_service=Depends(court_moves)):
        return app_service.list(principal, match_id)

    @router.post('/court-moves', response_model=CourtMoveView, operation_id='request_court_move')
    def request_move(match_id: UUID4, command: CourtMoveRequest, principal=Depends(current_principal), app_service=Depends(court_moves)):
        return app_service.admin(principal, match_id, command)

    @router.post('/court-moves/{request_id}/cancel', response_model=CourtMoveView, operation_id='cancel_court_move')
    def cancel_move(match_id: UUID4, request_id: UUID4, command: MatchCommand,
                    principal=Depends(current_principal), app_service=Depends(court_moves)):
        return app_service.admin(principal, match_id, command, request_id)

    @router.post('/court-moves/{request_id}/confirm', response_model=OfflinePackage, operation_id='confirm_court_move')
    def confirm_move(match_id: UUID4, request_id: UUID4, command: CourtMoveConfirm,
                     principal=Depends(current_principal), app_service=Depends(court_moves)):
        return app_service.confirm(principal, match_id, request_id, command)

    def handovers(auth=Depends(get_auth_service)):
        return HandoverService(auth)

    @router.get('/handovers', response_model=tuple[HandoverView, ...], operation_id='list_normal_handovers')
    def list_handovers(match_id: UUID4, principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.list(principal, match_id)

    @router.get('/handovers/{request_id}', response_model=HandoverView, operation_id='get_normal_handover')
    def get_handover(match_id: UUID4, request_id: UUID4, principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.get(principal, match_id, request_id)

    @router.post('/handovers', response_model=HandoverView, operation_id='request_normal_handover')
    def request_handover(match_id: UUID4, command: HandoverRequest, principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.request(principal, match_id, command)

    @router.post('/handovers/{request_id}/cancel', response_model=HandoverView, operation_id='cancel_normal_handover')
    def cancel_handover(match_id: UUID4, request_id: UUID4, command: MatchCommand, principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.cancel(principal, match_id, request_id, command)

    @router.post('/handovers/{request_id}/prepare', response_model=HandoverView, operation_id='prepare_normal_handover')
    def prepare_handover(match_id: UUID4, request_id: UUID4, command: HandoverPrepare, principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.prepare(principal, match_id, request_id, command)

    @router.post('/handovers/{request_id}/accept', response_model=OfflinePackage, operation_id='accept_normal_handover')
    def accept_handover(match_id: UUID4, request_id: UUID4, command: HandoverAccept, principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.accept(principal, match_id, request_id, command)

    def forced_handovers(auth=Depends(get_auth_service)):
        return ForcedHandoverService(auth)

    def corrections(auth=Depends(get_auth_service)):
        return CorrectionService(auth)

    @router.get('/corrections',response_model=tuple[CorrectionView,...],operation_id='list_in_match_corrections')
    def list_corrections(match_id: UUID4,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.list(principal,match_id)

    @router.post('/corrections',response_model=CorrectionView,operation_id='request_in_match_correction')
    def request_correction(match_id: UUID4,command: MatchCommand,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.request(principal,match_id,command)

    @router.get('/corrections/{request_id}',response_model=CorrectionView,operation_id='get_in_match_correction')
    def get_correction(match_id: UUID4,request_id: UUID4,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.get(principal,match_id,request_id)

    @router.post('/corrections/{request_id}/cancel',response_model=CorrectionView,operation_id='cancel_in_match_correction')
    def cancel_correction(match_id: UUID4,request_id: UUID4,command: MatchCommand,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.cancel(principal,match_id,request_id,command)

    @router.post('/corrections/{request_id}/prepare',response_model=CorrectionView,operation_id='prepare_in_match_correction')
    def prepare_correction(match_id: UUID4,request_id: UUID4,command: HandoverPrepare,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.prepare(principal,match_id,request_id,command)

    @router.post('/corrections/{request_id}/preview',response_model=CorrectionPreview,operation_id='preview_in_match_correction')
    def preview_correction(match_id: UUID4,request_id: UUID4,command: CorrectionProposal,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.preview(principal,match_id,request_id,command)

    @router.post('/corrections/{request_id}/approve',response_model=CorrectionView,operation_id='approve_in_match_correction')
    def approve_correction(match_id: UUID4,request_id: UUID4,command: CorrectionApproval,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.approve(principal,match_id,request_id,command)

    @router.post('/corrections/{request_id}/accept',response_model=OfflinePackage,operation_id='accept_in_match_correction')
    def accept_correction(match_id: UUID4,request_id: UUID4,command: CorrectionAccept,principal=Depends(current_principal),app_service=Depends(corrections)):
        return app_service.accept(principal,match_id,request_id,command)

    @router.get('/forced-handovers',response_model=tuple[ForcedHandoverView,...],operation_id='list_forced_handovers')
    def list_forced(match_id: UUID4,principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.list(principal,match_id)

    @router.post('/forced-handovers',response_model=ForcedHandoverView,operation_id='force_handover')
    def force_handover(match_id: UUID4,command: HandoverRequest,principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.force(principal,match_id,command)

    @router.get('/forced-handovers/{request_id}',response_model=ForcedHandoverView,operation_id='get_forced_handover')
    def get_forced(match_id: UUID4,request_id: UUID4,principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.get(principal,match_id,request_id)

    @router.get('/forced-handovers/{request_id}/evidence',response_model=tuple[HandoverEvidence,...],operation_id='get_handover_evidence')
    def evidence(match_id: UUID4,request_id: UUID4,principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.evidence(principal,match_id,request_id)

    @router.post('/forced-handovers/{request_id}/reconcile',response_model=ForcedHandoverView,operation_id='reconcile_forced_handover')
    def reconcile_forced(match_id: UUID4,request_id: UUID4,command: ForcedReconciliation,principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.reconcile(principal,match_id,request_id,command)

    @router.post('/forced-handovers/{request_id}/accept',response_model=OfflinePackage,operation_id='accept_forced_handover')
    def accept_forced(match_id: UUID4,request_id: UUID4,command: ForcedAccept,principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.accept(principal,match_id,request_id,command)

    from typing import Annotated
    incoming = APIRouter(prefix='/api/v1/normal-handovers', tags=['matches'], responses={401: {'model': ApiError}, 403: {'model': ApiError}})

    @incoming.get('/forced-incoming',response_model=tuple[ForcedHandoverView,...],operation_id='incoming_forced_handovers')
    def forced_incoming(after: UUID4 | None=None,limit: Annotated[int,Query(ge=1,le=200)]=100,
                        principal=Depends(current_principal),app_service=Depends(forced_handovers)):
        return app_service.incoming(principal,after,limit)

    @incoming.get('/incoming', response_model=tuple[HandoverView, ...], operation_id='incoming_normal_handovers')
    def incoming_handovers(after: UUID4 | None = None, limit: Annotated[int, Query(ge=1, le=200)] = 100,
                          principal=Depends(current_principal), app_service=Depends(handovers)):
        return app_service.incoming(principal, after, limit)

    app.include_router(incoming)
    app.include_router(router)
