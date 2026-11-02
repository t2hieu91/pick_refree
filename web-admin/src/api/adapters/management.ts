import {AuthApi, CompetitionsApi, MatchesApi, RecoveryApi, RefereesApi, RealtimeApi, RegistrationsApi, TournamentsApi} from '../generated/apis';
import {Configuration} from '../generated/runtime';
import type {SessionView} from '../generated/models';

export class ManagementError extends Error {
  constructor(readonly status: number, readonly problem: unknown) { super('Management request failed'); }
}

/** Cookie and CSRF stay in the browser/session memory; never in persistent storage. */
export function managementClient(session: SessionView | null, onExpired: () => void) {
  const configuration = new Configuration({
    basePath: '', credentials: 'same-origin',
    fetchApi: async (url, init) => {
      const headers = new Headers(init?.headers);
      if (session?.csrfToken && !['GET', 'HEAD'].includes(init?.method ?? 'GET')) {
        headers.set('X-CSRF-Token', session.csrfToken);
      }
      const response = await fetch(url, {...init, headers, credentials: 'same-origin', cache: 'no-store',
        signal: init?.signal ?? AbortSignal.timeout(15000)});
      if (!response.ok) {
        let problem: unknown = null;
        try { problem = await response.json(); } catch { /* Non-JSON proxy failure remains an error. */ }
        if (response.status === 401) onExpired();
        throw new ManagementError(response.status, problem);
      }
      return response;
    },
  });
  return {auth: new AuthApi(configuration), tournaments: new TournamentsApi(configuration),
    registrations: new RegistrationsApi(configuration), competitions: new CompetitionsApi(configuration), matches: new MatchesApi(configuration),
    referees: new RefereesApi(configuration), realtime: new RealtimeApi(configuration), recovery: new RecoveryApi(configuration)};
}
export type ManagementClient = ReturnType<typeof managementClient>;

/** UUID keyset lists are exhausted explicitly; never present only the first page as complete. */
export async function allRows<T extends {id: string}>(read: (after?: string) => Promise<T[]>): Promise<T[]> {
  const rows: T[] = [];
  let after: string | undefined;
  for (;;) {
    const page = await read(after);
    rows.push(...page);
    if (page.length < 200) return rows;
    const next = page.at(-1)!.id;
    if (next === after) throw new Error('Non-advancing keyset');
    after = next;
  }
}
