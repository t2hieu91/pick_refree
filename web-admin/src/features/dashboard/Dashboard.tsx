import {useState} from 'react';
import {useTranslation} from 'react-i18next';
import {previewObservation, type DashboardMatch, type DashboardObservation} from './model';
import {formatDateTime} from '../../i18n/format';
import type {SessionView} from '../../api/generated/models';
import type {ManagementClient} from '../../api/adapters/management';
import {LiveDashboard} from './LiveDashboard';

export function Dashboard({session,api}:{session:SessionView;api:ManagementClient}) {
  const {t}=useTranslation();const [preview,setPreview]=useState(false);
  return <><div className="management"><button onClick={()=>setPreview(!preview)}>{t(preview?'dashboard.openReal':'dashboard.openPreview')}</button></div>
    {preview?<DashboardView observation={previewObservation} preview/>:<LiveDashboard session={session} api={api}/>}</>;
}

export function DashboardView({observation, preview, details}: {observation: DashboardObservation; preview?: boolean;
  details?: (match: DashboardMatch | null) => void}) {
  const {t} = useTranslation();
  const [division,setDivision]=useState(''),[court,setCourt]=useState(''),[referee,setReferee]=useState(''),[state,setState]=useState('');
  const [selectedId,setSelectedId]=useState<string|null>(null);
  const rows=observation.matches;
  const selected=rows.find(m=>m.id===selectedId)??null;
  const filtered=rows.filter(m=>(!division||m.division_id===division)&&(!court||m.court_id===court)&&
    (!referee||m.referee_id===referee)&&(!state||(state==='INTERRUPTED'?m.interruption!=='NONE':m.lifecycle===state)));
  const options=(key:'division_id'|'court_id'|'referee_id',name:'division_name'|'court_name'|'referee_name')=>
    [...new Map(rows.filter(m=>m[key]).map(m=>[m[key]!,m[name]!])).entries()];
  const date=(v:string|null)=>v?formatDateTime(v,observation.timezone):t('dashboard.unknown');
  return <main className="management dashboard">
    <h1>{t('dashboard.title')}</h1>
    {preview&&<p className="preview" role="status">{t('dashboard.sample')}</p>}
    <p>{t('dashboard.acceptedOnly')}</p>
    <div className="dashboard-stats">
      {([['total',rows.length],['waiting',rows.filter(m=>m.lifecycle==='NOT_STARTED').length],
        ['playing',rows.filter(m=>m.lifecycle==='IN_PROGRESS').length],
        ['paused',rows.filter(m=>m.interruption!=='NONE').length],
        ['finished',rows.filter(m=>m.lifecycle==='FINISHED').length],
        ['pending',rows.filter(m=>m.official_status==='PENDING').length]] as const).map(([label,count])=>
        <div className="panel" key={label}><span>{t(`dashboard.${label}`)}</span><strong>{count}</strong></div>)}
    </div>
    <div className="dashboard-filters panel">
      <label>{t('dashboard.division')}<select value={division} onChange={e=>setDivision(e.target.value)}><option value="">{t('dashboard.all')}</option>{options('division_id','division_name').map(([id,name])=><option key={id} value={id}>{name}</option>)}</select></label>
      <label>{t('dashboard.court')}<select value={court} onChange={e=>setCourt(e.target.value)}><option value="">{t('dashboard.all')}</option>{options('court_id','court_name').map(([id,name])=><option key={id} value={id}>{name}</option>)}</select></label>
      <label>{t('dashboard.referee')}<select value={referee} onChange={e=>setReferee(e.target.value)}><option value="">{t('dashboard.all')}</option>{options('referee_id','referee_name').map(([id,name])=><option key={id} value={id}>{name}</option>)}</select></label>
      <label>{t('dashboard.state')}<select value={state} onChange={e=>setState(e.target.value)}><option value="">{t('dashboard.all')}</option>{(['NOT_STARTED','IN_PROGRESS','INTERRUPTED','FINISHED'] as const).map(v=><option key={v} value={v}>{t(`dashboard.${v}`)}</option>)}</select></label>
    </div>
    <div className="dashboard-cards">
      {filtered.map(m=><article className="panel" key={m.id}>
        <h2>{m.court_name??t('dashboard.noCourt')}</h2><p>{m.division_name} · {m.referee_name??t('dashboard.unknown')}</p>
        <p>{t('dashboard.plannedCourt')}: {m.planned_court_name??t('dashboard.noCourt')} · {date(m.planned_start??null)} → {date(m.planned_end??null)}</p>
        <p>{t('dashboard.actualCourt')}: {m.actual_court_name??t('dashboard.noCourt')} · {t(m.court_held?'dashboard.courtHeld':'dashboard.noCourtHolding')}</p>
        {m.court_held&&m.planned_end&&Date.parse(observation.observed_at)>Date.parse(m.planned_end)&&<p className="warning">{t('dashboard.plannedEndExceeded')}</p>}
        <div className="dashboard-score"><span>{m.team_a.join(' / ')||t('dashboard.unknown')}</span>
          <strong>{m.game_scores.at(-1)?.team_a_score??'—'} : {m.game_scores.at(-1)?.team_b_score??'—'}</strong>
          <span>{m.team_b.join(' / ')||t('dashboard.unknown')}</span></div>
        <p>{t(`dashboard.${m.lifecycle}`)}{m.interruption!=='NONE'?` · ${t('dashboard.paused')}`:''} · {m.score_call??'—'}</p>
        <p className={m.source_status==='STALE'?'warning':''}>{t(`dashboard.${m.source_status}`)}</p>
        <small>{t('dashboard.acceptedAt')}: {date(m.last_accepted_at)}</small>
        <small>{t('dashboard.deviceSeen')}: {date(m.last_device_seen_at)}</small>
        <p>{t(`dashboard.${m.official_status}`)}</p>
        {m.review_warning&&<p className="warning">{t('dashboard.reviewWarning')}</p>}
        <button onClick={()=>{setSelectedId(m.id);details?.(m);}}>{t('dashboard.details')}</button>
      </article>)}
    </div>
    {selected&&<section className="panel"><h2>{t('dashboard.details')} · {selected.id}</h2>
      <p>{t('dashboard.revision')}: {selected.match_revision} · {t('dashboard.sequence')}: {selected.head_event_seq}</p>
      <p>{t('dashboard.branchUnavailable')}</p>{preview&&<p>{t('dashboard.sampleHistory')}</p>}
      <button onClick={()=>{setSelectedId(null);details?.(null);}}>{t('dashboard.close')}</button></section>}
  </main>;
}
