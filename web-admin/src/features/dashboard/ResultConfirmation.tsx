import {useQuery} from '@tanstack/react-query';
import {useState} from 'react';
import {useTranslation} from 'react-i18next';
import type {ManagementClient} from '../../api/adapters/management';
import type {DashboardMatch} from './model';
import {CommandForm,Problem} from '../management/Forms';
import {StateEditor,StateSummary} from './ForcedHandovers';
import type {ResultImpactPreview,ResultReview} from '../../api/generated/models';

export function ResultConfirmation({api,identity,match,cursor}:{api:ManagementClient;identity:string;match:DashboardMatch;cursor:number}) {
  const {t}=useTranslation();const [revision,refresh]=useState(0);
  const query=useQuery({queryKey:['result-review',identity,match.id,cursor,revision],retry:false,
    queryFn:()=>api.matches.getMatchResultReview({matchId:match.id})});
  const result=query.data;
  return <section className="management panel"><h2>{t('resultConfirmation.title')}</h2><Problem error={query.error}/>
    <button onClick={()=>refresh(v=>v+1)}>{t('management.reload')}</button>
    {!result&&!query.error&&<p>{t('resultConfirmation.none')}</p>}
    {result&&<><p>{t(`resultConfirmation.states.${result.status}`)} · {t('resultConfirmation.version')}: {result.resultVersion}</p>
      <p>{t('forced.teamA')}: {match.team_a.join(', ')} · {t('forced.teamB')}: {match.team_b.join(', ')}</p>
      {result.gameScores.map(g=><p key={g.gameNumber}>{t('resultConfirmation.game')} {g.gameNumber}: {g.teamAScore} – {g.teamBScore}</p>)}
      <p>{t('resultConfirmation.winner')}: {result.winningSide==='A'?t('forced.teamA'):t('forced.teamB')}</p>
      {['SUBMITTED','AWAITING_APPROVAL'].includes(result.status)&&<CommandForm key={`${result.resultId}:${revision}`} title={t('resultConfirmation.confirm')} revision={result.matchRevision}
        onRun={async(_,command)=>{await api.matches.confirmMatchResult({matchId:match.id,resultConfirmation:{...command,submissionEventId:result.submissionEventId,expectedResultVersion:result.resultVersion,reviewConfirmed:true}});refresh(v=>v+1);}}>
        <label><input type="checkbox" required/>{t('resultConfirmation.reviewed')}</label>
      </CommandForm>}
      {['SUBMITTED','AWAITING_APPROVAL','CONFIRMED'].includes(result.status)&&<OfficialCorrection key={result.resultId} api={api} match={match} result={result} identity={identity} refresh={()=>refresh(v=>v+1)}/>}
    </>}
    <ResultEvidence api={api} match={match.id} identity={identity} cursor={cursor+revision}/>
  </section>;
}

function OfficialCorrection({api,match,result,identity,refresh}:{api:ManagementClient;match:DashboardMatch;result:ResultReview;identity:string;refresh:()=>void}) {
  const {t}=useTranslation();const [preview,setPreview]=useState<ResultImpactPreview|null>(null);
  const context=useQuery({queryKey:['result-correction-context',identity,match.id,result.resultVersion,match.match_revision],retry:false,
    queryFn:()=>api.matches.getResultCorrectionContext({matchId:match.id})});
  const categories={UNLOCKED:'unlocked',OVERRIDE_REVIEW:'override',LOCKED:'locked',CHECKED_OUT:'checkout',IN_PROGRESS:'playing',FINISHED:'finished',DISPUTE:'dispute'} as const;
  return <section><h3>{t('resultCorrection.title')}</h3><p>{t('resultCorrection.help')}</p><Problem error={context.error}/>
    {context.data&&<StateEditor request={context.data} title={t('resultCorrection.preview')} help={t('resultCorrection.help')} finishedOnly
      submit={async(state,source,command)=>setPreview(await api.matches.previewResultCorrection({matchId:match.id,
        resultImpactCommand:{...command,expectedResultVersion:result.resultVersion,evidenceSource:source,fullState:state}}))}/>}
    {preview&&context.data&&<section><p>{preview.evidenceSource}</p>
      <StateSummary title={t('correction.before')} state={preview.beforeState} frozenInput={context.data.frozenInput}/>
      <StateSummary title={t('correction.after')} state={preview.afterState} frozenInput={context.data.frozenInput}/>
      {preview.groups.map((g,i)=>g&&<article key={i}><h4>{g.name}</h4>{(g.rows as {name:string;wins_before:number;wins_after:number;rank_before:number|null;rank_after:number|null}[]).map((r,j)=><p key={j}>{r.name}: {t('resultCorrection.wins')} {r.wins_before} → {r.wins_after}; {t('resultCorrection.rank')} {r.rank_before??'—'} → {r.rank_after??'—'}</p>)}
        <p>{g.after.rank_status==='CURRENT'?t('resultCorrection.standingReady'):t('resultCorrection.standingReview')}</p></article>)}
      {preview.targets.map((target,i)=>target&&<article key={i}><p>{(target.before_names as (string|null)[]).map(n=>n??t('resultCorrection.unresolved')).join(' — ')} → {(target.after_names as (string|null)[]).map(n=>n??t('resultCorrection.unresolved')).join(' — ')}</p>
        <p>{t(`resultCorrection.targets.${categories[target.classification as keyof typeof categories]??'unlocked'}`)}</p><p>{t('resultCorrection.scheduleReview')}</p></article>)}
      {preview.warnings.length>0&&<p className="warning">{t('resultCorrection.protectedWarning')}</p>}
      {preview.readyToApply&&<CommandForm title={t('resultCorrection.apply')} revision={context.data.preparedHead.matchRevision} fixedReason={preview.reason}
        onRun={async(_,command)=>{await api.matches.applyResultCorrection({matchId:match.id,resultImpactApply:{...command,previewId:preview.id,impactFingerprint:preview.fingerprint,reviewConfirmed:true}});setPreview(null);refresh();}}>
        <label><input type="checkbox" required/>{t('resultCorrection.reviewed')}</label>
      </CommandForm>}
    </section>}
  </section>;
}

