"""Confirmed 24h grants, immutable checkout checkpoints and command receipts."""

from alembic import op

revision = "0008_checkout"
down_revision = "0007_referees"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("""DO $$ BEGIN
      IF NOT EXISTS(SELECT 1 FROM server_state) THEN
        IF EXISTS(SELECT 1 FROM execution_manifests) OR EXISTS(SELECT 1 FROM accepted_match_events) THEN
          RAISE EXCEPTION 'Existing execution history requires explicit generation reconciliation';
        END IF;
        INSERT INTO server_state(singleton,recovery_generation) VALUES(1,gen_random_uuid());
      END IF;
    END $$""")
    op.execute("""CREATE TABLE offline_grants (
      id uuid PRIMARY KEY,tournament_id uuid NOT NULL,match_id uuid NOT NULL,
      recovery_generation uuid NOT NULL,manifest_id uuid NOT NULL,
      manifest_revision bigint NOT NULL CHECK(manifest_revision>0 AND manifest_revision<=9007199254740991),
      writer_epoch bigint NOT NULL CHECK(writer_epoch>0 AND writer_epoch<=9007199254740991),
      actor_id uuid NOT NULL REFERENCES auth_users(id),device_id uuid NOT NULL REFERENCES auth_devices(id),
      capability text NOT NULL CHECK(capability IN ('SETUP_ONLY','EXECUTE_MATCH')),
      court_id uuid,issued_at timestamptz NOT NULL,expires_at timestamptz NOT NULL,revoked_at timestamptz,
      CHECK(expires_at=issued_at+interval '24 hours'),CHECK(revoked_at IS NULL OR revoked_at>=issued_at),
      CHECK((capability='EXECUTE_MATCH')=(court_id IS NOT NULL)),
      UNIQUE(match_id,writer_epoch),UNIQUE(tournament_id,match_id,id),
      FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id),
      FOREIGN KEY(tournament_id,match_id,manifest_id) REFERENCES execution_manifests(tournament_id,match_id,id),
      FOREIGN KEY(tournament_id,court_id) REFERENCES courts(tournament_id,id)
    )""")
    op.execute("""CREATE FUNCTION guard_offline_grant() RETURNS trigger LANGUAGE plpgsql AS $$ BEGIN
      IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Grant evidence cannot be deleted' USING ERRCODE='55000'; END IF;
      IF OLD.revoked_at IS NOT NULL OR NEW.revoked_at IS NULL OR
         (to_jsonb(NEW)-'revoked_at') IS DISTINCT FROM (to_jsonb(OLD)-'revoked_at') THEN
        RAISE EXCEPTION 'Only first explicit grant revocation is allowed' USING ERRCODE='55000';
      END IF; RETURN NEW; END $$""")
    op.execute("CREATE TRIGGER protect_grant BEFORE UPDATE OR DELETE ON offline_grants FOR EACH ROW EXECUTE FUNCTION guard_offline_grant()")
    op.execute("""CREATE TABLE match_execution_checkpoints (
      id uuid PRIMARY KEY,tournament_id uuid NOT NULL,match_id uuid NOT NULL,
      recovery_generation uuid NOT NULL,manifest_id uuid NOT NULL,grant_id uuid NOT NULL,
      manifest_revision bigint NOT NULL CHECK(manifest_revision>0),
      writer_epoch bigint NOT NULL CHECK(writer_epoch>0),
      event_seq bigint NOT NULL CHECK(event_seq>=0),match_revision bigint NOT NULL CHECK(match_revision>0),
      engine_spec_version text NOT NULL,ruleset_version text NOT NULL,
      full_state jsonb CHECK(full_state IS NULL OR jsonb_typeof(full_state)='object'),
      recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),UNIQUE(match_id,match_revision),
      FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id),
      FOREIGN KEY(tournament_id,match_id,grant_id) REFERENCES offline_grants(tournament_id,match_id,id)
    )""")
    op.execute("""CREATE TABLE match_command_receipts (
      actor_id uuid NOT NULL REFERENCES auth_users(id),command_id uuid NOT NULL,
      device_id uuid NOT NULL REFERENCES auth_devices(id),tournament_id uuid NOT NULL,
      match_id uuid NOT NULL,request_hash text NOT NULL CHECK(request_hash ~ '^[0-9a-f]{64}$'),
      response jsonb NOT NULL,recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
      PRIMARY KEY(actor_id,command_id),FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )""")
    for table in ("match_execution_checkpoints", "match_command_receipts"):
        op.execute(f"CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")


def downgrade() -> None:
    raise RuntimeError("Forward-only; use an explicitly selected backup")
