"""Approved four-team bracket structure with immutable automatic slot sources."""
from alembic import op

revision = '0014_brackets'
down_revision = '0013_standings'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE bracket_template_versions (
        version text PRIMARY KEY, document jsonb NOT NULL, authority_ref text NOT NULL
    )''')
    op.execute('''INSERT INTO bracket_template_versions VALUES ('TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1',
        '{"semifinals":[["A1","B2"],["B1","A2"]],"final":["WINNER_SF1","WINNER_SF2"],
          "same_group_policy":"WARN_WITH_REASON","bye": false,"lucky_loser": false,"playoff": false}'::jsonb,
        'Human approval2026-10-27;docs/decisions/ledger.json:M6-FOUR-TEAM-CROSS-SF-SOFT-GROUP-20261027')''')
    op.execute('''CREATE TABLE competition_brackets (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        name text NOT NULL CHECK(length(btrim(name)) BETWEEN 1 AND 200),
        template_version text NOT NULL REFERENCES bracket_template_versions(version),
        group_a_id uuid NOT NULL, group_b_id uuid NOT NULL, CHECK(group_a_id<>group_b_id),
        row_revision bigint NOT NULL CHECK(row_revision BETWEEN 1 AND 9007199254740991),
        UNIQUE(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,group_a_id) REFERENCES competition_groups(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,group_b_id) REFERENCES competition_groups(tournament_id,division_id,id)
    )''')
    op.execute('''CREATE TABLE bracket_matches (
        tournament_id uuid NOT NULL, division_id uuid NOT NULL, bracket_id uuid NOT NULL,
        match_id uuid PRIMARY KEY, round_key text NOT NULL, ordinal integer NOT NULL CHECK(ordinal>=0),
        UNIQUE(bracket_id,round_key), UNIQUE(bracket_id,ordinal), UNIQUE(bracket_id,match_id),
        FOREIGN KEY(tournament_id,division_id,bracket_id) REFERENCES competition_brackets(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id)
    )''')
    op.execute('''CREATE TABLE bracket_slots (
        id uuid PRIMARY KEY, bracket_id uuid NOT NULL, match_id uuid NOT NULL,
        side text NOT NULL CHECK(side IN ('A','B')), automatic_source jsonb NOT NULL,
        UNIQUE(match_id,side), UNIQUE(bracket_id,id),
        FOREIGN KEY(bracket_id,match_id) REFERENCES bracket_matches(bracket_id,match_id)
    )''')
    op.execute('''CREATE TABLE bracket_versions (
        bracket_id uuid NOT NULL REFERENCES competition_brackets(id), row_revision bigint NOT NULL,
        document jsonb NOT NULL, PRIMARY KEY(bracket_id,row_revision)
    )''')
    for table in ('bracket_template_versions', 'bracket_matches', 'bracket_slots', 'bracket_versions'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} '
                   'FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
