import i18next from 'i18next';
import {initReactI18next} from 'react-i18next';
import {resources} from './resources';
import {isLocale, readPreferredLocale, savePreferredLocale, type Locale} from './preference';

void i18next.use(initReactI18next).init({
  lng: readPreferredLocale(),
  fallbackLng: 'vi',
  supportedLngs: ['vi', 'en'],
  resources,
  initAsync: false,
  returnNull: false,
  returnEmptyString: false,
  interpolation: {escapeValue: false},
});

export function currentLocale(): Locale {
  return isLocale(i18next.resolvedLanguage) ? i18next.resolvedLanguage : 'vi';
}
function syncDocument() {
  if (typeof document === 'undefined') return;
  document.documentElement.lang = currentLocale();
  document.title = i18next.t('app.title');
}
export async function changeLocale(locale: Locale): Promise<boolean> {
  if (!isLocale(locale)) throw new RangeError('Unsupported presentation locale');
  await i18next.changeLanguage(locale);
  return savePreferredLocale(locale);
}
syncDocument();
i18next.on('languageChanged', syncDocument);

export default i18next;
