import {useState} from 'react';
import {keepPreviousData, useQuery} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import {allRows, ManagementError, type ManagementClient} from '../../api/adapters/management';
import {type AssignmentView, type RefereeView, type ScheduleEntryView,
  type SchedulePlanCommand, type SchedulePreview, type SessionView} from '../../api/generated/models';
import {CompetitionScope, type Scope} from '../competitions/LiveGroups';
import {CommandForm, Problem} from '../management/Forms';
import {CourtMoves} from '../dashboard/CourtMoves';
import {NormalHandovers} from '../dashboard/NormalHandovers';
import {ForcedHandovers} from '../dashboard/ForcedHandovers';
import {Corrections} from '../dashboard/Corrections';
import {ResultConfirmation} from '../dashboard/ResultConfirmation';
import type {DashboardMatch as LiveMatch} from '../dashboard/model';
import {formatDateTime} from '../../i18n/format';

const reads = {retry: false, refetchOnWindowFocus: false, refetchOnReconnect: false} as const;

export function Schedule({api, session}: {api: ManagementClient; session: SessionView}) {
  const {t} = useTranslation();
  return <CompetitionScope api={api} session={session} title={t('schedule.title')} limits={t('schedule.limits')}>
    {scope => <Workspace {...scope} />}
  </CompetitionScope>;
}

async function scheduleRows(api: ManagementClient, tournamentId: string, divisionId: string) {
  return allRows(async after => (await api.competitions.listScheduleMatches({tournamentId, divisionId, after, limit: 200}))
    .map(row => ({...row, id: row.matchId})));
}

function instant(value: string): string | null {
  if (!value) return null;
  const date = new Date(value);
  if (!/T\d{2}:\d{2}(?::\d{2}(?:\.\d+)?)?(?:Z|[+-]\d{2}:\d{2})$/.test(value) || !Number.isFinite(date.getTime())) {
    throw new ManagementError(422, {contract_version: '1', code: 'VALIDATION_FAILED'});
  }
  // Preserve the submitted calendar value for strict server validation. Date
  // parsing alone can normalize invalid dates such as February 31 silently.
  return value;
}

