"""Bounded upload adapter using existing typed contracts and authentication."""

from uuid import uuid4

from fastapi import APIRouter, Depends, Request
from fastapi.responses import JSONResponse
from pydantic import UUID4

from pickle_referee.modules.auth.api import current_principal, get_auth_service
from pickle_referee.modules.matches.application import MatchFailure, MatchService
from pickle_referee.shared.contracts.models import ApiError, ErrorCode, UploadCommand, UploadResponse
from .application import SyncService


MAX_BODY = 2 * 1024 * 1024
MAX_CANDIDATES = 128


class UploadBodyLimit:
    """Bound streaming bodies before FastAPI allocates/parses their JSON tree."""
    def __init__(self, app):
        self.app = app

    async def __call__(self, scope, receive, send):
        if scope["type"] != "http" or not (scope["path"].endswith("/events:upload") or '/recovery/' in scope["path"]):
            return await self.app(scope,receive,send)
        body = bytearray()
        while True:
            message = await receive()
            if message["type"] == "http.disconnect":
                return
            body.extend(message.get("body",b""))
            if len(body) > MAX_BODY:
                error = ApiError(contract_version="1",code=ErrorCode.VALIDATION_FAILED,params={},message_key="sync.body_limit",correlation_id=uuid4(),details=None)
                return await JSONResponse(error.model_dump(mode="json"),status_code=413,headers={"Cache-Control":"no-store"})(scope,receive,send)
            if not message.get("more_body",False):
                break
        async def replay():
            return {"type":"http.request","body":bytes(body),"more_body":False}
        await self.app(scope,replay,send)


def install(app):
    app.add_middleware(UploadBodyLimit)
    router = APIRouter(tags=["sync"])

    @router.post("/api/v1/matches/{match_id}/events:upload",response_model=UploadResponse,
        operation_id="upload_match_events",responses={401:{"model":ApiError},403:{"model":ApiError},409:{"model":ApiError},413:{"model":ApiError},422:{"model":ApiError}})
    def upload(match_id: UUID4, command: UploadCommand, request: Request,
               principal=Depends(current_principal), auth=Depends(get_auth_service)):
        if command.match_id != match_id or len(command.candidates) > MAX_CANDIDATES:
            raise MatchFailure("VALIDATION_FAILED",422)
        return SyncService(MatchService(auth)).upload(principal,command)

    app.include_router(router)
