"""Append-only official corrections and quarantined dependency evidence."""
from alembic import op

revision = '0025_result_corrections'
down_revision = '0024_result_impact_previews'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE result_corrections (
        preview_id uuid PRIMARY KEY REFERENCES result_impact_previews(id),
        tournament_id uuid NOT NULL,match_id uuid NOT NULL,actor_id uuid NOT NULL REFERENCES auth_users(id),
        previous_result_id uuid NOT NULL REFERENCES match_result_versions(id),
        result_id uuid NOT NULL UNIQUE REFERENCES match_result_versions(id),
        previous_epoch bigint NOT NULL,writer_epoch bigint NOT NULL,impact jsonb NOT NULL,
        applied_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )''')
    op.execute('CREATE INDEX result_correction_source ON result_corrections(match_id,previous_epoch)')
    op.execute('CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON result_corrections FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; restore only an explicitly verified backup')
