"""HTTP adapter: same-origin cookie/CSRF for Web, bound bearer for Mobile."""

from dataclasses import dataclass
import hmac
import json
import os
import ipaddress
from urllib.parse import urlsplit
from uuid import UUID, uuid4

from fastapi import APIRouter, Depends, Request, Response
from fastapi.exceptions import RequestValidationError
from fastapi.responses import JSONResponse
from fastapi.security import APIKeyCookie, HTTPBearer

from pickle_referee.shared.contracts.models import ApiError, ErrorCode
from pickle_referee.shared.persistence.database import DatabaseSettings, make_engine, make_sessions
from .application import AuthFailure, AuthService, Principal
from .models import LoginCommand, LoginResponse, LogoutResponse, RefreshCommand, SessionView

COOKIE = "pickle_session"
cookie_security = APIKeyCookie(name=COOKIE, auto_error=False)
bearer_security = HTTPBearer(auto_error=False)


def get_auth_service(request: Request) -> AuthService:
    """Public HTTP wiring dependency for protected feature routes."""
    return request.app.state.auth_runtime()[0]


def current_principal(request: Request, cookie=Depends(cookie_security),
                      bearer=Depends(bearer_security)) -> Principal:
    """Authenticate transport; callers must also authorize the requested object."""
    return request.app.state.auth_resolve_principal(request, cookie, bearer)


@dataclass(frozen=True)
class AuthTransport:
    origins: tuple[str, ...]
    secure_cookie: bool = True

    def __post_init__(self) -> None:
        if not self.origins:
            raise ValueError("Exact ALLOWED_ORIGINS are required")
        for origin in self.origins:
            url = urlsplit(origin)
            if (url.scheme not in ({"https"} if self.secure_cookie else {"http"})
                    or not url.hostname or url.username or url.password or url.path or url.query
                    or url.fragment or "*" in origin or origin.endswith(":")):
                raise ValueError("Origins must be exact origins matching cookie transport scheme")
            _ = url.port

    @classmethod
    def from_environment(cls) -> "AuthTransport":
        dev = os.environ.get("AUTH_ALLOW_HTTP_DEV") == "true"
        if dev and os.environ.get("APP_ENV") not in {"dev", "test"}:
            raise ValueError("HTTP auth is confined to explicit dev/test mode")
        event_http=os.environ.get('AUTH_ALLOW_HTTP_LOCAL_EVENT')=='true'
        if event_http and (os.environ.get('APP_ENV')!='local_event' or dev):
            raise ValueError('Local-event HTTP requires its separate explicit environment/profile')
        origins = json.loads(os.environ["ALLOWED_ORIGINS"])
        if not isinstance(origins, list) or not all(isinstance(v, str) for v in origins):
            raise ValueError("ALLOWED_ORIGINS must be a JSON array")
        if event_http:
            for origin in origins:
                host=urlsplit(origin).hostname
                if host=='localhost':continue
                address=ipaddress.ip_address(host or '')
                private=address.version==4 and any(address in ipaddress.ip_network(n) for n in ('10.0.0.0/8','172.16.0.0/12','192.168.0.0/16'))
                if not (address.is_loopback or private):raise ValueError('Local-event HTTP origins must be loopback or private IP literals')
        return cls(tuple(origins), secure_cookie=not (dev or event_http))


