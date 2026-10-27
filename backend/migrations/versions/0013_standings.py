"""Approved wins policy, immutable standing sources and audited tie decisions."""
from alembic import op

revision = '0013_standings'
down_revision = '0012_group_orders'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE ranking_policy_versions (
        version text PRIMARY KEY, document jsonb NOT NULL, authority_ref text NOT NULL
    )''')
    op.execute('''INSERT INTO ranking_policy_versions(version,document,authority_ref)
        VALUES ('WINS_DESC_ADMIN_TIES_V1',
        '{"criteria":["MATCH_WINS_DESC"],"equal_wins":"ADMIN_REASONED_AUDITED_DECISION"}'::jsonb,
        'Human approval2026-10-27;docs/decisions/ledger.json:T39-WINS-ADMIN-TIES-20261027')''')
    op.execute('''CREATE TABLE group_standing_versions (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL, group_id uuid NOT NULL,
        standing_revision bigint NOT NULL CHECK(standing_revision BETWEEN 1 AND 9007199254740991),
        policy_version text NOT NULL REFERENCES ranking_policy_versions(version),
        source_fingerprint text NOT NULL CHECK(source_fingerprint ~ '^[0-9a-f]{64}$'),
        document jsonb NOT NULL, recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(group_id,standing_revision), UNIQUE(group_id,id),
        FOREIGN KEY(tournament_id,division_id,group_id) REFERENCES competition_groups(tournament_id,division_id,id)
    )''')
    op.execute('''CREATE TABLE group_standing_heads (
        group_id uuid PRIMARY KEY REFERENCES competition_groups(id), standing_id uuid NOT NULL,
        FOREIGN KEY(group_id,standing_id) REFERENCES group_standing_versions(group_id,id)
    )''')
    op.execute('''CREATE TABLE group_standing_decisions (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL, group_id uuid NOT NULL,
        decision_revision bigint NOT NULL CHECK(decision_revision BETWEEN 1 AND 9007199254740991),
        standing_id uuid NOT NULL, source_standing_revision bigint NOT NULL,
        source_fingerprint text NOT NULL CHECK(source_fingerprint ~ '^[0-9a-f]{64}$'),
        policy_version text NOT NULL REFERENCES ranking_policy_versions(version),
        ordered_team_ids jsonb NOT NULL CHECK(jsonb_typeof(ordered_team_ids)='array'),
        actor_id uuid NOT NULL REFERENCES auth_users(id), reason text NOT NULL CHECK(length(btrim(reason))>=3),
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(group_id,decision_revision),
        FOREIGN KEY(group_id,standing_id) REFERENCES group_standing_versions(group_id,id),
        FOREIGN KEY(tournament_id,division_id,group_id) REFERENCES competition_groups(tournament_id,division_id,id)
    )''')
    for table in ('ranking_policy_versions', 'group_standing_versions', 'group_standing_decisions'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} '
                   'FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
