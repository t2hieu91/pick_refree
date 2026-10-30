import {useEffect, useMemo, useRef, useState, type FormEvent} from 'react';
import {useQueryClient} from '@tanstack/react-query';
import {useTranslation} from 'react-i18next';
import type {SessionView} from '../api/generated/models';
import {managementClient} from '../api/adapters/management';
import {Management} from '../features/management/Management';
import {Dashboard} from '../features/dashboard/Dashboard';
import {Groups} from '../features/competitions/Groups';
import {Brackets} from '../features/competitions/Brackets';
import {Schedule} from '../features/schedule/Schedule';
import {Problem} from '../features/management/Forms';
import {LanguageSelector} from '../i18n/LanguageSelector';

export function App() {
  const {t} = useTranslation();
  const cache = useQueryClient();
  const [session, setSession] = useState<SessionView | null>(null);
  const [expired, setExpired] = useState(false);
  const [loading, setLoading] = useState(true);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<unknown>(null);
  const [workspace, setWorkspace] = useState<'management'|'dashboard'|'groups'|'brackets'|'schedule'>('management');
  const sessionRef = useRef(session);
  sessionRef.current = session;
  const api = useMemo(() => managementClient(session, () => {
    if (sessionRef.current === session) setExpired(true);
  }), [session]);
  useEffect(() => {
    let active = true;
    const client = managementClient(null, () => {});
    void client.auth.authMe().then(value => {if (active) {setSession(value); setExpired(false);}})
      .catch(problem => {if (active) setError(problem);})
      .finally(() => {if (active) setLoading(false);});
    return () => {active = false;};
  }, []);
  useEffect(() => {
    let active = true;
    const refresh = () => {void api.auth.authMe().then(value => {if (active) setSession(value);})
      .catch(problem => {if (active) setError(problem);});};
    window.addEventListener('management-session-changed', refresh);
    return () => {active = false; window.removeEventListener('management-session-changed', refresh);};
  }, [api]);
  async function login(event: FormEvent<HTMLFormElement>) {
    event.preventDefault(); if (busy) return;
    const form = event.currentTarget;
    const values = new FormData(form);
    setBusy(true); setError(null);
    try {
      const result = await api.auth.authLogin({loginCommand: {username: String(values.get('username')),
        password: String(values.get('password')), client: 'WEB', deviceLabel: 'Web Admin'}});
      cache.clear(); setSession(result.session); setExpired(false); form.reset();
    } catch (problem) {setError(problem);}
    finally {setBusy(false);}
  }
  async function logout() {
    if (busy) return;
    setBusy(true); setError(null);
    try {await api.auth.authLogout(); cache.clear(); setSession(null); setExpired(false);}
    catch (problem) {setError(problem);}
    finally {setBusy(false);}
  }
  return (
    <div className="flex min-h-screen flex-col">
      <header className="app-header"><strong>{t('app.title')}</strong><LanguageSelector />
        {session && !expired && <button disabled={busy} onClick={() => {void logout();}}>{t('management.logout')}</button>}
      </header>
      {loading ? <p role="status">{t('management.loading')}</p> : !session || expired ? <main className="login panel">
        <h1>{t('management.login')}</h1>{expired && <p role="alert">{t('errors.AUTH_REQUIRED')}</p>}
        <form onSubmit={event => {void login(event);}}>
          <fieldset disabled={busy}>
            <label>{t('management.username')}<input name="username" autoComplete="username" required minLength={3} maxLength={64} /></label>
            <label>{t('management.password')}<input name="password" type="password" autoComplete="current-password" required minLength={15} maxLength={128} /></label>
            <button type="submit">{t(busy ? 'management.loading' : 'management.login')}</button>
          </fieldset>
        </form><Problem error={error} /><p>{t('management.localAccount')}</p>
      </main> : <><nav className="tabs management">
        <button aria-pressed={workspace==='management'} onClick={()=>setWorkspace('management')}>{t('dashboard.management')}</button>
        <button aria-pressed={workspace==='dashboard'} onClick={()=>setWorkspace('dashboard')}>{t('dashboard.title')}</button>
        <button aria-pressed={workspace==='groups'} onClick={()=>setWorkspace('groups')}>{t('groups.title')}</button>
        <button aria-pressed={workspace==='brackets'} onClick={()=>setWorkspace('brackets')}>{t('brackets.title')}</button>
        <button aria-pressed={workspace==='schedule'} onClick={()=>setWorkspace('schedule')}>{t('schedule.title')}</button>
      </nav><Problem error={error} />{workspace==='management'?<Management api={api} session={session} />:workspace==='dashboard'?<Dashboard api={api} session={session} />:workspace==='groups'?<Groups api={api} session={session} />:workspace==='schedule'?<Schedule api={api} session={session} />:<Brackets api={api} session={session} />}</>}
    </div>
  );
}
