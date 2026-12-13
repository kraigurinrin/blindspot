<script lang="ts">
  import { onMount } from 'svelte';
  import { base } from '$app/paths';
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import {
    ETHNIC_54_LIST,
    ETHNOMUSICOLOGY_NOTE,
    REGION_META,
    FAMILY_LABELS,
    MATERIAL_LABELS,
    MOOD_LABELS,
    CONTEXT_LABELS,
    type RegionId,
    type FamilyId,
    type MaterialId,
    type MoodId,
    type UsageContextId
  } from '$lib/data/ethnic54';
  import { FEATURED_INSTRUMENTS } from '$lib/data/homepage';
  import {
    INSTRUMENT_ASSET_SLOTS,
    MODELS_3D_CATALOG,
    type SynthInstrumentKey
  } from '$lib/data/platform';
  import {
    getAudioContext,
    playAssetOrSynth,
    playInstrumentPhrase,
    sampleCoordinator,
    triggerInstrumentNote
  } from '$lib/audio/synth';
  import { recordInstrumentInteraction, recordRegionVisit } from '$lib/stores/passport';

  // Smart filters
  let searchQuery = $state('');
  let filterRegion = $state<RegionId | 'all'>('all');
  let filterFamily = $state<FamilyId | 'all'>('all');
  let filterMaterial = $state<MaterialId | 'all'>('all');
  let filterMood = $state<MoodId | 'all'>('all');
  let filterContext = $state<UsageContextId | 'all'>('all');
  let showAllRows = $state(false);

  let filteredEthnic = $derived(
    ETHNIC_54_LIST.filter((entry) => {
      if (filterRegion !== 'all' && entry.regionId !== filterRegion) return false;
      if (filterFamily !== 'all' && entry.family !== filterFamily) return false;
      if (filterMaterial !== 'all' && entry.material !== filterMaterial) return false;
      if (filterMood !== 'all' && entry.mood !== filterMood) return false;
      if (filterContext !== 'all' && entry.context !== filterContext) return false;
      if (searchQuery.trim()) {
        const q = searchQuery.trim().toLowerCase();
        const hay = `${entry.name} ${entry.primaryInstrument} ${entry.nativeNote} ${entry.accompanying.join(' ')}`.toLowerCase();
        if (!hay.includes(q)) return false;
      }
      return true;
    })
  );

  let visibleRows = $derived(showAllRows ? filteredEthnic : filteredEthnic.slice(0, 12));

  function resetFilters() {
    searchQuery = '';
    filterRegion = 'all';
    filterFamily = 'all';
    filterMaterial = 'all';
    filterMood = 'all';
    filterContext = 'all';
  }

  function previewEthnicSound(regionId: RegionId, linked?: SynthInstrumentKey) {
    const key = linked ?? REGION_META[regionId].synthKey;
    playInstrumentPhrase(key, { layer: 'solo', maxDurationMs: 16000 });
    recordRegionVisit(regionId);
    recordInstrumentInteraction(key);
  }

  // Interactive 3D / 360° Inspector state (supports all 31 Draco GLB models!)
  let inspectId = $state<SynthInstrumentKey>('dan-bau');
  let activeModelId = $state<string>('dan-bau');
  let viewMode = $state<'3d' | 'anatomy'>('3d');
  let modelViewerReady = $state(false);
  let angleDeg = $state(0);
  let zoom = $state(1);
  let activeHotspotId = $state<string>('bau-can');
  let layerStatus = $state<string>('');

  onMount(async () => {
    await import('@google/model-viewer');
    modelViewerReady = true;
  });

  let inspectSlot = $derived(INSTRUMENT_ASSET_SLOTS[inspectId]);
  let inspectInfo = $derived(
    FEATURED_INSTRUMENTS.find((i) => i.id === inspectId) ?? FEATURED_INSTRUMENTS[0]
  );
  let activeModelMeta = $derived(
    MODELS_3D_CATALOG.find((m) => m.id === activeModelId) ?? MODELS_3D_CATALOG[0]
  );
  let activeHotspot = $derived(
    inspectSlot.hotspots.find((h) => h.id === activeHotspotId) ?? inspectSlot.hotspots[0]
  );

  function selectInspectInstrument(id: SynthInstrumentKey) {
    inspectId = id;
    activeModelId = id;
    angleDeg = 0;
    zoom = 1;
    activeHotspotId = INSTRUMENT_ASSET_SLOTS[id].hotspots[0].id;
    layerStatus = '';
    recordInstrumentInteraction(id);
  }

  function selectModelFromCatalog(modelId: string) {
    activeModelId = modelId;
    const entry = MODELS_3D_CATALOG.find((m) => m.id === modelId);
    if (entry) {
      inspectId = entry.audioKey;
      activeHotspotId = INSTRUMENT_ASSET_SLOTS[entry.audioKey].hotspots[0].id;
    }
    viewMode = '3d';
    layerStatus = '';
    recordInstrumentInteraction(modelId);
  }

  function triggerHotspot(hsId: string, freqHz: number) {
    activeHotspotId = hsId;
    const session = sampleCoordinator.beginSession(`hotspot:${inspectId}:${hsId}`);
    const ctx = getAudioContext();
    if (ctx) {
      const handle = triggerInstrumentNote(ctx, inspectId, freqHz, ctx.currentTime + 0.01, {
        bendSemitones: inspectId === 'dan-bau' ? 1.8 : 0
      });
      session.attachHandle(handle);
      session.markPlaying();
    } else {
      session.fail();
    }
    recordInstrumentInteraction(inspectId);
  }

  async function playPreservationLayer(layer: 'one-shot' | 'technique' | 'solo') {
    const url =
      layer === 'one-shot'
        ? inspectSlot.audioLayers.oneShotUrl
        : layer === 'technique'
          ? inspectSlot.audioLayers.techniqueUrl
          : inspectSlot.audioLayers.soloUrl;
    const mode = await playAssetOrSynth(
      url,
      () => playInstrumentPhrase(inspectId, { layer }),
      { sampleId: `${inspectId}:${layer}` }
    );
    if (mode === 'cancelled') return;
    layerStatus =
      mode === 'asset'
        ? $locale === 'vi'
          ? `✓ Đang phát bản thu thật từ ${url}`
          : `✓ Playing authentic recording: ${url}`
        : $locale === 'vi'
          ? `Đang dùng âm mẫu dự phòng (${url})`
          : `Fallback sample (${url})`;
    recordInstrumentInteraction(inspectId);
  }
