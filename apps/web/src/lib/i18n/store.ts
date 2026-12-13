import { writable } from 'svelte/store';
import type { Locale } from './types';

export const locale = writable<Locale>('vi');

export function toggleLocale(): void {
  locale.update((current) => (current === 'vi' ? 'en' : 'vi'));
}

export function setLocale(next: Locale): void {
  locale.set(next);
}
