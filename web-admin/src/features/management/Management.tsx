import {useState} from 'react';
import {useQuery, useQueryClient} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows, type ManagementClient} from '../../api/adapters/management';
import type {Command, ConfigPreviewView, CourtView, DivisionView, PlayerView, RuleProfileView,
  SessionView, TeamRosterPreviewView, TeamView, TournamentView} from '../../api/generated/models';
import {CommandForm, Problem, Warnings, type Field} from './Forms';
import {formatDateTime} from '../../i18n/format';

type Context = {api: ManagementClient; session: SessionView};
type Scoped = Context & {tournamentId: string};
type DivisionScoped = Scoped & {division: DivisionView};
type Entity = TournamentView | DivisionView | CourtView | PlayerView | TeamView;

function useRows<T>(key: string[], read: () => Promise<T>) {
  return useQuery({queryKey: key, queryFn: read, retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false});
}
function scopeKey(session: SessionView, ...ids: string[]) {
  return ['management', session.actorId, session.accessExpiresAt, ...ids];
}
function useRefresh() {
  const cache = useQueryClient();
  return async () => { await cache.invalidateQueries({queryKey: ['management']}); };
}
function Archive({row, run}: {row: Entity; run: (command: Command) => Promise<unknown>}) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  return <details><summary>{t('management.archive')}</summary><CommandForm title={t('management.archive')}
    revision={row.rowRevision} destructive onRun={async (_, command) => {await run(command); await refresh();}} /></details>;
}

export function Management({api, session}: Context) {
  const {t} = useTranslation();
  const [selected, setSelected] = useState('');
  const scopes = session.grants.filter(grant => grant.role === 'ADMIN' && !grant.matchId);
  const fullScopes = scopes.filter(grant => !grant.divisionId);
  const tournaments = useRows(scopeKey(session, 'tournaments'), () => allRows(after => api.tournaments.listTournaments({after, limit: 200})));
  const options = [...new Set(scopes.map(scope => scope.tournamentId))];
  const active = selected || options[0] || '';
  const fullAdmin = fullScopes.some(grant => grant.tournamentId === active);
  return <main className="management">
    <h1>{t('management.title')}</h1><p>{t('management.limits')}</p>
    <Problem error={tournaments.error} />
    {!options.length ? <p>{t('management.noScope')}</p> : <>
      <label>{t('management.tournament')}<select value={active} onChange={event => setSelected(event.target.value)}>
        {options.map(id => <option key={id} value={id}>{tournaments.data?.find(row => row.id === id)?.name ?? id}</option>)}
      </select></label>
      <button type="button" onClick={() => {void tournaments.refetch();}}>{t('management.reload')}</button>
      {fullScopes.length > 0 && <details><summary>{t('management.createTournament')}</summary>
        <TournamentForm api={api} authority={fullScopes[0].tournamentId} onCreated={async id => {
          // Creating a new scope requires refreshing the session grants, not inventing a client role.
          window.dispatchEvent(new Event('management-session-changed'));
          setSelected(id);
        }} /></details>}
      <TournamentWorkspace key={active} api={api} session={session} tournamentId={active} fullAdmin={fullAdmin} />
    </>}
  </main>;
}

function TournamentForm({api, row, authority, onCreated}: {api: ManagementClient; row?: TournamentView;
  authority?: string; onCreated?: (id: string) => Promise<void>}) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const fields: Field[] = [
    {name: 'name', label: t('management.name'), value: row?.name},
    {name: 'timezone', label: t('management.timezone'), value: row?.timezone, maxLength: 100},
    {name: 'location', label: t('management.location'), value: row?.location ?? '', required: false, maxLength: 500},
    {name: 'startsAt', label: t('management.startsAt'), value: row?.startsAt ?? '', required: false, maxLength: 40},
    {name: 'endsAt', label: t('management.endsAt'), value: row?.endsAt ?? '', required: false, maxLength: 40},
  ];
  return <CommandForm title={t(row ? 'management.editTournament' : 'management.createTournament')}
    fields={fields} revision={row?.rowRevision} onRun={async (values, command, newId) => {
      const fields = {name: values.name, timezone: values.timezone, location: values.location || null,
        startsAt: values.startsAt || null, endsAt: values.endsAt || null};
      if (row) await api.tournaments.updateTournament({tournamentId: row.id, tournamentUpdate: {...fields, ...command}});
      else {
        await api.tournaments.createTournament({tournamentCreate: {...fields, ...command,
          tournamentId: newId, authorityTournamentId: authority!}});
        await onCreated?.(newId);
      }
      await refresh();
    }}><p>{t('management.utcHint')}</p></CommandForm>;
}

