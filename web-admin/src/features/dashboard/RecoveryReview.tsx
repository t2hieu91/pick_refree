import {useQuery} from '@tanstack/react-query';
import {useState} from 'react';
import {useTranslation} from 'react-i18next';
import {ManagementError, type ManagementClient} from '../../api/adapters/management';
import {CommandForm,Problem} from '../management/Forms';
import {StateSummary} from './ForcedHandovers';
import {RecoveryIntakeFromJSON} from '../../api/generated/models';
import {FetchError} from '../../api/generated/runtime';

export function RecoveryReview({api,matchId,identity,cursor}:{api:ManagementClient;matchId:string;identity:string;cursor:number}) {
  const {t}=useTranslation();const [revision,refresh]=useState(0);
  const [source,setSource]=useState(''),[busy,setBusy]=useState(false),[error,setError]=useState<unknown>(null);
  const query=useQuery({queryKey:['recovery',identity,matchId,cursor,revision],retry:false,refetchOnWindowFocus:false,
    queryFn:async()=>{try{return await api.recovery.getRecoveryReview({matchId});}catch(error){
      const cause=error instanceof FetchError?error.cause:error;
      if(cause instanceof ManagementError&&(cause.status===404||(cause.problem as {code?:string})?.code==='INVALID_TRANSITION'))return null;
      throw error;
    }}});
  if(!query.data)return <Problem error={query.error}/>;
  const view=query.data,state=view.state;
  return <section className="management panel"><h3>{t('recovery.title')}</h3>
    <p className="warning">{t('recovery.warning')}</p>
    <button onClick={()=>refresh(v=>v+1)}>{t('management.reload')}</button>
    <label>{t('recovery.importLabel')}<textarea value={source} disabled={busy} onChange={e=>setSource(e.target.value)}/></label>
    <button disabled={busy||!source.trim()} onClick={()=>{void(async()=>{
      setBusy(true);setError(null);
      try{const value:unknown=JSON.parse(source);if(!Array.isArray(value))throw new Error('Invalid evidence bundle');
        for(const item of value)await api.recovery.submitRecoveryEvidence({matchId,recoveryIntake:RecoveryIntakeFromJSON(item)});
        setSource('');refresh(v=>v+1);
      }catch(failure){setError(failure);}finally{setBusy(false);}
    })();}}>{t('recovery.import')}</button><Problem error={error}/>
    <p>{view.held?t('recovery.held'):t('recovery.reviewed')}</p>
    {state.full_state&&state.frozen_input?<StateSummary title={t('recovery.retained')} state={state.full_state as Record<string,unknown>} frozenInput={state.frozen_input as Record<string,unknown>}/>:<p>{t('recovery.noState')}</p>}
    {view.evidence.map((item,index)=>{if(!item)return null;const diff=item.comparison as Record<string,string[]>;return <article className="preview" key={String(item.id)}>
      <strong>{t('recovery.evidence')} {index+1}</strong>
      <p>{t('recovery.missingReceipts')}: {diff.missing_receipts.length} · {t('recovery.missingEvents')}: {diff.missing_events.length} · {t('recovery.conflicts')}: {diff.conflicts.length}</p>
      {[...diff.missing_receipts,...diff.conflicts].map((id,i)=><p key={`${id}:${i}`}>{id}</p>)}
    </article>})}
    {view.held&&<CommandForm key={view.previewFingerprint} title={t('recovery.approve')} fields={[
      {name:'source',label:t('forced.source'),required:true},
      {name:'devices',label:t('recovery.devices'),type:'checkbox'},
      {name:'missing',label:t('recovery.missingConsent'),type:'checkbox'},
    ]} onRun={async(values,command)=>{
      await api.recovery.decideRecoveryState({matchId,recoveryDecision:{commandId:command.commandId,reason:command.reason,
        evidenceSource:values.source,previewFingerprint:view.previewFingerprint,decision:'RETAIN_RESTORED_STATE',
        allAffectedDevicesAccountedFor:values.devices==='on',missingHistoryAcknowledged:values.missing==='on'}});
      refresh(v=>v+1);
    }}/>}<Problem error={query.error}/>
  </section>;
}
