import {useState} from 'react';
import {RecoveryReview} from './RecoveryReview';
import {keepPreviousData, useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows, type ManagementClient} from '../../api/adapters/management';
import type {ForcedHandoverView, Command} from '../../api/generated/models';
import {CommandForm, Problem, type Field} from '../management/Forms';
import type {DashboardMatch} from './model';

type End = 'END_A' | 'END_B';
type Team = {team_id: string; player_ids: string[]};
type Frozen = {context: {participants: {team_a: Team; team_b: Team}; profile: {change_ends_at: number; target_score: number}};
  presentation: {players_a: {id: string; display_name: string}[]; players_b: {id: string; display_name: string}[]}};
type State = {state_version: string; profile_id: string; score_call: string | null; winner_team_id: string | null;
  end_change: {threshold: number; pending: boolean; completed: boolean}; positions: Record<string, string>;
  timer: {kind: string; team_id: string | null; start_event_id: string; started_at: string; duration_seconds: number | null} | null;
  execution: {lifecycle: string; game_phase: string; interruption: string; team_a_end: End;
    game_setup: {game_number: number; starting_server_a: string; starting_server_b: string; first_serving_team_id: string; team_a_end: End};
    game_scores: {game_number: number; team_a_score: number; team_b_score: number}[];
    serving_team_id: string | null; server_player_id: string | null; receiver_player_id: string | null; server_number: number | null;
    team_a_right_player_id: string; team_b_right_player_id: string; timeouts_used_a: number; timeouts_used_b: number}};

// Construct a complete proposal for authoritative review, never a score patch.
// The server validates all engine invariants before committing this boundary.
function proposal(request: Pick<ForcedHandoverView,'fullState'|'frozenInput'>, v: Record<string, string>, boundaryId: string): State {
  const state = structuredClone(request.fullState) as unknown as State;
  const frozen = request.frozenInput as unknown as Frozen;
  const a = frozen.context.participants.team_a, b = frozen.context.participants.team_b;
  const partner = (team: Team, id: string) => team.player_ids.find(p => p !== id)!;
  const e = state.execution, pointsA = Number(v.a), pointsB = Number(v.b);
  e.game_setup = {game_number: 1, starting_server_a: v.startA, starting_server_b: v.startB, first_serving_team_id: v.first, team_a_end: v.initialEnd as End};
  e.game_scores = [{game_number: 1, team_a_score: pointsA, team_b_score: pointsB}];
  e.lifecycle = v.life; e.game_phase = v.life === 'FINISHED' ? 'FINISHED' : v.life === 'NOT_STARTED' ? 'READY' : 'PLAYING';
  const finished = v.life === 'FINISHED';
  e.interruption = finished ? 'NONE' : v.interruption;
  e.timeouts_used_a = Number(v.timeoutA); e.timeouts_used_b = Number(v.timeoutB);
  const completed = v.ends === 'yes';
  state.end_change = {threshold: frozen.context.profile.change_ends_at, completed, pending: e.interruption === 'CHANGE_ENDS_PENDING'};
  e.team_a_end = completed ? (v.initialEnd === 'END_A' ? 'END_B' : 'END_A') : v.initialEnd as End;
  const ar = pointsA % 2 === 0 ? v.startA : partner(a, v.startA), br = pointsB % 2 === 0 ? v.startB : partner(b, v.startB);
  e.team_a_right_player_id = ar; e.team_b_right_player_id = br;
  state.positions = {team_a_right: ar, team_a_left: partner(a, ar), team_b_right: br, team_b_left: partner(b, br)};
  e.serving_team_id = finished ? null : v.serving; e.server_player_id = finished ? null : v.server;
  e.server_number = finished ? null : Number(v.number);
  const aServes = v.serving === a.team_id, right = v.server === (aServes ? ar : br);
  e.receiver_player_id = finished ? null : right ? (aServes ? br : ar) : partner(aServes ? b : a, aServes ? br : ar);
  state.score_call = finished ? null : `${aServes ? pointsA : pointsB}-${aServes ? pointsB : pointsA}-${e.server_number}`;
  state.winner_team_id = finished ? (pointsA === frozen.context.profile.target_score ? a.team_id : b.team_id) : null;
  if (e.interruption === 'NONE') state.timer = null;
  else {
    const kind = e.interruption === 'PAUSED' ? 'PAUSE' : e.interruption === 'TIMEOUT' ? 'STANDARD' : 'END_CHANGE';
    const started = new Date(v.timerStart).toISOString(), team = e.interruption === 'TIMEOUT' ? v.timerTeam : null;
    const unchanged = state.timer?.kind === kind && state.timer.started_at === started && state.timer.team_id === team;
    state.timer = {kind, team_id: team, start_event_id: unchanged ? state.timer!.start_event_id : boundaryId,
      started_at: started, duration_seconds: e.interruption === 'PAUSED' ? null : 60};
  }
  return state;
}

