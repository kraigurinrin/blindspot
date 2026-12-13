<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import { NAV_ITEMS } from '$lib/data/homepage';
</script>

<footer class="site-footer">
  <div class="container footer-grid">
    <div class="footer-brand">
      <p class="footer-wordmark">BLINDSPOT</p>
      <p class="footer-tagline">
        {$locale === 'vi'
          ? 'Nền tảng bảo tồn số và nghiên cứu âm học nhạc cụ truyền thống Việt Nam.'
          : 'A cultural preservation platform for Vietnamese traditional musical instruments and acoustic study.'}
      </p>
      <p class="platform-note">
        {$locale === 'vi'
          ? 'Kiến trúc đa nền tảng: Web (SvelteKit) · Android · iOS · Windows (Flutter + Rust Core)'
          : 'Cross-platform architecture: Web (SvelteKit) · Android · iOS · Windows (Flutter + Rust Core)'}
      </p>
    </div>

    <div class="footer-nav">
      <p class="footer-heading">{$locale === 'vi' ? 'Mục lục Trang chủ' : 'Homepage Sections'}</p>
      <ul>
        {#each NAV_ITEMS as item}
          <li><a href={item.href}>{t(item.label, $locale)}</a></li>
        {/each}
      </ul>
    </div>

    <div class="footer-credits">
      <p class="footer-heading">{$locale === 'vi' ? 'Trạng thái & Ghi nhận' : 'Status & Attribution'}</p>
      <p>
        {$locale === 'vi'
          ? 'Giai đoạn 1: Trang chủ Web & Tài liệu Kiến trúc/Thiết kế. Đồ họa SVG trong trang chủ là minh họa khái niệm nội bộ.'
          : 'Phase 1: Web Homepage & Architecture/Design System. Vector emblems on this page are internal conceptual illustrations.'}
      </p>
    </div>
  </div>
</footer>

<style>
  .site-footer {
    background-color: var(--bg-lacquer);
    color: var(--ink-on-dark);
    padding-block: 3.5rem;
  }

  .footer-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 2.25rem;
  }

  .footer-wordmark {
    font-family: var(--font-serif);
    font-size: 1.4rem;
    font-weight: 700;
    letter-spacing: 0.08em;
    margin: 0 0 0.6rem;
  }

  .footer-tagline {
    margin: 0;
    color: var(--ink-on-dark-muted);
    max-width: 40ch;
    font-size: 0.9rem;
  }

  .platform-note {
    margin: 1rem 0 0;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--accent-gold);
  }

  .footer-heading {
    margin: 0 0 0.85rem;
    font-size: 0.75rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--accent-gold);
  }

  .footer-nav ul {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
  }

  .footer-nav a {
    font-size: 0.9rem;
    color: var(--ink-on-dark-muted);
    transition: color 0.15s ease;
  }

  .footer-nav a:hover {
    color: var(--ink-on-dark);
  }

  .footer-credits p:last-child {
    margin: 0;
    font-size: 0.86rem;
    color: var(--ink-on-dark-muted);
    max-width: 38ch;
  }

  @media (min-width: 768px) {
    .footer-grid {
      grid-template-columns: 1.4fr 0.8fr 1fr;
    }
  }
</style>
