"""Immutable final-boundary submissions; official confirmation is separate."""
from alembic import op

revision = '0022_match_submissions'
down_revision = '0021_in_match_corrections'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE match_submissions (
        event_id uuid PRIMARY KEY REFERENCES accepted_match_events(event_id),
        tournament_id uuid NOT NULL,match_id uuid NOT NULL,
        result_id uuid NOT NULL UNIQUE REFERENCES match_result_versions(id),
        writer_epoch bigint NOT NULL CHECK(writer_epoch>0),
        confirmed_event_seq bigint NOT NULL CHECK(confirmed_event_seq>=0),
        actor_id uuid NOT NULL REFERENCES auth_users(id),device_id uuid NOT NULL REFERENCES auth_devices(id),
        submitted_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(match_id,writer_epoch),
        FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )''')
    op.execute('CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON match_submissions FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; restore only an explicitly verified backup')