export function StateEditor({request, title, submit, confirmSubmission = false, help, allowFinished = true, finishedOnly = false}: {
  request: Pick<ForcedHandoverView,'fullState'|'frozenInput'|'preparedHead'>; title: string; help?: string; confirmSubmission?: boolean; allowFinished?: boolean; finishedOnly?: boolean;
  submit: (state: Record<string, unknown>, source: string, command: Command) => Promise<void>;
}) {
  const {t} = useTranslation(); const raw = request.fullState as unknown as State;
  const f = request.frozenInput as unknown as Frozen, e = raw.execution, score = e.game_scores[0];
  const players = [...f.presentation.players_a, ...f.presentation.players_b];
  const options = (rows: typeof players) => rows.map(p => ({value: p.id, label: p.display_name}));
  const teams = [{value: f.context.participants.team_a.team_id, label: t('forced.teamA')}, {value: f.context.participants.team_b.team_id, label: t('forced.teamB')}];
  const fields: Field[] = [
    {name: 'source', label: t('forced.source'), maxLength: 2000},
    {name: 'a', label: t('forced.scoreA'), type: 'number', value: String(score.team_a_score)},
    {name: 'b', label: t('forced.scoreB'), type: 'number', value: String(score.team_b_score)},
    {name: 'life', label: t('forced.life'), value: e.lifecycle, options: (['NOT_STARTED', 'IN_PROGRESS', 'FINISHED'] as const).filter(value => (!finishedOnly || value==='FINISHED') && (allowFinished || value !== 'FINISHED')).map(value => ({value, label: t(`forced.lifeStates.${value}`)}))},
    {name: 'startA', label: t('forced.startA'), value: e.game_setup.starting_server_a, options: options(f.presentation.players_a)},
    {name: 'startB', label: t('forced.startB'), value: e.game_setup.starting_server_b, options: options(f.presentation.players_b)},
    {name: 'first', label: t('forced.first'), value: e.game_setup.first_serving_team_id, options: teams},
    {name: 'initialEnd', label: t('forced.initialEnd'), value: e.game_setup.team_a_end, options: (['END_A', 'END_B'] as const).map(value => ({value, label: t(`forced.ends.${value}`)}))},
    {name: 'ends', label: t('forced.endsChanged'), value: raw.end_change.completed ? 'yes' : 'no', options: [{value: 'no', label: t('forced.no')}, {value: 'yes', label: t('forced.yes')}]},
    {name: 'serving', label: t('forced.serving'), value: e.serving_team_id ?? teams[0].value, options: teams},
    {name: 'server', label: t('forced.server'), value: e.server_player_id ?? players[0].id, options: options(players)},
    {name: 'number', label: t('forced.serverNumber'), value: String(e.server_number ?? 2), options: [{value: '1', label: '1'}, {value: '2', label: '2'}]},
    {name: 'timeoutA', label: t('forced.timeoutA'), type: 'number', value: String(e.timeouts_used_a)},
    {name: 'timeoutB', label: t('forced.timeoutB'), type: 'number', value: String(e.timeouts_used_b)},
    {name: 'interruption', label: t('forced.interruption'), value: e.interruption, options: (['NONE', 'PAUSED', 'TIMEOUT', 'CHANGE_ENDS_PENDING'] as const).map(value => ({value, label: t(`forced.interruptions.${value}`)}))},
    {name: 'timerStart', label: t('forced.timerStart'), value: raw.timer?.started_at ?? '', required: false},
    {name: 'timerTeam', label: t('forced.timerTeam'), value: raw.timer?.team_id ?? teams[0].value, options: teams},
  ];
  return <><p>{help ?? t('forced.reviewHelp')}</p><CommandForm title={title} revision={request.preparedHead!.matchRevision} fields={fields}
      onRun={async (values, command) => {
        const state = proposal(request, values, command.commandId);
        const person = players.find(p => p.id === state.execution.server_player_id)?.display_name ?? '—';
        if (confirmSubmission && !window.confirm(t('forced.preview', {before: raw.score_call ?? '—', after: state.score_call ?? t('forced.lifeStates.FINISHED'), person, source: values.source}))) throw new Error('USER_CANCELLED');
        await submit(state as unknown as Record<string, unknown>, values.source, command);
      }}><label><input type="checkbox" required />{t('forced.confirmPhysical')}</label></CommandForm></>;
}

