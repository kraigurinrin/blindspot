export type Locale = 'vi' | 'en';

export interface LocalizedText {
  vi: string;
  en: string;
}

export function t(text: LocalizedText, locale: Locale): string {
  return text[locale];
}
