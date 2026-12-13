# Cross-Platform Theme & Locale Architecture (`CROSS_PLATFORM_THEME_AND_LOCALE.md`)

## 1. Policy Summary

| Policy Area | First-Launch Default | Supported Options | Persistence | Independence |
|---|---|---|---|---|
| **Theme** | `System` (follow OS appearance) | `System`, `Light`, `Dark` | Local offline storage per platform | Changing theme preserves language |
| **Language** | `English` (`en`) | `English` (`en`), `Vietnamese` (`vi`) | Local offline storage per platform | Changing language preserves theme |

- Theme and language preferences are stored **locally and offline** without requiring a backend account.
- Explicit user selections (`Light`, `Dark`, `vi`, `en`) are preserved across application restarts and updates.
- Selecting `System` resumes following operating-system appearance changes immediately.

## 2. Light & Dark Design Tokens

All platforms share the **Cream, Coffee & Ink** identity in Light mode and a warm **Lacquer & Espresso** dark palette in Dark mode:

| Semantic Token | Light Value | Dark Value |
|---|---|---|
| **Primary Background (`bg-parchment`)** | `#FBF5E7` | `#14100B` |
| **Alternate Surface (`bg-linen`)** | `#F3EBD8` | `#1D1710` |
| **Elevated / Card Surface (`bg-paper`)** | `#FFFDF8` | `#251D14` |
| **Lacquer Surface (`bg-lacquer`)** | `#3D2800` | `#0E0B08` |
| **Lacquer Elevated (`bg-lacquer-elevated`)** | `#604106` | `#2E2318` |
| **Primary Text (`ink-primary`)** | `#000000` | `#FBF5E7` |
| **Secondary Text (`ink-secondary`)** | `#3D2800` | `#E2D5BE` |
| **Muted Text (`ink-muted`)** | `#604106` | `#B5A38B` |
| **Primary Accent (`accent-bronze`)** | `#3D2800` | `#E2A856` |
| **Highlight Accent (`accent-gold`)** | `#FF7B02` | `#FF7B02` |
| **Hairline Border (`border-hairline`)** | `rgba(61, 40, 0, 0.22)` | `rgba(251, 245, 231, 0.16)` |
| **Strong Border (`border-strong`)** | `#000000` | `rgba(251, 245, 231, 0.72)` |

## 3. Platform Implementations

### Web (`apps/web/`)
- **Tokens:** `apps/web/src/lib/styles/tokens.css` (`:root` for Light, `:root[data-theme='dark']` for Dark).
- **Theme Store:** `apps/web/src/lib/theme/store.ts` (`themePreference`, `resolvedTheme`, `setThemePreference`, `initTheme`), using `localStorage` key `blindspot.theme` and `window.matchMedia('(prefers-color-scheme: dark)')`.
- **Locale Store:** `apps/web/src/lib/i18n/store.ts` (`locale`, `setLocale`, `toggleLocale`), defaulting to `'en'` and persisting to `localStorage` key `blindspot.locale`.
- **No-Flash Initialization:** `apps/web/src/app.html` defaults `<html lang="en">` and runs a synchronous `<head>` script before first paint to apply `data-theme`, `colorScheme`, and saved `lang`.
- **UI Controls:** `apps/web/src/lib/components/SiteHeader.svelte` exposes `Auto | Light | Dark` (`Hệ thống | Sáng | Tối`) and `VI / EN`.

### Android & iOS (`apps/mobile/`)
- **Tokens & Themes:** `apps/mobile/lib/theme/blindspot_theme.dart` provides `BlindspotPalette` (`ThemeExtension`) with `BlindspotTheme.light()` and `BlindspotTheme.dark()`.
- **Preferences Store:** `apps/mobile/lib/services/preferences_service.dart` (`PreferencesStore`, `LocalFilePreferencesStore`, `InMemoryPreferencesStore`) persists JSON `{ theme, locale }` locally without extra dependencies, defaulting to `ThemeMode.system` and `AppLocale.en`.
- **App State & Controls:** `apps/mobile/lib/main.dart` loads saved preferences before `runApp`, passes `theme`, `darkTheme`, and `themeMode` to `MaterialApp`, and updates immediately via `BlindspotAppBar` (`theme-menu-button`) and the mobile `Drawer`.

### Windows (`apps/windows/` + `crates/blindspot-core/`)
- **Shared Core Defaults:** `crates/blindspot-core/src/lib.rs` defines `Language::default() == Language::En` and `ThemePreference::default() == ThemePreference::System`.
- **Preferences & OS Theme Adapter:** `apps/windows/src/prefs.rs` persists JSON `{ language, theme }` to `%LOCALAPPDATA%\Blindspot\preferences.json` on Windows (`$XDG_CONFIG_HOME/blindspot/preferences.json` or `$HOME/.config/blindspot/preferences.json` on Unix) and isolates OS dark-mode detection in `detect_system_dark_mode()`.
- **Slint UI:** `apps/windows/ui/home.slint` computes semantic `c-*` colors from `is-dark` and exposes `Auto | Light | Dark` (`Hệ thống | Sáng | Tối`) alongside `VI | EN` in the header bar.

## 4. Test Coverage
- **Rust Core & Windows:** `crates/blindspot-core/src/lib.rs` (`default_app_info_is_bilingual`, `default_config_and_theme_preference_work`) and `apps/windows/src/prefs.rs` (`defaults_to_english_and_system_theme`, `persists_and_restores_independent_preferences`, `resolve_is_dark_respects_explicit_modes`).
- **Flutter:** `apps/mobile/test/home_page_test.dart` verifies English + System defaults on first launch, VI/EN switching & persistence, Light/Dark/System switching & persistence across simulated restarts, and independence between theme and language.
- **Cross-Platform Sync:** `scripts/verify-cross-platform-sync.py` verifies English default and Dark Mode tokens across all four platforms.