function Workspace(scope: Scope) {
  const {api, session, tournamentId, divisionId, timezone} = scope;
  const {t} = useTranslation();
  const [revision, refresh] = useState(0);
  const [selected, select] = useState('');
  const [court, setCourt] = useState('');
  const [state, setState] = useState('');
  const fullAdmin = session.grants.some(g => g.role === 'ADMIN' && g.tournamentId === tournamentId && !g.divisionId && !g.matchId);
  const key = ['schedule', session.actorId, session.accessExpiresAt, tournamentId, divisionId, revision];
  const entries = useQuery({...reads, queryKey: [...key, 'entries'], queryFn: () => scheduleRows(api, tournamentId, divisionId)});
  const courts = useQuery({...reads, enabled: fullAdmin, queryKey: [...key, 'courts'],
    queryFn: () => allRows(after => api.tournaments.listCourts({tournamentId, after, limit: 200}))});
  const referees = useQuery({...reads, enabled: fullAdmin, queryKey: [...key, 'referees'],
    queryFn: () => allRows(after => api.referees.listReferees({tournamentId, after, limit: 200}))});
  const assignments = useQuery({...reads, queryKey: [...key, 'assignments'],
    queryFn: () => allRows(after => api.referees.listAssignments({tournamentId, divisionId, after, limit: 200}))});
  const observation = useQuery({...reads, placeholderData: keepPreviousData, enabled: fullAdmin,
    queryKey: ['schedule-live', session.actorId, session.accessExpiresAt, tournamentId], refetchInterval: 5000,
    queryFn: () => api.realtime.getDashboardSnapshot({tournamentId})});
  const divisionPlans = useQuery({...reads, enabled: fullAdmin, queryKey: [...key, 'all-plans'], queryFn: async () => {
    const divisions = await allRows(after => api.tournaments.listDivisions({tournamentId, after, limit: 200}));
    return (await Promise.all(divisions.filter(d => !d.archivedAt).map(async d => ({
      rows: await scheduleRows(api, tournamentId, d.id),
      assignments: await allRows(after => api.referees.listAssignments({tournamentId, divisionId: d.id, after, limit: 200})),
    }))));
  }});
  const current = entries.data?.find(row => row.matchId === selected);
  const live = observation.data?.matches.find(row => row.id === selected);
  const actual: LiveMatch | null = live ? {id: live.id, division_id: live.divisionId, division_name: live.divisionName,
    court_id: live.courtId, court_name: live.courtName, referee_id: live.refereeId, referee_name: live.refereeName,
    team_a: live.teamA, team_b: live.teamB, lifecycle: live.lifecycle, interruption: live.interruption,
    game_scores: live.gameScores.map(g => ({game_number: g.game_number, team_a_score: g.team_a_score, team_b_score: g.team_b_score})),
    score_call: live.scoreCall, match_revision: live.matchRevision, head_event_seq: live.headEventSeq,
    last_accepted_at: live.lastAcceptedAt, last_device_seen_at: live.lastDeviceSeenAt, source_status: live.sourceStatus,
    official_status: live.officialStatus, review_warning: live.reviewWarning, court_held: live.courtHeld,
    actual_court_id: live.actualCourtId, actual_court_name: live.actualCourtName,
    planned_court_id: live.plannedCourtId, planned_court_name: live.plannedCourtName} : null;
  const courtName = (id: string | null) => courts.data?.find(c => c.id === id)?.name ?? (id ? t('schedule.assignedCourt') : t('schedule.unscheduled'));
  const label = (id: string) => {
    const row = observation.data?.matches.find(m => m.id === id);
    return row && (row.teamA.length || row.teamB.length) ? `${row.teamA.join(' / ')} — ${row.teamB.join(' / ')}` : t('schedule.awaiting');
  };
  const rows = entries.data?.filter(row => (!court || row.courtId === court || observation.data?.matches.find(m => m.id === row.matchId)?.actualCourtId === court)
    && (!state || (state === 'PAUSED' ? observation.data?.matches.find(m => m.id === row.matchId)?.interruption === 'PAUSED' : row.lifecycle === state)))
    .sort((a, b) => (a.plannedStart ? Date.parse(a.plannedStart) : Infinity) - (b.plannedStart ? Date.parse(b.plannedStart) : Infinity) || a.playingOrder - b.playingOrder || a.matchId.localeCompare(b.matchId));
  return <>
    <button onClick={() => {refresh(v => v+1); void observation.refetch();}}>{t('management.reload')}</button>
    <p>{t('schedule.timezone', {timezone})}</p>
    {!fullAdmin && <p className="warning">{t('schedule.fullAdmin')}</p>}
    <Problem error={entries.error || courts.error || referees.error || assignments.error || divisionPlans.error || observation.error} />
    <label>{t('dashboard.court')}<select value={court} onChange={e => setCourt(e.target.value)}>
      <option value="">{t('dashboard.all')}</option>{courts.data?.map(c => <option key={c.id} value={c.id}>{c.name}</option>)}
    </select></label>
    <label>{t('schedule.state')}<select value={state} onChange={e => setState(e.target.value)}>
      <option value="">{t('dashboard.all')}</option>{(['NOT_STARTED', 'IN_PROGRESS', 'PAUSED', 'FINISHED'] as const).map(s => <option key={s} value={s}>{t(`schedule.states.${s}`)}</option>)}
    </select></label>
    <ul className="entity-list">{rows?.map((row, index) => <li key={row.matchId}>
      <button aria-pressed={selected === row.matchId} onClick={() => select(row.matchId)}>{t('schedule.match', {number: index+1})}: {label(row.matchId)}</button>
      <p>{courtName(row.courtId)} · {row.plannedStart ? formatDateTime(row.plannedStart, timezone) : t('schedule.unscheduled')} · {t(`schedule.states.${row.lifecycle}`)}</p>
      <p>{t(`schedule.checks.${row.checkStatus}`)} · {t(`schedule.participants.${row.participants.completeness}`)}</p>
      {!assignments.data?.some(a => a.matchId === row.matchId && a.status !== 'CANCELLED') && <p className="warning">{t('schedule.unassigned')}</p>}
    </li>)}</ul>
    {entries.data && !rows?.length && <p>{t('schedule.empty')}</p>}
    {current && <section className="panel" key={`${current.matchId}:${revision}`}><h2>{label(current.matchId)}</h2>
      {live && <p>{t('schedule.actual')}: {live.actualCourtName ?? t('schedule.unheld')} · {t(live.courtHeld ? 'schedule.held' : 'schedule.unheld')} · {live.scoreCall ?? '—'} · {t(`schedule.contact.${live.sourceStatus}`)}</p>}
      {live?.courtHeld && current.plannedEnd && observation.data && Date.parse(current.plannedEnd) < Date.parse(observation.data.observedAt) && <p className="warning">{t('schedule.overrun')}</p>}
      <p>{t('schedule.order')}: {current.playingOrder} · {t(`schedule.participants.${current.participants.completeness}`)}</p>
      {current.executionProtected ? <p className="warning">{t('schedule.protected')}</p> : <Planning scope={scope} row={current}
        courts={courts.data?.filter(c => !c.archivedAt).map(c => ({value: c.id, label: c.name})) ?? (current.courtId ? [{value: current.courtId, label: courtName(current.courtId)}] : [])}
        updated={() => refresh(v => v+1)} />}
      <Assignments scope={scope} row={current} rows={assignments.data ?? []} referees={referees.data ?? []}
        plans={divisionPlans.data?.flatMap(d => d.rows) ?? []} allAssignments={divisionPlans.data?.flatMap(d => d.assignments) ?? []}
        heldReferees={observation.data?.matches.filter(m => m.id !== current.matchId && m.courtHeld && m.refereeId).map(m => m.refereeId!) ?? []}
        ready={fullAdmin && !!divisionPlans.data && !!referees.data && !!assignments.data && !!observation.data && !divisionPlans.error && !referees.error && !observation.error}
        courtName={courtName} label={label} updated={() => refresh(v => v+1)} />
      {actual && <CourtMoves key={actual.id} api={api} identity={session.actorId} tournament={tournamentId} timezone={timezone} match={actual} cursor={observation.data!.snapshotCursor} />}
      {actual && <NormalHandovers key={`handover:${actual.id}`} api={api} identity={session.actorId} tournament={tournamentId}
        timezone={timezone} match={actual} cursor={observation.data!.snapshotCursor} />}
      {actual && <ForcedHandovers key={`forced:${actual.id}`} api={api} identity={session.actorId} tournament={tournamentId}
        match={actual} cursor={observation.data!.snapshotCursor} />}
      {actual&&<Corrections key={`correction:${actual.id}`} api={api} identity={session.actorId} match={actual} cursor={observation.data!.snapshotCursor} />}
      {actual&&<ResultConfirmation key={`result:${actual.id}`} api={api} identity={session.actorId} match={actual} cursor={observation.data!.snapshotCursor}/>}
    </section>}
    {fullAdmin && referees.data && <Referees scope={scope} rows={referees.data} updated={() => refresh(v => v+1)} key={`referees:${revision}`} />}
  </>;
}

