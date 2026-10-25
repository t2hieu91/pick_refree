import vi from './vi';
import en from './en';
import type {ResourceContract} from './resource-types';
// en.ts rejects missing/extra keys; this assignment rejects placeholder drift.
const english: ResourceContract<typeof vi, typeof en> = en;
export const resources = {vi: {translation: vi}, en: {translation: english}};
