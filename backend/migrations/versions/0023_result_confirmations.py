"""Scoped Admin confirmation records and immutable exact-command receipts."""
from alembic import op

revision = '0023_result_confirmations'
down_revision = '0022_match_submissions'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE result_confirmations (
        result_id uuid PRIMARY KEY REFERENCES match_result_versions(id),
        submission_event_id uuid NOT NULL UNIQUE REFERENCES match_submissions(event_id),
        tournament_id uuid NOT NULL,match_id uuid NOT NULL,
        actor_id uuid NOT NULL REFERENCES auth_users(id),reason text NOT NULL,
        confirmed_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )''')
    op.execute('''CREATE TABLE result_command_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id),command_id uuid NOT NULL,
        request_hash text NOT NULL,response jsonb NOT NULL,
        PRIMARY KEY(actor_id,command_id)
    )''')
    for table in ('result_confirmations','result_command_receipts'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; restore only an explicitly verified backup')
