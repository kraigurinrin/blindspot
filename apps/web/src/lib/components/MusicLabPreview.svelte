<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import { MUSIC_LAB_SCALES } from '$lib/data/homepage';

  let selectedScaleId = $state(MUSIC_LAB_SCALES[0].id);
  let activeScale = $derived(
    MUSIC_LAB_SCALES.find((scale) => scale.id === selectedScaleId) ?? MUSIC_LAB_SCALES[0]
  );
</script>

<section id="music-lab" class="lab-section">
  <div class="container lab-grid">
    <div class="lab-copy">
      <p class="eyebrow lab-eyebrow">
        {$locale === 'vi' ? 'Phòng Thí nghiệm Âm nhạc · Xem trước' : 'Music Lab · Conceptual Preview'}
      </p>
      <h2 class="serif-heading lab-title">
        {$locale === 'vi'
          ? 'Âm học truyền thống vượt ra ngoài hệ bình quân 12 cung'
          : 'Traditional Acoustics Beyond 12-Tone Equal Temperament'}
      </h2>
      <p class="lab-desc">
        {$locale === 'vi'
          ? 'Nhiều nhạc cụ Việt Nam sử dụng quãng trung tính, luyến vi cung (nhấn) và chuỗi bồi âm tự nhiên. Phòng Âm nhạc đang được thiết kế trên lõi Rust DSP (WebAssembly & Native) để phân tích cao độ, thang âm, FFT và phổ âm.'
          : 'Vietnamese traditional music relies on neutral intervals, microtonal pitch bending (nhấn), and natural overtone series. Our upcoming Rust DSP Music Lab will bring pitch tracking, scale comparison, FFT, and spectrogram analysis.'}
      </p>

      <ul class="lab-roadmap">
        <li>
          <span class="badge-ready">{$locale === 'vi' ? 'Giai đoạn đầu' : 'Phase 2'}</span>
          {$locale === 'vi' ? 'Khám phá cao độ, nốt và thang âm Ngũ cung' : 'Pitch, note & Ngũ cung scale exploration'}
        </li>
        <li>
          <span class="badge-future">{$locale === 'vi' ? 'Mở rộng' : 'Future'}</span>
          {$locale === 'vi' ? 'Phân tích FFT, phổ đồ (Spectrogram) & độ lệch vi cung' : 'FFT, Spectrogram, harmonic & microtonal tuning analysis'}
        </li>
      </ul>
    </div>

    <div class="lab-panel" aria-label={$locale === 'vi' ? 'Bảng xem trước thang âm' : 'Scale preview panel'}>
      <div class="panel-header">
        <span class="panel-code">DSP-PREVIEW · NON-12-TET</span>
        <span class="panel-status">
          {$locale === 'vi' ? 'Minh họa khái niệm' : 'Illustrative Preview'}
        </span>
      </div>

      <div class="scale-tabs" role="tablist" aria-label={$locale === 'vi' ? 'Chọn thang âm mẫu' : 'Select sample scale'}>
        {#each MUSIC_LAB_SCALES as scale (scale.id)}
          <button
            type="button"
            role="tab"
            class="scale-tab"
            class:selected={scale.id === selectedScaleId}
            aria-selected={scale.id === selectedScaleId}
            onclick={() => (selectedScaleId = scale.id)}
          >
            {t(scale.name, $locale)}
          </button>
        {/each}
      </div>

      <p class="scale-note">{t(activeScale.systemNote, $locale)}</p>

      <div class="interval-bars">
        {#each activeScale.intervals as step}
          <div class="interval-row">
            <span class="step-label">{step.label}</span>
            <div class="bar-track" aria-hidden="true">
              <div
                class="bar-fill"
                style="width: {Math.min(100, Math.round((step.freqHz / 750) * 100))}%"
              ></div>
            </div>
            <span class="step-meta">{step.ratio} · {step.freqHz} Hz</span>
          </div>
        {/each}
      </div>
    </div>
  </div>
</section>

<style>
  .lab-section {
    padding-block: var(--section-py);
    background-color: var(--bg-lacquer);
    color: var(--ink-on-dark);
    border-bottom: 1px solid var(--border-dark-hairline);
  }

  .lab-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 2.5rem;
    align-items: center;
  }

  .lab-eyebrow {
    color: var(--accent-gold);
  }

  .lab-title {
    font-size: clamp(1.8rem, 3.2vw, 2.6rem);
    line-height: 1.15;
    margin-top: 0.5rem;
    color: var(--ink-on-dark);
  }

  .lab-desc {
    margin-top: 1.1rem;
    color: var(--ink-on-dark-muted);
    max-width: 52ch;
  }

  .lab-roadmap {
    list-style: none;
    padding: 0;
    margin: 1.5rem 0 0;
    display: flex;
    flex-direction: column;
    gap: 0.75rem;
  }

  .lab-roadmap li {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 0.65rem;
    font-size: 0.9rem;
    color: var(--ink-on-dark);
  }

  .badge-ready,
  .badge-future {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    padding: 0.2rem 0.5rem;
    border-radius: var(--radius-sm);
  }

  .badge-ready {
    background-color: var(--accent-jade);
    color: var(--ink-on-dark);
  }

  .badge-future {
    border: 1px solid var(--border-dark-hairline);
    color: var(--accent-gold);
  }

  .lab-panel {
    background-color: var(--bg-lacquer-elevated);
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-md);
    padding: 1.5rem;
  }

  .panel-header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 0.5rem;
    padding-bottom: 0.9rem;
    border-bottom: 1px solid var(--border-dark-hairline);
  }

  .panel-code,
  .panel-status {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-on-dark-muted);
  }

  .scale-tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-top: 1rem;
  }

  .scale-tab {
    font-size: 0.8rem;
    font-weight: 500;
    padding: 0.45rem 0.8rem;
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-sm);
    color: var(--ink-on-dark-muted);
    transition: background-color 0.15s ease, color 0.15s ease, border-color 0.15s ease;
  }

  .scale-tab.selected {
    background-color: var(--accent-gold);
    border-color: var(--accent-gold);
    color: var(--bg-lacquer);
    font-weight: 600;
  }

  .scale-note {
    margin: 1rem 0 1.25rem;
    font-size: 0.86rem;
    color: var(--ink-on-dark-muted);
  }

  .interval-bars {
    display: flex;
    flex-direction: column;
    gap: 0.7rem;
  }

  .interval-row {
    display: grid;
    grid-template-columns: 5.5rem 1fr auto;
    align-items: center;
    gap: 0.75rem;
  }

  .step-label {
    font-family: var(--font-mono);
    font-size: 0.8rem;
    color: var(--ink-on-dark);
  }

  .bar-track {
    height: 6px;
    background-color: rgba(251, 245, 231, 0.14);
    border-radius: var(--radius-pill);
    overflow: hidden;
  }

  .bar-fill {
    height: 100%;
    background-color: var(--accent-gold);
    border-radius: var(--radius-pill);
    transition: width 0.28s var(--ease-editorial);
  }

  .step-meta {
    font-family: var(--font-mono);
    font-size: 0.74rem;
    color: var(--ink-on-dark-muted);
    white-space: nowrap;
  }

  @media (min-width: 960px) {
    .lab-grid {
      grid-template-columns: 1fr 1.05fr;
      gap: 3.5rem;
    }
  }
</style>
