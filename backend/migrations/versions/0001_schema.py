"""Initial scoped domain/evidence schema. Frozen after successful application."""

from alembic import op

revision = "0001_schema"
down_revision = None
branch_labels = None
depends_on = None

DDL = (
    """CREATE TABLE server_state (
        singleton integer PRIMARY KEY CHECK (singleton = 1),
        recovery_generation uuid NOT NULL UNIQUE
    )""",
    """CREATE TABLE tournaments (
        id uuid PRIMARY KEY, name text NOT NULL CHECK (length(name)>0),
        timezone text NOT NULL CHECK (length(timezone)>0),
        lifecycle text NOT NULL CHECK (lifecycle IN ('DRAFT','PREPARING','RUNNING','COMPLETED')),
        row_revision bigint NOT NULL CHECK (row_revision>=0)
    )""",
    """CREATE TABLE players (
        id uuid PRIMARY KEY, display_name text NOT NULL CHECK (length(display_name)>0),
        row_revision bigint NOT NULL CHECK (row_revision>=0)
    )""",
    """CREATE TABLE tournament_players (
        tournament_id uuid NOT NULL REFERENCES tournaments(id),
        player_id uuid NOT NULL REFERENCES players(id),
        PRIMARY KEY (tournament_id,player_id)
    )""",
    """CREATE TABLE divisions (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL REFERENCES tournaments(id),
        name text NOT NULL CHECK (length(name)>0),
        rule_profile_id text CHECK (rule_profile_id IN (
            'SINGLE_GAME_11_SIDEOUT_FIRST_TO_CAP','SINGLE_GAME_15_SIDEOUT_FIRST_TO_CAP',
            'SINGLE_GAME_21_SIDEOUT_FIRST_TO_CAP')),
        ruleset_version text, row_revision bigint NOT NULL CHECK (row_revision>=0),
        UNIQUE (tournament_id,id),
        CHECK ((rule_profile_id IS NULL) = (ruleset_version IS NULL))
    )""",
    """CREATE TABLE team_registrations (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        player1_id uuid NOT NULL, player2_id uuid NOT NULL,
        row_revision bigint NOT NULL CHECK (row_revision>=0),
        CHECK (player1_id<>player2_id), UNIQUE (tournament_id,division_id,id),
        FOREIGN KEY (tournament_id,division_id) REFERENCES divisions(tournament_id,id),
        FOREIGN KEY (tournament_id,player1_id) REFERENCES tournament_players(tournament_id,player_id),
        FOREIGN KEY (tournament_id,player2_id) REFERENCES tournament_players(tournament_id,player_id)
    )""",
    """CREATE TABLE courts (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL REFERENCES tournaments(id),
        name text NOT NULL, row_revision bigint NOT NULL CHECK (row_revision>=0),
        UNIQUE (tournament_id,id)
    )""",
    """CREATE TABLE referees (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL REFERENCES tournaments(id),
        display_name text NOT NULL, row_revision bigint NOT NULL CHECK (row_revision>=0),
        UNIQUE (tournament_id,id)
    )""",
    """CREATE TABLE matches (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        team_a_id uuid, team_b_id uuid,
        lifecycle text NOT NULL CHECK (lifecycle IN ('NOT_STARTED','IN_PROGRESS','FINISHED')),
        match_revision bigint NOT NULL CHECK (match_revision>=0),
        head_event_seq bigint NOT NULL CHECK (head_event_seq>=0),
        writer_epoch bigint NOT NULL CHECK (writer_epoch>=0),
        UNIQUE (tournament_id,id), UNIQUE (tournament_id,division_id,id), UNIQUE (tournament_id,id,writer_epoch),
        FOREIGN KEY (tournament_id,division_id) REFERENCES divisions(tournament_id,id),
        FOREIGN KEY (tournament_id,division_id,team_a_id) REFERENCES team_registrations(tournament_id,division_id,id),
        FOREIGN KEY (tournament_id,division_id,team_b_id) REFERENCES team_registrations(tournament_id,division_id,id),
        CHECK (team_a_id IS NULL OR team_b_id IS NULL OR team_a_id<>team_b_id),
        CHECK (lifecycle='NOT_STARTED' OR (team_a_id IS NOT NULL AND team_b_id IS NOT NULL))
    )""",
    """CREATE TABLE execution_manifests (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, match_id uuid NOT NULL,
        manifest_revision bigint NOT NULL CHECK (manifest_revision>0),
        frozen_input jsonb NOT NULL CHECK (jsonb_typeof(frozen_input)='object'),
        UNIQUE (tournament_id,match_id,id), UNIQUE (match_id,manifest_revision),
        FOREIGN KEY (tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )""",
    """CREATE TABLE writer_ownership (
        match_id uuid PRIMARY KEY, tournament_id uuid NOT NULL,
        writer_epoch bigint NOT NULL CHECK (writer_epoch>=0),
        state text NOT NULL CHECK (state IN ('UNASSIGNED','OWNED','REVOKED','HANDOVER_REVIEW')),
        actor_id uuid, device_id uuid, manifest_id uuid,
        FOREIGN KEY (tournament_id,match_id) REFERENCES matches(tournament_id,id),
        FOREIGN KEY (tournament_id,match_id,writer_epoch) REFERENCES matches(tournament_id,id,writer_epoch) DEFERRABLE INITIALLY DEFERRED,
        FOREIGN KEY (tournament_id,match_id,manifest_id) REFERENCES execution_manifests(tournament_id,match_id,id),
        CHECK (state<>'OWNED' OR (writer_epoch>0 AND actor_id IS NOT NULL AND device_id IS NOT NULL AND manifest_id IS NOT NULL))
    )""",
    """CREATE TABLE accepted_match_events (
        event_id uuid PRIMARY KEY, tournament_id uuid NOT NULL, match_id uuid NOT NULL,
        event_seq bigint NOT NULL CHECK (event_seq>0), writer_epoch bigint NOT NULL CHECK (writer_epoch>0),
        manifest_id uuid NOT NULL, recovery_generation uuid NOT NULL,
        event_type text NOT NULL CHECK (length(event_type)>0), payload_version text NOT NULL CHECK (length(payload_version)>0),
        payload jsonb NOT NULL CHECK (jsonb_typeof(payload)='object'),
        fingerprint text NOT NULL CHECK (fingerprint ~ '^[0-9a-f]{64}$'),
        accepted_match_revision bigint NOT NULL CHECK (accepted_match_revision>0),
        client_created_at timestamptz NOT NULL,
        accepted_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        UNIQUE (match_id,event_seq),
        FOREIGN KEY (tournament_id,match_id) REFERENCES matches(tournament_id,id),
        FOREIGN KEY (tournament_id,match_id,manifest_id) REFERENCES execution_manifests(tournament_id,match_id,id)
    )""",
    """CREATE TABLE sync_receipts (
        event_id uuid PRIMARY KEY REFERENCES accepted_match_events(event_id),
        issued_at timestamptz NOT NULL DEFAULT clock_timestamp()
    )""",
    """CREATE TABLE candidate_evidence (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, match_id uuid NOT NULL,
        event_id uuid NOT NULL, proposed_event_seq bigint NOT NULL CHECK (proposed_event_seq>0),
        writer_epoch bigint NOT NULL CHECK (writer_epoch>0), recovery_generation uuid NOT NULL,
        fingerprint text NOT NULL CHECK (fingerprint ~ '^[0-9a-f]{64}$'),
        original_body jsonb NOT NULL CHECK (jsonb_typeof(original_body)='object'),
        processing_status text NOT NULL CHECK (processing_status IN ('RECEIVED','ACCEPTED','DUPLICATE','REJECTED','REVIEW_REQUIRED')),
        received_at timestamptz NOT NULL DEFAULT clock_timestamp(),
        FOREIGN KEY (tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )""",
    """CREATE TABLE match_state_snapshots (
        match_id uuid PRIMARY KEY, tournament_id uuid NOT NULL,
        head_event_seq bigint NOT NULL CHECK (head_event_seq>=0),
        match_revision bigint NOT NULL CHECK (match_revision>=0),
        engine_spec_version text NOT NULL, ruleset_version text NOT NULL,
        snapshot jsonb NOT NULL CHECK (jsonb_typeof(snapshot)='object'),
        FOREIGN KEY (tournament_id,match_id) REFERENCES matches(tournament_id,id)
    )""",
    """CREATE TABLE match_result_versions (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL, division_id uuid NOT NULL,
        match_id uuid NOT NULL, result_version bigint NOT NULL CHECK (result_version>0),
        status text NOT NULL CHECK (status IN ('SUBMITTED','AWAITING_APPROVAL','CONFIRMED','CORRECTION_REQUIRED')),
        is_current boolean NOT NULL, winning_team_id uuid NOT NULL,
        game_scores jsonb NOT NULL CHECK (jsonb_typeof(game_scores)='array'),
        UNIQUE (match_id,result_version), CHECK (NOT is_current OR status='CONFIRMED'),
        FOREIGN KEY (tournament_id,division_id,match_id) REFERENCES matches(tournament_id,division_id,id),
        FOREIGN KEY (tournament_id,division_id,winning_team_id) REFERENCES team_registrations(tournament_id,division_id,id)
    )""",
    "CREATE UNIQUE INDEX uq_current_result ON match_result_versions(match_id) WHERE is_current",
    """CREATE TABLE audit_log (
        id uuid PRIMARY KEY, tournament_id uuid NOT NULL REFERENCES tournaments(id),
        actor_id uuid NOT NULL, action text NOT NULL, reason text NOT NULL,
        before_value jsonb, after_value jsonb,
        recorded_at timestamptz NOT NULL DEFAULT clock_timestamp()
    )""",
    """CREATE FUNCTION reject_history_mutation() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN RAISE EXCEPTION 'Immutable history cannot be updated or deleted' USING ERRCODE='55000'; END $$""",
    """CREATE FUNCTION guard_evidence_update() RETURNS trigger LANGUAGE plpgsql AS $$
        BEGIN
          IF TG_OP='DELETE' THEN RAISE EXCEPTION 'Evidence cannot be deleted' USING ERRCODE='55000'; END IF;
          IF (to_jsonb(NEW)-'processing_status') IS DISTINCT FROM (to_jsonb(OLD)-'processing_status') THEN
            RAISE EXCEPTION 'Evidence identity/body is immutable' USING ERRCODE='55000';
          END IF;
          RETURN NEW;
        END $$""",
    """CREATE TRIGGER protect_candidate BEFORE UPDATE OR DELETE ON candidate_evidence
        FOR EACH ROW EXECUTE FUNCTION guard_evidence_update()""",
)


def upgrade() -> None:
    for statement in DDL:
        op.execute(statement)
    for table in ("execution_manifests", "accepted_match_events", "sync_receipts", "audit_log"):
        op.execute(f"CREATE TRIGGER protect_history BEFORE UPDATE OR DELETE ON {table} "
                   "FOR EACH ROW EXECUTE FUNCTION reject_history_mutation()")


def downgrade() -> None:
    raise RuntimeError("Destructive downgrade is not supported; use an approved forward migration")
