import {useState, type ReactNode} from 'react';
import {useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows, type ManagementClient} from '../../api/adapters/management';
import type {DivisionView, GroupView, GroupGenerationPreview, GroupOrderPreview, SessionView, TeamView} from '../../api/generated/models';
import {CommandForm, Problem} from '../management/Forms';
import {GroupStandings} from './GroupStandings';

type Context = {api: ManagementClient; session: SessionView};
export type Scope = Context & {tournamentId: string; divisionId: string; timezone: string};
const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false} as const;

export function LiveGroups({api, session}: Context) {
  const {t} = useTranslation();
  return <CompetitionScope api={api} session={session} title={t('groups.title')} limits={t('groups.realLimits')}>
    {scope => <GroupWorkspace {...scope} />}
  </CompetitionScope>;
}

export function CompetitionScope({api, session, title, limits, children}: Context & {
  title: string; limits: string; children: (scope: Scope) => ReactNode;
}) {
  const {t} = useTranslation();
  const [chosen, setChosen] = useState('');
  const [division, setDivision] = useState('');
  const grants = session.grants.filter(g => g.role === 'ADMIN' && !g.matchId);
  const options = [...new Set(grants.map(g => g.tournamentId))];
  const tournamentId = chosen || options[0] || '';
  const fullAdmin = grants.some(g => g.tournamentId === tournamentId && !g.divisionId);
  const key = ['groups', session.actorId, session.accessExpiresAt, tournamentId];
  const tournaments = useQuery({...reads, queryKey: [...key, 'tournaments'], enabled: !!tournamentId,
    queryFn: () => allRows(after => api.tournaments.listTournaments({after, limit: 200}))});
  const divisions = useQuery({...reads, queryKey: [...key, 'divisions'], enabled: !!tournamentId,
    queryFn: (): Promise<DivisionView[]> => fullAdmin
      ? allRows(after => api.tournaments.listDivisions({tournamentId, after, limit: 200}))
      : Promise.all([...new Set(grants.filter(g => g.tournamentId === tournamentId && g.divisionId).map(g => g.divisionId!))]
        .map(divisionId => api.tournaments.getDivision({tournamentId, divisionId})))});
  const activeDivisions = divisions.data?.filter(d => !d.archivedAt);
  const active = activeDivisions?.find(d => d.id === division)?.id ?? activeDivisions?.[0]?.id ?? '';
  return <main className="management"><h1>{title}</h1><p>{limits}</p>
    <Problem error={tournaments.error || divisions.error} />
    {!options.length ? <p>{t('management.noScope')}</p> : <>
      <label>{t('management.tournament')}<select value={tournamentId} onChange={e => {setChosen(e.target.value); setDivision('');}}>
        {options.map(id => <option key={id} value={id}>{tournaments.data?.find(r => r.id === id)?.name ?? id}</option>)}
      </select></label>
      <label>{t('dashboard.division')}<select value={active} onChange={e => setDivision(e.target.value)}>
        {!active && <option value="">{t('management.choose')}</option>}
        {activeDivisions?.map(d => <option key={d.id} value={d.id}>{d.name}</option>)}
      </select></label>
      {active && <section key={[session.actorId, session.accessExpiresAt, tournamentId, active].join(':')}>
        {children({api, session, tournamentId, divisionId: active,
          timezone: tournaments.data?.find(row => row.id === tournamentId)?.timezone ?? 'UTC'})}
      </section>}
    </>}
  </main>;
}

