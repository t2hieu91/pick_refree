"""One synchronous SQLAlchemy Session model; explicit environment and target."""

import os
from dataclasses import dataclass, field
from collections.abc import Mapping

from sqlalchemy import create_engine
from sqlalchemy.engine import Engine, URL, make_url
from sqlalchemy.exc import ArgumentError
from sqlalchemy.orm import Session, sessionmaker


class DatabaseConfigurationError(ValueError):
    pass


@dataclass(frozen=True)
class DatabaseSettings:
    app_env: str
    url: URL = field(repr=False)
    expected_database: str

    def __post_init__(self) -> None:
        prefixes = {"dev": "pick_refree_dev_", "test": "pick_refree_test_",
                    "local_event": "pick_refree_event_"}
        if self.app_env not in prefixes:
            raise DatabaseConfigurationError("APP_ENV must be dev, test or local_event")
        if self.url.drivername != "postgresql+psycopg":
            raise DatabaseConfigurationError("Only postgresql+psycopg is supported")
        if self.url.host not in {"127.0.0.1", "::1", "localhost"}:
            raise DatabaseConfigurationError("Database must be local loopback")
        if not self.url.username or not self.url.port:
            raise DatabaseConfigurationError("Explicit database user and port are required")
        if not self.expected_database or self.url.database != self.expected_database:
            raise DatabaseConfigurationError("EXPECTED_DATABASE must match the selected target")
        if not self.expected_database.startswith(prefixes[self.app_env]):
            raise DatabaseConfigurationError("Database name does not match APP_ENV namespace")

    @classmethod
    def from_environment(cls, environ: Mapping[str, str] | None = None) -> "DatabaseSettings":
        values = os.environ if environ is None else environ
        try:
            environment = values["APP_ENV"]
            expected = values["EXPECTED_DATABASE"]
            url = make_url(values["DATABASE_URL"])
        except (KeyError, ValueError, TypeError, ArgumentError):
            raise DatabaseConfigurationError("Explicit valid DB settings are required") from None
        return cls(environment, url, expected)


def make_engine(settings: DatabaseSettings) -> Engine:
    return create_engine(
        settings.url, echo=False, hide_parameters=True,
        connect_args={"connect_timeout": 5, "options": "-c timezone=UTC"},
        pool_pre_ping=True,
    )


def make_sessions(engine: Engine) -> sessionmaker[Session]:
    return sessionmaker(engine, expire_on_commit=False, autoflush=False)