function TournamentWorkspace({api, session, tournamentId, fullAdmin}: Scoped & {fullAdmin: boolean}) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const [tab, setTab] = useState<'divisions' | 'players' | 'courts'>('divisions');
  const tournament = useQuery({queryKey: scopeKey(session, tournamentId, 'tournament'),
    queryFn: () => api.tournaments.getTournament({tournamentId}), enabled: fullAdmin,
    retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false});
  const row = tournament.data;
  const lifecycle = ['DRAFT', 'PREPARING', 'RUNNING', 'COMPLETED'] as const;
  const next = row && lifecycle[lifecycle.indexOf(row.lifecycle) + 1];
  return <section aria-label={t('management.tournament')}>
    <Problem error={tournament.error} />
    {row && <section className="panel" key={row.rowRevision}>
      <h2>{row.name}</h2><p>{t(`management.lifecycle.${row.lifecycle}`)} · {row.timezone}</p>
      <p>{row.location ?? t('management.unknown')}</p>
      {row.startsAt && <p>{t('management.startsDisplay')}: {formatDateTime(row.startsAt, row.timezone)}</p>}
      {row.endsAt && <p>{t('management.endsDisplay')}: {formatDateTime(row.endsAt, row.timezone)}</p>}
      <details><summary>{t('management.editTournament')}</summary><TournamentForm api={api} row={row} /></details>
      {next && <details><summary>{t('management.changeLifecycle')}</summary><CommandForm
        title={t('management.changeLifecycle')} revision={row.rowRevision} fields={[{name: 'lifecycle',
          label: t('management.status'), options: [{value: next, label: t(`management.lifecycle.${next}`)}]}]}
        onRun={async (_, command) => {await api.tournaments.changeTournamentLifecycle({tournamentId,
          lifecycleCommand: {...command, lifecycle: next}}); await refresh();}} /></details>}
      <Archive row={row} run={command => api.tournaments.archiveTournament({tournamentId, command})} />
    </section>}
    <nav className="tabs" aria-label={t('management.sections')}>
      {(['divisions', ...(fullAdmin ? ['players', 'courts'] as const : [])] as const).map(name =>
        <button type="button" key={name} aria-pressed={tab === name} onClick={() => setTab(name)}>{t(`management.${name}`)}</button>)}
    </nav>
    {tab === 'divisions' && <Divisions api={api} session={session} tournamentId={tournamentId} fullAdmin={fullAdmin} />}
    {tab === 'players' && fullAdmin && <Players api={api} session={session} tournamentId={tournamentId} />}
    {tab === 'courts' && fullAdmin && <Courts api={api} session={session} tournamentId={tournamentId} />}
  </section>;
}