function GroupWorkspace(scope: Scope) {
  const {api, session, tournamentId, divisionId} = scope;
  const {t} = useTranslation();
  const [refresh, setRefresh] = useState(0);
  const [selected, setSelected] = useState('');
  const key = ['groups', session.actorId, session.accessExpiresAt, tournamentId, divisionId, refresh];
  const groups = useQuery({...reads, queryKey: [...key, 'rows'], queryFn: () => allRows(after => api.competitions.listGroups({tournamentId, divisionId, after, limit: 200}))});
  const teams = useQuery({...reads, queryKey: [...key, 'teams'], queryFn: () => allRows(after => api.registrations.listTeams({tournamentId, divisionId, after, limit: 200}))});
  const fullAdmin = session.grants.some(g => g.role === 'ADMIN' && g.tournamentId === tournamentId && !g.divisionId && !g.matchId);
  const players = useQuery({...reads, queryKey: [...key, 'players'], enabled: fullAdmin,
    queryFn: () => allRows(after => api.registrations.listPlayers({tournamentId, after, limit: 200}))});
  const name = (teamId: string) => {
    const team = teams.data?.find(row => row.id === teamId);
    return team ? [team.player1Id, team.player2Id].map(id => players.data?.find(p => p.id === id)?.displayName ?? id).join(' / ') : teamId;
  };
  const group = groups.data?.find(g => g.id === selected);
  const reload = () => setRefresh(x => x + 1);
  return <section><button onClick={reload}>{t('management.reload')}</button>
    <Problem error={groups.error || teams.error || players.error} />
    {(groups.isPending || teams.isPending) && <p role="status">{t('management.loading')}</p>}
    {groups.data && teams.data && <>
      <details key={`create:${refresh}`}><summary>{t('groups.create')}</summary><MembershipForm scope={scope}
        teams={teams.data.filter(team => !groups.data.some(g => g.teamIds.includes(team.id)))} name={name} reload={reload} /></details>
      <ul className="entity-list">{groups.data.map(g => <li key={g.id}><button aria-pressed={g.id === selected} onClick={() => setSelected(g.id)}>{g.name}</button>
        {t('groups.memberCount', {count: g.teamIds.length})} · {t('groups.pairCount', {count: g.pairs.length})}
      </li>)}</ul>
      {group && <section className="panel" key={`${group.id}:${group.rowRevision}:${refresh}`}>
        <h2>{group.name}</h2><small>{t('dashboard.revision')}: {group.rowRevision}</small>
        <ul className="entity-list">{group.teamIds.map(id => <li key={id}>{name(id)}</li>)}</ul>
        <details><summary>{t('groups.edit')}</summary><MembershipForm scope={scope} group={group} name={name} reload={reload}
          teams={teams.data.filter(team => !groups.data.some(g => g.id !== group.id && g.teamIds.includes(team.id)))} /></details>
        <Generation scope={scope} group={group} name={name} reload={reload} />
        <Ordering scope={scope} group={group} name={name} reload={reload} />
        <GroupStandings scope={scope} group={group} name={name} />
      </section>}
    </>}
  </section>;
}

function MembershipForm({scope, group, teams, name, reload}: {scope: Scope; group?: GroupView; teams: TeamView[];
  name: (id: string) => string; reload: () => void}) {
  const {t} = useTranslation();
  const [chosen, setChosen] = useState(group?.teamIds ?? []);
  const [frozen, setFrozen] = useState(false);
  return <><fieldset disabled={frozen}><legend>{t('groups.membership')}</legend>
    {teams.map(team => <label className="confirmation" key={team.id}><input type="checkbox" checked={chosen.includes(team.id)}
      onChange={e => setChosen(e.target.checked ? [...chosen, team.id] : chosen.filter(id => id !== team.id))} />{name(team.id)}</label>)}
  </fieldset><p>{t('groups.drawHint')}</p><CommandForm title={t(group ? 'groups.edit' : 'groups.create')} revision={group?.rowRevision}
    fields={[{name: 'name', label: t('management.name'), value: group?.name},
      {name: 'mode', label: t('groups.allocation'), value: 'MANUAL', options: [{value: 'MANUAL', label: t('groups.manual')}, {value: 'RANDOM', label: t('groups.random')}]},
      {name: 'count', label: t('groups.drawCount'), type: 'number', required: false},
      {name: 'seed', label: t('groups.seed'), type: 'number', required: false}]}
    onRun={async (v, command, id) => {
      setFrozen(true);
      const membership = {...command, name: v.name, teamIds: chosen, allocationMode: v.mode as 'MANUAL'|'RANDOM',
        memberCount: v.mode === 'RANDOM' ? Number(v.count) : chosen.length, seed: v.mode === 'RANDOM' && v.seed !== '' ? Number(v.seed) : null};
      if (group) await scope.api.competitions.updateGroupMembership({...scope, groupId: group.id, groupMembershipCommand: membership});
      else await scope.api.competitions.createGroup({...scope, groupCreate: {...membership, groupId: id}});
      reload();
    }} />{frozen && <p>{t('groups.reloadBeforeEdit')}</p>}</>;
}

