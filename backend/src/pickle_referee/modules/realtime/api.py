"""Authenticated observation transport; the durable journal is the live buffer."""

import asyncio
from uuid import uuid4

from fastapi import APIRouter, Depends, Query, Response, WebSocket, WebSocketDisconnect
from fastapi.responses import JSONResponse
from pydantic import UUID4
from starlette.concurrency import run_in_threadpool

from pickle_referee.modules.auth.api import COOKIE, current_principal, get_auth_service
from pickle_referee.modules.auth.application import AuthFailure
from .application import RealtimeFailure, RealtimeService
from .models import DashboardSnapshot, JournalReplay, MatchHistory, PresenceCommand, PresenceView


def service(auth=Depends(get_auth_service)):
    return RealtimeService(auth)


def install(app):
    @app.exception_handler(RealtimeFailure)
    async def failure(request, error):
        return JSONResponse(status_code=error.status, content={
            'contract_version':'1','code':error.code,'message_key':'realtime.reset_required',
            'params':{},'correlation_id':str(uuid4()),'details':None}, headers={'Cache-Control':'no-store'})

    router=APIRouter(prefix='/api/v1/tournaments/{tournament_id}/dashboard', tags=['realtime'])

    @app.post('/api/v1/matches/{match_id}/presence',response_model=PresenceView,
              operation_id='record_match_presence',tags=['realtime'])
    def presence(match_id: UUID4, command: PresenceCommand,
                 principal=Depends(current_principal),api=Depends(service)):
        return api.presence(principal,match_id,command)

    @router.get('/snapshot', response_model=DashboardSnapshot, operation_id='get_dashboard_snapshot')
    def snapshot(tournament_id: UUID4, response: Response, principal=Depends(current_principal), api=Depends(service)):
        response.headers['Cache-Control']='no-store'
        return api.snapshot(principal,tournament_id)

    @router.get('/journal', response_model=JournalReplay, operation_id='get_dashboard_journal')
    def journal(tournament_id: UUID4, stream_id: UUID4, response: Response,
                after: int=Query(ge=0,le=9007199254740991),
                principal=Depends(current_principal), api=Depends(service)):
        response.headers['Cache-Control']='no-store'
        return api.replay(principal,tournament_id,stream_id,after)

    @router.get('/matches/{match_id}/history',response_model=MatchHistory,operation_id='get_dashboard_match_history')
    def history(tournament_id: UUID4, match_id: UUID4, response: Response,
                after: int=Query(default=0,ge=0,le=9007199254740991),
                principal=Depends(current_principal),api=Depends(service)):
        response.headers['Cache-Control']='no-store'
        return api.history(principal,tournament_id,match_id,after)

    @router.websocket('/stream')
    async def stream(socket: WebSocket, tournament_id: UUID4):
        try:
            auth,config=socket.app.state.auth_runtime()
            # Browser cookies only. No credential/subscription data in a URL.
            if (socket.query_params or socket.headers.get('authorization')
                    or socket.headers.get('origin') not in config.origins
                    or socket.headers.get('sec-fetch-site')=='cross-site'
                    or (config.secure_cookie and socket.url.scheme!='wss')):
                raise AuthFailure(403,'FORBIDDEN')
            principal=await run_in_threadpool(auth.authenticate,socket.cookies.get(COOKIE,''),'WEB')
            api=RealtimeService(auth)
            # Authorize scope before accepting a socket or exposing cursor/data.
            initial=await run_in_threadpool(api.snapshot,principal,tournament_id)
        except AuthFailure:
            await socket.close(code=1008)
            return
        await socket.accept()
        try:
            subscription=await asyncio.wait_for(socket.receive_json(),timeout=10)
            from uuid import UUID
            known=UUID(subscription['stream_id'])
            cursor=subscription['cursor']
            if (set(subscription)!={'stream_id','cursor'} or isinstance(cursor,bool)
                    or not isinstance(cursor,int) or not 0<=cursor<=9007199254740991):
                raise ValueError('Invalid subscription')
            await socket.send_json({'type':'registered','stream_id':str(initial.stream_id),
                'recovery_generation':str(initial.recovery_generation)})
            while True:
                batch=await run_in_threadpool(api.replay,principal,tournament_id,known,cursor)
                for event in batch.events:
                    await socket.send_json({'type':'change',**event.model_dump(mode='json')})
                    cursor=event.cursor
                if batch.events:
                    await run_in_threadpool(api.delivered,tournament_id,cursor)
                if cursor==batch.caught_up_cursor:
                    await socket.send_json({'type':'caught_up','stream_id':str(batch.stream_id),
                        'recovery_generation':str(batch.recovery_generation),'cursor':cursor,
                        'observed_at':batch.observed_at.isoformat()})
                    # Receive also detects disconnect promptly, without holding DB locks.
                    try:
                        await asyncio.wait_for(socket.receive_text(),timeout=1)
                    except asyncio.TimeoutError:
                        pass
        except RealtimeFailure:
            await socket.send_json({'type':'reset_required'})
            await socket.close(code=1008)
        except AuthFailure:
            await socket.send_json({'type':'auth_required'})
            await socket.close(code=1008)
        except (ValueError,KeyError,TypeError,asyncio.TimeoutError):
            await socket.close(code=1008)
        except (WebSocketDisconnect,OSError):
            pass

    app.include_router(router)
