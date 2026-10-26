"""Dev observation contact, separate from accepted scoring/ownership."""
from alembic import op

revision = '0010_presence'
down_revision = '0009_upload'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE match_presence (
        match_id uuid PRIMARY KEY, tournament_id uuid NOT NULL,
        recovery_generation uuid NOT NULL, writer_epoch bigint NOT NULL CHECK(writer_epoch>0),
        actor_id uuid NOT NULL REFERENCES auth_users(id), device_id uuid NOT NULL REFERENCES auth_devices(id),
        presence_revision bigint NOT NULL CHECK(presence_revision BETWEEN 1 AND 9007199254740991),
        last_seen_at timestamptz NOT NULL,
        FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )''')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