function Divisions({api, session, tournamentId, fullAdmin}: Scoped & {fullAdmin: boolean}) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const [selected, setSelected] = useState('');
  const divisions = useRows(scopeKey(session, tournamentId, 'divisions'), () => fullAdmin
    ? allRows(after => api.tournaments.listDivisions({tournamentId, after, limit: 200}))
    : Promise.all([...new Set(session.grants.filter(grant => grant.role === 'ADMIN' &&
      grant.tournamentId === tournamentId && grant.divisionId && !grant.matchId).map(grant => grant.divisionId!))]
      .map(divisionId => api.tournaments.getDivision({tournamentId, divisionId}))));
  const division = divisions.data?.find(row => row.id === selected);
  return <section className="panel"><h2>{t('management.divisions')}</h2>
    <button type="button" onClick={() => {void divisions.refetch();}}>{t('management.reload')}</button>
    <Problem error={divisions.error} />{divisions.isPending && <p role="status">{t('management.loading')}</p>}
    {fullAdmin && <CommandForm title={t('management.createDivision')} fields={[{name: 'name', label: t('management.name')}]}
      onRun={async (values, command, divisionId) => {
        await api.tournaments.createDivision({tournamentId, divisionCreate: {...command, divisionId, name: values.name}});
        await refresh();
      }} />}
    <ul className="entity-list">{divisions.data?.map(row => <li key={row.id}>
      <button type="button" onClick={() => setSelected(row.id)} aria-pressed={selected === row.id}>{row.name}</button>
      <small>{row.id}</small>
    </li>)}</ul>
    {division && <section key={`${division.id}:${division.rowRevision}`}>
      <CommandForm title={t('management.editDivision')} revision={division.rowRevision}
        fields={[{name: 'name', label: t('management.name'), value: division.name}]} onRun={async (values, command) => {
          await api.tournaments.updateDivision({tournamentId, divisionId: division.id, divisionUpdate: {...command, name: values.name}});
          await refresh();
        }} />
      <Archive row={division} run={command => api.tournaments.archiveDivision({tournamentId, divisionId: division.id, command})} />
      <Configuration api={api} session={session} tournamentId={tournamentId} division={division} />
      <Teams api={api} session={session} tournamentId={tournamentId} division={division} fullAdmin={fullAdmin} />
    </section>}
  </section>;
}

function Configuration({api, session, tournamentId, division}: DivisionScoped) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const [preview, setPreview] = useState<ConfigPreviewView | null>(null);
  const profiles = useRows(scopeKey(session, 'profiles'), () => api.tournaments.listRuleProfiles());
  const history = useRows(scopeKey(session, tournamentId, division.id, 'config-history'), async () => {
    const rows = [];
    let afterVersion = -1;
    for (;;) {
      const page = await api.tournaments.listDivisionConfigVersions({tournamentId, divisionId: division.id, afterVersion, limit: 200});
      rows.push(...page); if (page.length < 200) return rows; afterVersion = page.at(-1)!.version;
    }
  });
  const profileName = (profile: RuleProfileView) => t('management.profile', {target: profile.targetScore});
  const currentProfile = profiles.data?.find(row => row.ruleProfileId === division.ruleProfileId);
  return <section><h3>{t('management.configuration')}</h3><p>{currentProfile ? profileName(currentProfile)
    : division.ruleProfileId ?? t('management.unconfigured')}</p>
    <Problem error={profiles.error || history.error} />
    {!preview ? <CommandForm title={t('management.previewConfig')} revision={division.rowRevision}
      fields={[{name: 'profile', label: t('management.configuration'), options: [
        {value: 'CLEAR', label: t('management.clearConfig')},
        ...(profiles.data ?? []).map(row => ({value: row.ruleProfileId, label: profileName(row)})),
      ]}]} onRun={async (values, command) => {
        const ruleProfileId = profiles.data?.find(row => row.ruleProfileId === values.profile)?.ruleProfileId ?? null;
        const result = await api.tournaments.previewDivisionConfig({tournamentId, divisionId: division.id,
          configPreviewCommand: {...command, ruleProfileId}});
        setPreview(result);
      }} /> : <div className="preview">
      <p>{profiles.data?.find(row => row.ruleProfileId === preview.ruleProfileId)
        ? profileName(profiles.data.find(row => row.ruleProfileId === preview.ruleProfileId)!) : t('management.clearConfig')}</p>
      <p>{t('management.frozenMatches')}: {preview.frozenMatchIds.length}</p>
      <p>{t('management.futureMatches')}: {preview.futureMatchIds.length}</p>
      <p>{t('management.preserveFrozen')}</p>
      <CommandForm title={t('management.applyPreview')} revision={preview.expectedRevision}
        onRun={async (_, command) => {
          await api.tournaments.applyDivisionConfig({tournamentId, divisionId: division.id,
            configApplyCommand: {...command, previewId: preview.previewId, ruleProfileId: preview.ruleProfileId}});
          await refresh(); setPreview(null);
        }} />
      <button type="button" onClick={() => setPreview(null)}>{t('management.cancelPreview')}</button>
    </div>}
    <details><summary>{t('management.configHistory')}</summary><ul>{history.data?.map(row => <li key={row.id}>
      {t('management.version', {version: row.version})} · {row.ruleProfileId ?? t('management.unconfigured')} · {row.reason}
    </li>)}</ul></details>
  </section>;
}

