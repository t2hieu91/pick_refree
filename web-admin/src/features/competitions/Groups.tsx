import {useState} from 'react';
import {useTranslation} from 'react-i18next';
import type {ManagementClient} from '../../api/adapters/management';
import type {SessionView} from '../../api/generated/models';
import {LiveGroups} from './LiveGroups';

const sampleTeams = ['A', 'B', 'C', 'D', 'E'] as const;

/** Preview state is deliberately ephemeral and never passed to a management API. */
export function Groups({api, session}: {api: ManagementClient; session: SessionView}) {
  const {t} = useTranslation();
  const [preview, setPreview] = useState(false);
  return <><div className="management"><button onClick={() => setPreview(!preview)}>
    {t(preview ? 'dashboard.openReal' : 'dashboard.openPreview')}
  </button></div>{preview ? <SampleGroups /> : <LiveGroups api={api} session={session} />}</>;
}

function SampleGroups() {
  const {t} = useTranslation();
  const [members, setMembers] = useState<string[]>([...sampleTeams]);
  const [pairs, setPairs] = useState<readonly (readonly [string, string])[] | null>(null);
  function previewPairs() {
    setPairs(members.flatMap((a, i) => members.slice(i + 1).map(b => [a, b] as const)));
  }
  return <main className="management">
    <h1>{t('groups.title')}</h1>
    <p className="preview" role="status">{t('dashboard.sample')}</p>
    <p>{t('groups.previewLimits')}</p>
    <section className="panel">
      <h2>{t('groups.membership')}</h2>
      <fieldset><legend>{t('groups.sampleGroup')}</legend>
        {sampleTeams.map(team => <label className="confirmation" key={team}>
          <input type="checkbox" checked={members.includes(team)} onChange={e => {
            setMembers(e.target.checked ? sampleTeams.filter(id => id === team || members.includes(id)) : members.filter(id => id !== team));
            setPairs(null);
          }} />{t('groups.sampleTeam', {team})}
        </label>)}
      </fieldset>
      <p>{t('groups.memberCount', {count: members.length})}</p>
      <button disabled={members.length < 2} onClick={previewPairs}>{t('groups.generatePreview')}</button>
      <button onClick={() => {setMembers([...sampleTeams]); setPairs(null);}}>{t('groups.reset')}</button>
    </section>
    {pairs && <section className="panel" aria-live="polite">
      <h2>{t('groups.pairings')}</h2><p>{t('groups.pairCount', {count: pairs.length})}</p>
      <p className="warning">{t('groups.orderPending')}</p>
      <ol className="entity-list">{pairs.map(([a, b]) => <li key={`${a}-${b}`}>
        {t('groups.sampleTeam', {team: a})} — {t('groups.sampleTeam', {team: b})}
      </li>)}</ol>
    </section>}
    <section className="panel">
      <h2>{t('groups.standings')}</h2><p className="warning">{t('groups.policyPending')}</p>
      <ul className="entity-list">{members.map(team => <li key={team}>
        {t('groups.sampleTeam', {team})} · {t('groups.rankUnknown')}
      </li>)}</ul>
    </section>
  </main>;
}
