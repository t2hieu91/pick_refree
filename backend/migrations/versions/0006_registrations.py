"""Player presentation metadata and immutable registration command evidence."""

from alembic import op

revision = "0006_registrations"
down_revision = "0005_tournaments"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("ALTER TABLE players ADD COLUMN short_name text, ADD COLUMN archived_at timestamptz")
    op.execute("ALTER TABLE team_registrations ADD COLUMN archived_at timestamptz")
    op.execute("""CREATE TABLE registration_command_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id), command_id uuid NOT NULL,
        tournament_id uuid NOT NULL REFERENCES tournaments(id), request_hash text NOT NULL,
        response jsonb NOT NULL, recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        PRIMARY KEY(actor_id,command_id), CHECK(request_hash ~ '^[0-9a-f]{64}$')
    )""")
    op.execute("""CREATE TABLE registration_roster_previews (
        id uuid PRIMARY KEY, actor_id uuid NOT NULL REFERENCES auth_users(id),
        tournament_id uuid NOT NULL, division_id uuid NOT NULL, team_id uuid NOT NULL,
        source_hash text NOT NULL, player1_id uuid NOT NULL, player2_id uuid NOT NULL,
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY(tournament_id,division_id,team_id)
          REFERENCES team_registrations(tournament_id,division_id,id),
        CHECK(player1_id<>player2_id)
    )""")
    for table in ("registration_command_receipts", "registration_roster_previews"):
        op.execute(f"CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} "
                   "FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")


def downgrade() -> None:
    raise RuntimeError("Forward-only; restore an explicitly selected backup instead")
