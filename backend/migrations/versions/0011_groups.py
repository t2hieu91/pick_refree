"""Versioned group membership and immutable round-robin generations."""
from alembic import op

revision = '0011_groups'
down_revision = '0010_presence'
branch_labels = None
depends_on = None


def upgrade():
    op.execute('''CREATE TABLE competition_groups (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        name text NOT NULL CHECK(length(btrim(name)) BETWEEN 1 AND 200),
        row_revision bigint NOT NULL CHECK(row_revision BETWEEN 1 AND 9007199254740991),
        generation_revision bigint NOT NULL DEFAULT 0 CHECK(generation_revision BETWEEN 0 AND 9007199254740991),
        current_generation_id uuid,
        UNIQUE(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id) REFERENCES divisions(tournament_id,id)
    )''')
    op.execute('''CREATE TABLE group_memberships (
        tournament_id uuid NOT NULL, division_id uuid NOT NULL, group_id uuid NOT NULL, team_id uuid NOT NULL,
        PRIMARY KEY(group_id,team_id), UNIQUE(division_id,team_id),
        FOREIGN KEY(tournament_id,division_id,group_id) REFERENCES competition_groups(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,team_id) REFERENCES team_registrations(tournament_id,division_id,id)
    )''')
    op.execute('''CREATE TABLE group_versions (
        group_id uuid NOT NULL REFERENCES competition_groups(id), row_revision bigint NOT NULL,
        document jsonb NOT NULL, PRIMARY KEY(group_id,row_revision)
    )''')
    op.execute('''CREATE TABLE group_generations (
        id uuid PRIMARY KEY, group_id uuid NOT NULL REFERENCES competition_groups(id),
        generation_revision bigint NOT NULL CHECK(generation_revision>0),
        group_revision bigint NOT NULL CHECK(group_revision>0), source jsonb NOT NULL,
        UNIQUE(group_id,generation_revision), UNIQUE(group_id,id)
    )''')
    op.execute('''ALTER TABLE competition_groups ADD FOREIGN KEY(id,current_generation_id)
        REFERENCES group_generations(group_id,id) DEFERRABLE INITIALLY DEFERRED''')
    op.execute('''CREATE TABLE group_pairs (
        generation_id uuid NOT NULL REFERENCES group_generations(id),
        group_id uuid NOT NULL, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        match_id uuid NOT NULL UNIQUE, team_a_id uuid NOT NULL, team_b_id uuid NOT NULL,
        pair_index integer NOT NULL CHECK(pair_index>=0),
        PRIMARY KEY(generation_id,team_a_id,team_b_id), UNIQUE(generation_id,pair_index),
        CHECK(team_a_id<team_b_id),
        FOREIGN KEY(group_id,generation_id) REFERENCES group_generations(group_id,id),
        FOREIGN KEY(tournament_id,division_id,group_id) REFERENCES competition_groups(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,team_a_id) REFERENCES team_registrations(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,division_id,team_b_id) REFERENCES team_registrations(tournament_id,division_id,id)
    )''')
    op.execute('''CREATE TABLE competition_command_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id), command_id uuid NOT NULL,
        tournament_id uuid NOT NULL REFERENCES tournaments(id), request_hash text NOT NULL,
        response jsonb NOT NULL, PRIMARY KEY(actor_id,command_id),
        CHECK(request_hash ~ '^[0-9a-f]{64}$')
    )''')
    for table in ('group_versions', 'group_generations', 'group_pairs', 'competition_command_receipts'):
        op.execute(f'CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} '
                   'FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()')


def downgrade():
    raise RuntimeError('Forward-only; select a verified backup explicitly')
