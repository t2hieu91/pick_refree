"""Immutable resolution snapshots, separate from automatic source declarations."""
from alembic import op

revision = '0015_bracket_resolutions'
down_revision = '0014_brackets'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE bracket_resolution_versions (
        id uuid PRIMARY KEY, bracket_id uuid NOT NULL REFERENCES competition_brackets(id),
        resolution_revision bigint NOT NULL CHECK(resolution_revision BETWEEN 1 AND 9007199254740991),
        source_fingerprint text NOT NULL CHECK(source_fingerprint ~ '^[0-9a-f]{64}$'), document jsonb NOT NULL,
        UNIQUE(bracket_id,resolution_revision), UNIQUE(bracket_id,id)
    )''')
    op.execute('''CREATE TABLE bracket_resolution_heads (
        bracket_id uuid PRIMARY KEY REFERENCES competition_brackets(id), resolution_id uuid NOT NULL,
        FOREIGN KEY(bracket_id,resolution_id) REFERENCES bracket_resolution_versions(bracket_id,id)
    )''')
    op.execute('''CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON bracket_resolution_versions
        FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()''')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
