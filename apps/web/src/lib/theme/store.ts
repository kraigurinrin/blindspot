import { derived, writable } from 'svelte/store';
import { browser } from '$app/environment';

export type ThemePreference = 'system' | 'light' | 'dark';
export type ResolvedTheme = 'light' | 'dark';

export const THEME_STORAGE_KEY = 'blindspot.theme';

function readInitialPreference(): ThemePreference {
  if (!browser) return 'system';
  try {
    const saved = window.localStorage.getItem(THEME_STORAGE_KEY);
    if (saved === 'light' || saved === 'dark' || saved === 'system') {
      return saved;
    }
  } catch {
    // Ignore storage access errors in restricted environments.
  }
  return 'system';
}

function getSystemDark(): boolean {
  if (!browser || typeof window.matchMedia !== 'function') return false;
  return window.matchMedia('(prefers-color-scheme: dark)').matches;
}

const systemDark = writable<boolean>(getSystemDark());
export const themePreference = writable<ThemePreference>(readInitialPreference());

export const resolvedTheme = derived(
  [themePreference, systemDark],
  ([$pref, $sysDark]): ResolvedTheme => {
    if ($pref === 'light' || $pref === 'dark') return $pref;
    return $sysDark ? 'dark' : 'light';
  }
);

function applyDomTheme(theme: ResolvedTheme): void {
  if (!browser) return;
  document.documentElement.dataset.theme = theme;
  document.documentElement.style.colorScheme = theme;
}

export function setThemePreference(next: ThemePreference): void {
  themePreference.set(next);
  if (!browser) return;
  try {
    window.localStorage.setItem(THEME_STORAGE_KEY, next);
  } catch {
    // Ignore storage access errors.
  }
  const resolved: ResolvedTheme =
    next === 'system' ? (getSystemDark() ? 'dark' : 'light') : next;
  applyDomTheme(resolved);
}

let initialized = false;

export function initTheme(): void {
  if (!browser || initialized) return;
  initialized = true;

  if (typeof window.matchMedia === 'function') {
    const mq = window.matchMedia('(prefers-color-scheme: dark)');
    systemDark.set(mq.matches);
    const onChange = (e: MediaQueryListEvent) => systemDark.set(e.matches);
    mq.addEventListener('change', onChange);
  }

  resolvedTheme.subscribe((theme) => {
    applyDomTheme(theme);
  });
}
