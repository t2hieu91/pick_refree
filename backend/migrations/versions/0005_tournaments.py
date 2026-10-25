"""Scoped metadata, immutable division configuration and command evidence."""

from alembic import op

revision = "0005_tournaments"
down_revision = "0004_auth"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("""ALTER TABLE tournaments ADD COLUMN location text,
        ADD COLUMN starts_at timestamptz, ADD COLUMN ends_at timestamptz,
        ADD COLUMN archived_at timestamptz,
        ADD CONSTRAINT tournament_date_range CHECK (ends_at IS NULL OR starts_at IS NULL OR ends_at>=starts_at)""")
    op.execute("ALTER TABLE divisions ADD COLUMN archived_at timestamptz, ADD COLUMN config_version bigint NOT NULL DEFAULT 0 CHECK(config_version>=0)")
    op.execute("ALTER TABLE courts ADD COLUMN archived_at timestamptz")
    op.execute("""CREATE TABLE division_config_versions (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        version bigint NOT NULL CHECK(version>=0), rule_profile_id text,
        ruleset_version text, actor_id uuid REFERENCES auth_users(id),
        source text NOT NULL CHECK(source IN ('MIGRATION','COMMAND')), reason text NOT NULL,
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        CHECK((rule_profile_id IS NULL)=(ruleset_version IS NULL)),
        CHECK(actor_id IS NOT NULL OR source='MIGRATION'),
        UNIQUE(tournament_id,division_id,version),
        FOREIGN KEY(tournament_id,division_id) REFERENCES divisions(tournament_id,id)
    )""")
    op.execute("UPDATE divisions SET config_version=1 WHERE rule_profile_id IS NOT NULL")
    op.execute("""INSERT INTO division_config_versions
        (id,tournament_id,division_id,version,rule_profile_id,ruleset_version,source,reason)
        SELECT gen_random_uuid(),tournament_id,id,config_version,rule_profile_id,ruleset_version,
          'MIGRATION','Preserve existing configuration without reinterpretation' FROM divisions""")
    op.execute("""ALTER TABLE divisions ADD CONSTRAINT current_division_config
        FOREIGN KEY(tournament_id,id,config_version)
        REFERENCES division_config_versions(tournament_id,division_id,version)
        DEFERRABLE INITIALLY DEFERRED""")
    op.execute("""CREATE FUNCTION validate_division_config_pointer() RETURNS trigger LANGUAGE plpgsql AS $$
      DECLARE config division_config_versions%ROWTYPE;
      BEGIN
        SELECT * INTO config FROM division_config_versions WHERE tournament_id=NEW.tournament_id
          AND division_id=NEW.id AND version=NEW.config_version;
        IF NOT FOUND OR (config.rule_profile_id,config.ruleset_version)
            IS DISTINCT FROM (NEW.rule_profile_id,NEW.ruleset_version) THEN
          RAISE EXCEPTION 'Configuration pointer/content mismatch' USING ERRCODE='23514';
        END IF;
        RETURN NEW;
      END $$""")
    op.execute("""CREATE CONSTRAINT TRIGGER division_config_pointer AFTER INSERT OR UPDATE ON divisions
        DEFERRABLE INITIALLY DEFERRED FOR EACH ROW EXECUTE FUNCTION validate_division_config_pointer()""")
    op.execute("""CREATE TABLE tournament_command_receipts (
        actor_id uuid NOT NULL REFERENCES auth_users(id), command_id uuid NOT NULL,
        tournament_id uuid NOT NULL REFERENCES tournaments(id),
        request_hash text NOT NULL CHECK(request_hash ~ '^[0-9a-f]{64}$'),
        response jsonb NOT NULL CHECK(jsonb_typeof(response)='object'),
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        PRIMARY KEY(actor_id,command_id)
    )""")
    op.execute("""CREATE TABLE division_config_previews (
        id uuid PRIMARY KEY, actor_id uuid NOT NULL REFERENCES auth_users(id),
        tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        expected_revision bigint NOT NULL CHECK(expected_revision>=0),
        rule_profile_id text, source_hash text NOT NULL CHECK(source_hash ~ '^[0-9a-f]{64}$'),
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY(tournament_id,division_id) REFERENCES divisions(tournament_id,id)
    )""")
    for table in ("division_config_versions", "tournament_command_receipts", "division_config_previews"):
        op.execute(f"CREATE TRIGGER protect_history BEFORE UPDATE OR DELETE ON {table} "
                   "FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")
    op.execute("""CREATE FUNCTION guard_archived_court_reservation() RETURNS trigger LANGUAGE plpgsql AS $$
      BEGIN
        IF NEW.kind='COURT' AND NEW.released_at IS NULL THEN
          PERFORM id FROM courts WHERE id=NEW.court_id AND tournament_id=NEW.tournament_id
            AND archived_at IS NULL FOR SHARE;
          IF NOT FOUND THEN RAISE EXCEPTION 'Court is not active' USING ERRCODE='23514'; END IF;
        END IF;
        RETURN NEW;
      END $$""")
    op.execute("""CREATE TRIGGER active_court_reservation BEFORE INSERT ON execution_reservations
        FOR EACH ROW EXECUTE FUNCTION guard_archived_court_reservation()""")
    op.execute("""CREATE FUNCTION guard_court_archive() RETURNS trigger LANGUAGE plpgsql AS $$
      BEGIN
        IF NEW.archived_at IS NOT NULL AND OLD.archived_at IS NULL AND EXISTS(
            SELECT 1 FROM execution_reservations WHERE court_id=NEW.id AND released_at IS NULL) THEN
          RAISE EXCEPTION 'Court is reserved' USING ERRCODE='23514';
        END IF;
        RETURN NEW;
      END $$""")
    op.execute("""CREATE TRIGGER court_archive_guard BEFORE UPDATE OF archived_at ON courts
        FOR EACH ROW EXECUTE FUNCTION guard_court_archive()""")


def downgrade() -> None:
    raise RuntimeError("Destructive tournament downgrade is not supported")
