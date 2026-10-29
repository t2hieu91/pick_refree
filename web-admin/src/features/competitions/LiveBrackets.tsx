import {useState} from 'react';
import {useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows} from '../../api/adapters/management';
import {formatDateTime} from '../../i18n/format';
import type {BracketTemplateCommand, BracketTemplatePreview, Source, BracketChangeCommand, BracketChangePreview} from '../../api/generated/models';
import {CommandForm, Problem} from '../management/Forms';
import type {Scope} from './LiveGroups';

export function LiveBrackets({scope}: {scope: Scope}) {
  const {t} = useTranslation();
  const {api, session, tournamentId, divisionId} = scope;
  const [revision, setRevision] = useState(0), [selected, setSelected] = useState('');
  const [draft, setDraft] = useState<{input: BracketTemplateCommand; result: BracketTemplatePreview} | null>(null);
  const [change, setChange] = useState<{input: BracketChangeCommand; result: BracketChangePreview; bracketId: string} | null>(null);
  const [operation, setOperation] = useState<BracketChangeCommand['operation']>('SWAP');
  const key = ['brackets', session.actorId, session.accessExpiresAt, tournamentId, divisionId, revision];
  const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false} as const;
  const groups = useQuery({...reads, queryKey: [...key, 'groups'], queryFn: () => allRows(after => api.competitions.listGroups({tournamentId, divisionId, after, limit: 200}))});
  const brackets = useQuery({...reads, queryKey: [...key, 'rows'], queryFn: () => allRows(after => api.competitions.listBrackets({tournamentId, divisionId, after, limit: 200}))});
  const teams = useQuery({...reads, queryKey: [...key, 'teams'], queryFn: () => allRows(after => api.registrations.listTeams({tournamentId, divisionId, after, limit: 200}))});
  const fullAdmin = session.grants.some(g => g.role === 'ADMIN' && g.tournamentId === tournamentId && !g.divisionId && !g.matchId);
  const players = useQuery({...reads, queryKey: [...key, 'players'], enabled: fullAdmin,
    queryFn: () => allRows(after => api.registrations.listPlayers({tournamentId, after, limit: 200}))});
  const active = brackets.data?.find(b => b.id === selected);
  const groupName = (id: string) => groups.data?.find(g => g.id === id)?.name ?? id;
  const teamName = (id: string | null | undefined) => {
    if (!id) return t('brackets.unresolved');
    const team = teams.data?.find(row => row.id === id);
    return team ? [team.player1Id, team.player2Id].map(p => players.data?.find(row => row.id === p)?.displayName ?? p).join(' / ') : id;
  };
  const reload = () => {setDraft(null); setChange(null); setRevision(r => r+1);};
  const slotOptions = active?.matches.flatMap(m => [m.slotA, m.slotB].map((s, i) => ({value: s.slotId,
    label: `${m.roundKey} · ${t('brackets.slot', {side: i === 0 ? 'A' : 'B'})} · ${teamName(s.effectiveTeamId)}`}))) ?? [];
  const sourceName = (source: Source): string => {
    switch (source.type) {
      case 'GROUP_RANK': return t('brackets.groupRank', {group: groupName(source.payload.groupId), rank: source.payload.rank});
      case 'WINNER_OF_MATCH': return t('brackets.winnerMatch', {match: active?.matches.find(m => m.matchId === source.payload.sourceMatchId)?.roundKey ?? source.payload.sourceMatchId});
      default: return t(`brackets.sources.${source.type}`);
    }
  };
  return <section><button onClick={reload}>{t('management.reload')}</button>
    <Problem error={groups.error || brackets.error || teams.error || players.error} />
    <p>{t('brackets.approvedTemplate')}</p>
    {groups.data && <details key={revision}><summary>{t('brackets.create')}</summary>
      <CommandForm title={t('brackets.previewTemplate')} successMessage={t('groups.previewReady')}
        fields={[{name: 'name', label: t('management.name')}, ...(['A', 'B'] as const).map(side => ({name: `group${side}`, label: t('brackets.sourceGroup', {side}),
          options: groups.data!.filter(g => g.teamIds.length >= 2).map(g => ({value: g.id, label: g.name}))}))]}
        onRun={async (values, command, id) => {
          const a = groups.data!.find(g => g.id === values.groupA)!, b = groups.data!.find(g => g.id === values.groupB)!;
          const input: BracketTemplateCommand = {...command, bracketId: id, name: values.name,
            templateVersion: 'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1', groupAId: a.id, groupBId: b.id,
            expectedGroupARevision: a.rowRevision, expectedGroupBRevision: b.rowRevision};
          const result = await api.competitions.previewBracketTemplate({tournamentId, divisionId, bracketTemplateCommand: input});
          setDraft({input, result});
        }} />
    </details>}
    {draft && <section className="preview"><h2>{t('brackets.previewTemplate')}</h2><p>{t('brackets.notResolved')}</p>
      <p>{groupName(draft.input.groupAId)} (A) · {groupName(draft.input.groupBId)} (B)</p>
      <p>{t('brackets.approvedTemplate')}</p>
      <CommandForm title={t('brackets.save')} onRun={async (_, command) => {
        const created = await api.competitions.createBracket({tournamentId, divisionId,
          bracketCreateCommand: {...draft.input, ...command, sourceFingerprint: draft.result.sourceFingerprint}});
        setSelected(created.id); setDraft(null); setRevision(r => r+1);
      }} />
    </section>}
    <ul className="entity-list">{brackets.data?.map(b => <li key={b.id}><button aria-pressed={selected === b.id} onClick={() => {setSelected(b.id); setChange(null);}}>{b.name}</button></li>)}</ul>
    {active && <section key={`${active.id}:${revision}`}><h2>{active.name}</h2><small>{t('dashboard.revision')}: {active.rowRevision}</small>
      <CommandForm title={t('brackets.resolve')} revision={active.rowRevision} onRun={async (_, command) => {
        if (!active.sourceFingerprint) throw new Error('Missing current bracket sources');
        await api.competitions.resolveBracket({tournamentId, divisionId, bracketId: active.id,
          bracketResolveCommand: {...command, sourceFingerprint: active.sourceFingerprint}});
        reload();
      }} />
      <div className="bracket-preview">{active.matches.map(match => <article className="panel" key={match.matchId}>
        <h3>{match.roundKey}</h3><p>{t(`brackets.lockState.${match.managementLocked ? 'LOCKED' : 'OPEN'}`)} · {t(`dashboard.${match.lifecycle}`)}</p>
        {match.executionProtected && <p className="warning">{t('brackets.executionProtected')}</p>}
        {([match.slotA, match.slotB]).map((slot, index) => <div key={slot.slotId}>
          <strong>{t('brackets.slot', {side: index === 0 ? 'A' : 'B'})}</strong><p>{sourceName(slot.source)}</p>
          <p>{teamName(slot.effectiveTeamId)}</p><p role="status">{t(`brackets.resolution.${slot.resolutionState ?? 'UNRESOLVED'}`)}</p>
          {slot.candidateTeamId && slot.candidateTeamId !== slot.effectiveTeamId && <p>{t('brackets.candidate')}: {teamName(slot.candidateTeamId)}</p>}
          {slot.overrideDecision && <aside className="preview"><strong>{t('brackets.manualDecision')}</strong>
            <p>{slot.overrideDecision.reason}</p><small>{t('brackets.actor')}: {slot.overrideDecision.actorId} · {formatDateTime(slot.overrideDecision.decidedAt, scope.timezone)} ({scope.timezone})</small>
          </aside>}
          {!!slot.sourceDependencies?.length && <details><summary>{t('brackets.provenance')}</summary><ul>
            {slot.sourceDependencies.map((dep, n) => <li key={n}>{t(`brackets.dependency.${dep.entityType}`)} · {t('dashboard.revision')}: {dep.revision}</li>)}
          </ul></details>}
        </div>)}
      </article>)}</div><p>{t('brackets.resolverLimits')}</p>
      <label>{t('brackets.action')}<select value={operation} onChange={event => {setOperation(event.target.value as typeof operation); setChange(null);}}>
        {(['ASSIGN', 'SWAP', 'REMOVE', 'REBASE', 'LOCK', 'UNLOCK'] as const).map(op => <option key={op} value={op}>{t(`brackets.operations.${op}`)}</option>)}
      </select></label>
      <CommandForm key={operation} title={t('brackets.previewChange')} revision={active.rowRevision} successMessage={t('groups.previewReady')}
        fields={operation === 'LOCK' || operation === 'UNLOCK'
          ? [{name: 'match', label: t('brackets.targetMatch'), options: active.matches.map(m => ({value: m.matchId, label: m.roundKey}))}]
          : [{name: 'slot', label: t('brackets.targetSlot'), options: slotOptions},
            ...(operation === 'SWAP' ? [{name: 'other', label: t('brackets.otherSlot'), options: slotOptions}] : []),
            ...(operation === 'ASSIGN' ? [{name: 'team', label: t('brackets.team'), options: (teams.data ?? []).filter(row => !row.archivedAt).map(row => ({value: row.id, label: teamName(row.id)}))}] : [])]}
        onRun={async (values, command) => {
          const input: BracketChangeCommand = {...command, operation,
            ...(operation === 'LOCK' || operation === 'UNLOCK' ? {matchId: values.match} : {slotId: values.slot}),
            ...(operation === 'SWAP' ? {otherSlotId: values.other} : {}), ...(operation === 'ASSIGN' ? {teamId: values.team} : {})};
          const result = await api.competitions.previewBracketChange({tournamentId, divisionId, bracketId: active.id, bracketChangeCommand: input});
          setChange({input, result, bracketId: active.id});
        }} />
      {change?.bracketId === active.id && <section className="preview"><h3>{t('brackets.impact')}</h3>
        <p>{t(`brackets.operations.${change.input.operation}`)} · {t('dashboard.revision')}: {change.result.expectedRevision}</p>
        {change.result.warnings.map(w => <p className="warning" key={w}>{w === 'SAME_GROUP_BEFORE_FINAL'
          ? t('brackets.warnings.SAME_GROUP_BEFORE_FINAL') : t('brackets.otherWarning')}</p>)}
        <ul>{active.matches.filter(m => change.result.affectedMatchIds.includes(m.matchId)).map(m => <li key={m.matchId}>
          {m.roundKey}: {[m.slotA, m.slotB].map(s => teamName(change.result.proposedTeamIds[s.slotId])).join(' — ')}
        </li>)}</ul>
        <p>{t('brackets.confirmImpact')}</p>
        <CommandForm title={t('brackets.applyChange')} revision={change.input.expectedRevision} fixedReason={change.input.reason}
          onRun={async (_, command) => {
            await api.competitions.changeBracket({tournamentId, divisionId, bracketId: change.bracketId,
              bracketChangeApply: {...change.input, commandId: command.commandId, impactFingerprint: change.result.impactFingerprint}});
            reload();
          }} />
      </section>}
    </section>}
  </section>;
}