function Players({api, session, tournamentId}: Scoped) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const players = useRows(scopeKey(session, tournamentId, 'players'), () => allRows(after => api.registrations.listPlayers({tournamentId, after, limit: 200})));
  const [selected, setSelected] = useState('');
  const row = players.data?.find(row => row.id === selected);
  const [warnings, setWarnings] = useState<PlayerView['warnings']>([]);
  const fields = (row?: PlayerView): Field[] => [{name: 'displayName', label: t('management.displayName'), value: row?.displayName},
    {name: 'shortName', label: t('management.shortName'), value: row?.shortName ?? '', required: false, maxLength: 80}];
  return <section className="panel"><h2>{t('management.players')}</h2>
    <button type="button" onClick={() => {void players.refetch();}}>{t('management.reload')}</button>
    <Problem error={players.error} /><Warnings warnings={warnings} />
    <CommandForm title={t('management.createPlayer')} fields={fields()} onRun={async (values, command, playerId) => {
      const result = await api.registrations.createPlayer({tournamentId, playerCreate: {...command, playerId,
        displayName: values.displayName, shortName: values.shortName || null}});
      setWarnings(result.warnings); await refresh();
    }} />
    <ul className="entity-list">{players.data?.map(player => <li key={player.id}>
      <button type="button" aria-pressed={player.id === selected} onClick={() => setSelected(player.id)}>{player.displayName}</button>
      <small>{player.id}</small><Warnings warnings={player.warnings} />
    </li>)}</ul>
    {row && <section key={`${row.id}:${row.rowRevision}`}>
      <CommandForm title={t('management.editPlayer')} revision={row.rowRevision} fields={fields(row)}
        onRun={async (values, command) => {
          const result = await api.registrations.updatePlayer({tournamentId, playerId: row.id,
            playerUpdate: {...command, displayName: values.displayName, shortName: values.shortName || null}});
          setWarnings(result.warnings); await refresh();
        }} />
      <Archive row={row} run={registrationCommand => api.registrations.archivePlayer({tournamentId, playerId: row.id, registrationCommand})} />
    </section>}
  </section>;
}

