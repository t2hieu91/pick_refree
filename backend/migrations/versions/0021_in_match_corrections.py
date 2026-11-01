"""Online correction extends the existing owner freeze/accept workflow."""
from alembic import op

revision = '0021_in_match_corrections'
down_revision = '0020_forced_handovers'
branch_labels = None
depends_on = None


def upgrade():
    op.execute("ALTER TABLE normal_handover_events DROP CONSTRAINT normal_handover_events_action_check")
    op.execute("ALTER TABLE normal_handover_events ADD CONSTRAINT normal_handover_events_action_check CHECK(action IN ('REQUESTED','PREPARED','APPROVED','CANCELLED','COMPLETED'))")
    op.execute('''CREATE TABLE in_match_corrections (
        request_id uuid PRIMARY KEY REFERENCES normal_handover_requests(id),
        tournament_id uuid NOT NULL,match_id uuid NOT NULL,
        FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )''')
    op.execute('''CREATE TABLE correction_previews (
        id uuid PRIMARY KEY,request_id uuid NOT NULL REFERENCES in_match_corrections(request_id),
        actor_id uuid NOT NULL REFERENCES auth_users(id),request_revision bigint NOT NULL,
        match_revision bigint NOT NULL,writer_epoch bigint NOT NULL,recovery_generation uuid NOT NULL,
        source text NOT NULL,reason text NOT NULL,before_state jsonb NOT NULL,after_state jsonb NOT NULL,
        fingerprint text NOT NULL,created_at timestamptz NOT NULL DEFAULT clock_timestamp()
    )''')
    op.execute('CREATE INDEX correction_preview_request ON correction_previews(request_id,created_at)')
    for table in ('in_match_corrections','correction_previews'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; restore only an explicitly verified backup')