function Planning({scope, row, courts, updated}: {scope: Scope; row: ScheduleEntryView; courts: {value: string; label: string}[]; updated: () => void}) {
  const {t} = useTranslation();
  const [preview, setPreview] = useState<{result: SchedulePreview; command: SchedulePlanCommand} | null>(null);
  const args = {tournamentId: scope.tournamentId, divisionId: scope.divisionId, matchId: row.matchId};
  return <section><p>{t('schedule.explicitTime')}</p><CommandForm title={t('schedule.preview')} successMessage={t('schedule.previewReady')} revision={row.scheduleRevision}
    fields={[{name: 'court', label: t('dashboard.court'), required: false, value: row.courtId ?? '', options: courts},
      {name: 'start', label: t('schedule.start'), required: false, value: row.plannedStart ?? ''},
      {name: 'end', label: t('schedule.end'), required: false, value: row.plannedEnd ?? ''},
      {name: 'order', label: t('schedule.order'), type: 'number', value: String(row.playingOrder)}]}
    onRun={async (values, command) => {
      const order = Number(values.order);
      if (!Number.isSafeInteger(order) || order < 0) throw new ManagementError(422, {contract_version: '1', code: 'VALIDATION_FAILED'});
      const plan: SchedulePlanCommand = {...command, expectedMatchRevision: row.matchRevision, courtId: values.court || null,
        plannedStart: instant(values.start), plannedEnd: instant(values.end), playingOrder: order};
      setPreview(null); setPreview({command: plan, result: await scope.api.competitions.previewMatchSchedule({...args, schedulePlanCommand: plan})});
    }} />
    {preview && <div className="preview"><h3>{t('schedule.impact')}</h3>
      <p>{t('dashboard.court')}: {courts.find(c => c.value === preview.command.courtId)?.label ?? t('schedule.unscheduled')}</p>
      <p>{t('schedule.start')}: {preview.result.proposed.plannedStart ? formatDateTime(preview.result.proposed.plannedStart, scope.timezone) : t('schedule.unscheduled')}</p>
      <p>{t('schedule.end')}: {preview.result.proposed.plannedEnd ? formatDateTime(preview.result.proposed.plannedEnd, scope.timezone) : t('schedule.checks.UNKNOWN')}</p>
      <p>{t('schedule.order')}: {preview.command.playingOrder}</p>
      <p>{t(`schedule.checks.${preview.result.proposed.checkStatus}`)} · {t(`schedule.participants.${preview.result.proposed.participants.completeness}`)}</p>
      {preview.result.proposed.conflicts.map((c, i) => <p className="warning" key={i}>{t(`schedule.kinds.${c.kind}`)}: {t(`schedule.checks.${c.status}`)}</p>)}
      <p>{t('schedule.warningLimits')}</p>
      {preview.result.canApply ? <CommandForm key={preview.result.sourceFingerprint} title={t('schedule.apply')} fixedReason={preview.command.reason}
        revision={preview.command.expectedRevision} onRun={async (_, command) => {
          await scope.api.competitions.planMatchSchedule({...args, scheduleApplyCommand: {...preview.command, commandId: command.commandId, sourceFingerprint: preview.result.sourceFingerprint}});
          setPreview(null); updated();
        }} /> : <p role="alert">{t('schedule.courtConflict')}</p>}
    </div>}
  </section>;
}

