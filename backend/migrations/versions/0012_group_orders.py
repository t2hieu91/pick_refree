"""Immutable group playing orders, separate from planned court times."""
from alembic import op

revision = '0012_group_orders'
down_revision = '0011_groups'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE group_orders (
        id uuid PRIMARY KEY, group_id uuid NOT NULL, generation_id uuid NOT NULL,
        order_revision bigint NOT NULL CHECK(order_revision>0),
        source_group_revision bigint NOT NULL CHECK(source_group_revision>0),
        seed integer NOT NULL, search_budget integer NOT NULL CHECK(search_budget>0),
        ordered_match_ids jsonb NOT NULL CHECK(jsonb_typeof(ordered_match_ids)='array'),
        UNIQUE(group_id,order_revision),
        FOREIGN KEY(group_id,generation_id) REFERENCES group_generations(group_id,id)
    )''')
    op.execute('''CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON group_orders
        FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()''')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
