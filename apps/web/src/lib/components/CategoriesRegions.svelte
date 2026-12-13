<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import { INSTRUMENT_FAMILIES, CULTURAL_REGIONS } from '$lib/data/homepage';
</script>

<section id="regions" class="section alt-surface">
  <div class="container">
    <div class="section-intro">
      <p class="eyebrow">{$locale === 'vi' ? 'Phân loại & Địa văn hóa' : 'Taxonomy & Geography'}</p>
      <h2 class="serif-heading section-title">
        {$locale === 'vi' ? 'Khám phá theo Hệ loại & Vùng văn hóa' : 'Explore by Instrument Family & Region'}
      </h2>
    </div>

    <div class="taxonomy-block">
      <h3 class="sub-heading">
        {$locale === 'vi' ? 'Bốn hệ loại nhạc cụ truyền thống' : 'Four Organological Families'}
      </h3>
      <div class="four-grid">
        {#each INSTRUMENT_FAMILIES as fam (fam.id)}
          <div class="taxonomy-card">
            <div class="taxonomy-head">
              <span class="hornbostel">H–S {fam.hornbostel}</span>
            </div>
            <h4 class="serif-heading card-title">
              {$locale === 'vi' ? fam.viName : fam.enName}
            </h4>
            <p class="card-sub">{$locale === 'vi' ? fam.enName : fam.viName}</p>
            <p class="card-examples">{t(fam.examples, $locale)}</p>
          </div>
        {/each}
      </div>
    </div>

    <div class="regions-block">
      <h3 class="sub-heading">
        {$locale === 'vi' ? 'Bốn không gian diễn xướng tiêu biểu' : 'Four Cultural Soundscapes'}
      </h3>
      <div class="four-grid">
        {#each CULTURAL_REGIONS as region (region.id)}
          <div class="region-card">
            <p class="region-tradition">{t(region.tradition, $locale)}</p>
            <h4 class="serif-heading card-title">{t(region.name, $locale)}</h4>
            <p class="card-summary">{t(region.summary, $locale)}</p>
          </div>
        {/each}
      </div>
    </div>
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
  }

  .alt-surface {
    background-color: var(--bg-linen);
  }

  .section-intro {
    max-width: 44rem;
    margin-bottom: 2.5rem;
  }

  .section-title {
    font-size: clamp(1.8rem, 3.2vw, 2.65rem);
    line-height: 1.15;
    margin-top: 0.5rem;
  }

  .taxonomy-block {
    margin-bottom: 3rem;
  }

  .sub-heading {
    font-size: 0.85rem;
    font-weight: 600;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-secondary);
    margin: 0 0 1.25rem;
  }

  .four-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.25rem;
  }

  .taxonomy-card,
  .region-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.4rem;
  }

  .taxonomy-head {
    margin-bottom: 0.6rem;
  }

  .hornbostel {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
    padding: 0.15rem 0.45rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
  }

  .card-title {
    font-size: 1.35rem;
    color: var(--ink-primary);
  }

  .card-sub {
    margin: 0.15rem 0 0;
    font-size: 0.82rem;
    color: var(--ink-muted);
  }

  .card-examples,
  .card-summary {
    margin: 0.8rem 0 0;
    font-size: 0.9rem;
    color: var(--ink-secondary);
  }

  .region-tradition {
    margin: 0 0 0.5rem;
    font-size: 0.75rem;
    font-weight: 600;
    color: var(--accent-bronze);
    letter-spacing: 0.03em;
  }

  @media (min-width: 640px) {
    .four-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (min-width: 1024px) {
    .four-grid {
      grid-template-columns: repeat(4, 1fr);
    }
  }
</style>
