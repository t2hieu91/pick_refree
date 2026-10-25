export type Locale = 'vi' | 'en';
export const LOCALE_STORAGE_KEY = 'pickle-referee.locale';
export function isLocale(value: unknown): value is Locale {
  return value === 'vi' || value === 'en';
}
export function readPreferredLocale(): Locale {
  try {
    const saved = typeof window === 'undefined' ? null : window.localStorage.getItem(LOCALE_STORAGE_KEY);
    return isLocale(saved) ? saved : 'vi';
  } catch {
    // Restricted storage degrades presentation preference only, never domain data.
    return 'vi';
  }
}
export function savePreferredLocale(locale: Locale): boolean {
  try {
    if (typeof window === 'undefined') return false;
    window.localStorage.setItem(LOCALE_STORAGE_KEY, locale);
    return true;
  } catch {
    return false;
  }
}
