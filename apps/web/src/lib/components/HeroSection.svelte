<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import { HERO_COPY } from '$lib/data/homepage';
</script>

<section id="top" class="hero">
  <div class="container hero-grid">
    <div class="hero-content">
      <p class="eyebrow">{t(HERO_COPY.eyebrow, $locale)}</p>
      <h1 class="serif-heading hero-title">{t(HERO_COPY.title, $locale)}</h1>
      <p class="hero-subtitle">{t(HERO_COPY.subtitle, $locale)}</p>

      <div class="hero-actions">
        <a href="#featured" class="btn btn-primary">{t(HERO_COPY.primaryCta, $locale)}</a>
        <a href="#music-lab" class="btn btn-secondary">{t(HERO_COPY.secondaryCta, $locale)}</a>
      </div>

      <p class="placard-note">
        <span class="dot" aria-hidden="true"></span>
        {t(HERO_COPY.placardNote, $locale)}
      </p>
    </div>

    <figure class="hero-visual visual-frame" aria-label={$locale === 'vi' ? 'Biểu tượng âm học Trống đồng và Đàn Bầu' : 'Bronze drum and Đàn Bầu acoustic emblem'}>
      <svg viewBox="0 0 420 420" class="emblem-svg" role="img" aria-hidden="true">
          <defs>
            <radialGradient id="bronzeGlow" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stop-color="#FF7B02" stop-opacity="0.22" />
              <stop offset="100%" stop-color="#3D2800" stop-opacity="0" />
            </radialGradient>
          </defs>
          <rect width="420" height="420" fill="#3D2800" />
          <circle cx="210" cy="210" r="190" fill="url(#bronzeGlow)" />

          <!-- Đông Sơn inspired concentric rings -->
          <circle cx="210" cy="210" r="165" fill="none" stroke="#FF7B02" stroke-opacity="0.32" stroke-width="1" />
          <circle cx="210" cy="210" r="132" fill="none" stroke="#FF7B02" stroke-opacity="0.5" stroke-width="1" stroke-dasharray="4 6" />
          <circle cx="210" cy="210" r="96" fill="none" stroke="#FBF5E7" stroke-opacity="0.24" stroke-width="1" />
          <circle cx="210" cy="210" r="56" fill="none" stroke="#FF7B02" stroke-opacity="0.65" stroke-width="1.2" />

          <!-- Harmonic curves inspired by Đàn Bầu monochord -->
          <path d="M 45 210 Q 127 125, 210 210 T 375 210" fill="none" stroke="#FBF5E7" stroke-width="1.6" stroke-opacity="0.9" />
          <path d="M 45 210 Q 127 295, 210 210 T 375 210" fill="none" stroke="#FF7B02" stroke-width="1.3" stroke-opacity="0.8" />
          <line x1="45" y1="210" x2="375" y2="210" stroke="#FBF5E7" stroke-opacity="0.28" stroke-width="1" />

          <!-- Nodal harmonic points -->
          <circle cx="210" cy="210" r="5" fill="#FF7B02" />
          <circle cx="127" cy="210" r="3" fill="#FBF5E7" />
          <circle cx="293" cy="210" r="3" fill="#FBF5E7" />
        </svg>
      <figcaption class="visual-caption">
        <span>{ $locale === 'vi' ? 'Đồ họa minh họa · Họa tiết Trống đồng & Bồi âm Đàn Bầu' : 'Illustrative Emblem · Bronze Drum & Monochord Harmonics' }</span>
      </figcaption>
    </figure>
  </div>
</section>

<style>
  .hero {
    padding-block: clamp(3rem, 6vw, 5.5rem);
    border-bottom: 1px solid var(--border-hairline);
  }

  .hero-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: clamp(2rem, 5vw, 4rem);
    align-items: center;
  }

  .hero-title {
    font-size: clamp(2.45rem, 4.8vw, 4.15rem);
    line-height: 0.98;
    letter-spacing: -0.05em;
    margin-top: 0.75rem;
    color: var(--ink-primary);
  }

  .hero-subtitle {
    margin-top: 1.35rem;
    font-size: clamp(1rem, 1.4vw, 1.15rem);
    color: var(--ink-secondary);
    max-width: 56ch;
  }

  .hero-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 0.9rem;
    margin-top: 2rem;
  }

  .btn {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    padding: 0.85rem 1.5rem;
    font-size: 0.925rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
    transition: background-color 0.2s var(--ease-editorial), border-color 0.2s ease, color 0.2s ease;
  }

  .btn-primary {
    background-color: var(--accent-bronze);
    color: var(--ink-on-dark);
  }

  .btn-primary:hover {
    background-color: var(--accent-bronze-hover);
  }

  .btn-secondary {
    border: 1px solid var(--border-strong);
    color: var(--ink-primary);
    background-color: var(--bg-paper);
  }

  .btn-secondary:hover {
    border-color: var(--accent-bronze);
    color: var(--accent-bronze);
  }

  .placard-note {
    display: inline-flex;
    align-items: center;
    gap: 0.55rem;
    margin-top: 1.75rem;
    font-family: var(--font-mono);
    font-size: 0.75rem;
    color: var(--ink-muted);
  }

  .dot {
    width: 7px;
    height: 7px;
    border-radius: 50%;
    background-color: var(--accent-jade);
  }

  .hero-visual {
    margin: 0;
  }

  .visual-frame {
    border: 1px solid var(--border-hairline);
    background-color: var(--bg-paper);
    padding: 0.75rem;
    box-shadow: var(--shadow-placard);
  }

  .emblem-svg {
    width: 100%;
    height: auto;
    aspect-ratio: 1 / 1;
  }

  .visual-caption {
    padding-top: 0.65rem;
    font-family: var(--font-mono);
    font-size: 0.7rem;
    color: var(--ink-muted);
    text-align: center;
  }

  @media (min-width: 960px) {
    .hero-grid {
      grid-template-columns: 1.25fr 0.95fr;
    }
  }
</style>
