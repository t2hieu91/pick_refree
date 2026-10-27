import {useState} from 'react';
import {useTranslation} from 'react-i18next';
import type {ManagementClient} from '../../api/adapters/management';
import type {SessionView} from '../../api/generated/models';
import {CompetitionScope} from './LiveGroups';
import {LiveBrackets} from './LiveBrackets';

const sourceTypes = ['DIRECT_TEAM', 'GROUP_RANK', 'WINNER_OF_MATCH', 'LOSER_OF_MATCH', 'BYE', 'POLICY_SELECTION'] as const;
type SourceType = typeof sourceTypes[number];
const sample = [
  {key: 'S1', sources: ['GROUP_RANK', 'GROUP_RANK']},
  {key: 'S2', sources: ['GROUP_RANK', 'GROUP_RANK']},
  {key: 'F', sources: ['WINNER_OF_MATCH', 'WINNER_OF_MATCH']},
] as const;

export function Brackets({api, session}: {api: ManagementClient; session: SessionView}) {
  const {t} = useTranslation();
  const [preview, setPreview] = useState(false);
  return <><div className="management"><button onClick={() => setPreview(!preview)}>
    {t(preview ? 'dashboard.openReal' : 'dashboard.openPreview')}
  </button></div>{preview ? <SampleBrackets /> : <CompetitionScope api={api} session={session}
    title={t('brackets.title')} limits={t('brackets.realLimits')}>{scope => <LiveBrackets scope={scope} />}</CompetitionScope>}</>;
}

function SampleBrackets() {
  const {t} = useTranslation();
  const [selection, setSelection] = useState('S1:0');
  const [sources, setSources] = useState<Record<string, SourceType>>(() => Object.fromEntries(
    sample.flatMap(match => match.sources.map((type, index) => [`${match.key}:${index}`, type]))));
  return <main className="management"><h1>{t('brackets.title')}</h1>
    <p className="preview" role="status">{t('dashboard.sample')}</p><p>{t('brackets.previewLimits')}</p>
    <div className="bracket-preview">{sample.map(match => <section className="panel" key={match.key}>
      <h2>{t('brackets.sampleMatch', {match: match.key})}</h2>
      {[0, 1].map(index => {const key = `${match.key}:${index}`; return <div key={key}>
        <button aria-pressed={selection === key} onClick={() => setSelection(key)}>{t('brackets.slot', {side: index === 0 ? 'A' : 'B'})}</button>
        <p>{t(`brackets.sources.${sources[key]}`)}</p>
        <small>{t(sources[key] === 'GROUP_RANK' ? 'brackets.pendingGroup' : sources[key] === 'DIRECT_TEAM' ? 'brackets.pendingTeam' :
          sources[key] === 'BYE' ? 'brackets.byeGate' : sources[key] === 'POLICY_SELECTION' ? 'brackets.selectionGate' :
          match.key === 'F' ? (index === 0 ? 'brackets.fromS1' : 'brackets.fromS2') : 'brackets.pendingMatch')}</small>
        <p className="warning">{t('brackets.unresolved')}</p>
      </div>;})}
    </section>)}</div>
    <section className="panel"><h2>{t('brackets.inspectSource')}</h2>
      <p>{selection}</p><label>{t('brackets.sourceType')}<select value={sources[selection]}
        onChange={event => setSources({...sources, [selection]: event.target.value as SourceType})}>
        {sourceTypes.map(type => <option key={type} value={type}>{t(`brackets.sources.${type}`)}</option>)}
      </select></label>
      <p>{t(sources[selection] === 'BYE' ? 'brackets.byeGate' : sources[selection] === 'POLICY_SELECTION' ? 'brackets.selectionGate' : 'brackets.sourceGate')}</p>
      <p>{t('brackets.noSave')}</p>
    </section>
  </main>;
}