def install(app, service: AuthService | None = None, transport: AuthTransport | None = None) -> None:
    app.state.auth_service = service
    app.state.auth_transport = transport
    app.state.auth_owned_engine = None
    # Initialized lazily: schema export/health require no DB credentials.
    from threading import Lock
    init_lock = Lock()

    def runtime() -> tuple[AuthService, AuthTransport]:
        if app.state.auth_service is None or app.state.auth_transport is None:
            with init_lock:
                if app.state.auth_service is None or app.state.auth_transport is None:
                    try:
                        config = AuthTransport.from_environment()
                        engine = make_engine(DatabaseSettings.from_environment())
                    except (ValueError, KeyError, TypeError):
                        raise AuthFailure(503, "POLICY_NOT_CONFIGURED") from None
                    app.state.auth_owned_engine = engine
                    app.state.auth_service = AuthService(make_sessions(engine))
                    app.state.auth_transport = config
        return app.state.auth_service, app.state.auth_transport

    def origin(request: Request, config: AuthTransport, *, required: bool = True) -> None:
        supplied = request.headers.get("origin")
        if ((supplied is None and required) or (supplied is not None and supplied not in config.origins)
                or request.headers.get("sec-fetch-site") == "cross-site"):
            raise AuthFailure(403, "FORBIDDEN")
        # HTTPS mode never issues/uses secrets on an HTTP request. Trusted proxy
        # headers are the ASGI server operator's responsibility, not client input here.
        if config.secure_cookie and request.url.scheme != "https":
            raise AuthFailure(403, "FORBIDDEN")

    def principal(request: Request, cookie, bearer) -> Principal:
        auth, config = runtime()
        origin(request, config, required=False)
        if cookie and bearer:
            raise AuthFailure()
        if bearer:
            try:
                device = UUID(request.headers.get("x-device-id", ""))
                if device.version != 4:
                    raise ValueError()
            except ValueError:
                raise AuthFailure() from None
            return auth.authenticate(bearer.credentials, "MOBILE", device)
        if not cookie:
            raise AuthFailure()
        current = auth.authenticate(cookie, "WEB")
        if request.method not in {"GET", "HEAD", "OPTIONS"}:
            origin(request, config)
            token = request.headers.get("x-csrf-token", "")
            if not token.isascii() or not hmac.compare_digest(token, current.csrf or ""):
                raise AuthFailure(403, "FORBIDDEN")
        return current

    app.state.auth_runtime = runtime
    app.state.auth_resolve_principal = principal

    def error_response(status: int, code: str) -> JSONResponse:
        body = ApiError(contract_version="1", code=ErrorCode(code),
                        message_key=f"auth.{code.lower()}", params={}, correlation_id=uuid4(), details=None)
        headers = {"Cache-Control": "no-store", "Pragma": "no-cache"}
        if status == 401:
            headers["WWW-Authenticate"] = "Bearer"
        if status == 429:
            headers["Retry-After"] = "15"
        return JSONResponse(status_code=status, content=body.model_dump(mode="json"), headers=headers)

    @app.exception_handler(AuthFailure)
    async def auth_error(request: Request, exc: AuthFailure):
        return error_response(exc.status, exc.code)

    @app.exception_handler(RequestValidationError)
    async def validation_error(request: Request, exc: RequestValidationError):
        # Never serialize exc.errors(): its input can contain a password/refresh secret.
        return error_response(422, "VALIDATION_FAILED")

    router = APIRouter(prefix="/api/v1/auth", tags=["auth"], responses={
        401: {"model": ApiError}, 403: {"model": ApiError}, 422: {"model": ApiError},
        429: {"model": ApiError}, 503: {"model": ApiError}})

    @router.post("/login", response_model=LoginResponse, operation_id="auth_login")
    def login(command: LoginCommand, request: Request, response: Response):
        auth, config = runtime()
        origin(request, config, required=command.client == "WEB")
        result = auth.login(command)
        if command.client == "WEB":
            response.set_cookie(COOKIE, result.access_token, max_age=86400, httponly=True,
                                secure=config.secure_cookie, samesite="strict", path="/api/v1")
            return result.model_copy(update={"access_token": None})
        return result

    @router.post("/refresh", response_model=LoginResponse, operation_id="auth_refresh")
    def refresh(command: RefreshCommand, request: Request):
        auth, config = runtime()
        origin(request, config, required=False)
        if request.cookies.get(COOKIE):
            raise AuthFailure(403, "FORBIDDEN")
        return auth.refresh(command.refresh_token, command.device_id)

    @router.get("/me", response_model=SessionView, operation_id="auth_me")
    def me(current: Principal = Depends(current_principal)):
        return runtime()[0].me(current)

    @router.post("/logout", response_model=LogoutResponse, operation_id="auth_logout")
    def logout(response: Response, current: Principal = Depends(current_principal)):
        runtime()[0].logout(current)
        if current.client == "WEB":
            response.delete_cookie(COOKIE, path="/api/v1", httponly=True,
                                   secure=runtime()[1].secure_cookie, samesite="strict")
        return LogoutResponse()

    @router.delete("/devices/{device_id}", response_model=LogoutResponse, operation_id="auth_revoke_device")
    def revoke_device(device_id: UUID, current: Principal = Depends(current_principal)):
        runtime()[0].revoke_device(current, device_id)
        return LogoutResponse()

    app.include_router(router)

    @app.middleware("http")
    async def no_cache(request: Request, call_next):
        response = await call_next(request)
        if request.url.path.startswith("/api/v1/auth/"):
            response.headers["Cache-Control"] = "no-store"
            response.headers["Pragma"] = "no-cache"
        return response
