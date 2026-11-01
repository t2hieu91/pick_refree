import {useState} from 'react';
import {useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import type {ManagementClient} from '../../api/adapters/management';
import type {CorrectionPreview,CorrectionView} from '../../api/generated/models';
import {CommandForm,Problem} from '../management/Forms';
import {StateEditor,StateSummary} from './ForcedHandovers';
import type {DashboardMatch} from './model';

function CorrectionReview({api,request,refresh}: {api:ManagementClient;request:CorrectionView;refresh:()=>void}) {
  const {t}=useTranslation();const [preview,setPreview]=useState<CorrectionPreview|null>(null);
  return <>
    <StateEditor request={request} title={t('correction.preview')} help={t('correction.help')} allowFinished={false}
      submit={async (state,source,command)=>setPreview(await api.matches.previewInMatchCorrection({matchId:request.matchId,requestId:request.id,
        correctionProposal:{...command,expectedRequestRevision:request.requestRevision,evidenceSource:source,fullState:state}}))} />
    {preview&&<section><h3>{t('correction.previewReady')}</h3><p>{preview.evidenceSource}</p>
      <StateSummary title={t('correction.before')} state={preview.beforeState} frozenInput={request.frozenInput} />
      <StateSummary title={t('correction.after')} state={preview.afterState} frozenInput={request.frozenInput} />
      <CommandForm title={t('correction.approve')} revision={preview.matchRevision} fixedReason={preview.reason}
        onRun={async (_,command)=>{await api.matches.approveInMatchCorrection({matchId:request.matchId,requestId:request.id,
          correctionApproval:{...command,expectedRequestRevision:preview.requestRevision,previewId:preview.id,previewFingerprint:preview.fingerprint}});refresh();}}>
        <label><input type="checkbox" required />{t('forced.confirmPhysical')}</label>
      </CommandForm>
    </section>}
  </>;
}

export function Corrections({api,identity,match,cursor}: {api:ManagementClient;identity:string;match:DashboardMatch;cursor:number}) {
  const {t}=useTranslation();const [revision,refresh]=useState(0);
  const requests=useQuery({queryKey:['corrections',identity,match.id,cursor,revision],retry:false,refetchOnWindowFocus:false,
    queryFn:()=>api.matches.listInMatchCorrections({matchId:match.id})});
  return <section className="management panel"><h2>{t('correction.title')}</h2><p>{t('correction.help')}</p>
    <button onClick={()=>refresh(v=>v+1)}>{t('management.reload')}</button><Problem error={requests.error} />
    {requests.data?.map(request=><article className="preview" key={`${request.id}:${request.requestRevision}`}>
      <h3>{t(`correction.states.${request.status}`)}</h3><p>{request.reason}</p>
      {request.stale&&<p className="warning">{t('handovers.stale')}</p>}
      {request.status==='PREPARED'&&!request.stale&&<CorrectionReview api={api} request={request} refresh={()=>refresh(v=>v+1)} />}
      {['APPROVED','COMPLETED'].includes(request.status)&&<>
        <p>{request.evidenceSource}</p><StateSummary title={t('correction.before')} state={request.beforeState} frozenInput={request.frozenInput} />
        <StateSummary title={t('correction.after')} state={request.fullState} frozenInput={request.frozenInput} />
      </>}
      {['REQUESTED','PREPARED','APPROVED'].includes(request.status)&&<CommandForm title={t('correction.cancel')} revision={request.requestRevision}
        onRun={async (_,command)=>{await api.matches.cancelInMatchCorrection({matchId:match.id,requestId:request.id,matchCommand:command});refresh(v=>v+1);}} />}
    </article>)}
    {requests.data&&match.lifecycle!=='FINISHED'&&match.court_held&&match.official_status==='NOT_SUBMITTED'&&!requests.data.some(r=>['REQUESTED','PREPARED','APPROVED'].includes(r.status))&&
      <CommandForm key={`${match.id}:${revision}`} title={t('correction.request')} revision={match.match_revision}
        onRun={async (_,command)=>{await api.matches.requestInMatchCorrection({matchId:match.id,matchCommand:command});refresh(v=>v+1);}} />}
  </section>;
}
