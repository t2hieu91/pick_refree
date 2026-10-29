import {useState} from 'react';
import {keepPreviousData, useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows, type ManagementClient} from '../../api/adapters/management';
import {CommandForm, Problem} from '../management/Forms';
import {formatDateTime} from '../../i18n/format';
import type {DashboardMatch} from './model';

export function CourtMoves({api, identity, tournament, timezone, match, cursor}: {
  api: ManagementClient; identity: string; tournament: string; timezone: string; match: DashboardMatch; cursor: number;
}) {
  const {t} = useTranslation();
  const [revision, setRevision] = useState(0);
  const key = ['court-moves', identity, match.id, cursor, revision];
  const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false, placeholderData: keepPreviousData} as const;
  const requests = useQuery({...reads, queryKey: key, queryFn: () => api.matches.listCourtMoves({matchId: match.id})});
  const courts = useQuery({...reads, queryKey: [...key, 'courts'], queryFn: () => allRows(after => api.tournaments.listCourts({tournamentId: tournament, after, limit: 200}))});
  return <section className="management panel"><h2>{t('courtMoves.title')}</h2><p>{t('courtMoves.limits')}</p>
    <button onClick={() => setRevision(r => r+1)}>{t('management.reload')}</button><Problem error={requests.error || courts.error} />
    {requests.data?.map(move => <article className="preview" key={move.id}>
      <strong>{move.fromCourtName} → {move.targetCourtName}</strong><p>{t(`courtMoves.status.${move.status}`)}</p>
      <p>{move.reason}</p><small>{formatDateTime(move.requestedAt, timezone)} ({timezone})</small>
      {move.stale && <p className="warning">{t('courtMoves.stale')}</p>}
      {move.status === 'WAITING' && <CommandForm key={`${move.id}:${move.requestRevision}:${revision}`} title={t('courtMoves.cancel')} revision={move.requestRevision}
        onRun={async (_, command) => {await api.matches.cancelCourtMove({matchId: match.id, requestId: move.id, matchCommand: command}); setRevision(r => r+1);}} />}
    </article>)}
    {match.court_held && match.lifecycle !== 'FINISHED' && requests.data && !requests.data.some(r => r.status === 'WAITING') && courts.data &&
      <CommandForm key={`${match.id}:${revision}`} title={t('courtMoves.request')} revision={match.match_revision}
        fields={[{name: 'court', label: t('courtMoves.target'), options: courts.data.filter(c => c.availability === 'FREE' && c.id !== match.actual_court_id)
          .map(c => ({value: c.id, label: c.name}))}]} onRun={async (values, command) => {
          await api.matches.requestCourtMove({matchId: match.id, courtMoveRequest: {...command, targetCourtId: values.court}});
          setRevision(r => r+1);
        }} />}
  </section>;
}
