"""Scoped referee account provenance and immutable assignment history."""

from alembic import op

revision = "0007_referees"
down_revision = "0006_registrations"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("ALTER TABLE auth_users ADD COLUMN auth_epoch bigint NOT NULL DEFAULT 0 CHECK(auth_epoch>=0)")
    op.execute("ALTER TABLE auth_sessions ADD COLUMN auth_epoch bigint NOT NULL DEFAULT 0 CHECK(auth_epoch>=0)")
    op.execute("""CREATE TABLE auth_referee_accounts (
        user_id uuid PRIMARY KEY REFERENCES auth_users(id),
        tournament_id uuid NOT NULL REFERENCES tournaments(id),
        UNIQUE(tournament_id,user_id)
    )""")
    op.execute("""ALTER TABLE referees ADD COLUMN user_id uuid UNIQUE,
        ADD COLUMN active boolean NOT NULL DEFAULT true,
        ADD CONSTRAINT referee_account_scope FOREIGN KEY(tournament_id,user_id)
          REFERENCES auth_referee_accounts(tournament_id,user_id)""")
    op.execute("""CREATE TABLE referee_assignments (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        referee_id uuid NOT NULL, match_id uuid NOT NULL, planned_court_id uuid,
        managed_read_role_id uuid REFERENCES auth_roles(id),
        status text NOT NULL CHECK(status IN ('WAITING','ACCEPTED','IN_PROGRESS','COMPLETED','CANCELLED')),
        row_revision bigint NOT NULL CHECK(row_revision>0),
        created_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        updated_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(tournament_id,id),
        FOREIGN KEY(tournament_id,referee_id) REFERENCES referees(tournament_id,id),
        FOREIGN KEY(tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        FOREIGN KEY(tournament_id,planned_court_id) REFERENCES courts(tournament_id,id)
    )""")
    op.execute("""CREATE UNIQUE INDEX uq_current_match_assignment ON referee_assignments(match_id)
        WHERE status<>'CANCELLED'""")
    op.execute("CREATE INDEX referee_assignment_inbox ON referee_assignments(tournament_id,referee_id,id)")
    op.execute("""CREATE FUNCTION guard_referee_assignment_binding() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
          IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Assignment history cannot be deleted' USING ERRCODE='55000'; END IF;
          IF (to_jsonb(NEW)-ARRAY['status','row_revision','updated_at']) IS DISTINCT FROM
             (to_jsonb(OLD)-ARRAY['status','row_revision','updated_at']) THEN
            RAISE EXCEPTION 'Assignment binding is immutable; cancel before reassigning' USING ERRCODE='55000';
          END IF;
          RETURN NEW;
        END $$""")
    op.execute("""CREATE TRIGGER protect_identity BEFORE UPDATE OR DELETE ON referee_assignments
        FOR EACH ROW EXECUTE FUNCTION guard_referee_assignment_binding()""")
    op.execute("""CREATE FUNCTION guard_referee_account_binding() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
          IF NEW.user_id IS DISTINCT FROM OLD.user_id THEN
            RAISE EXCEPTION 'Referee account binding is immutable' USING ERRCODE='55000';
          END IF;
          RETURN NEW;
        END $$""")
    op.execute("""CREATE TRIGGER protect_account_binding BEFORE UPDATE ON referees
        FOR EACH ROW EXECUTE FUNCTION guard_referee_account_binding()""")
    op.execute("""CREATE TABLE referee_assignment_history (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, assignment_id uuid NOT NULL,
        actor_id uuid NOT NULL REFERENCES auth_users(id), row_revision bigint NOT NULL,
        status text NOT NULL CHECK(status IN ('WAITING','ACCEPTED','IN_PROGRESS','COMPLETED','CANCELLED')),
        reason text NOT NULL, recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE(assignment_id,row_revision),
        FOREIGN KEY(tournament_id,assignment_id) REFERENCES referee_assignments(tournament_id,id)
    )""")
    op.execute("""CREATE TABLE referee_command_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id),command_id uuid NOT NULL,
        tournament_id uuid NOT NULL REFERENCES tournaments(id),request_hash text NOT NULL,
        response jsonb NOT NULL,recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        PRIMARY KEY(actor_id,command_id),CHECK(request_hash ~ '^[0-9a-f]{64}$')
    )""")
    for table in ("auth_referee_accounts", "referee_assignment_history", "referee_command_receipts"):
        op.execute(f"CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} "
                   "FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")


def downgrade() -> None:
    raise RuntimeError("Forward-only; use an explicitly selected backup")
