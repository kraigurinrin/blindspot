<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import { FEATURED_INSTRUMENTS } from '$lib/data/homepage';
  import InstrumentCard from './InstrumentCard.svelte';

  let selectedId = $state(FEATURED_INSTRUMENTS[0].id);
  let activeInstrument = $derived(
    FEATURED_INSTRUMENTS.find((item) => item.id === selectedId) ?? FEATURED_INSTRUMENTS[0]
  );

  function selectInstrument(id: string) {
    selectedId = id;
  }
</script>

<section id="featured" class="section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow">
          {$locale === 'vi' ? 'Giới thiệu Nhạc cụ Dân tộc' : 'Traditional Instruments Guide'}
        </p>
        <h2 class="serif-heading section-title">
          {$locale === 'vi' ? 'Những thanh âm định hình bản sắc' : 'Six Iconic Vietnamese Instruments'}
        </h2>
      </div>
      <p class="section-lead">
        {$locale === 'vi'
          ? 'Chọn từng nhạc cụ bên dưới để đọc hồ sơ giới thiệu chi tiết gồm nguồn gốc xuất xứ, cộng đồng dân tộc, vùng phân bố và đặc trưng nghệ thuật.'
          : 'Select any instrument below to explore its full profile—origin and provenance, ethnic communities, popular regions, and musical character.'}
      </p>
    </div>

    <div
      class="instrument-tabs"
      role="tablist"
      aria-label={$locale === 'vi' ? 'Chọn nhạc cụ để đọc giới thiệu' : 'Select instrument introduction'}
    >
      {#each FEATURED_INSTRUMENTS as item, idx (item.id)}
        <button
          type="button"
          role="tab"
          class="instrument-tab"
          class:active={item.id === selectedId}
          aria-selected={item.id === selectedId}
          onclick={() => selectInstrument(item.id)}
        >
          <span class="tab-num">0{idx + 1}</span>
          <span>{t(item.name, $locale)}</span>
        </button>
      {/each}
    </div>

    <article class="reader-panel" aria-live="polite">
      <div class="reader-head">
        <div>
          <div class="reader-badges">
            <span class="reader-code">{activeInstrument.catalogCode}</span>
            <span class="reader-family">{t(activeInstrument.family, $locale)}</span>
          </div>
          <h3 class="serif-heading reader-title">{t(activeInstrument.name, $locale)}</h3>
          <p class="reader-subtitle">{activeInstrument.englishSubtitle}</p>
        </div>
        <span class="reader-acoustic">{t(activeInstrument.acousticHighlight, $locale)}</span>
      </div>

      <dl class="meta-grid">
        <div class="meta-item">
          <dt>{$locale === 'vi' ? 'Nguồn gốc & Xuất xứ' : 'Origin & Provenance'}</dt>
          <dd>{t(activeInstrument.origin, $locale)}</dd>
        </div>
        <div class="meta-item">
          <dt>{$locale === 'vi' ? 'Dân tộc' : 'Ethnic Group'}</dt>
          <dd>{t(activeInstrument.ethnicGroup, $locale)}</dd>
        </div>
        <div class="meta-item">
          <dt>{$locale === 'vi' ? 'Vùng / Tỉnh phổ biến' : 'Popular Regions / Provinces'}</dt>
          <dd>{t(activeInstrument.region, $locale)}</dd>
        </div>
      </dl>

      <div class="reader-body">
        <p class="reader-label">
          {$locale === 'vi' ? 'Giới thiệu chi tiết' : 'Full Introduction'}
        </p>
        <p class="reader-essay">{t(activeInstrument.introduction, $locale)}</p>
      </div>
    </article>

    <div class="instrument-grid">
      {#each FEATURED_INSTRUMENTS as instrument (instrument.id)}
        <InstrumentCard
          {instrument}
          selected={instrument.id === selectedId}
          onSelect={selectInstrument}
        />
      {/each}
    </div>
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
  }

  .section-header {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1rem;
    margin-bottom: 2rem;
    align-items: end;
  }

  .section-title {
    font-size: clamp(1.85rem, 3.4vw, 2.75rem);
    line-height: 1.05;
    margin-top: 0.5rem;
  }

  .section-lead {
    margin: 0;
    color: var(--ink-secondary);
    max-width: 56ch;
    font-size: 0.96rem;
  }

  .instrument-tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-bottom: 1.5rem;
  }

  .instrument-tab {
    display: inline-flex;
    align-items: center;
    gap: 0.5rem;
    padding: 0.6rem 1rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-paper);
    color: var(--ink-secondary);
    font-family: var(--font-display);
    font-size: 0.92rem;
    font-weight: 500;
    letter-spacing: -0.02em;
    transition: background-color 0.16s ease, color 0.16s ease, border-color 0.16s ease;
  }

  .instrument-tab:hover {
    border-color: var(--ink-primary);
    color: var(--ink-primary);
  }

  .instrument-tab.active {
    background-color: var(--coffee);
    border-color: var(--coffee);
    color: var(--cream);
  }

  .tab-num {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    opacity: 0.72;
  }

  .reader-panel {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-md);
    padding: clamp(1.5rem, 3vw, 2.5rem);
    margin-bottom: 2.25rem;
    box-shadow: var(--shadow-placard);
  }

  .reader-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-start;
    gap: 1rem;
    padding-bottom: 1.35rem;
    border-bottom: 1px solid var(--border-hairline);
  }

  .reader-badges {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.65rem;
    margin-bottom: 0.55rem;
  }

  .reader-code {
    font-family: var(--font-mono);
    font-size: 0.75rem;
    padding: 0.15rem 0.45rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    color: var(--ink-muted);
    background-color: var(--bg-parchment);
  }

  .reader-family {
    font-size: 0.78rem;
    font-weight: 600;
    color: var(--accent-bronze);
    text-transform: uppercase;
    letter-spacing: 0.06em;
  }

  .reader-title {
    font-size: clamp(1.9rem, 3.2vw, 2.75rem);
    line-height: 1.02;
    color: var(--ink-primary);
  }

  .reader-subtitle {
    margin: 0.35rem 0 0;
    font-family: var(--font-display);
    font-size: 1.05rem;
    color: var(--coffee);
    letter-spacing: -0.02em;
  }

  .reader-acoustic {
    font-family: var(--font-mono);
    font-size: 0.75rem;
    padding: 0.45rem 0.8rem;
    border-radius: var(--radius-sm);
    background-color: var(--bg-linen);
    border: 1px solid var(--border-hairline);
    color: var(--ink-primary);
  }

  .meta-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.25rem;
    margin: 1.5rem 0;
    padding-bottom: 1.5rem;
    border-bottom: 1px solid var(--border-hairline);
  }

  .meta-item dt {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
    margin-bottom: 0.4rem;
  }

  .meta-item dd {
    margin: 0;
    font-size: 0.92rem;
    line-height: 1.55;
    color: var(--ink-primary);
  }

  .reader-label {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
    margin: 0 0 0.65rem;
  }

  .reader-essay {
    margin: 0;
    font-size: 1.02rem;
    line-height: 1.72;
    color: var(--ink-secondary);
    max-width: 78ch;
  }

  .instrument-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }

  @media (min-width: 640px) {
    .instrument-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (min-width: 960px) {
    .meta-grid {
      grid-template-columns: repeat(3, 1fr);
      gap: 1.75rem;
    }
  }

  @media (min-width: 1024px) {
    .section-header {
      grid-template-columns: 1fr 1fr;
      gap: 2.5rem;
    }

    .instrument-grid {
      grid-template-columns: repeat(3, 1fr);
    }
  }
</style>
