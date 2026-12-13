<script lang="ts">
  import { locale, setLocale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import { NAV_ITEMS } from '$lib/data/homepage';
  import { themePreference, setThemePreference, type ThemePreference } from '$lib/theme/store';

  const THEME_OPTIONS: { id: ThemePreference; labelEn: string; labelVi: string }[] = [
    { id: 'system', labelEn: 'Auto', labelVi: 'Hệ thống' },
    { id: 'light', labelEn: 'Light', labelVi: 'Sáng' },
    { id: 'dark', labelEn: 'Dark', labelVi: 'Tối' }
  ];

  let mobileMenuOpen = $state(false);

  function closeMenu() {
    mobileMenuOpen = false;
  }
</script>

<header class="site-header">
  <div class="container header-inner">
    <a href="#top" class="brand" aria-label="Blindspot Home">
      <svg class="brand-mark" viewBox="0 0 36 36" width="32" height="32" aria-hidden="true">
        <circle cx="18" cy="18" r="16" fill="none" stroke="currentColor" stroke-width="1.5" />
        <circle cx="18" cy="18" r="10" fill="none" stroke="var(--accent-bronze)" stroke-width="1.2" />
        <circle cx="18" cy="18" r="3.5" fill="var(--accent-bronze)" />
        <path d="M4 18 Q11 10 18 18 T32 18" fill="none" stroke="currentColor" stroke-width="1.2" opacity="0.65" />
      </svg>
      <span class="brand-text">
        <span class="brand-name">BLINDSPOT</span>
        <span class="brand-sub">
          {$locale === 'vi' ? 'Bảo tàng Nhạc cụ Dân tộc' : 'Vietnamese Instrument Museum'}
        </span>
      </span>
    </a>

    <nav class="desktop-nav" aria-label={$locale === 'vi' ? 'Điều hướng chính' : 'Primary Navigation'}>
      {#each NAV_ITEMS as item}
        <a href={item.href} class="nav-link">{t(item.label, $locale)}</a>
      {/each}
    </nav>

    <div class="header-actions">
      <div
        class="theme-switch"
        role="group"
        aria-label={$locale === 'vi' ? 'Chọn giao diện' : 'Theme preference'}
      >
        {#each THEME_OPTIONS as opt (opt.id)}
          <button
            type="button"
            class="lang-btn"
            class:active={$themePreference === opt.id}
            aria-pressed={$themePreference === opt.id}
            onclick={() => setThemePreference(opt.id)}
          >
            {$locale === 'vi' ? opt.labelVi : opt.labelEn}
          </button>
        {/each}
      </div>

      <div class="lang-switch" role="group" aria-label={$locale === 'vi' ? 'Chọn ngôn ngữ' : 'Language switch'}>
        <button
          type="button"
          class="lang-btn"
          class:active={$locale === 'vi'}
          aria-pressed={$locale === 'vi'}
          onclick={() => setLocale('vi')}
        >
          VI
        </button>
        <span class="lang-sep" aria-hidden="true">/</span>
        <button
          type="button"
          class="lang-btn"
          class:active={$locale === 'en'}
          aria-pressed={$locale === 'en'}
          onclick={() => setLocale('en')}
        >
          EN
        </button>
      </div>

      <button
        type="button"
        class="menu-toggle"
        aria-expanded={mobileMenuOpen}
        aria-controls="mobile-nav-drawer"
        aria-label={$locale === 'vi' ? 'Mở menu' : 'Toggle menu'}
        onclick={() => (mobileMenuOpen = !mobileMenuOpen)}
      >
        <span class="menu-bar"></span>
        <span class="menu-bar"></span>
      </button>
    </div>
  </div>

  {#if mobileMenuOpen}
    <nav
      id="mobile-nav-drawer"
      class="mobile-nav"
      aria-label={$locale === 'vi' ? 'Điều hướng di động' : 'Mobile Navigation'}
    >
      <div class="container mobile-nav-inner">
        {#each NAV_ITEMS as item}
          <a href={item.href} class="mobile-nav-link" onclick={closeMenu}>
            {t(item.label, $locale)}
          </a>
        {/each}
      </div>
    </nav>
  {/if}
</header>

<style>
  .site-header {
    position: sticky;
    top: 0;
    z-index: 40;
    background-color: var(--bg-header);
    backdrop-filter: blur(8px);
    border-bottom: 1px solid var(--border-hairline);
  }

  .header-inner {
    display: flex;
    align-items: center;
    justify-content: space-between;
    gap: 1.5rem;
    min-height: 4.5rem;
  }

  .brand {
    display: inline-flex;
    align-items: center;
    gap: 0.75rem;
    flex-shrink: 0;
  }

  .brand-mark {
    color: var(--ink-primary);
  }

  .brand-text {
    display: flex;
    flex-direction: column;
    line-height: 1.15;
  }

  .brand-name {
    font-family: var(--font-display);
    font-size: 1.15rem;
    font-weight: 700;
    letter-spacing: -0.02em;
    color: var(--ink-primary);
  }

  .brand-sub {
    font-size: 0.7rem;
    color: var(--ink-secondary);
    letter-spacing: 0.02em;
  }

  .desktop-nav {
    display: none;
    align-items: center;
    gap: 1.15rem;
  }

  .nav-link {
    font-size: 0.82rem;
    font-weight: 500;
    color: var(--ink-secondary);
    transition: color 0.18s var(--ease-editorial);
    white-space: nowrap;
  }

  .nav-link:hover {
    color: var(--accent-bronze);
  }

  .header-actions {
    display: flex;
    align-items: center;
    gap: 0.75rem;
  }

  .lang-switch {
    display: inline-flex;
    align-items: center;
    gap: 0.25rem;
    padding: 0.25rem 0.5rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-paper);
  }

  .lang-btn {
    font-family: var(--font-mono);
    font-size: 0.75rem;
    font-weight: 500;
    padding: 0.15rem 0.35rem;
    border-radius: 2px;
    color: var(--ink-muted);
    transition: color 0.15s ease, background-color 0.15s ease;
  }

  .lang-btn.active {
    color: var(--ink-on-dark);
    background-color: var(--bg-lacquer);
  }

  .lang-sep {
    font-size: 0.75rem;
    color: var(--ink-muted);
  }

  .theme-switch {
    display: inline-flex;
    align-items: center;
    gap: 0.15rem;
    padding: 0.25rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-paper);
  }

  .menu-toggle {
    display: inline-flex;
    flex-direction: column;
    justify-content: center;
    gap: 5px;
    width: 2.25rem;
    height: 2.25rem;
    padding: 0.45rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
  }

  .menu-bar {
    display: block;
    width: 100%;
    height: 1.5px;
    background-color: var(--ink-primary);
  }

  .mobile-nav {
    border-top: 1px solid var(--border-hairline);
    background-color: var(--bg-paper);
  }

  .mobile-nav-inner {
    display: flex;
    flex-direction: column;
    padding-block: 0.75rem;
  }

  .mobile-nav-link {
    padding: 0.75rem 0;
    font-size: 0.95rem;
    font-weight: 500;
    color: var(--ink-primary);
    border-bottom: 1px solid var(--border-hairline);
  }

  .mobile-nav-link:last-child {
    border-bottom: none;
  }

  @media (min-width: 1080px) {
    .desktop-nav {
      display: flex;
    }

    .menu-toggle,
    .mobile-nav {
      display: none;
    }
  }
</style>