function Teams({api, session, tournamentId, division, fullAdmin}: DivisionScoped & {fullAdmin: boolean}) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const divisionId = division.id;
  const teams = useRows(scopeKey(session, tournamentId, divisionId, 'teams'), () => allRows(after => api.registrations.listTeams({tournamentId, divisionId, after, limit: 200})));
  const players = useQuery({queryKey: scopeKey(session, tournamentId, 'players'), enabled: fullAdmin,
    queryFn: () => allRows(after => api.registrations.listPlayers({tournamentId, after, limit: 200})), retry: false,
    refetchOnWindowFocus: false, refetchOnReconnect: false});
  const [selected, setSelected] = useState('');
  const [preview, setPreview] = useState<TeamRosterPreviewView | null>(null);
  const [proposal, setProposal] = useState<{player1Id: string; player2Id: string} | null>(null);
  const [warnings, setWarnings] = useState<TeamView['warnings']>([]);
  const row = teams.data?.find(row => row.id === selected);
  const fields = (row?: TeamView): Field[] => ['player1Id', 'player2Id'].map((name, i) => ({name,
    label: t(i === 0 ? 'management.player1' : 'management.player2'), value: row?.[i === 0 ? 'player1Id' : 'player2Id'],
    options: fullAdmin ? players.data?.map(player => ({value: player.id, label: `${player.displayName} (${player.id})`})) ?? [] : undefined,
  }));
  const label = (id: string) => players.data?.find(player => player.id === id)?.displayName ?? id;
  return <section><h3>{t('management.teams')}</h3><p>{t('management.teamScope')}</p>
    <button type="button" onClick={() => {void teams.refetch();}}>{t('management.reload')}</button>
    <Problem error={teams.error || players.error} /><Warnings warnings={warnings} />
    <CommandForm title={t('management.createTeam')} fields={fields()} onRun={async (values, command, teamId) => {
      const result = await api.registrations.createTeam({tournamentId, divisionId, teamCreate: {...command, teamId,
        player1Id: values.player1Id, player2Id: values.player2Id}});
      setWarnings(result.warnings); await refresh();
    }} />
    <ul className="entity-list">{teams.data?.map(team => <li key={team.id}>
      <button type="button" aria-pressed={team.id === selected} onClick={() => {setSelected(team.id); setPreview(null); setProposal(null);}}>
        {label(team.player1Id)} / {label(team.player2Id)}</button><small>{team.id}</small><Warnings warnings={team.warnings} />
    </li>)}</ul>
    {row && <section key={`${row.id}:${row.rowRevision}`}>
      {!preview ? <CommandForm key={row.id} title={t('management.previewRoster')} fields={fields(row)} revision={row.rowRevision}
        onRun={async (values, command) => {
          const proposed = {player1Id: values.player1Id, player2Id: values.player2Id};
          const result = await api.registrations.previewTeamRoster({tournamentId, divisionId, teamId: row.id,
            teamRosterPreviewCommand: {...command, ...proposed}});
          setProposal(proposed); setPreview(result);
        }} /> : <div className="preview"><p>{label(proposal!.player1Id)} / {label(proposal!.player2Id)}</p>
        <p>{t('management.affectedMatches')}: {preview.affectedMatchIds.length}</p>
        <p>{t('management.lockedMatches')}: {preview.lockedMatchIds.length}</p><Warnings warnings={preview.warnings} />
        {preview.lockedMatchIds.length === 0 && <CommandForm title={t('management.applyPreview')} revision={preview.rowRevision}
          onRun={async (_, command) => {
            const result = await api.registrations.updateTeamRoster({tournamentId, divisionId, teamId: row.id,
              teamRosterUpdate: {...command, ...proposal!, previewId: preview.previewId}});
            setWarnings(result.warnings); setPreview(null); await refresh();
          }} />}
        <button type="button" onClick={() => setPreview(null)}>{t('management.cancelPreview')}</button>
      </div>}
      <Archive row={row} run={registrationCommand => api.registrations.archiveTeam({tournamentId, divisionId, teamId: row.id, registrationCommand})} />
    </section>}
  </section>;
}

function Courts({api, session, tournamentId}: Scoped) {
  const {t} = useTranslation();
  const refresh = useRefresh();
  const courts = useRows(scopeKey(session, tournamentId, 'courts'), () => allRows(after => api.tournaments.listCourts({tournamentId, after, limit: 200})));
  const [selected, setSelected] = useState('');
  const row = courts.data?.find(row => row.id === selected);
  return <section className="panel"><h2>{t('management.courts')}</h2><p>{t('management.availabilityNote')}</p>
    <button type="button" onClick={() => {void courts.refetch();}}>{t('management.reload')}</button><Problem error={courts.error} />
    <CommandForm title={t('management.createCourt')} fields={[{name: 'name', label: t('management.name')}]}
      onRun={async (values, command, courtId) => {
        await api.tournaments.createCourt({tournamentId, courtCreate: {...command, courtId, name: values.name}}); await refresh();
      }} />
    <ul className="entity-list">{courts.data?.map(court => <li key={court.id}>
      <button type="button" aria-pressed={court.id === selected} onClick={() => setSelected(court.id)}>{court.name}</button>
      <span>{t(`management.availability.${court.availability}`)}</span><small>{court.holdingMatchId}</small>
    </li>)}</ul>
    {row && <section key={`${row.id}:${row.rowRevision}`}>
      <CommandForm title={t('management.editCourt')} revision={row.rowRevision}
        fields={[{name: 'name', label: t('management.name'), value: row.name}]} onRun={async (values, command) => {
          await api.tournaments.updateCourt({tournamentId, courtId: row.id, courtUpdate: {...command, name: values.name}}); await refresh();
        }} />
      <Archive row={row} run={command => api.tournaments.archiveCourt({tournamentId, courtId: row.id, command})} />
    </section>}
  </section>;
}
