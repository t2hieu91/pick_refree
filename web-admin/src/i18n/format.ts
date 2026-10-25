import {currentLocale} from './index';
const presentationLocales = {vi: 'vi-VN', en: 'en-GB'} as const;
export function formatNumber(value: number, options?: Intl.NumberFormatOptions): string {
  if (!Number.isFinite(value)) throw new RangeError('A finite presentation value is required');
  return new Intl.NumberFormat(presentationLocales[currentLocale()], options).format(value);
}
/** Tournament timezone is explicit; neither OS timezone nor locale supplies it. */
export function formatDateTime(timestamp: string, timeZone: string,
  options: Omit<Intl.DateTimeFormatOptions, 'timeZone'> = {dateStyle: 'medium', timeStyle: 'short'},
): string {
  if (!/^\d{4}-\d{2}-\d{2}T\d{2}:\d{2}:\d{2}(?:\.\d+)?(?:Z|\+00:00)$/.test(timestamp)) {
    throw new RangeError('An explicit UTC timestamp is required');
  }
  const date = new Date(timestamp);
  if (!Number.isFinite(date.getTime()) || date.toISOString().slice(0, 10) !== timestamp.slice(0, 10)) {
    throw new RangeError('A valid UTC timestamp is required');
  }
  if (typeof timeZone !== 'string' || !timeZone) throw new RangeError('Tournament timezone is required');
  return new Intl.DateTimeFormat(presentationLocales[currentLocale()], {...options, timeZone}).format(date);
}
