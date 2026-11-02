"""Restore provenance, immutable device evidence and scoped recovery decisions."""
from alembic import op

revision = '0026_restore_recovery'
down_revision = '0025_result_corrections'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE recovery_restores (
        generation uuid PRIMARY KEY, previous_generation uuid NOT NULL,
        backup_id text NOT NULL, archive_sha256 text NOT NULL,
        restored_at timestamptz NOT NULL DEFAULT clock_timestamp()
    )''')
    op.execute('''CREATE TABLE recovery_match_holds (
        generation uuid NOT NULL REFERENCES recovery_restores(generation),
        match_id uuid NOT NULL REFERENCES matches(id),PRIMARY KEY(generation,match_id)
    )''')
    op.execute('''CREATE TABLE recovery_intakes (
        id uuid PRIMARY KEY,generation uuid NOT NULL REFERENCES recovery_restores(generation),
        match_id uuid NOT NULL REFERENCES matches(id),actor_id uuid NOT NULL REFERENCES auth_users(id),
        device_id uuid NOT NULL,command_id uuid NOT NULL,fingerprint text NOT NULL,
        document jsonb NOT NULL,comparison jsonb NOT NULL,
        received_at timestamptz NOT NULL DEFAULT clock_timestamp(),UNIQUE(actor_id,command_id),
        FOREIGN KEY(actor_id,device_id) REFERENCES auth_devices(user_id,id)
    )''')
    op.execute('CREATE INDEX recovery_intake_match ON recovery_intakes(generation,match_id)')
    op.execute('''CREATE TABLE recovery_decisions (
        id uuid PRIMARY KEY,generation uuid NOT NULL REFERENCES recovery_restores(generation),
        match_id uuid NOT NULL REFERENCES matches(id),actor_id uuid NOT NULL REFERENCES auth_users(id),
        command_id uuid NOT NULL,fingerprint text NOT NULL,evidence_count bigint NOT NULL,
        preview_fingerprint text NOT NULL,reason text NOT NULL,evidence_source text NOT NULL,
        document jsonb NOT NULL,decided_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(actor_id,command_id)
    )''')
    for table in ('recovery_restores','recovery_match_holds','recovery_intakes','recovery_decisions'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')
    op.execute('''CREATE FUNCTION recovery_is_held(target uuid) RETURNS boolean LANGUAGE sql STABLE AS $$
        SELECT EXISTS(SELECT 1 FROM recovery_match_holds h JOIN server_state s ON s.recovery_generation=h.generation
            WHERE h.match_id=target AND NOT EXISTS(SELECT 1 FROM recovery_decisions d
                WHERE d.generation=h.generation AND d.match_id=h.match_id AND d.evidence_count=
                    (SELECT count(*) FROM recovery_intakes i WHERE i.generation=h.generation AND i.match_id=h.match_id)))
    $$''')
    op.execute('''CREATE FUNCTION guard_recovery_match() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
            IF recovery_is_held(NEW.match_id) THEN
                RAISE EXCEPTION 'RECOVERY_RECONCILIATION_REQUIRED' USING ERRCODE='55000';
            END IF;
            RETURN NEW;
        END $$''')
    op.execute('CREATE TRIGGER recovery_grant_fence BEFORE INSERT ON offline_grants FOR EACH ROW EXECUTE FUNCTION guard_recovery_match()')


def downgrade():
    raise RuntimeError('Forward-only; recovery evidence must be preserved')