function ResultEvidence({api,match,identity,cursor}:{api:ManagementClient;match:string;identity:string;cursor:number}) {
  const {t,i18n}=useTranslation();const [afterVersion,setVersion]=useState(0),[afterEvidence,setEvidence]=useState<string|undefined>();
  const events={GAME_SETUP_RECORDED:'setup',GAME_STARTED:'start',RALLY_WON:'rally',REPLAY_RECORDED:'replay',UNDO_APPLIED:'undo',TIMEOUT_STARTED:'timeout',TIMEOUT_ENDED:'resume',PAUSE_STARTED:'pause',PAUSE_ENDED:'resume',END_CHANGE_CONFIRMED:'ends',SUBMIT_RESULT:'submit',STATE_CORRECTION_APPLIED:'correction'} as const;
  const history=useQuery({queryKey:['result-history',identity,match,cursor,afterVersion],retry:false,queryFn:()=>api.matches.getResultHistory({matchId:match,after:afterVersion,limit:50})});
  const evidence=useQuery({queryKey:['result-evidence',identity,match,cursor,afterEvidence],retry:false,queryFn:()=>api.matches.getResultEvidence({matchId:match,after:afterEvidence,limit:50})});
  return <section><h3>{t('resultCorrection.history')}</h3><Problem error={history.error}/><Problem error={evidence.error}/>
    {history.data?.map(r=><article key={r.id}><p>{t('resultConfirmation.version')} {r.resultVersion} · {r.isCurrent?t('resultCorrection.current'):t('resultCorrection.retained')}</p>
      <p>{t(`resultCorrection.sources.${r.source}`)} · {r.status==='CONFIRMED'?t('resultConfirmation.states.CONFIRMED'):r.status==='CORRECTION_REQUIRED'?t('resultConfirmation.states.CORRECTION_REQUIRED'):t('resultConfirmation.states.SUBMITTED')}</p>
      {r.gameScores.map(g=><p key={g.gameNumber}>{t('resultConfirmation.game')} {g.gameNumber}: {g.teamAScore} – {g.teamBScore}</p>)}
      <p>{r.actorName} {r.recordedAt&&new Date(r.recordedAt).toLocaleString(i18n.language)}</p><p>{r.reason}</p><p>{r.evidenceSource}</p></article>)}
    {afterVersion>0&&<button onClick={()=>setVersion(0)}>{t('resultCorrection.firstPage')}</button>}
    {history.data?.length===50&&<button onClick={()=>setVersion(history.data!.at(-1)!.resultVersion)}>{t('resultCorrection.nextPage')}</button>}
    <h3>{t('resultCorrection.evidence')}</h3><p>{t('resultCorrection.evidenceHelp')}</p>
    {evidence.data?.map(e=><article key={e.id}><p>{e.processingStatus==='REVIEW_REQUIRED'?t('resultCorrection.needsReview'):t('resultCorrection.rejected')}</p>
      <p>{t(`resultCorrection.events.${events[e.originalBody.event_type as keyof typeof events]??'other'}`)}</p>
      <p>{t('resultCorrection.eventSequence')}: {String(e.originalBody.event_seq)} · {typeof e.originalBody.client_created_at==='string'?new Date(e.originalBody.client_created_at).toLocaleString(i18n.language):'—'}</p>
      <p>{typeof e.originalBody.payload?.reason==='string'?e.originalBody.payload.reason:''}</p></article>)}
    {afterEvidence&&<button onClick={()=>setEvidence(undefined)}>{t('resultCorrection.firstPage')}</button>}
    {evidence.data?.length===50&&<button onClick={()=>setEvidence(evidence.data!.at(-1)!.id)}>{t('resultCorrection.nextPage')}</button>}
  </section>;
}
