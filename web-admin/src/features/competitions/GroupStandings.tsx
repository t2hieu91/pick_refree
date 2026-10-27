import {useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import type {GroupView, StandingDecisionView} from '../../api/generated/models';
import {formatDateTime} from '../../i18n/format';
import {CommandForm, Problem} from '../management/Forms';
import type {Scope} from './LiveGroups';

export function GroupStandings({scope, group, name}: {scope: Scope; group: GroupView; name: (id: string) => string}) {
  const {t} = useTranslation();
  const key = ['groups', scope.session.actorId, scope.session.accessExpiresAt, scope.tournamentId, scope.divisionId, group.id, group.rowRevision];
  const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false} as const;
  const api = scope.api.competitions;
  const target = {tournamentId: scope.tournamentId, divisionId: scope.divisionId, groupId: group.id};
  const standings = useQuery({...reads, queryKey: [...key, 'standings'], queryFn: () => api.getGroupStandings(target)});
  const history = useQuery({...reads, queryKey: [...key, 'standing-decisions'], queryFn: async () => {
    const rows: StandingDecisionView[] = [];
    let after = 0;
    for (;;) {
      const page = await api.groupStandingDecisions({...target, after, limit: 200});
      rows.push(...page);
      if (page.length < 200) return rows;
      const next = page.at(-1)!.decisionRevision;
      if (next <= after) throw new Error('Non-advancing decision history');
      after = next;
    }
  }});
  const data = standings.data;
  const reconcile = async () => {await Promise.all([standings.refetch({throwOnError: true}), history.refetch({throwOnError: true})]);};
  const canDecide = data && data.completeness === 'COMPLETE' && data.standingRevision != null &&
    (data.rows.some(row => row.tieGroupId) || data.rankStatus === 'NEEDS_REVIEW');
  const formKey = data ? `${data.sourceFingerprint}:${data.storedStandingRevision}:${data.manualDecision?.decisionRevision ?? 0}` : '';
  return <section aria-label={t('groups.standings')}><h3>{t('groups.standings')}</h3>
    <p>{t('groups.rankingPolicy')}</p><p>{t('groups.statisticsOnly')}</p><Problem error={standings.error || history.error} />
    {data && <>
      <p>{t('groups.confirmedCount', {count: data.confirmedMatches, expected: data.expectedMatches})} · {t(`groups.completeness.${data.completeness}`)}</p>
      <p role="status" className={data.rankStatus === 'CURRENT' ? '' : 'warning'}>{t(`groups.rankingStatus.${data.rankStatus ?? 'POLICY_NOT_CONFIGURED'}`)}</p>
      {data.reviewMatchIds.length > 0 && <p className="warning">{t('groups.reviewCount', {count: data.reviewMatchIds.length})}</p>}
      <p>{data.standingRevision == null ? t('groups.refreshRequired') : t('groups.standingVersion', {revision: data.standingRevision})}</p>
      <p>{t(data.qualificationReady ? 'groups.rankReady' : 'groups.rankNotReady')}</p>
      <div className="competition-table"><table><thead><tr>
        {(['team', 'played', 'wins', 'losses', 'pointsFor', 'pointsAgainst', 'rank'] as const).map(key => <th scope="col" key={key}>{t(`groups.columns.${key}`)}</th>)}
      </tr></thead><tbody>{data.rows.map(row => <tr key={row.teamId}><th scope="row">{name(row.teamId)}</th>
        <td>{row.confirmedMatches}</td><td>{row.wins}</td><td>{row.losses}</td><td>{row.pointsFor}</td><td>{row.pointsAgainst}</td>
        <td>{row.rank ?? (row.rankRangeStart != null && row.rankRangeEnd != null ? t('groups.tiedRange', {from: row.rankRangeStart, to: row.rankRangeEnd}) : t('groups.rankUnknown'))}</td>
      </tr>)}</tbody></table></div>
      <details open={data.standingRevision == null}><summary>{t('groups.refreshStanding')}</summary>
        <CommandForm key={`refresh:${formKey}`} title={t('groups.refreshStanding')} revision={data.groupRevision}
          onRun={async (_, command) => {
            await api.refreshGroupStandings({...target, standingRefreshCommand: {...command,
              expectedStandingRevision: data.storedStandingRevision ?? 0, sourceFingerprint: data.sourceFingerprint}});
            await reconcile();
          }} />
      </details>
      {canDecide && <details><summary>{t(data.rankStatus === 'NEEDS_REVIEW' ? 'groups.rebaseDecision' : 'groups.decideTie')}</summary>
        <p>{t('groups.tieDecisionHint')}</p>
        <CommandForm key={`decision:${formKey}`} title={t(data.rankStatus === 'NEEDS_REVIEW' ? 'groups.rebaseDecision' : 'groups.decideTie')}
          revision={data.groupRevision} fields={data.rows.map((row, index) => ({name: `rank${index}`, label: t('groups.rankPosition', {rank: index+1}),
            value: row.teamId, options: data.rows.filter(other => other.wins === row.wins).map(other => ({value: other.teamId, label: name(other.teamId)}))}))}
          onRun={async (values, command) => {
            await api.decideGroupStandings({...target, standingDecisionCommand: {...command,
              expectedStandingRevision: data.storedStandingRevision ?? 0, sourceFingerprint: data.sourceFingerprint,
              expectedDecisionRevision: data.manualDecision?.decisionRevision ?? 0,
              orderedTeamIds: data.rows.map((_, index) => values[`rank${index}`])}});
            await reconcile();
          }} />
      </details>}
      {data.manualDecision && <p className={data.manualDecision.status === 'NEEDS_REVIEW' ? 'warning' : ''}>
        {t('groups.latestDecision')}: {t(`groups.decisionStatus.${data.manualDecision.status}`)} · {data.manualDecision.reason}
      </p>}
    </>}
    <details><summary>{t('groups.decisionHistory')}</summary>
      {!history.data?.length && <p>{t('groups.noDecisions')}</p>}
      <ol className="entity-list">{history.data?.map(decision => <li key={decision.id}>
        <strong>{t('groups.decisionVersion', {revision: decision.decisionRevision})} · {t(`groups.decisionStatus.${decision.status}`)}</strong>
        <p>{decision.reason}</p><p>{decision.orderedTeamIds.map(id => name(id)).join(' → ')}</p>
        <small>{t('groups.decisionActor')}: {decision.actorId} · {formatDateTime(decision.recordedAt, scope.timezone)} · {scope.timezone}</small>
        <small>{t('groups.standingVersion', {revision: decision.sourceStandingRevision})}</small>
      </li>)}</ol>
    </details>
  </section>;
}
