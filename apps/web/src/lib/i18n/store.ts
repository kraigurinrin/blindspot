import { writable } from 'svelte/store';
import { browser } from '$app/environment';
import type { Locale } from './types';

export const LOCALE_STORAGE_KEY = 'blindspot.locale';

function readInitialLocale(): Locale {
  if (!browser) return 'en';
  try {
    const saved = window.localStorage.getItem(LOCALE_STORAGE_KEY);
    if (saved === 'en' || saved === 'vi') {
      return saved;
    }
  } catch {
    // Ignore storage access errors in restricted environments.
  }
  return 'en';
}

export const locale = writable<Locale>(readInitialLocale());

export function toggleLocale(): void {
  locale.update((current) => {
    const next: Locale = current === 'vi' ? 'en' : 'vi';
    persistLocale(next);
    return next;
  });
}

export function setLocale(next: Locale): void {
  persistLocale(next);
  locale.set(next);
}

function persistLocale(next: Locale): void {
  if (!browser) return;
  try {
    window.localStorage.setItem(LOCALE_STORAGE_KEY, next);
  } catch {
    // Ignore storage access errors.
  }
}
