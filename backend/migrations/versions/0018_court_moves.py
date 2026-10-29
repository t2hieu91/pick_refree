"""Owner-confirmed court move requests and append-only decisions."""
from alembic import op

revision = '0018_court_moves'
down_revision = '0017_schedule'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE court_move_requests (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL, match_id uuid NOT NULL,
        requested_by uuid NOT NULL REFERENCES auth_users(id), reason text NOT NULL,
        from_court_id uuid NOT NULL, target_court_id uuid NOT NULL, CHECK(from_court_id<>target_court_id),
        writer_epoch bigint NOT NULL CHECK(writer_epoch>0), grant_id uuid NOT NULL REFERENCES offline_grants(id),
        owner_actor_id uuid NOT NULL, owner_device_id uuid NOT NULL, match_revision_at_request bigint NOT NULL,
        requested_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY(tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,from_court_id) REFERENCES courts(tournament_id,id),
        FOREIGN KEY(tournament_id,target_court_id) REFERENCES courts(tournament_id,id)
    )''')
    op.execute('''CREATE TABLE court_move_events (
        id uuid PRIMARY KEY, request_id uuid NOT NULL REFERENCES court_move_requests(id),
        request_revision bigint NOT NULL CHECK(request_revision>0), actor_id uuid NOT NULL REFERENCES auth_users(id),
        action text NOT NULL CHECK(action IN ('REQUESTED','CANCELLED','CONFIRMED')), reason text NOT NULL,
        document jsonb NOT NULL, recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(request_id,request_revision)
    )''')
    op.execute('''CREATE TABLE court_move_command_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id),command_id uuid NOT NULL,
        request_hash text NOT NULL,response jsonb NOT NULL,PRIMARY KEY(actor_id,command_id)
    )''')
    for table in ('court_move_requests', 'court_move_events', 'court_move_command_receipts'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} '
                   'FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
