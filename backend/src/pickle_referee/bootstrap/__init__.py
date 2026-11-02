"""Application composition; no business mutation belongs here."""

from fastapi import FastAPI
from fastapi.openapi.utils import get_openapi

from pickle_referee import __version__
from pickle_referee.shared.contracts.export import contract_schemas
from pickle_referee.shared.contracts.models import HealthResponse


def create_app(*, auth_service=None, auth_transport=None) -> FastAPI:
    app = FastAPI(title="Pickle Referee API", version=__version__)
    from pickle_referee.modules.auth.api import install
    install(app, auth_service, auth_transport)
    from pickle_referee.modules.tournaments.api import install as install_tournaments
    install_tournaments(app)
    from pickle_referee.modules.registrations.api import install as install_registrations
    install_registrations(app)
    from pickle_referee.modules.competitions.api import install as install_competitions
    install_competitions(app)
    from pickle_referee.modules.referees.api import install as install_referees
    install_referees(app)
    from pickle_referee.modules.matches.api import install as install_matches
    install_matches(app)
    from pickle_referee.modules.sync.api import install as install_sync
    install_sync(app)
    from pickle_referee.recovery import install as install_recovery
    install_recovery(app)
    from pickle_referee.modules.realtime.api import install as install_realtime
    install_realtime(app)

    @app.get("/health", tags=["system"], response_model=HealthResponse,
             operation_id="get_health")
    def health() -> dict[str, str]:
        """Process liveness only; does not claim database/schema readiness."""
        return {"status": "ok", "service": "backend"}

    def openapi() -> dict:
        if app.openapi_schema is None:
            schema = get_openapi(title=app.title, version=app.version, routes=app.routes)
            schema.setdefault("components", {}).setdefault("schemas", {}).update(
                contract_schemas()
            )
            schema["x-wire-contract-version"] = "1"
            app.openapi_schema = schema
        return app.openapi_schema

    app.openapi = openapi

    return app
