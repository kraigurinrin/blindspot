<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import type { FeaturedInstrument } from '$lib/data/homepage';

  interface Props {
    instrument: FeaturedInstrument;
    selected?: boolean;
    onSelect?: (id: string) => void;
  }

  let { instrument, selected = false, onSelect }: Props = $props();
</script>

<article class="placard" class:selected>
  <button
    type="button"
    class="placard-trigger"
    aria-pressed={selected}
    onclick={() => onSelect?.(instrument.id)}
  >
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
      {:else if instrument.motif === 'dan-tinh'}
        <svg viewBox="0 0 240 100" class="motif-svg">
          <circle cx="62" cy="54" r="24" fill="none" stroke="var(--ink-primary)" stroke-width="2" />
          <circle cx="62" cy="54" r="6" fill="none" stroke="var(--accent-bronze)" stroke-width="1.4" />
          <line x1="86" y1="54" x2="214" y2="54" stroke="var(--ink-primary)" stroke-width="2.4" />
          <line x1="62" y1="50" x2="208" y2="50" stroke="var(--accent-bronze)" stroke-width="1" />
          <line x1="62" y1="58" x2="208" y2="58" stroke="var(--accent-bronze)" stroke-width="1" />
          <circle cx="204" cy="44" r="2.5" fill="var(--ink-primary)" />
          <circle cx="212" cy="44" r="2.5" fill="var(--ink-primary)" />
        </svg>
      {:else if instrument.motif === 'khen-mong'}
        <svg viewBox="0 0 240 100" class="motif-svg">
          <path d="M 38 66 Q 66 44, 102 48 L 112 62 Q 72 72, 38 66 Z" fill="none" stroke="var(--ink-primary)" stroke-width="1.8" />
          <line x1="92" y1="22" x2="92" y2="82" stroke="var(--accent-bronze)" stroke-width="2" />
          <line x1="104" y1="18" x2="104" y2="84" stroke="var(--ink-primary)" stroke-width="2" />
          <line x1="116" y1="24" x2="116" y2="80" stroke="var(--accent-bronze)" stroke-width="2" />
          <line x1="128" y1="30" x2="128" y2="76" stroke="var(--ink-primary)" stroke-width="2" />
          <line x1="140" y1="36" x2="140" y2="72" stroke="var(--accent-bronze)" stroke-width="2" />
          <line x1="152" y1="42" x2="152" y2="68" stroke="var(--ink-primary)" stroke-width="2" />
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
          <line x1="36" y1="30" x2="204" y2="62" stroke="var(--ink-secondary)" stroke-width="1.2" stroke-dasharray="3 3" />
          <line x1="50" y1="20" x2="50" y2="84" stroke="var(--ink-primary)" stroke-width="4" stroke-linecap="round" />
          <line x1="74" y1="24" x2="74" y2="80" stroke="var(--accent-bronze)" stroke-width="3.6" stroke-linecap="round" />
          <line x1="98" y1="28" x2="98" y2="76" stroke="var(--ink-primary)" stroke-width="3.4" stroke-linecap="round" />
          <line x1="122" y1="32" x2="122" y2="72" stroke="var(--accent-bronze)" stroke-width="3.2" stroke-linecap="round" />
          <line x1="146" y1="36" x2="146" y2="68" stroke="var(--ink-primary)" stroke-width="3" stroke-linecap="round" />
          <line x1="170" y1="40" x2="170" y2="64" stroke="var(--accent-bronze)" stroke-width="2.8" stroke-linecap="round" />
          <line x1="194" y1="44" x2="194" y2="60" stroke="var(--ink-primary)" stroke-width="2.6" stroke-linecap="round" />
        </svg>
      {/if}
    </div>

    <div class="placard-body">
      <h3 class="serif-heading instrument-name">{t(instrument.name, $locale)}</h3>
      <p class="instrument-en">{instrument.englishSubtitle}</p>
      <p class="instrument-ethnic">{t(instrument.ethnicGroup, $locale)}</p>
      <p class="instrument-desc">{t(instrument.description, $locale)}</p>
    </div>

    <div class="placard-footer">
      <span class="acoustic-note">{t(instrument.acousticHighlight, $locale)}</span>
      <span class="phase-pill" class:active={selected}>
        {#if selected}
          {$locale === 'vi' ? 'Đang xem giới thiệu' : 'Viewing Introduction'}
        {:else}
          {$locale === 'vi' ? 'Đọc giới thiệu chi tiết →' : 'Read Full Introduction →'}
        {/if}
      </span>
    </div>
  </button>
</article>

<style>
  .placard {
    display: flex;
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    transition: border-color 0.2s var(--ease-editorial), transform 0.2s var(--ease-editorial), background-color 0.2s ease;
  }

  .placard:hover {
    border-color: var(--ink-primary);
    transform: translateY(-2px);
  }

  .placard.selected {
    border-color: var(--ink-primary);
    background-color: var(--bg-linen);
    box-shadow: var(--shadow-placard);
  }

  .placard-trigger {
    width: 100%;
    text-align: left;
    display: flex;
    flex-direction: column;
    padding: 1.5rem;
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
    background-color: var(--bg-parchment);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
  }

  .motif-svg {
    width: 100%;
    height: 80px;
  }

  .placard-body {
    flex: 1;
  }

  .instrument-name {
    font-size: 1.45rem;
    color: var(--ink-primary);
  }

  .instrument-en {
    margin: 0.2rem 0 0;
    font-size: 0.82rem;
    color: var(--ink-muted);
  }

  .instrument-ethnic {
    margin: 0.65rem 0 0;
    font-size: 0.75rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.04em;
    color: var(--accent-bronze);
  }

  .instrument-desc {
    margin: 0.65rem 0 0;
    font-size: 0.9rem;
    color: var(--ink-secondary);
  }

  .placard-footer {
    margin-top: 1.25rem;
    padding-top: 0.9rem;
    border-top: 1px solid var(--border-hairline);
    display: flex;
    flex-direction: column;
    gap: 0.6rem;
  }

  .acoustic-note {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-primary);
  }

  .phase-pill {
    align-self: flex-start;
    font-size: 0.72rem;
    font-weight: 600;
    padding: 0.25rem 0.65rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    color: var(--ink-secondary);
    background-color: var(--bg-parchment);
  }

  .phase-pill.active {
    background-color: var(--coffee);
    border-color: var(--coffee);
    color: var(--cream);
  }
</style>
