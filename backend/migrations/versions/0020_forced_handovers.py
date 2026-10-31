"""Forced handover review, authoritative reconciliation and immutable approvals."""
from alembic import op

revision = '0020_forced_handovers'
down_revision = '0019_normal_handovers'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE forced_handover_requests (
        id uuid PRIMARY KEY,tournament_id uuid NOT NULL,division_id uuid NOT NULL,match_id uuid NOT NULL,
        requested_by uuid NOT NULL REFERENCES auth_users(id),reason text NOT NULL,
        owner_actor_id uuid NOT NULL REFERENCES auth_users(id),owner_device_id uuid NOT NULL,
        old_assignment_id uuid NOT NULL REFERENCES referee_assignments(id),old_referee_id uuid NOT NULL REFERENCES referees(id),
        target_referee_id uuid NOT NULL REFERENCES referees(id),target_actor_id uuid NOT NULL REFERENCES auth_users(id),
        target_read_role_id uuid REFERENCES auth_roles(id),grant_id uuid NOT NULL REFERENCES offline_grants(id),
        writer_epoch bigint NOT NULL CHECK(writer_epoch>0),review_epoch bigint NOT NULL CHECK(review_epoch>writer_epoch),
        recovery_generation uuid NOT NULL,requested_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY(tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        FOREIGN KEY(owner_actor_id,owner_device_id) REFERENCES auth_devices(user_id,id)
    )''')
    op.execute('''CREATE TABLE forced_handover_events (
        id uuid PRIMARY KEY,request_id uuid NOT NULL REFERENCES forced_handover_requests(id),
        request_revision bigint NOT NULL CHECK(request_revision>0),actor_id uuid NOT NULL REFERENCES auth_users(id),
        action text NOT NULL CHECK(action IN ('REVIEW','PREPARED','COMPLETED')),reason text NOT NULL,
        document jsonb NOT NULL,recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),UNIQUE(request_id,request_revision)
    )''')
    op.execute('''CREATE TABLE forced_handover_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id),command_id uuid NOT NULL,device_id uuid,
        request_hash text NOT NULL,response_kind text NOT NULL CHECK(response_kind IN ('VIEW','PACKAGE')),
        response jsonb NOT NULL,PRIMARY KEY(actor_id,command_id)
    )''')
    op.execute('CREATE INDEX forced_handover_inbox ON forced_handover_requests(target_actor_id,id)')
    op.execute('CREATE INDEX forced_handover_match ON forced_handover_requests(match_id)')
    for table in ('forced_handover_requests','forced_handover_events','forced_handover_receipts'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; restore only an explicitly verified backup')