</script>

<section id="library" class="section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow">
          {$locale === 'vi' ? 'Nhóm A · Thư viện 54 Dân tộc & Bộ lọc Thông minh' : 'Group A · 54 Ethnic Groups Library & Smart Filters'}
        </p>
        <h2 class="serif-heading section-title">
          {$locale === 'vi' ? 'Tra cứu Nhạc cụ 54 Dân tộc Việt Nam' : '54 Ethnic Groups & Traditional Instruments'}
        </h2>
      </div>
      <p class="ethno-note">{t(ETHNOMUSICOLOGY_NOTE, $locale)}</p>
    </div>

    <!-- Smart Filter Bar -->
    <div class="filter-panel">
      <div class="search-row">
        <input
          type="search"
          class="search-input"
          bind:value={searchQuery}
          placeholder={$locale === 'vi'
            ? 'Tìm theo tên dân tộc, nhạc cụ (vd: Đàn tính, Khèn, Chiêng, Chapi, Brâu...)'
            : 'Search by ethnic group or instrument (e.g. Đàn tính, Khèn, Chapi, Gong...)'}
          aria-label={$locale === 'vi' ? 'Tìm kiếm nhạc cụ 54 dân tộc' : 'Search 54 ethnic instruments'}
        />
        <span class="result-count">
          {filteredEthnic.length} / 54 {$locale === 'vi' ? 'dân tộc' : 'groups'}
        </span>
        <button type="button" class="reset-btn" onclick={resetFilters}>
          {$locale === 'vi' ? 'Đặt lại lọc' : 'Reset'}
        </button>
      </div>

      <div class="select-grid">
        <label class="filter-field">
          <span>{$locale === 'vi' ? 'Vùng miền' : 'Region'}</span>
          <select bind:value={filterRegion}>
            <option value="all">{$locale === 'vi' ? 'Tất cả 8 vùng' : 'All 8 Regions'}</option>
            {#each Object.entries(REGION_META) as [id, meta]}
              <option value={id}>{$locale === 'vi' ? meta.vi : meta.en}</option>
            {/each}
          </select>
        </label>

        <label class="filter-field">
          <span>{$locale === 'vi' ? 'Họ nhạc cụ' : 'Family'}</span>
          <select bind:value={filterFamily}>
            <option value="all">{$locale === 'vi' ? 'Tất cả 4 họ' : 'All Families'}</option>
            {#each Object.entries(FAMILY_LABELS) as [id, lbl]}
              <option value={id}>{t(lbl, $locale)}</option>
            {/each}
          </select>
        </label>

        <label class="filter-field">
          <span>{$locale === 'vi' ? 'Chất liệu' : 'Material'}</span>
          <select bind:value={filterMaterial}>
            <option value="all">{$locale === 'vi' ? 'Mọi chất liệu' : 'All Materials'}</option>
            {#each Object.entries(MATERIAL_LABELS) as [id, lbl]}
              <option value={id}>{t(lbl, $locale)}</option>
            {/each}
          </select>
        </label>

        <label class="filter-field">
          <span>{$locale === 'vi' ? 'Cảm xúc' : 'Mood'}</span>
          <select bind:value={filterMood}>
            <option value="all">{$locale === 'vi' ? 'Mọi sắc thái' : 'All Moods'}</option>
            {#each Object.entries(MOOD_LABELS) as [id, lbl]}
              <option value={id}>{t(lbl, $locale)}</option>
            {/each}
          </select>
        </label>

        <label class="filter-field">
          <span>{$locale === 'vi' ? 'Ngữ cảnh' : 'Context'}</span>
          <select bind:value={filterContext}>
            <option value="all">{$locale === 'vi' ? 'Mọi ngữ cảnh' : 'All Contexts'}</option>
            {#each Object.entries(CONTEXT_LABELS) as [id, lbl]}
              <option value={id}>{t(lbl, $locale)}</option>
            {/each}
          </select>
        </label>
      </div>
    </div>

    <!-- 54 Ethnic Groups Grid -->
    {#if filteredEthnic.length === 0}
      <div class="empty-box">
        {$locale === 'vi'
          ? 'Không tìm thấy dân tộc/nhạc cụ khớp bộ lọc hiện tại. Hãy bấm "Đặt lại lọc".'
          : 'No ethnic group or instrument matched the active filters.'}
      </div>
    {:else}
      <div class="ethnic-grid">
        {#each visibleRows as entry (entry.id)}
          <article class="ethnic-card">
            <div class="ethnic-top">
              <span class="ethnic-idx">#{String(entry.index).padStart(2, '0')}</span>
              <span class="ethnic-region">
                {$locale === 'vi' ? REGION_META[entry.regionId].vi : REGION_META[entry.regionId].en}
              </span>
            </div>
            <h3 class="serif-heading ethnic-name">{entry.name}</h3>
            <p class="primary-inst">{entry.primaryInstrument}</p>
            <p class="ethnic-note">{entry.nativeNote}</p>
            <div class="facet-tags">
              <span>{t(FAMILY_LABELS[entry.family], $locale)}</span>
              <span>{t(MATERIAL_LABELS[entry.material], $locale)}</span>
              <span>{t(MOOD_LABELS[entry.mood], $locale)}</span>
              <span>{t(CONTEXT_LABELS[entry.context], $locale)}</span>
            </div>
            <div class="ethnic-actions">
              <button
                type="button"
                class="listen-btn"
                onclick={() => previewEthnicSound(entry.regionId, entry.linkedInstrumentId)}
              >
                ▶ {$locale === 'vi' ? 'Nghe âm sắc vùng' : 'Preview Sound'}
              </button>
              {#if entry.linkedInstrumentId}
                <button
                  type="button"
                  class="inspect-link"
                  onclick={() => selectInspectInstrument(entry.linkedInstrumentId!)}
                >
                  3D / 360° →
                </button>
              {/if}
            </div>
          </article>
        {/each}
      </div>

      {#if filteredEthnic.length > 12}
        <div class="expand-row">
          <button type="button" class="expand-btn" onclick={() => (showAllRows = !showAllRows)}>
            {#if showAllRows}
              {$locale === 'vi' ? 'Thu gọn danh sách' : 'Show Fewer'}
            {:else}
              {$locale === 'vi'
                ? `Xem toàn bộ ${filteredEthnic.length} dân tộc →`
                : `Show All ${filteredEthnic.length} Ethnic Groups →`}
            {/if}
          </button>
        </div>
      {/if}
    {/if}

    <!-- 3D / 360° Anatomy Inspector & 3-Layer Preservation Audio -->
    <div id="inspector-3d" class="inspector-box">
      <div class="inspector-head">
        <div>
          <p class="eyebrow">
            {$locale === 'vi'
              ? 'Trình xem Nhạc cụ 3D / 360° & 3 Lớp Âm thanh Bảo tồn'
              : '3D / 360° Anatomy Inspector & 3-Layer Archival Audio'}
          </p>
          <h3 class="serif-heading inspector-title">
            {activeModelMeta.label} — {inspectInfo.englishSubtitle}
          </h3>
        </div>
        <div class="inspector-tabs">
          <select
            class="model-select"
            value={activeModelId}
            aria-label={$locale === 'vi' ? 'Chọn 1 trong 31 mô hình 3D' : 'Select from 31 3D models'}
            onchange={(e) => selectModelFromCatalog((e.target as HTMLSelectElement).value)}
          >
            {#each MODELS_3D_CATALOG as m, idx (m.id)}
              <option value={m.id}>
                {String(idx + 1).padStart(2, '0')} · {m.label} (3D .glb)
              </option>
            {/each}
          </select>
          <button
            type="button"
            class="mini-tab"
            class:active={viewMode === '3d'}
            onclick={() => (viewMode = '3d')}
          >
            3D GLB (31)
          </button>
          <button
            type="button"
            class="mini-tab"
            class:active={viewMode === 'anatomy'}
            onclick={() => (viewMode = 'anatomy')}
          >
            {$locale === 'vi' ? 'Sơ đồ bộ phận' : 'Anatomy Hotspots'}
          </button>
        </div>
      </div>

      <div class="inspector-grid">
        <div class="stage-col">
          <div class="stage-viewport">
            {#if viewMode === '3d'}
              {#if modelViewerReady}
                {#key activeModelId}
                  <model-viewer
                    src={`${base}/assets/instruments/${activeModelId}/model.glb`}
                    alt={activeModelMeta.label}
                    camera-controls
                    auto-rotate
                    shadow-intensity="1"
                    exposure="1.08"
                    interaction-prompt="auto"
                    class="glb-viewer"
                  ></model-viewer>
                {/key}
              {:else}
                <div class="glb-loading">
                  {$locale === 'vi' ? 'Đang tải trình xem 3D WebGL...' : 'Loading 3D WebGL viewer...'}
                </div>
              {/if}
              <div class="stage-hud">
                <span>WebGL 3D · {activeModelMeta.label} ({activeModelId}/model.glb)</span>
                <span>{$locale === 'vi' ? 'Kéo xoay 360° · Cuộn để phóng to' : 'Drag to orbit · Scroll to zoom'}</span>
              </div>
            {:else}
              <div
                class="stage-model"
                style="transform: perspective(700px) rotateY({angleDeg}deg) scale({zoom});"
              >
                <svg viewBox="0 0 360 220" class="stage-svg" role="img" aria-label={t(inspectInfo.name, $locale)}>
                  <rect x="6" y="6" width="348" height="208" rx="6" fill="none" stroke="rgba(251,245,231,0.18)" stroke-dasharray="4 4" />
                  {#if inspectId === 'dan-bau'}
                    <rect x="44" y="138" width="272" height="32" rx="3" fill="none" stroke="#FBF5E7" stroke-width="2" />
                    <path d="M 76 138 C 72 72, 84 48, 100 42" fill="none" stroke="#FF7B02" stroke-width="3.2" />
                    <ellipse cx="92" cy="96" rx="16" ry="22" fill="rgba(255,123,2,0.15)" stroke="#FF7B02" stroke-width="1.8" />
                    <line x1="98" y1="44" x2="300" y2="140" stroke="#FBF5E7" stroke-width="1.6" stroke-dasharray="5 3" />
                  {:else if inspectId === 'dan-tranh'}
                    <polygon points="32,124 328,94 328,154 32,164" fill="rgba(251,245,231,0.06)" stroke="#FBF5E7" stroke-width="2" />
                    {#each [0, 1, 2, 3, 4] as s}
                      <line x1="42" y1={130 + s * 6} x2="318" y2={104 + s * 9} stroke="#FF7B02" stroke-width="1.1" />
                    {/each}
                    <circle cx="176" cy="118" r="5" fill="#FF7B02" />
                    <circle cx="206" cy="126" r="5" fill="#FF7B02" />
                    <circle cx="146" cy="134" r="5" fill="#FF7B02" />
                  {:else if inspectId === 'dan-tinh'}
                    <circle cx="96" cy="122" r="44" fill="rgba(255,123,2,0.12)" stroke="#FBF5E7" stroke-width="2" />
                    <circle cx="96" cy="122" r="12" fill="none" stroke="#FF7B02" stroke-width="1.6" />
                    <line x1="140" y1="122" x2="322" y2="108" stroke="#FBF5E7" stroke-width="4" />
                    <line x1="96" y1="116" x2="316" y2="104" stroke="#FF7B02" stroke-width="1.2" />
                    <line x1="96" y1="128" x2="316" y2="114" stroke="#FF7B02" stroke-width="1.2" />
                  {:else if inspectId === 'khen-mong'}
                    <path d="M 60 144 Q 112 96, 178 106 L 194 134 Q 118 156, 60 144 Z" fill="rgba(255,123,2,0.14)" stroke="#FBF5E7" stroke-width="2" />
                    {#each [0, 1, 2, 3, 4, 5] as p}
                      <line x1={154 + p * 18} y1={34 + p * 8} x2={154 + p * 18} y2={186 - p * 6} stroke={p % 2 === 0 ? '#FF7B02' : '#FBF5E7'} stroke-width="3.2" />
                    {/each}
                  {:else if inspectId === 'cong-chieng'}
                    <circle cx="130" cy="112" r="60" fill="rgba(255,123,2,0.1)" stroke="#FBF5E7" stroke-width="2.4" />
                    <circle cx="130" cy="112" r="20" fill="#FF7B02" />
                    <circle cx="242" cy="122" r="46" fill="rgba(251,245,231,0.06)" stroke="#FBF5E7" stroke-width="2" />
                    <circle cx="242" cy="122" r="14" fill="none" stroke="#FF7B02" stroke-width="1.6" />
                  {:else}
                    {#each [0, 1, 2, 3, 4, 5, 6, 7] as b}
                      <line x1={68 + b * 32} y1={36 + b * 8} x2={68 + b * 32} y2={188 - b * 8} stroke={b % 2 === 0 ? '#FBF5E7' : '#FF7B02'} stroke-width="7" stroke-linecap="round" />
                    {/each}
                  {/if}
                </svg>

                {#each inspectSlot.hotspots as hs, i (hs.id)}
                  <button
                    type="button"
                    class="hotspot"
                    class:active={activeHotspot.id === hs.id}
                    style="left: {hs.x}%; top: {hs.y}%;"
                    onclick={() => triggerHotspot(hs.id, hs.freqHz)}
                    aria-label={t(hs.label, $locale)}
                  >
                    {i + 1}
                  </button>
                {/each}
              </div>

              <div class="stage-hud">
                <span>360° · {angleDeg}° · {Math.round(zoom * 100)}%</span>
                <span>Hotspot {activeHotspot.freqHz} Hz</span>
              </div>
            {/if}
          </div>

          {#if viewMode === 'anatomy'}
            <div class="stage-controls">
              <label>
                <span>{$locale === 'vi' ? 'Xoay 360°' : 'Rotate 360°'}</span>
                <input type="range" min="-180" max="180" step="5" bind:value={angleDeg} />
              </label>
              <label>
                <span>{$locale === 'vi' ? 'Phóng to' : 'Zoom'}</span>
                <input type="range" min="0.85" max="1.35" step="0.05" bind:value={zoom} />
              </label>
            </div>
          {/if}
        </div>

        <div class="detail-col">
          <div class="hotspot-card">
            <span class="hs-tag">
              {$locale === 'vi' ? 'Chú thích bộ phận đang chọn' : 'Selected Component Annotation'}
            </span>
            <h4 class="serif-heading">{t(activeHotspot.label, $locale)}</h4>
            <p>{t(activeHotspot.detail, $locale)}</p>
            <button
              type="button"
              class="part-sound-btn"
              onclick={() => triggerHotspot(activeHotspot.id, activeHotspot.freqHz)}
            >
              ▶ {$locale === 'vi' ? 'Nghe âm thanh bộ phận này' : 'Play Component Resonance'} ({activeHotspot.freqHz} Hz)
            </button>
          </div>

          <div class="layers-box">
            <p class="layers-title">
              {$locale === 'vi' ? '3 Lớp Âm thanh Chuẩn Bảo tồn (Lossless / WAV)' : '3-Layer Archival Audio (Lossless / WAV)'}
            </p>
            <div class="layers-grid">
              <button type="button" class="layer-btn" onclick={() => playPreservationLayer('one-shot')}>
                <strong>01 · One-shot</strong>
                <span>{$locale === 'vi' ? 'Âm từng nốt đơn lẻ sạch' : 'Clean isolated single notes'}</span>
              </button>
              <button type="button" class="layer-btn" onclick={() => playPreservationLayer('technique')}>
                <strong>02 · {$locale === 'vi' ? 'Kỹ thuật' : 'Techniques'}</strong>
                <span>{$locale === 'vi' ? 'Nhấn, rung, luyến, vỗ' : 'Bends, vibrato, slides, damping'}</span>
              </button>
              <button type="button" class="layer-btn" onclick={() => playPreservationLayer('solo')}>
                <strong>03 · {$locale === 'vi' ? 'Độc tấu 30–60s' : 'Solo 30–60s'}</strong>
                <span>{$locale === 'vi' ? 'Đoạn trình diễn tiêu biểu' : 'Short solo / ensemble excerpt'}</span>
              </button>
            </div>
            {#if layerStatus}
              <p class="layer-status">{layerStatus}</p>
            {/if}
          </div>
        </div>
      </div>
    </div>
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
    background-color: var(--bg-linen);
  }

  .section-header {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1rem;
    margin-bottom: 1.75rem;
    align-items: end;
  }

  .section-title {
    font-size: clamp(1.85rem, 3.2vw, 2.7rem);
    line-height: 1.04;
    margin-top: 0.45rem;
  }

  .ethno-note {
    margin: 0;
    font-size: 0.9rem;
    line-height: 1.55;
    color: var(--ink-secondary);
    padding: 0.9rem 1rem;
    border-left: 3px solid var(--coffee);
    background-color: var(--bg-paper);
  }

  .filter-panel {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-md);
    padding: 1.25rem;
    margin-bottom: 1.5rem;
  }

  .search-row {
    display: flex;
    flex-wrap: wrap;
    gap: 0.75rem;
    align-items: center;
    margin-bottom: 1rem;
  }

  .search-input {
    flex: 1 1 260px;
    padding: 0.65rem 0.9rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    color: var(--ink-primary);
    font: inherit;
    font-size: 0.92rem;
  }

  .result-count {
    font-family: var(--font-mono);
    font-size: 0.78rem;
    color: var(--ink-muted);
  }

  .reset-btn {
    padding: 0.55rem 0.9rem;
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-sm);
    font-size: 0.8rem;
    font-weight: 600;
    color: var(--ink-primary);
    background-color: var(--bg-parchment);
  }

  .select-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(165px, 1fr));
    gap: 0.75rem;
  }

  .filter-field {
    display: flex;
    flex-direction: column;
    gap: 0.3rem;
  }

  .filter-field span {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
  }

  .filter-field select {
    padding: 0.5rem 0.65rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    color: var(--ink-primary);
    font: inherit;
    font-size: 0.85rem;
  }

  .empty-box {
    padding: 2rem;
    text-align: center;
    background-color: var(--bg-paper);
    border: 1px dashed var(--border-strong);
    color: var(--ink-secondary);
  }

  .ethnic-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1rem;
  }

  .ethnic-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.15rem;
    display: flex;
    flex-direction: column;
    gap: 0.45rem;
  }

  .ethnic-top {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
  }

  .ethnic-name {
    font-size: 1.25rem;
    color: var(--ink-primary);
  }

  .primary-inst {
    margin: 0;
    font-size: 0.9rem;
    font-weight: 600;
    color: var(--coffee);
  }

  .ethnic-note {
    margin: 0;
    font-size: 0.84rem;
    color: var(--ink-secondary);
    flex: 1;
  }

  .facet-tags {
    display: flex;
    flex-wrap: wrap;
    gap: 0.35rem;
    margin-top: 0.35rem;
  }

  .facet-tags span {
    font-family: var(--font-mono);
    font-size: 0.66rem;
    padding: 0.15rem 0.45rem;
    background-color: var(--bg-parchment);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    color: var(--ink-muted);
  }

  .ethnic-actions {
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 0.5rem;
    margin-top: 0.6rem;
    padding-top: 0.65rem;
    border-top: 1px solid var(--border-hairline);
  }

  .listen-btn {
    font-size: 0.78rem;
    font-weight: 600;
    padding: 0.35rem 0.7rem;
    background-color: var(--coffee);
    color: var(--cream);
    border-radius: var(--radius-sm);
  }

  .inspect-link {
    font-family: var(--font-mono);
    font-size: 0.74rem;
    font-weight: 600;
    color: var(--ink-primary);
    text-decoration: underline;
    text-underline-offset: 3px;
  }

  .expand-row {
    margin-top: 1.25rem;
    text-align: center;
  }

  .expand-btn {
    padding: 0.7rem 1.4rem;
    border: 1px solid var(--border-strong);
    background-color: var(--bg-paper);
    color: var(--ink-primary);
    font-weight: 600;
    font-size: 0.9rem;
    border-radius: var(--radius-sm);
  }

  /* 3D / 360 Inspector */
  .inspector-box {
    margin-top: 3rem;
    background-color: var(--bg-paper);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-md);
    padding: clamp(1.25rem, 3vw, 2rem);
  }

  .inspector-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-end;
    gap: 1rem;
    margin-bottom: 1.5rem;
  }

  .inspector-title {
    font-size: clamp(1.4rem, 2.4vw, 1.9rem);
    margin-top: 0.35rem;
  }

  .inspector-tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 0.4rem;
  }

  .mini-tab {
    padding: 0.4rem 0.75rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    font-size: 0.8rem;
    font-weight: 500;
    color: var(--ink-secondary);
    background-color: var(--bg-parchment);
  }

  .mini-tab.active {
    background-color: var(--coffee);
    border-color: var(--coffee);
    color: var(--cream);
  }

  .model-select {
    padding: 0.4rem 0.65rem;
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    color: var(--ink-primary);
    font: inherit;
    font-size: 0.8rem;
    font-weight: 600;
  }

  .glb-viewer {
    width: 100%;
    height: 310px;
    display: block;
    background-color: transparent;
  }

  .glb-loading {
    height: 310px;
    display: flex;
    align-items: center;
    justify-content: center;
    font-family: var(--font-mono);
    font-size: 0.82rem;
    color: var(--ash);
  }

  .inspector-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.5rem;
  }

  .stage-viewport {
    position: relative;
    background-color: var(--coffee);
    border-radius: var(--radius-md);
    padding: 1.25rem;
    overflow: hidden;
    min-height: 270px;
    display: flex;
    flex-direction: column;
    justify-content: center;
  }

  .stage-model {
    position: relative;
    transition: transform 0.12s ease-out;
  }

  .stage-svg {
    width: 100%;
    height: auto;
  }

  .hotspot {
    position: absolute;
    transform: translate(-50%, -50%);
    width: 28px;
    height: 28px;
    border-radius: 50%;
    background-color: var(--cream);
    color: var(--ink);
    border: 2px solid var(--tangerine);
    font-family: var(--font-mono);
    font-size: 0.75rem;
    font-weight: 700;
    display: flex;
    align-items: center;
    justify-content: center;
  }

  .hotspot.active {
    background-color: var(--tangerine);
    color: var(--ink);
    transform: translate(-50%, -50%) scale(1.18);
  }

  .stage-hud {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-top: 0.75rem;
    font-family: var(--font-mono);
    font-size: 0.68rem;
    color: var(--ash);
  }

  .stage-controls {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 1rem;
    margin-top: 0.9rem;
  }

  .stage-controls label {
    display: flex;
    flex-direction: column;
    gap: 0.35rem;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--ink-muted);
  }

  .stage-controls input {
    accent-color: var(--coffee);
  }

  .detail-col {
    display: flex;
    flex-direction: column;
    gap: 1rem;
  }

  .hotspot-card {
    background-color: var(--bg-parchment);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    padding: 1.15rem;
  }

  .hs-tag {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
  }

  .hotspot-card h4 {
    font-size: 1.25rem;
    margin-top: 0.35rem;
  }

  .hotspot-card p {
    margin: 0.5rem 0 0.85rem;
    font-size: 0.9rem;
    color: var(--ink-secondary);
  }

  .part-sound-btn {
    padding: 0.5rem 0.9rem;
    background-color: var(--coffee);
    color: var(--cream);
    border-radius: var(--radius-sm);
    font-size: 0.82rem;
    font-weight: 600;
  }

  .layers-box {
    border-top: 1px solid var(--border-hairline);
    padding-top: 1rem;
  }

  .layers-title {
    margin: 0 0 0.7rem;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
  }

  .layers-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 0.55rem;
  }

  .layer-btn {
    text-align: left;
    padding: 0.65rem 0.85rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 0.5rem;
  }

  .layer-btn:hover {
    border-color: var(--ink-primary);
  }

  .layer-btn strong {
    font-size: 0.84rem;
    color: var(--ink-primary);
  }

  .layer-btn span {
    font-size: 0.78rem;
    color: var(--ink-muted);
  }

  .layer-status {
    margin: 0.65rem 0 0;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    color: var(--coffee);
  }

  @media (min-width: 640px) {
    .ethnic-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (min-width: 1024px) {
    .section-header {
      grid-template-columns: 1fr 1.05fr;
      gap: 2.5rem;
    }

    .ethnic-grid {
      grid-template-columns: repeat(3, 1fr);
    }

    .inspector-grid {
      grid-template-columns: 1.15fr 1fr;
    }
  }
</style>
