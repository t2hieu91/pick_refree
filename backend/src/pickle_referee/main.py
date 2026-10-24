"""ASGI entrypoint; application wiring lives in bootstrap."""

from pickle_referee.bootstrap import create_app

app = create_app()
