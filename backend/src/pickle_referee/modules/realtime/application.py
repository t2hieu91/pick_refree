import os
from sqlalchemy import text
from pickle_referee.modules.auth.application import AuthFailure
from .models import DashboardSnapshot, DashboardMatch, JournalReplay, JournalEnvelope, MatchHistory
from .models import PresenceView


def presence_enabled():
    return (os.environ.get('DASHBOARD_DEV_PRESENCE')=='true'
            and os.environ.get('APP_ENV') in {'dev','test'})


class RealtimeFailure(Exception):
    def __init__(self, code='RESET_REQUIRED', status=409):
        self.code, self.status = code, status
        super().__init__(code)


class RealtimeService:
    def __init__(self, auth):
        self.auth, self.sessions = auth, auth.sessions

    def _position(self, db, principal, scope):
        self.auth.authorize_observation(db, principal, scope)
        return db.execute(text('''SELECT h.stream_id,h.cursor,t.timezone,s.recovery_generation,
            clock_timestamp() AS observed_at FROM tournament_journal_heads h
            JOIN tournaments t ON t.id=h.tournament_id CROSS JOIN server_state s
            WHERE h.tournament_id=:t AND s.singleton=1'''),{'t':scope}).mappings().one()

    def _begin(self, db):
        db.execute(text('SET TRANSACTION ISOLATION LEVEL REPEATABLE READ, READ ONLY'))

    def snapshot(self, principal, scope):
        with self.sessions.begin() as db:
            self._begin(db)
            pos=self._position(db,principal,scope)
            dependency_review=set(db.execute(text('''SELECT DISTINCT s.match_id FROM bracket_slots s
                JOIN competition_brackets b ON b.id=s.bracket_id
                JOIN bracket_resolution_heads h ON h.bracket_id=b.id JOIN bracket_resolution_versions v ON v.id=h.resolution_id
                WHERE b.tournament_id=:t AND v.document->'slots'->CAST(s.id AS text)->>'state' IN ('NEEDS_REVIEW','BLOCKED')'''),{'t':scope}).scalars())
            rows=db.execute(text('''SELECT m.*,d.name AS division_name,c.id AS court_id,c.name AS court_name,
                r.id AS referee_id,r.display_name AS referee_name,ss.snapshot,
                pc.id AS planned_court_id,pc.name AS planned_court_name,ac.id AS actual_court_id,ac.name AS actual_court_name,
                se.planned_start,se.planned_end,se.schedule_revision,er.id AS court_reservation_id,
                f.frozen_input,p.last_seen_at,
                (SELECT max(accepted_at) FROM accepted_match_events e WHERE e.match_id=m.id) AS last_accepted_at,
                EXISTS(SELECT 1 FROM match_result_versions v WHERE v.match_id=m.id AND v.is_current) AS confirmed,
                (SELECT status FROM match_result_versions v WHERE v.match_id=m.id ORDER BY result_version DESC LIMIT 1) AS result_status
                FROM matches m JOIN divisions d ON d.id=m.division_id AND d.tournament_id=m.tournament_id
                LEFT JOIN referee_assignments a ON a.match_id=m.id AND a.status<>'CANCELLED'
                LEFT JOIN referees r ON r.id=a.referee_id AND r.tournament_id=m.tournament_id
                LEFT JOIN execution_reservations er ON er.match_id=m.id AND er.kind='COURT' AND er.released_at IS NULL
                LEFT JOIN schedule_entries se ON se.match_id=m.id
                LEFT JOIN courts pc ON pc.id=CASE WHEN se.match_id IS NOT NULL THEN se.court_id ELSE a.planned_court_id END AND pc.tournament_id=m.tournament_id
                LEFT JOIN courts ac ON ac.id=er.court_id AND ac.tournament_id=m.tournament_id
                LEFT JOIN courts c ON c.id=coalesce(ac.id,pc.id) AND c.tournament_id=m.tournament_id
                LEFT JOIN match_state_snapshots ss ON ss.match_id=m.id
                LEFT JOIN execution_manifests f ON f.id=(SELECT manifest_id FROM writer_ownership WHERE match_id=m.id)
                LEFT JOIN match_presence p ON p.match_id=m.id AND p.writer_epoch=m.writer_epoch
                    AND p.recovery_generation=(SELECT recovery_generation FROM server_state WHERE singleton=1)
                    AND EXISTS(SELECT 1 FROM writer_ownership w WHERE w.match_id=m.id AND w.state='OWNED'
                        AND w.actor_id=p.actor_id AND w.device_id=p.device_id AND w.writer_epoch=p.writer_epoch)
                WHERE m.tournament_id=:t AND NOT EXISTS(SELECT 1 FROM group_pairs gp
                    JOIN competition_groups cg ON cg.id=gp.group_id WHERE gp.match_id=m.id
                    AND gp.generation_id IS DISTINCT FROM cg.current_generation_id)
                ORDER BY m.id'''),{'t':scope}).mappings().all()
            matches=[]
            for row in rows:
                state=(row['snapshot'] or {}).get('full_state') or {}
                execution=state.get('execution',{})
                frozen=(row['frozen_input'] or {}).get('presentation')
                teams={}
                for side in ('a','b'):
                    if frozen and frozen.get('players_'+side):
                        teams['team_'+side]=[p['display_name'] for p in frozen['players_'+side]]
                    else:
                        teams['team_'+side]=list(db.execute(text('''SELECT p.display_name FROM team_registrations tr
                            JOIN players p ON p.id IN (tr.player1_id,tr.player2_id)
                            WHERE tr.id=:id AND tr.tournament_id=:t AND tr.division_id=:d
                            ORDER BY CASE WHEN p.id=tr.player1_id THEN 0 ELSE 1 END'''),
                            {'id':row['team_'+side+'_id'],'t':scope,'d':row['division_id']}).scalars())
                status=row['result_status']
                seen=row['last_seen_at'] if presence_enabled() else None
                matches.append(DashboardMatch(id=row['id'],division_id=row['division_id'],
                    division_name=(frozen or {}).get('division_name',row['division_name']),
                    court_id=row['court_id'],court_name=row['court_name'],referee_id=row['referee_id'],referee_name=row['referee_name'],
                    lifecycle=row['lifecycle'],interruption=execution.get('interruption','NONE'),game_scores=execution.get('game_scores',()),
                    score_call=state.get('score_call'),match_revision=row['match_revision'],head_event_seq=row['head_event_seq'],
                    writer_epoch=row['writer_epoch'],last_accepted_at=row['last_accepted_at'],last_device_seen_at=seen,
                    planned_court_id=row['planned_court_id'],planned_court_name=row['planned_court_name'],
                    actual_court_id=row['actual_court_id'],actual_court_name=row['actual_court_name'],court_held=row['court_reservation_id'] is not None,
                    planned_start=row['planned_start'],planned_end=row['planned_end'],schedule_revision=row['schedule_revision'] or 0,
                    source_status='UNKNOWN' if seen is None else 'STALE' if (pos['observed_at']-seen).total_seconds()>15 else 'RECENT',
                    official_status='CONFIRMED' if row['confirmed'] else 'PENDING' if status in ('SUBMITTED','AWAITING_APPROVAL') else 'NOT_SUBMITTED',
                    review_warning=status=='CORRECTION_REQUIRED' or row['id'] in dependency_review,**teams))
            return DashboardSnapshot(tournament_id=scope,timezone=pos['timezone'],stream_id=pos['stream_id'],
                recovery_generation=pos['recovery_generation'],snapshot_cursor=pos['cursor'],observed_at=pos['observed_at'],
                presence_stale_seconds=15 if presence_enabled() else None,matches=matches)

    def presence(self,principal,match_id,command):
        from pickle_referee.modules.matches.application import MatchService, MatchFailure, _now
        from pickle_referee.shared.persistence.transactions import mutation,LockRef
        if not presence_enabled(): raise AuthFailure(503,'POLICY_NOT_CONFIGURED')
        matches=MatchService(self.auth)
        with self.sessions.begin() as db:
            match,_,_=matches.read_execution(db,principal,match_id)
            scope=match['tournament_id']
        with mutation(self.sessions,(scope,),(LockRef('match',match_id),)) as unit:
            db=unit.session
            match,owner,grant=matches.read_execution(db,principal,match_id)
            generation=db.execute(text('SELECT recovery_generation FROM server_state WHERE singleton=1')).scalar_one()
            now=_now(db)
            if (command.recovery_generation!=generation or grant['recovery_generation']!=generation):
                raise MatchFailure('RESET_REQUIRED')
            if (owner['state']!='OWNED' or owner['writer_epoch']!=match['writer_epoch']
                    or command.writer_epoch!=match['writer_epoch'] or command.grant_id!=grant['id']
                    or grant['revoked_at'] is not None or not grant['issued_at']<=now<grant['expires_at']
                    or grant['capability']!='EXECUTE_MATCH'):
                raise MatchFailure('FORBIDDEN',403)
            row=db.execute(text('''INSERT INTO match_presence(match_id,tournament_id,recovery_generation,
                writer_epoch,actor_id,device_id,presence_revision,last_seen_at)
                VALUES(:m,:t,:g,:e,:a,:d,1,:now)
                ON CONFLICT(match_id) DO UPDATE SET recovery_generation=excluded.recovery_generation,
                writer_epoch=excluded.writer_epoch,actor_id=excluded.actor_id,device_id=excluded.device_id,
                presence_revision=match_presence.presence_revision+1,last_seen_at=excluded.last_seen_at
                RETURNING match_id,presence_revision,last_seen_at'''),
                dict(m=match_id,t=scope,g=generation,e=match['writer_epoch'],a=principal.actor_id,d=principal.device_id,now=now)).mappings().one()
            unit.record_change(scope,'MatchPresence',match_id,row['presence_revision'],'SEEN')
            return PresenceView(**row)

    def replay(self, principal, scope, stream, after, limit=200):
        with self.sessions.begin() as db:
            self._begin(db)
            pos=self._position(db,principal,scope)
            if stream!=pos['stream_id'] or after>pos['cursor']:
                raise RealtimeFailure()
            rows=db.execute(text('''SELECT cursor,changes FROM tournament_journal WHERE tournament_id=:t
                AND cursor>:c ORDER BY cursor LIMIT :n'''),{'t':scope,'c':after,'n':limit}).mappings().all()
            previous=after
            for row in rows:
                if row['cursor']!=previous+1: raise RealtimeFailure()
                previous=row['cursor']
            if not rows and after<pos['cursor']: raise RealtimeFailure()
            return JournalReplay(tournament_id=scope,stream_id=pos['stream_id'],recovery_generation=pos['recovery_generation'],
                caught_up_cursor=pos['cursor'],observed_at=pos['observed_at'],events=[JournalEnvelope(stream_id=pos['stream_id'],**r) for r in rows])

    def delivered(self, scope, cursor):
        # Notification bookkeeping only. Never re-execute a domain mutation or
        # use delivery flags to suppress another subscriber's journal replay.
        with self.sessions.begin() as db:
            db.execute(text('''UPDATE notification_outbox SET delivered_at=coalesce(delivered_at,clock_timestamp())
                WHERE tournament_id=:t AND cursor<=:c'''),{'t':scope,'c':cursor})

    def history(self, principal, scope, match, after):
        with self.sessions.begin() as db:
            self._begin(db)
            pos=self._position(db,principal,scope)
            row=db.execute(text('SELECT match_revision,head_event_seq FROM matches WHERE id=:m AND tournament_id=:t'),{'m':match,'t':scope}).mappings().one_or_none()
            if row is None: raise AuthFailure(403,'FORBIDDEN')
            events=db.execute(text('''SELECT event_id,event_seq,event_type,payload,accepted_at,accepted_match_revision
                FROM accepted_match_events WHERE match_id=:m AND tournament_id=:t AND event_seq>:a ORDER BY event_seq LIMIT 200'''),
                {'m':match,'t':scope,'a':after}).mappings().all()
            return MatchHistory(match_id=match,stream_id=pos['stream_id'],recovery_generation=pos['recovery_generation'],
                snapshot_cursor=pos['cursor'],**row,events=[dict(e) for e in events])
