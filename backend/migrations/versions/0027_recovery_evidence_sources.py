"""Separate authenticated uploader from an offline device's claimed provenance."""
from alembic import op

revision='0027_recovery_sources'
down_revision='0026_restore_recovery'
branch_labels=None
depends_on=None


def upgrade():
    op.execute('DROP TRIGGER immutable_history ON recovery_intakes')
    op.execute('ALTER TABLE recovery_intakes ADD COLUMN source_actor_id uuid, ADD COLUMN source_device_id uuid')
    op.execute('UPDATE recovery_intakes SET source_actor_id=actor_id,source_device_id=device_id')
    op.execute('ALTER TABLE recovery_intakes ALTER COLUMN source_actor_id SET NOT NULL, ALTER COLUMN source_device_id SET NOT NULL, ALTER COLUMN device_id DROP NOT NULL')
    op.execute('ALTER TABLE recovery_intakes DROP CONSTRAINT recovery_intakes_actor_id_command_id_key')
    op.execute('ALTER TABLE recovery_intakes ADD UNIQUE(generation,actor_id,command_id)')
    op.execute('CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON recovery_intakes FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; preserve offline evidence provenance')
