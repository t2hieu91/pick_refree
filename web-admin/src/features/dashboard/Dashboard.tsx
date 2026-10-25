import {useTranslation} from 'react-i18next';

export function Dashboard() {
  const {t} = useTranslation();

  return (
    <main className="mx-auto flex w-full max-w-5xl flex-1 flex-col justify-center gap-3 px-8 pb-12">
      <h1 className="text-4xl font-semibold tracking-tight">{t('app.title')}</h1>
      <p className="text-lg text-slate-600">{t('app.description')}</p>
    </main>
  );
}
