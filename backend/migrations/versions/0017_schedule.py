"""Planned windows are independent of actual execution reservations."""
from alembic import op

revision = '0017_schedule'
down_revision = '0016_bracket_management'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE schedule_entries (
        match_id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        court_id uuid, planned_start timestamptz, planned_end timestamptz,
        playing_order bigint NOT NULL CHECK(playing_order>=0),
        schedule_revision bigint NOT NULL CHECK(schedule_revision>0),
        CHECK(planned_end IS NULL OR (planned_start IS NOT NULL AND planned_start<planned_end)),
        FOREIGN KEY(tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,court_id) REFERENCES courts(tournament_id,id)
    )''')
    op.execute('CREATE INDEX schedule_court_windows ON schedule_entries(tournament_id,court_id,planned_start)')
    op.execute('''CREATE TABLE schedule_versions (
        match_id uuid NOT NULL REFERENCES schedule_entries(match_id), schedule_revision bigint NOT NULL,
        actor_id uuid NOT NULL REFERENCES auth_users(id), reason text NOT NULL,
        document jsonb NOT NULL, recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        PRIMARY KEY(match_id,schedule_revision)
    )''')
    op.execute('''CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON schedule_versions
        FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()''')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