function Review({api, request, refresh}: {api: ManagementClient; request: ForcedHandoverView; refresh: () => void}) {
  const {t} = useTranslation();
  const f = request.frozenInput as unknown as Frozen;
  const teams = [{value:f.context.participants.team_a.team_id,label:t('forced.teamA')},{value:f.context.participants.team_b.team_id,label:t('forced.teamB')}];
  const evidence = useQuery({queryKey: ['forced-evidence', request.id, request.evidenceFingerprint], retry: false,
    queryFn: () => api.matches.getHandoverEvidence({matchId: request.matchId, requestId: request.id})});
  return <><p>{t('forced.evidenceCount', {count: request.evidenceCount})}</p>
    <Problem error={evidence.error} />{evidence.data?.map(item => {
      const body = item.originalBody as {event_type?: string; client_created_at?: string; payload?: {winning_team_id?: string}};
      const names: Record<string, string> = {RALLY_WON: t('forced.events.RALLY_WON'), GAME_STARTED: t('forced.events.GAME_STARTED'), GAME_SETUP_RECORDED: t('forced.events.GAME_SETUP_RECORDED'), REPLAY_RECORDED: t('forced.events.REPLAY_RECORDED'), TIMEOUT_STARTED: t('forced.events.TIMEOUT_STARTED'), TIMEOUT_ENDED: t('forced.events.TIMEOUT_ENDED'), PAUSE_STARTED: t('forced.events.PAUSE_STARTED'), PAUSE_ENDED: t('forced.events.PAUSE_ENDED'), END_CHANGE_CONFIRMED: t('forced.events.END_CHANGE_CONFIRMED')};
      return <article key={item.id}><p>{names[body.event_type ?? ''] ?? t('forced.otherEvent')} · {body.client_created_at}</p>
        {body.payload?.winning_team_id && <p>{t('forced.winner')}: {body.payload.winning_team_id === teams[0].value ? teams[0].label : teams[1].label}</p>}
        <small>{t('forced.evidenceId')}: {item.id}</small></article>;
    })}
    <StateEditor request={request} title={t('forced.approve')} confirmSubmission submit={async (state, source, command) => {
      await api.matches.reconcileForcedHandover({matchId:request.matchId,requestId:request.id,forcedReconciliation:{...command,
        expectedRequestRevision:request.requestRevision,evidenceFingerprint:request.evidenceFingerprint,evidenceSource:source,physicalStateConfirmed:true,fullState:state}}); refresh();
    }} /></>;
}

