"""Commit-ordered journal/outbox and scoped active execution resources."""

from alembic import op

revision = "0002_primitives"
down_revision = "0001_schema"
branch_labels = None
depends_on = None

DDL = (
    """CREATE TABLE tournament_journal_heads (
        tournament_id uuid PRIMARY KEY REFERENCES tournaments(id) DEFERRABLE INITIALLY DEFERRED,
        stream_id uuid NOT NULL UNIQUE DEFAULT gen_random_uuid(),
        cursor bigint NOT NULL DEFAULT 0 CHECK (cursor>=0)
    )""",
    "INSERT INTO tournament_journal_heads(tournament_id) SELECT id FROM tournaments",
    """CREATE FUNCTION initialize_journal_head() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN INSERT INTO tournament_journal_heads(tournament_id) VALUES (NEW.id)
              ON CONFLICT (tournament_id) DO NOTHING; RETURN NEW; END $$""",
    """CREATE TRIGGER create_journal_head AFTER INSERT ON tournaments
        FOR EACH ROW EXECUTE FUNCTION initialize_journal_head()""",
    """CREATE TABLE tournament_journal (
        tournament_id uuid NOT NULL REFERENCES tournament_journal_heads(tournament_id),
        cursor bigint NOT NULL CHECK (cursor>0),
        changes jsonb NOT NULL CHECK (jsonb_typeof(changes)='array' AND jsonb_array_length(changes)>0),
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        PRIMARY KEY (tournament_id,cursor)
    )""",
    """CREATE TABLE notification_outbox (
        tournament_id uuid NOT NULL, cursor bigint NOT NULL,
        delivered_at timestamptz,
        PRIMARY KEY (tournament_id,cursor),
        FOREIGN KEY (tournament_id,cursor) REFERENCES tournament_journal(tournament_id,cursor)
    )""",
    """CREATE TABLE resource_keys (
        id uuid PRIMARY KEY, kind text NOT NULL CHECK (kind IN ('COURT','PLAYER','REFEREE')),
        resource_id uuid NOT NULL, UNIQUE (kind,resource_id), UNIQUE (id,kind,resource_id)
    )""",
    """CREATE TABLE execution_reservations (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, match_id uuid NOT NULL,
        writer_epoch bigint NOT NULL CHECK (writer_epoch>0),
        resource_key_id uuid NOT NULL, kind text NOT NULL, resource_id uuid NOT NULL,
        court_id uuid, player_id uuid, referee_id uuid,
        acquired_at timestamptz NOT NULL DEFAULT clock_timestamp(), released_at timestamptz,
        CHECK (released_at IS NULL OR released_at>=acquired_at),
        CHECK ((kind='COURT' AND court_id IS NOT NULL AND court_id=resource_id AND player_id IS NULL AND referee_id IS NULL)
            OR (kind='PLAYER' AND player_id IS NOT NULL AND player_id=resource_id AND court_id IS NULL AND referee_id IS NULL)
            OR (kind='REFEREE' AND referee_id IS NOT NULL AND referee_id=resource_id AND court_id IS NULL AND player_id IS NULL)),
        FOREIGN KEY (tournament_id,match_id) REFERENCES matches(tournament_id,id),
        FOREIGN KEY (resource_key_id,kind,resource_id) REFERENCES resource_keys(id,kind,resource_id),
        FOREIGN KEY (tournament_id,court_id) REFERENCES courts(tournament_id,id),
        FOREIGN KEY (tournament_id,player_id) REFERENCES tournament_players(tournament_id,player_id),
        FOREIGN KEY (tournament_id,referee_id) REFERENCES referees(tournament_id,id)
    )""",
    """CREATE UNIQUE INDEX uq_active_execution_resource
        ON execution_reservations(resource_key_id) WHERE released_at IS NULL""",
    """CREATE FUNCTION guard_reservation_update() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
          IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Reservation history cannot be deleted' USING ERRCODE='55000'; END IF;
          IF OLD.released_at IS NOT NULL OR NEW.released_at IS NULL
            OR (to_jsonb(NEW)-'released_at') IS DISTINCT FROM (to_jsonb(OLD)-'released_at') THEN
            RAISE EXCEPTION 'Only explicit first release is allowed' USING ERRCODE='55000';
          END IF;
          RETURN NEW;
        END $$""",
    """CREATE TRIGGER protect_reservation BEFORE UPDATE OR DELETE ON execution_reservations
        FOR EACH ROW EXECUTE FUNCTION guard_reservation_update()""",
)


def upgrade() -> None:
    for statement in DDL:
        op.execute(statement)
    for table in ("tournament_journal", "resource_keys"):
        op.execute(f"CREATE TRIGGER protect_history BEFORE UPDATE OR DELETE ON {table} "
                   "FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")


def downgrade() -> None:
    raise RuntimeError("Destructive downgrade is not supported; use an approved forward migration")