function Generation({scope, group, name, reload}: {scope: Scope; group: GroupView; name: (id: string) => string; reload: () => void}) {
  const {t} = useTranslation();
  const [preview, setPreview] = useState<GroupGenerationPreview | null>(null);
  return <><CommandForm title={t('groups.generatePreview')} successMessage={t('groups.previewReady')} revision={group.rowRevision} onRun={async (_, command) => {
    setPreview(await scope.api.competitions.previewGroupGeneration({...scope, groupId: group.id,
      groupGenerationPreviewCommand: {...command, expectedGenerationRevision: group.generationRevision}}));
  }} />
    {preview && <div className="preview"><p>{t('groups.pairCount', {count: preview.pairs.length})}</p>
      <ul className="entity-list">{preview.pairs.map(p => <li key={p.matchId}>{name(p.teamAId)} — {name(p.teamBId)}</li>)}</ul>
      {preview.lockedMatchIds.length > 0 ? <p className="warning">{t('groups.locked')}</p> : preview.pairs.length > 0 && <CommandForm title={t('groups.applyPairs')} revision={preview.groupRevision}
        onRun={async (_, command) => {await scope.api.competitions.applyGroupGeneration({...scope, groupId: group.id,
          groupGenerationCommand: {...command, expectedGenerationRevision: preview.generationRevision, sourceFingerprint: preview.sourceFingerprint}}); reload();}} />}
    </div>}
    <h3>{t('groups.pairings')}</h3><p>{t('groups.orderPending')}</p>
    <ul className="entity-list">{group.pairs.map(p => <li key={p.matchId}>{name(p.teamAId)} — {name(p.teamBId)}</li>)}</ul>
  </>;
}

function Ordering({scope, group, name, reload}: {scope: Scope; group: GroupView; name: (id: string) => string; reload: () => void}) {
  const {t} = useTranslation();
  const [preview, setPreview] = useState<GroupOrderPreview | null>(null);
  if (!group.pairs.length) return null;
  const pairName = (id: string) => {const p = group.pairs.find(p => p.matchId === id); return p ? `${name(p.teamAId)} — ${name(p.teamBId)}` : id;};
  return <><CommandForm title={t('groups.orderSearch')} successMessage={t('groups.previewReady')} revision={group.rowRevision}
    fields={[{name: 'seed', label: t('groups.seed'), type: 'number', value: '36'}, {name: 'budget', label: t('groups.budget'), type: 'number', value: '100000'}]}
    onRun={async (v, command) => {setPreview(await scope.api.competitions.previewGroupOrder({...scope, groupId: group.id,
      groupOrderSearchCommand: {...command, expectedGenerationRevision: group.generationRevision, seed: Number(v.seed), searchBudget: Number(v.budget)}}));}} />
    {preview && <div className="preview"><p role="status">{t(`groups.search.${preview.status}`)}</p><small>{t('groups.steps', {count: preview.steps})}</small>
      <ol className="entity-list">{preview.orderedMatchIds.map(id => <li key={id}>{pairName(id)}</li>)}</ol>
      {preview.lockedMatchIds.length > 0 ? <p className="warning">{t('groups.locked')}</p> : preview.status === 'FOUND' && <CommandForm title={t('groups.applyOrder')} revision={preview.groupRevision}
        onRun={async (_, command) => {await scope.api.competitions.applyGroupOrder({...scope, groupId: group.id,
          groupOrderApplyCommand: {...command, expectedGenerationRevision: preview.generationRevision, sourceFingerprint: preview.sourceFingerprint,
            orderedMatchIds: preview.orderedMatchIds, seed: preview.seed, searchBudget: preview.searchBudget}}); reload();}} />}
    </div>}
    {!!group.orderedMatchIds?.length && <section><h3>{t('groups.savedOrder')}</h3><p>{t('groups.scheduleSeparate')}</p>
      <ol className="entity-list">{group.orderedMatchIds.map(id => <li key={id}>{pairName(id)}</li>)}</ol>
    </section>}
  </>;
}

