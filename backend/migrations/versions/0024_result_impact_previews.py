"""Immutable correction proposals and dependency-bound impact tokens."""
from alembic import op

revision = '0024_result_impact_previews'
down_revision = '0023_result_confirmations'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE result_impact_previews (
        id uuid PRIMARY KEY,tournament_id uuid NOT NULL,match_id uuid NOT NULL,
        actor_id uuid NOT NULL REFERENCES auth_users(id),command_id uuid NOT NULL,request_hash text NOT NULL,
        dependencies jsonb NOT NULL,proposal jsonb NOT NULL,impact jsonb NOT NULL,fingerprint text NOT NULL,
        created_at timestamptz NOT NULL DEFAULT clock_timestamp(),UNIQUE(actor_id,command_id),
        FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )''')
    op.execute('CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON result_impact_previews FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; restore only an explicitly verified backup')
