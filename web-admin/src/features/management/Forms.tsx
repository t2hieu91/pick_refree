import {useRef, useState, type ReactNode} from 'react';
import {useTranslation} from 'react-i18next';
import {ManagementError} from '../../api/adapters/management';
import {FetchError} from '../../api/generated/runtime';
import {describeApiError} from '../../api/adapters/errors';
import type {Command, RegistrationWarning} from '../../api/generated/models';

export function Problem({error, uncertain = false}: {error: unknown; uncertain?: boolean}) {
  const {t} = useTranslation();
  if (!error) return null;
  // The generated transport wraps fetch errors; retain only our typed API envelope.
  const original = error instanceof FetchError ? error.cause : error;
  const detail = describeApiError(original instanceof ManagementError ? original.problem : null);
  return <div role="alert" className="problem">{detail.message} {detail.reference}
    {uncertain && (!(original instanceof ManagementError) || original.status >= 500) && <p>{t('management.uncertain')}</p>}</div>;
}

export function Warnings({warnings}: {warnings: RegistrationWarning[]}) {
  const {t} = useTranslation();
  return <>{warnings.map((warning, i) => <p className="warning" key={i}>
    {t(`management.warnings.${warning.code}`)} <small>{warning.entityIds.join(', ')}</small>
  </p>)}</>;
}

export type Field = {name: string; label: string; value?: string; type?: string; required?: boolean;
  maxLength?: number; minLength?: number; options?: {value: string; label: string}[]};
type Values = Record<string, string>;

/** Capture payload/revision once. An ambiguous failure retries the exact command, never a new ID. */
export function CommandForm({title, fields = [], revision = 0, onRun, destructive = false, children, successMessage, fixedReason}: {
  title: string; fields?: Field[]; revision?: number; destructive?: boolean; children?: ReactNode;
  onRun: (values: Values, command: Command, newId: string) => Promise<void>;
  successMessage?: string;
  fixedReason?: string;
}) {
  const {t} = useTranslation();
  const form = useRef<HTMLFormElement>(null);
  const attempt = useRef<(() => Promise<void>) | null>(null);
  const [busy, setBusy] = useState(false);
  const [error, setError] = useState<unknown>(null);
  const [done, setDone] = useState(false);
  const [locked, setLocked] = useState(false);
  async function submit() {
    if (busy) return;
    if (!attempt.current) {
      const values = Object.fromEntries(new FormData(form.current!).entries()) as Values;
      if (Object.values(values).some(value => value !== '' && !value.trim())) {
        setError(new ManagementError(422, {contract_version: '1', code: 'VALIDATION_FAILED'})); return;
      }
      const command: Command = {commandId: crypto.randomUUID(), expectedRevision: revision, reason: values.reason};
      const newId = crypto.randomUUID();
      attempt.current = () => onRun(values, command, newId);
    }
    setBusy(true); setError(null); setLocked(true);
    try {
      await attempt.current(); setDone(true); attempt.current = null;
    } catch (problem) { setError(problem); }
    finally { setBusy(false); }
  }
  return <form ref={form} aria-label={title} onSubmit={event => {event.preventDefault(); void submit();}} className="command-form">
    <h3>{title}</h3>
    <fieldset disabled={busy || locked || done}>
      {fields.map(field => <label key={field.name}>{field.label}
        {field.options ? <select name={field.name} defaultValue={field.value ?? ''} required={field.required ?? true}>
          <option value="">{t('management.choose')}</option>
          {field.options.map(option => <option key={option.value} value={option.value}>{option.label}</option>)}
        </select> : <input name={field.name} type={field.type ?? 'text'} defaultValue={field.value ?? ''}
          required={field.required ?? true} maxLength={field.maxLength ?? 200} minLength={field.minLength} />}
      </label>)}
      {fixedReason === undefined ? <label>{t('management.reason')}<textarea name="reason" required minLength={3} maxLength={1000} /></label>
        : <><p>{t('management.reason')}: {fixedReason}</p><input type="hidden" name="reason" value={fixedReason} /></>}
      {destructive && <label className="confirmation"><input type="checkbox" required />{t('management.confirmArchive')}</label>}
    </fieldset>
    {children}
    <Problem error={error} uncertain />
    {done ? <div><p role="status">{successMessage ?? t('management.saved')}</p><button type="button" onClick={() => {
      form.current?.reset(); setDone(false); setLocked(false); setError(null);
    }}>{t('management.newCommand')}</button></div> : <div className="actions">
      <button type="submit" disabled={busy}>{t(busy ? 'management.loading' : locked ? 'management.retry' : 'management.submit')}</button>
      {locked && !busy && <button type="button" onClick={() => {
        if (window.confirm(t('management.reconcileBeforeEdit'))) {
          attempt.current = null; setLocked(false); setError(null);
        }
      }}>{t('management.editAgain')}</button>}
    </div>}
  </form>;
}
