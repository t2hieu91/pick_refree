"""Append-only manual bracket decisions, independent of automatic sources."""
from alembic import op

revision = '0016_bracket_management'
down_revision = '0015_bracket_resolutions'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE bracket_management_versions (
        id uuid PRIMARY KEY, bracket_id uuid NOT NULL REFERENCES competition_brackets(id),
        management_revision bigint NOT NULL CHECK(management_revision>0),
        actor_id uuid NOT NULL REFERENCES auth_users(id), reason text NOT NULL CHECK(length(btrim(reason))>=3),
        document jsonb NOT NULL, recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(bracket_id,management_revision), UNIQUE(bracket_id,id)
    )''')
    op.execute('''CREATE TABLE bracket_management_heads (
        bracket_id uuid PRIMARY KEY REFERENCES competition_brackets(id), decision_id uuid NOT NULL,
        FOREIGN KEY(bracket_id,decision_id) REFERENCES bracket_management_versions(bracket_id,id)
    )''')
    op.execute('''CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON bracket_management_versions
        FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()''')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
