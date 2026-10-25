"""Immutable upload identity and accepted wire evidence; forward only."""

from alembic import op

revision = "0009_upload"
down_revision = "0008_checkout"
branch_labels = None
depends_on = None


def upgrade() -> None:
    op.execute("""CREATE TABLE upload_requests (
      actor_id uuid NOT NULL REFERENCES auth_users(id),request_id uuid NOT NULL,
      device_id uuid NOT NULL REFERENCES auth_devices(id),tournament_id uuid NOT NULL,
      match_id uuid NOT NULL,request_hash text NOT NULL CHECK(request_hash ~ '^[0-9a-f]{64}$'),
      recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
      PRIMARY KEY(actor_id,request_id),
      FOREIGN KEY(tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )""")
    op.execute("""CREATE TABLE upload_results (
      actor_id uuid NOT NULL,request_id uuid NOT NULL,response jsonb NOT NULL,
      recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
      PRIMARY KEY(actor_id,request_id),
      FOREIGN KEY(actor_id,request_id) REFERENCES upload_requests(actor_id,request_id)
    )""")
    op.execute("""CREATE TABLE accepted_candidate_documents (
      event_id uuid PRIMARY KEY REFERENCES accepted_match_events(event_id),
      original_body jsonb NOT NULL CHECK(jsonb_typeof(original_body)='object')
    )""")
    op.execute("CREATE INDEX ix_evidence_match_event ON candidate_evidence(match_id,event_id)")
    for table in ("upload_requests", "upload_results", "accepted_candidate_documents"):
        op.execute(f"CREATE TRIGGER immutable_history BEFORE UPDATE OR DELETE ON {table} FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")


def downgrade() -> None:
    raise RuntimeError("Forward-only; use an explicitly selected backup")