function Assignments({scope, row, rows, referees, plans, allAssignments, heldReferees, ready, courtName, label, updated}: {
  scope: Scope; row: ScheduleEntryView; rows: AssignmentView[]; referees: RefereeView[]; plans: ScheduleEntryView[];
  allAssignments: AssignmentView[]; heldReferees: string[]; ready: boolean; courtName: (id: string | null) => string; label: (id: string) => string; updated: () => void;
}) {
  const {t} = useTranslation();
  const [intent, setIntent] = useState<{refereeId: string; assignmentId: string; commandId: string; reason: string} | null>(null);
  const [historyId, setHistory] = useState('');
  const history = useQuery({...reads, enabled: !!historyId, queryKey: ['assignment-history', scope.session.actorId, scope.session.accessExpiresAt, historyId], queryFn: async () => {
    const result = []; let afterRevision = 0;
    for (;;) {const page = await scope.api.referees.assignmentHistory({tournamentId: scope.tournamentId, assignmentId: historyId, afterRevision, limit: 200});
      result.push(...page); if (page.length < 200) return result;
      const next = page.at(-1)!.rowRevision; if (next <= afterRevision) throw new Error('Non-advancing assignment history'); afterRevision = next;}
  }});
  const active = rows.find(a => a.matchId === row.matchId && a.status !== 'CANCELLED');
  const others = intent ? allAssignments.filter(a => a.refereeId === intent.refereeId && a.matchId !== row.matchId && !['CANCELLED', 'COMPLETED'].includes(a.status)) : [];
  function overlap(id: string) {
    const other = plans.find(p => p.matchId === id);
    return !row.plannedStart || !row.plannedEnd || !other?.plannedStart || !other.plannedEnd ? 'UNKNOWN'
      : Date.parse(row.plannedStart) < Date.parse(other.plannedEnd) && Date.parse(other.plannedStart) < Date.parse(row.plannedEnd) ? 'CONFIRMED_CONFLICT' : 'CHECKED_CLEAR';
  }
  return <section><h3>{t('schedule.assignment')}</h3><p>{t('schedule.assignmentLimits')}</p>
    {active ? <article><p>{referees.find(r => r.id === active.refereeId)?.displayName ?? t('schedule.assignedReferee')} · {t(`schedule.assignments.${active.status}`)}</p>
      {active.warnings.map((w, i) => <p className="warning" key={i}>{t(`schedule.warnings.${w.code}`)}</p>)}
      {!row.executionProtected && ['WAITING', 'ACCEPTED'].includes(active.status) && <CommandForm title={t('schedule.cancel')} revision={active.rowRevision}
        onRun={async (_, command) => {await scope.api.referees.transitionAssignment({tournamentId: scope.tournamentId, assignmentId: active.id, assignmentTransition: {...command, status: 'CANCELLED'}}); updated();}} />}
    </article> : !row.executionProtected && ready && <CommandForm title={t('schedule.previewAssignment')} successMessage={t('schedule.previewReady')}
      fields={[{name: 'referee', label: t('dashboard.referee'), options: referees.filter(r => r.active && r.userId).map(r => ({value: r.id, label: r.displayName}))}]}
      onRun={async (v, command, assignmentId) => {setIntent({refereeId: v.referee, assignmentId, commandId: command.commandId, reason: command.reason});}} />}
    {intent && !active && <div className="preview"><p>{t('schedule.assignmentCourt')}: {courtName(row.courtId)}</p>
      <p>{referees.find(r => r.id === intent.refereeId)?.displayName}</p><p className="warning">{t('schedule.warningLimits')}</p>
      {heldReferees.includes(intent.refereeId) && <p className="warning">{t('schedule.warnings.ACTIVE_OTHER_MATCH')}</p>}
      {others.map(a => <p className="warning" key={a.id}>{t(`schedule.checks.${overlap(a.matchId)}`)}: {label(a.matchId)}</p>)}
      <CommandForm title={t('schedule.confirmAssignment')} fixedReason={intent.reason} onRun={async () => {
        await scope.api.referees.createAssignment({tournamentId: scope.tournamentId, assignmentCreate: {commandId: intent.commandId, expectedRevision: 0,
          reason: intent.reason, assignmentId: intent.assignmentId, refereeId: intent.refereeId, matchId: row.matchId, plannedCourtId: row.courtId}});
        setIntent(null); updated();
      }} />
    </div>}
    {rows.filter(a => a.matchId === row.matchId).map(a => <button key={a.id} onClick={() => setHistory(a.id)}>{t('schedule.history')} · {t(`schedule.assignments.${a.status}`)}</button>)}
    <Problem error={history.error} />{history.data && <ul>{history.data.map(h => <li key={h.id}>{t(`schedule.assignments.${h.status}`)} · {formatDateTime(h.recordedAt, scope.timezone)} · {h.reason} · {h.actorId}</li>)}</ul>}
  </section>;
}