export function StateSummary({title, state, frozenInput}: {title:string;state:Record<string,unknown>;frozenInput:Record<string,unknown>}) {
  const {t}=useTranslation();const s=state as unknown as State,f=frozenInput as unknown as Frozen,e=s.execution;
  const a=f.context.participants.team_a,b=f.context.participants.team_b,players=[...f.presentation.players_a,...f.presentation.players_b];
  const name=(id:string|null)=>players.find(p=>p.id===id)?.display_name??'—';
  const team=(id:string|null)=>id===a.team_id?t('forced.teamA'):id===b.team_id?t('forced.teamB'):'—';
  const life:Record<string,string>={NOT_STARTED:t('forced.lifeStates.NOT_STARTED'),IN_PROGRESS:t('forced.lifeStates.IN_PROGRESS'),FINISHED:t('forced.lifeStates.FINISHED')};
  const interruption:Record<string,string>={NONE:t('forced.interruptions.NONE'),PAUSED:t('forced.interruptions.PAUSED'),TIMEOUT:t('forced.interruptions.TIMEOUT'),CHANGE_ENDS_PENDING:t('forced.interruptions.CHANGE_ENDS_PENDING')};
  const end=(v:End)=>v==='END_A'?t('forced.ends.END_A'):t('forced.ends.END_B');
  return <section className="preview"><h4>{title}</h4>
    <p>{t('forced.scoreA')}: {e.game_scores[0].team_a_score} · {t('forced.scoreB')}: {e.game_scores[0].team_b_score} · {life[e.lifecycle]}</p>
    <p>{s.score_call??'—'} · {interruption[e.interruption]}</p>
    <p>{t('resultConfirmation.winner')}: {team(s.winner_team_id)}</p>
    <p>{t('forced.startA')}: {name(e.game_setup.starting_server_a)} · {t('forced.startB')}: {name(e.game_setup.starting_server_b)} · {t('forced.first')}: {team(e.game_setup.first_serving_team_id)}</p>
    <p>{t('forced.serving')}: {team(e.serving_team_id)} · {t('forced.server')}: {name(e.server_player_id)} · {t('forced.serverNumber')}: {e.server_number??'—'} · {t('correction.receiver')}: {name(e.receiver_player_id)}</p>
    <p>{t('forced.teamA')}: {t('correction.right')} {name(s.positions.team_a_right)}, {t('correction.left')} {name(s.positions.team_a_left)}</p>
    <p>{t('forced.teamB')}: {t('correction.right')} {name(s.positions.team_b_right)}, {t('correction.left')} {name(s.positions.team_b_left)}</p>
    <p>{t('forced.initialEnd')}: {end(e.game_setup.team_a_end)} · {t('correction.actualEnd')}: {end(e.team_a_end)} · {t('forced.endsChanged')}: {t(s.end_change.completed?'forced.yes':'forced.no')}</p>
    <p>{t('forced.timeoutA')}: {e.timeouts_used_a} · {t('forced.timeoutB')}: {e.timeouts_used_b}</p>
    {s.timer&&<p>{t('forced.timerStart')}: {s.timer.started_at} · {team(s.timer.team_id)} · {s.timer.duration_seconds??'—'}</p>}
  </section>;
}

export function ForcedHandovers({api, identity, tournament, match, cursor}: {
  api: ManagementClient; identity: string; tournament: string; match: DashboardMatch; cursor: number;
}) {
  const {t} = useTranslation(); const [revision, refresh] = useState(0);
  const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false, placeholderData: keepPreviousData} as const;
  const key = ['forced-handovers', identity, tournament, match.id, cursor, revision];
  const requests = useQuery({...reads, queryKey: key, queryFn: () => api.matches.listForcedHandovers({matchId: match.id})});
  const refs = useQuery({...reads, queryKey: [...key, 'refs'], queryFn: () => allRows(after => api.referees.listReferees({tournamentId: tournament, after, limit: 200}))});
  return <section className="management panel"><RecoveryReview api={api} matchId={match.id} identity={identity} cursor={cursor}/><h2>{t('forced.title')}</h2><p className="warning">{t('forced.warning')}</p>
    <button onClick={() => refresh(v => v+1)}>{t('management.reload')}</button><Problem error={requests.error || refs.error} />
    {requests.data?.map(request => <article className="preview" key={`${request.id}:${request.requestRevision}:${request.evidenceFingerprint}`}>
      <strong>{request.ownerRefereeName} → {request.targetRefereeName}</strong><p>{t(`forced.states.${request.status}`)} · {request.scoreCall ?? '—'}</p>
      <p>{request.reason}</p>{request.evidenceSource && <p>{t('forced.source')}: {request.evidenceSource}</p>}
      {request.stale && <p className="warning">{t('handovers.stale')}</p>}
      {request.status !== 'COMPLETED' && !request.stale && <Review api={api} request={request} refresh={() => refresh(v => v+1)} />}
    </article>)}
    {match.court_held && match.lifecycle !== 'FINISHED' && requests.data && refs.data && !requests.data.some(r => r.status !== 'COMPLETED') &&
      <CommandForm key={`${match.id}:${revision}`} title={t('forced.force')} revision={match.match_revision}
        fields={[{name: 'referee', label: t('handovers.recipient'), options: refs.data.filter(r => r.active && r.userId).map(r => ({value: r.id, label: r.displayName}))}]}
        onRun={async (v, command) => {await api.matches.forceHandover({matchId: match.id, handoverRequest: {...command, targetRefereeId: v.referee}}); refresh(n => n+1);}}>
        <label><input type="checkbox" required />{t('forced.confirmForce')}</label></CommandForm>}
  </section>;
}
