<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { FEATURED_INSTRUMENTS } from '$lib/data/homepage';
  import InstrumentCard from './InstrumentCard.svelte';
</script>

<section id="featured" class="section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow">{$locale === 'vi' ? 'Hiện vật Tiêu biểu' : 'Curated Collection'}</p>
        <h2 class="serif-heading section-title">
          {$locale === 'vi' ? 'Những thanh âm định hình bản sắc' : 'Featured Traditional Instruments'}
        </h2>
      </div>
      <p class="section-lead">
        {$locale === 'vi'
          ? 'Mỗi nhạc cụ được ghi chép theo nguồn tư liệu đối chiếu, phân loại học và đặc trưng âm học riêng. Trang chi tiết và mô hình 3D glTF sẽ mở ở giai đoạn Bảo tàng Số.'
          : 'Each instrument is documented with source references, organological classification, and acoustic profile. Full detail pages and 3D glTF models arrive in the Digital Museum phase.'}
      </p>
    </div>

    <div class="instrument-grid">
      {#each FEATURED_INSTRUMENTS as instrument (instrument.id)}
        <InstrumentCard {instrument} />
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
    margin-bottom: 2.5rem;
    align-items: end;
  }

  .section-title {
    font-size: clamp(1.8rem, 3.2vw, 2.65rem);
    line-height: 1.15;
    margin-top: 0.5rem;
  }

  .section-lead {
    margin: 0;
    color: var(--ink-secondary);
    max-width: 54ch;
    font-size: 0.96rem;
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

  @media (min-width: 1024px) {
    .section-header {
      grid-template-columns: 1fr 1fr;
      gap: 2.5rem;
    }

    .instrument-grid {
      grid-template-columns: repeat(4, 1fr);
    }
  }
</style>
