"""Forward-only identity/result/outbox guards; prior applied revisions unchanged."""

from alembic import op

revision = "0003_history_guards"
down_revision = "0002_primitives"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("""CREATE FUNCTION guard_scoped_identity() RETURNS trigger LANGUAGE plpgsql AS $$
      BEGIN
        IF jsonb_build_array(to_jsonb(NEW)->'id',to_jsonb(NEW)->'tournament_id',
            to_jsonb(NEW)->'division_id',to_jsonb(NEW)->'match_id',to_jsonb(NEW)->'player_id')
          IS DISTINCT FROM jsonb_build_array(to_jsonb(OLD)->'id',to_jsonb(OLD)->'tournament_id',
            to_jsonb(OLD)->'division_id',to_jsonb(OLD)->'match_id',to_jsonb(OLD)->'player_id') THEN
          RAISE EXCEPTION 'Stable identity/scope cannot be moved' USING ERRCODE='55000';
        END IF;
        RETURN NEW;
      END $$""")
    for table in ("divisions", "team_registrations", "courts", "referees", "matches",
                  "writer_ownership", "match_state_snapshots", "match_result_versions", "tournament_players"):
        op.execute(f"CREATE TRIGGER protect_identity BEFORE UPDATE ON {table} "
                   "FOR EACH ROW EXECUTE FUNCTION guard_scoped_identity()")
    op.execute("""CREATE FUNCTION guard_result_version() RETURNS trigger LANGUAGE plpgsql AS $$
      BEGIN
        IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Result history cannot be deleted' USING ERRCODE='55000'; END IF;
        IF (to_jsonb(NEW)-'is_current') IS DISTINCT FROM (to_jsonb(OLD)-'is_current')
          OR NOT OLD.is_current OR NEW.is_current THEN
          RAISE EXCEPTION 'Only superseding a current immutable result is allowed' USING ERRCODE='55000';
        END IF;
        RETURN NEW;
      END $$""")
    op.execute("""CREATE TRIGGER protect_result BEFORE UPDATE OR DELETE ON match_result_versions
        FOR EACH ROW EXECUTE FUNCTION guard_result_version()""")
    op.execute("""CREATE FUNCTION guard_outbox_delivery() RETURNS trigger LANGUAGE plpgsql AS $$
      BEGIN
        IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Outbox cannot be deleted without retention policy' USING ERRCODE='55000'; END IF;
        IF (to_jsonb(NEW)-'delivered_at') IS DISTINCT FROM (to_jsonb(OLD)-'delivered_at')
          OR (OLD.delivered_at IS NOT NULL AND NEW.delivered_at IS DISTINCT FROM OLD.delivered_at) THEN
          RAISE EXCEPTION 'Only idempotent delivery marking is allowed' USING ERRCODE='55000';
        END IF;
        RETURN NEW;
      END $$""")
    op.execute("""CREATE TRIGGER protect_delivery BEFORE UPDATE OR DELETE ON notification_outbox
        FOR EACH ROW EXECUTE FUNCTION guard_outbox_delivery()""")


def downgrade() -> None:
    raise RuntimeError("Destructive downgrade is not supported; use an approved forward migration")