function Referees({scope, rows, updated}: {scope: Scope; rows: RefereeView[]; updated: () => void}) {
  const {t} = useTranslation();
  return <section className="panel"><h2>{t('schedule.referees')}</h2>
    {rows.map(row => <details key={row.id}><summary>{row.displayName} · {t(row.active ? 'schedule.active' : 'schedule.inactive')}</summary>
      <CommandForm title={t('schedule.editReferee')} revision={row.rowRevision}
        fields={[{name: 'name', label: t('management.name'), value: row.displayName}, {name: 'active', label: t('schedule.activity'), value: String(row.active),
          options: [{value: 'true', label: t('schedule.active')}, {value: 'false', label: t('schedule.inactive')}]}]}
        onRun={async (v, command) => {await scope.api.referees.updateReferee({tournamentId: scope.tournamentId, refereeId: row.id,
          refereeUpdate: {...command, displayName: v.name, active: v.active === 'true'}}); updated();}} />
    </details>)}
    <details><summary>{t('schedule.createReferee')}</summary><CommandForm title={t('schedule.createReferee')}
      fields={[{name: 'name', label: t('management.name')}, {name: 'username', label: t('management.username'), maxLength: 64},
        {name: 'password', label: t('management.password'), type: 'password', minLength: 15, maxLength: 128}]}
      onRun={async (v, command, refereeId) => {
        // Stable identity across ambiguous retries is captured by CommandForm.
        await scope.api.referees.createReferee({tournamentId: scope.tournamentId, refereeCreate: {...command,
          refereeId, userId: refereeId, displayName: v.name, username: v.username, password: v.password}}); updated();
      }} /></details>
  </section>;
}
