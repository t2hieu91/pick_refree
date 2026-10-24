"""Local first-admin command. Passwords are accepted only through a hidden prompt."""

import argparse
from getpass import getpass
from uuid import UUID

from pickle_referee.shared.persistence.database import DatabaseSettings, make_engine, make_sessions
from .application import bootstrap_admin


def main() -> None:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--username", required=True)
    parser.add_argument("--tournament-id", required=True, type=UUID)
    parser.add_argument("--new-tournament-name")
    parser.add_argument("--new-tournament-timezone")
    args = parser.parse_args()
    if args.tournament_id.version != 4:
        parser.error("Tournament ID must be UUIDv4")
    # No echo fallback when launched without an interactive terminal.
    import sys
    if not sys.stdin.isatty():
        parser.error("Use an interactive terminal for the hidden password prompt")
    password = getpass("Admin password (15..128 characters): ")
    if password != getpass("Repeat password: "):
        parser.error("Passwords do not match")
    engine = make_engine(DatabaseSettings.from_environment())
    try:
        actor = bootstrap_admin(make_sessions(engine), args.username, password, args.tournament_id,
                                name=args.new_tournament_name, timezone=args.new_tournament_timezone)
        print(f"Scoped admin created: {actor}; tournament: {args.tournament_id}")
    finally:
        engine.dispose()


if __name__ == "__main__":
    main()
