import {useState} from 'react';
import {keepPreviousData, useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows, type ManagementClient} from '../../api/adapters/management';
import {CommandForm, Problem} from '../management/Forms';
import {formatDateTime} from '../../i18n/format';
import type {DashboardMatch} from './model';

/** A request obtains voluntary consent, never forced offline ownership. */
export function NormalHandovers({api, identity, tournament, timezone, match, cursor}: {
  api: ManagementClient; identity: string; tournament: string; timezone: string; match: DashboardMatch; cursor: number;
}) {
  const {t} = useTranslation();
  const [revision, refresh] = useState(0);
  const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false, placeholderData: keepPreviousData} as const;
  const key = ['normal-handovers', identity, tournament, match.id, cursor, revision];
  const requests = useQuery({...reads, queryKey: key, queryFn: () => api.matches.listNormalHandovers({matchId: match.id})});
  const referees = useQuery({...reads, queryKey: [...key, 'referees'],
    queryFn: () => allRows(after => api.referees.listReferees({tournamentId: tournament, after, limit: 200}))});
  return <section className="management panel"><h2>{t('handovers.title')}</h2><p>{t('handovers.limits')}</p>
    <button onClick={() => refresh(v => v+1)}>{t('management.reload')}</button><Problem error={requests.error || referees.error} />
    <p>{t('handovers.recent')}</p>
    {requests.data?.filter(r => r.handoverKind !== 'CORRECTION').map(request => <article className="preview" key={request.id}>
      <strong>{request.ownerRefereeName} → {request.targetRefereeName}</strong>
      <p>{t(`handovers.states.${request.status}`)} · {request.scoreCall ?? '—'}</p><p>{request.reason}</p>
      <small>{formatDateTime(request.requestedAt, timezone)} ({timezone}) · {request.requestedBy}</small>
      {request.stale && <p className="warning">{t('handovers.stale')}</p>}
      {['REQUESTED', 'PREPARED'].includes(request.status) && <CommandForm key={`${request.id}:${request.requestRevision}:${revision}`}
        title={t('handovers.cancel')} revision={request.requestRevision} onRun={async (_, command) => {
          await api.matches.cancelNormalHandover({matchId: match.id, requestId: request.id, matchCommand: command}); refresh(v => v+1);
        }} />}
    </article>)}
    {match.court_held && match.lifecycle !== 'FINISHED' && requests.data && referees.data &&
      !requests.data.some(r => ['REQUESTED','PREPARED','APPROVED'].includes(r.status)) && <CommandForm key={`${match.id}:${revision}`}
        title={t('handovers.request')} revision={match.match_revision}
        fields={[{name: 'referee', label: t('handovers.recipient'), options: referees.data.filter(r => r.active && r.userId)
          .map(r => ({value: r.id, label: r.displayName}))}]} onRun={async (v, command) => {
          await api.matches.requestNormalHandover({matchId: match.id, handoverRequest: {...command, targetRefereeId: v.referee}}); refresh(n => n+1);
        }} />}
  </section>;
}
