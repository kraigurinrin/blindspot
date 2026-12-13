<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import type { FeaturedInstrument } from '$lib/data/homepage';

  interface Props {
    instrument: FeaturedInstrument;
  }

  let { instrument }: Props = $props();
</script>

<article class="placard">
  <div class="placard-top">
    <span class="catalog-code">{instrument.catalogCode}</span>
    <span class="family-tag">{t(instrument.family, $locale)}</span>
  </div>

  <div class="motif-box" aria-hidden="true">
    {#if instrument.motif === 'dan-bau'}
      <svg viewBox="0 0 240 100" class="motif-svg">
        <line x1="20" y1="68" x2="210" y2="68" stroke="var(--ink-primary)" stroke-width="2" />
        <path d="M 30 68 C 30 35, 38 24, 46 22" fill="none" stroke="var(--accent-bronze)" stroke-width="2.5" />
        <ellipse cx="42" cy="40" rx="8" ry="12" fill="none" stroke="var(--accent-bronze)" stroke-width="1.5" />
        <path d="M 46 24 Q 128 52 210 68" fill="none" stroke="var(--ink-secondary)" stroke-width="1.2" stroke-dasharray="3 3" />
      </svg>
    {:else if instrument.motif === 'dan-tranh'}
      <svg viewBox="0 0 240 100" class="motif-svg">
        <polygon points="22,62 218,52 218,74 22,78" fill="none" stroke="var(--ink-primary)" stroke-width="1.8" />
        <line x1="28" y1="58" x2="212" y2="54" stroke="var(--accent-bronze)" stroke-width="1" />
        <line x1="28" y1="64" x2="212" y2="60" stroke="var(--accent-bronze)" stroke-width="1" />
        <line x1="28" y1="70" x2="212" y2="66" stroke="var(--accent-bronze)" stroke-width="1" />
        <circle cx="95" cy="59" r="3" fill="var(--ink-primary)" />
        <circle cx="128" cy="63" r="3" fill="var(--ink-primary)" />
        <circle cx="158" cy="67" r="3" fill="var(--ink-primary)" />
      </svg>
    {:else if instrument.motif === 'cong-chieng'}
      <svg viewBox="0 0 240 100" class="motif-svg">
        <circle cx="88" cy="50" r="28" fill="none" stroke="var(--ink-primary)" stroke-width="2" />
        <circle cx="88" cy="50" r="10" fill="var(--accent-bronze)" />
        <circle cx="152" cy="54" r="22" fill="none" stroke="var(--ink-secondary)" stroke-width="1.8" />
        <circle cx="152" cy="54" r="7" fill="none" stroke="var(--accent-bronze)" stroke-width="1.5" />
      </svg>
    {:else}
      <svg viewBox="0 0 240 100" class="motif-svg">
        <rect x="24" y="45" width="192" height="10" rx="4" fill="none" stroke="var(--ink-primary)" stroke-width="1.8" />
        <circle cx="52" cy="50" r="2.5" fill="var(--accent-bronze)" />
        <circle cx="105" cy="50" r="2" fill="var(--ink-primary)" />
        <circle cx="122" cy="50" r="2" fill="var(--ink-primary)" />
        <circle cx="139" cy="50" r="2" fill="var(--ink-primary)" />
        <circle cx="156" cy="50" r="2" fill="var(--ink-primary)" />
        <circle cx="173" cy="50" r="2" fill="var(--ink-primary)" />
      </svg>
    {/if}
  </div>

  <div class="placard-body">
    <h3 class="serif-heading instrument-name">{t(instrument.name, $locale)}</h3>
    <p class="instrument-en">{instrument.englishSubtitle}</p>
    <p class="instrument-region">{t(instrument.region, $locale)}</p>
    <p class="instrument-desc">{t(instrument.description, $locale)}</p>
  </div>

  <div class="placard-footer">
    <span class="acoustic-note">{t(instrument.acousticHighlight, $locale)}</span>
    <span class="phase-pill">
      {$locale === 'vi' ? 'Hồ sơ Bảo tàng · Sắp mở' : 'Museum Record · Next Phase'}
    </span>
  </div>
</article>

<style>
  .placard {
    display: flex;
    flex-direction: column;
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.5rem;
    transition: border-color 0.2s var(--ease-editorial), transform 0.2s var(--ease-editorial);
  }

  .placard:hover {
    border-color: var(--accent-bronze);
    transform: translateY(-2px);
  }

  .placard-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    padding-bottom: 0.9rem;
    border-bottom: 1px solid var(--border-hairline);
  }

  .catalog-code {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
  }

  .family-tag {
    font-size: 0.72rem;
    font-weight: 600;
    color: var(--accent-jade);
  }

  .motif-box {
    margin-block: 1rem;
    padding: 0.5rem;
    background-color: var(--bg-linen);
    border-radius: var(--radius-sm);
  }

  .motif-svg {
    width: 100%;
    height: 84px;
  }

  .placard-body {
    flex: 1;
  }

  .instrument-name {
    font-size: 1.55rem;
    color: var(--ink-primary);
  }

  .instrument-en {
    margin: 0.15rem 0 0;
    font-size: 0.85rem;
    font-style: italic;
    color: var(--ink-secondary);
  }

  .instrument-region {
    margin: 0.6rem 0 0;
    font-size: 0.75rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.06em;
    color: var(--accent-bronze);
  }

  .instrument-desc {
    margin: 0.75rem 0 0;
    font-size: 0.92rem;
    color: var(--ink-secondary);
  }

  .placard-footer {
    margin-top: 1.25rem;
    padding-top: 0.9rem;
    border-top: 1px solid var(--border-hairline);
    display: flex;
    flex-direction: column;
    gap: 0.5rem;
  }

  .acoustic-note {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-primary);
  }

  .phase-pill {
    align-self: flex-start;
    font-size: 0.7rem;
    font-weight: 500;
    padding: 0.2rem 0.55rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-pill);
    color: var(--ink-muted);
    background-color: var(--bg-parchment);
  }
</style>
