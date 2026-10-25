import {Dashboard} from '../features/dashboard/Dashboard';
import {LanguageSelector} from '../i18n/LanguageSelector';

export function App() {
  return (
    <div className="flex min-h-screen flex-col">
      <header className="mx-auto w-full max-w-5xl px-8 py-6"><LanguageSelector /></header>
      <Dashboard />
    </div>
  );
}
