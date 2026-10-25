import {useId, useState} from 'react';
import {useTranslation} from 'react-i18next';
import {changeLocale, currentLocale} from './index';
import {isLocale} from './preference';
export function LanguageSelector() {
  const {t} = useTranslation();
  const id = useId();
  const [notSaved, setNotSaved] = useState(false);
  return (
    <div className="flex flex-col items-start gap-2">
      <div className="flex flex-wrap items-center gap-3">
        <label htmlFor={id}>{t('language.label')}</label>
        <select
          id={id}
          className="rounded-md border border-slate-400 bg-white px-3 py-2 text-slate-900 focus-visible:outline-2 focus-visible:outline-offset-2 focus-visible:outline-slate-700"
          value={currentLocale()}
          onChange={event => {
            const locale = event.currentTarget.value;
            if (isLocale(locale)) void changeLocale(locale).then(saved => setNotSaved(!saved));
          }}
        >
          <option value="vi">{t('language.vi')}</option>
          <option value="en">{t('language.en')}</option>
        </select>
      </div>
      {notSaved && <p className="max-w-lg text-sm text-slate-700" role="status">{t('language.notSaved')}</p>}
    </div>
  );
}
