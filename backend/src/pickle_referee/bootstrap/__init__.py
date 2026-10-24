"""Application composition; no business mutation belongs here."""

from fastapi import FastAPI

from pickle_referee import __version__


def create_app() -> FastAPI:
    app = FastAPI(title="Pickle Referee API", version=__version__)

    @app.get("/health", tags=["system"])
    def health() -> dict[str, str]:
        """Process liveness only; does not claim database/schema readiness."""
        return {"status": "ok", "service": "backend"}

    return app
