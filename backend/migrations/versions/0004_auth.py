"""Persistent local authentication and explicitly scoped roles."""

from alembic import op

revision = "0004_auth"
down_revision = "0003_history_guards"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("""CREATE TABLE auth_users (
        id uuid PRIMARY KEY, username text NOT NULL UNIQUE,
        password_hash text NOT NULL, disabled boolean NOT NULL DEFAULT false,
        failed_attempts integer NOT NULL DEFAULT 0 CHECK (failed_attempts>=0),
        locked_until timestamptz,
        CHECK (username ~ '^[a-z0-9][a-z0-9_.-]{2,63}$')
    )""")
    op.execute("""CREATE TABLE auth_roles (
        id uuid PRIMARY KEY, user_id uuid NOT NULL REFERENCES auth_users(id),
        tournament_id uuid NOT NULL REFERENCES tournaments(id),
        division_id uuid, match_id uuid,
        role text NOT NULL CHECK (role IN ('ADMIN','REFEREE')),
        revoked_at timestamptz,
        CHECK (match_id IS NULL OR division_id IS NOT NULL),
        CHECK (role<>'REFEREE' OR match_id IS NOT NULL),
        FOREIGN KEY (tournament_id,division_id) REFERENCES divisions(tournament_id,id),
        FOREIGN KEY (tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        UNIQUE NULLS NOT DISTINCT (user_id,tournament_id,division_id,match_id,role)
    )""")
    op.execute("""CREATE TABLE auth_devices (
        id uuid PRIMARY KEY, user_id uuid NOT NULL REFERENCES auth_users(id),
        label text NOT NULL CHECK (length(label) BETWEEN 1 AND 100),
        revoked_at timestamptz, UNIQUE (user_id,id)
    )""")
    op.execute("""CREATE TABLE auth_sessions (
        id uuid PRIMARY KEY, user_id uuid NOT NULL REFERENCES auth_users(id),
        device_id uuid, kind text NOT NULL CHECK (kind IN ('WEB','MOBILE')),
        access_hash text NOT NULL UNIQUE CHECK (access_hash ~ '^[0-9a-f]{64}$'),
        access_expires_at timestamptz NOT NULL, family_expires_at timestamptz NOT NULL,
        revoked_at timestamptz,
        CHECK (access_expires_at<=family_expires_at),
        CHECK ((kind='MOBILE')=(device_id IS NOT NULL)),
        FOREIGN KEY (user_id,device_id) REFERENCES auth_devices(user_id,id)
    )""")
    op.execute("""CREATE TABLE auth_refresh_tokens (
        token_hash text PRIMARY KEY CHECK (token_hash ~ '^[0-9a-f]{64}$'),
        session_id uuid NOT NULL REFERENCES auth_sessions(id), used_at timestamptz
    )""")
    op.execute("CREATE INDEX auth_refresh_session_idx ON auth_refresh_tokens(session_id)")
    op.execute("CREATE INDEX auth_roles_user_idx ON auth_roles(user_id,tournament_id)")


def downgrade() -> None:
    raise RuntimeError("Destructive authentication downgrade is not supported")
