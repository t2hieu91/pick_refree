import i18next from 'i18next';
import {initReactI18next} from 'react-i18next';
import vi from './vi.json';
import en from './en.json';

void i18next.use(initReactI18next).init({
  lng: 'vi',
  fallbackLng: 'vi',
  supportedLngs: ['vi', 'en'],
  resources: {vi: {translation: vi}, en: {translation: en}},
  interpolation: {escapeValue: false},
});

export default i18next;
