import {useState} from 'react';
import {useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows} from '../../api/adapters/management';
import type {BracketTemplateCommand, BracketTemplatePreview, Source} from '../../api/generated/models';
import {CommandForm, Problem} from '../management/Forms';
import type {Scope} from './LiveGroups';

export function LiveBrackets({scope}: {scope: Scope}) {
  const {t} = useTranslation();
  const {api, session, tournamentId, divisionId} = scope;
  const [revision, setRevision] = useState(0), [selected, setSelected] = useState('');
  const [draft, setDraft] = useState<{input: BracketTemplateCommand; result: BracketTemplatePreview} | null>(null);
  const key = ['brackets', session.actorId, session.accessExpiresAt, tournamentId, divisionId, revision];
  const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false} as const;
  const groups = useQuery({...reads, queryKey: [...key, 'groups'], queryFn: () => allRows(after => api.competitions.listGroups({tournamentId, divisionId, after, limit: 200}))});
  const brackets = useQuery({...reads, queryKey: [...key, 'rows'], queryFn: () => allRows(after => api.competitions.listBrackets({tournamentId, divisionId, after, limit: 200}))});
  const active = brackets.data?.find(b => b.id === selected);
  const groupName = (id: string) => groups.data?.find(g => g.id === id)?.name ?? id;
  const sourceName = (source: Source): string => {
    switch (source.type) {
      case 'GROUP_RANK': return t('brackets.groupRank', {group: groupName(source.payload.groupId), rank: source.payload.rank});
      case 'WINNER_OF_MATCH': return t('brackets.winnerMatch', {match: active?.matches.find(m => m.matchId === source.payload.sourceMatchId)?.roundKey ?? source.payload.sourceMatchId});
      default: return t(`brackets.sources.${source.type}`);
    }
  };
  return <section><button onClick={() => {setDraft(null); setRevision(r => r+1);}}>{t('management.reload')}</button>
    <Problem error={groups.error || brackets.error} />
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
    <ul className="entity-list">{brackets.data?.map(b => <li key={b.id}><button aria-pressed={selected === b.id} onClick={() => setSelected(b.id)}>{b.name}</button></li>)}</ul>
    {active && <section><h2>{active.name}</h2><small>{t('dashboard.revision')}: {active.rowRevision}</small>
      <div className="bracket-preview">{active.matches.map(match => <article className="panel" key={match.matchId}>
        <h3>{match.roundKey}</h3>{([match.slotA, match.slotB]).map((slot, index) => <div key={slot.slotId}>
          <strong>{t('brackets.slot', {side: index === 0 ? 'A' : 'B'})}</strong><p>{sourceName(slot.source)}</p>
          <p>{slot.effectiveTeamId ?? t('brackets.unresolved')}</p>
        </div>)}
      </article>)}</div><p>{t('brackets.notResolved')}</p>
    </section>}
  </section>;
}
