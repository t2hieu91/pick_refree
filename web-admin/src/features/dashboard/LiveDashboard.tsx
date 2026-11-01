import {useEffect, useState} from 'react';
import {useTranslation} from 'react-i18next';
import type {SessionView, TournamentView} from '../../api/generated/models';
import {allRows, type ManagementClient} from '../../api/adapters/management';
import {Problem} from '../management/Forms';
import {DashboardView} from './Dashboard';
import {formatDateTime} from '../../i18n/format';
import {observationRead,useObservation} from './useObservation';
import type {ScopeObservation} from './observation';
import {CourtMoves} from './CourtMoves';
import {NormalHandovers} from './NormalHandovers';
import {ForcedHandovers} from './ForcedHandovers';
import {Corrections} from './Corrections';
import {ResultConfirmation} from './ResultConfirmation';

export function LiveDashboard({session,api}:{session:SessionView;api:ManagementClient}) {
  const {t}=useTranslation();
  const scopes=[...new Set(session.grants.filter(g=>g.role==='ADMIN'&&!g.divisionId&&!g.matchId).map(g=>g.tournamentId))];
  const [selected,setSelected]=useState(''),[names,setNames]=useState<TournamentView[]>([]),[error,setError]=useState<unknown>(null);
  const active=scopes.includes(selected)?selected:scopes[0];
  useEffect(()=>{let alive=true;void allRows(after=>api.tournaments.listTournaments({after,limit:200})).then(rows=>{if(alive)setNames(rows);}).catch(e=>{if(alive)setError(e);});return()=>{alive=false;};},[api]);
  return <><div className="management"><label>{t('management.tournament')}<select value={active??''} onChange={e=>setSelected(e.target.value)}>
    {scopes.map(id=><option key={id} value={id}>{names.find(r=>r.id===id)?.name??id}</option>)}</select></label><Problem error={error}/>
    {!active&&<p role="alert">{t('dashboard.fullAdminRequired')}</p>}</div>
    {active&&<ObservedTournament key={`${session.actorId}:${session.accessExpiresAt}:${active}`} tournament={active} identity={`${session.actorId}:${session.accessExpiresAt}`} api={api}/>}</>;
}

function ObservedTournament({tournament,identity,api}:{tournament:string;identity:string;api:ManagementClient}) {
  const {t}=useTranslation();
  const [match,setMatch]=useState<string|null>(null);
  const {observation,guard,state,error,retry}=useObservation(tournament,identity);
  return <><div className="management" role="status">{t(`dashboard.connection.${state}`)}<Problem error={error}/>
    {['CONFLICT','FORBIDDEN'].includes(state)&&<button onClick={retry}>{t('dashboard.reconcile')}</button>}</div>
    {observation&&<section className="management panel"><h2>{t('resultCorrection.pending')}</h2>
      {observation.matches.filter(m=>m.official_status==='PENDING').map(m=><p key={m.id}>{m.division_name} · {m.court_name??'—'} · {m.team_a.join(', ')} — {m.team_b.join(', ')} <button onClick={()=>setMatch(m.id)}>{t('resultCorrection.open')}</button></p>)}
    </section>}
    {observation&&<DashboardView observation={observation} details={m=>setMatch(m?.id??null)}/>}
    {observation&&match&&<AcceptedHistory match={match} guard={guard}/>}
    {observation&&match&&observation.matches.some(m=>m.id===match)&&<CourtMoves key={match} api={api} identity={identity} tournament={tournament}
      timezone={observation.timezone} match={observation.matches.find(m=>m.id===match)!} cursor={observation.snapshot_cursor}/>}
    {observation&&match&&observation.matches.some(m=>m.id===match)&&<NormalHandovers key={`handover:${match}`} api={api}
      identity={identity} tournament={tournament} timezone={observation.timezone}
      match={observation.matches.find(m=>m.id===match)!} cursor={observation.snapshot_cursor}/>}
    {observation&&match&&observation.matches.some(m=>m.id===match)&&<ForcedHandovers key={`forced:${match}`} api={api}
      identity={identity} tournament={tournament} match={observation.matches.find(m=>m.id===match)!} cursor={observation.snapshot_cursor}/>}
    {observation&&match&&observation.matches.some(m=>m.id===match)&&<Corrections key={`correction:${match}`} api={api}
      identity={identity} match={observation.matches.find(m=>m.id===match)!} cursor={observation.snapshot_cursor}/>}
    {observation&&match&&observation.matches.some(m=>m.id===match)&&<ResultConfirmation key={`result:${match}`} api={api}
      identity={identity} match={observation.matches.find(m=>m.id===match)!} cursor={observation.snapshot_cursor}/>}</>;
}

type History={match_id:string;stream_id:string;recovery_generation:string;snapshot_cursor:number;match_revision:number;head_event_seq:number;
  events:{event_id:string;event_seq:number;event_type:string;accepted_at:string}[]};
const eventLabels={GAME_SETUP_RECORDED:'dashboard.events.GAME_SETUP_RECORDED',GAME_STARTED:'dashboard.events.GAME_STARTED',
  RALLY_WON:'dashboard.events.RALLY_WON',PAUSE_STARTED:'dashboard.events.PAUSE_STARTED',PAUSE_ENDED:'dashboard.events.PAUSE_ENDED',
  TIMEOUT_STARTED:'dashboard.events.TIMEOUT_STARTED',TIMEOUT_ENDED:'dashboard.events.TIMEOUT_ENDED',
  END_CHANGE_CONFIRMED:'dashboard.events.END_CHANGE_CONFIRMED',COURT_RELOCATED:'courtMoves.confirmedEvent',
  NORMAL_HANDOVER_COMPLETED:'handovers.completedEvent',RESULT_CONFIRMED:'resultConfirmation.states.CONFIRMED',
  RESULT_CORRECTION_APPLIED:'resultCorrection.title'} as const;
function AcceptedHistory({match,guard}:{match:string;guard:ScopeObservation}) {
  const {t}=useTranslation();const [history,setHistory]=useState<History|null>(null),[error,setError]=useState<unknown>(null);
  const observation=guard.current;
  const revision=observation?.matches.find(m=>m.id===match)?.match_revision;
  useEffect(()=>{let alive=true;const abort=new AbortController();void(async()=>{
    setHistory(null);setError(null);
    if(!observation)return;
    try{let after=0;let complete:History|null=null;const events:History['events']=[];for(;;){
      const page=await observationRead<History>(`/api/v1/tournaments/${observation.tournament_id}/dashboard/matches/${match}/history?after=${after}`,abort.signal);
      if(!guard.history(page))throw new Error('History requires reconciliation');
      if(complete&&(complete.match_revision!==page.match_revision||complete.head_event_seq!==page.head_event_seq))throw new Error('History changed during pagination');
      events.push(...page.events);complete={...page,events};
      if(page.events.length<200)break;const next=page.events.at(-1)!.event_seq;if(next<=after)throw new Error('Non advancing history');after=next;
    }if(alive&&complete&&guard.history(complete))setHistory(complete);}catch(e){if(alive)setError(e);}
  })();return()=>{alive=false;abort.abort();};},[match,guard,revision]);
  return <section className="management panel"><h2>{t('dashboard.history')}</h2><Problem error={error}/>
    {history&&observation&&guard.history(history)?<ol>{history.events.map(e=><li key={e.event_id}>{e.event_seq} · {t(eventLabels[e.event_type as keyof typeof eventLabels]??'dashboard.acceptedEvent')} · {formatDateTime(e.accepted_at,observation.timezone)}</li>)}</ol>:<p>{t('management.loading')}</p>}</section>;
}
