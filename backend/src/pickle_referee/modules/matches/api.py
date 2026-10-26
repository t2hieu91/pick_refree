"""Authenticated checkout routes; no forced handover or default GameSetup."""

from uuid import uuid4

from fastapi import APIRouter, Depends
from fastapi.responses import JSONResponse
from pydantic import UUID4

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.shared.contracts.models import ApiError, ErrorCode
from .application import MatchFailure, MatchService
from .models import AcquireExecutionCommand, CheckoutCommand, CheckoutPreview, OfflinePackage, ReleaseExecutionCommand, MatchPreparation


def service(auth=Depends(get_auth_service)):
    return MatchService(auth)


def install(app):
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

    app.include_router(router)
