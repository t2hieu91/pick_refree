"""Explicit target only: no .env loading, URL logging or live-database fallback."""

from alembic import context

from pickle_referee.shared.persistence.database import DatabaseSettings, make_engine

settings = DatabaseSettings.from_environment()

if context.is_offline_mode():
    context.configure(url=settings.url, literal_binds=True, dialect_opts={"paramstyle": "named"})
    with context.begin_transaction():
        context.run_migrations()
else:
    engine = make_engine(settings)
    try:
        with engine.connect() as connection:
            context.configure(connection=connection, transaction_per_migration=True)
            with context.begin_transaction():
                context.run_migrations()
    finally:
        engine.dispose()
