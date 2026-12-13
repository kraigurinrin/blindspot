<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import {
    ETHNIC_54_LIST,
    REGION_META,
    type RegionId
  } from '$lib/data/ethnic54';
  import {
    VIETNAM_PROVINCES,
    type VietnamProvinceShape,
    type WoodTone
  } from '$lib/data/vietnamMap';
  import { playInstrumentPhrase } from '$lib/audio/synth';
  import { passport, recordRegionVisit } from '$lib/stores/passport';

  let selectedRegion = $state<RegionId>('tay-nguyen');
  let selectedProvince = $state<VietnamProvinceShape | null>(null);
  let hoveredProvince = $state<VietnamProvinceShape | null>(null);

  let regionInfo = $derived(REGION_META[selectedRegion]);
  let regionGroups = $derived(ETHNIC_54_LIST.filter((e) => e.regionId === selectedRegion));

  function selectRegion(id: RegionId, province?: VietnamProvinceShape) {
    selectedRegion = id;
    selectedProvince = province ?? null;
    recordRegionVisit(id);
    playInstrumentPhrase(REGION_META[id].synthKey, { layer: 'solo' });
  }

  function tonePattern(tone: WoodTone): string {
    return `url(#wood-${tone})`;
  }

  function labelColor(tone: WoodTone): string {
    return tone === 'walnut' || tone === 'rosewood' ? '#FBF5E7' : '#261708';
  }
</script>

<section id="sound-map" class="section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow">
          {$locale === 'vi' ? 'Bản đồ Âm thanh Việt Nam' : 'Interactive Vietnam Sound Map'}
        </p>
        <h2 class="serif-heading section-title">
          {$locale === 'vi'
            ? 'Chạm vào từng tỉnh & vùng miền để nghe thanh âm bản địa'
            : 'Click Any Province or Region to Hear Its Native Soundscape'}
        </h2>
      </div>
      <p class="section-lead">
        {$locale === 'vi'
          ? 'Bản đồ ghép gỗ địa lý 63 tỉnh thành liên kết 8 vùng âm thanh Việt Nam. Bấm vào bất kỳ tỉnh nào để nghe nhạc cụ bản địa và đóng dấu Hộ chiếu Văn hóa.'
          : 'A wooden-mosaic geographic map of Vietnam linking all provinces to 8 acoustic regions. Click any province to play its native soundscape and stamp your Cultural Passport.'}
      </p>
    </div>

    <div class="map-layout">
      <div class="map-canvas-card">
        <div class="map-stage">
          <svg
            viewBox="0 0 600 600"
            class="vietnam-svg"
            role="img"
            aria-label={$locale === 'vi' ? 'Bản đồ ghép gỗ Việt Nam tương tác' : 'Interactive wooden mosaic map of Vietnam'}
          >
            <defs>
              <!-- 3D wooden wall elevation shadows -->
              <filter id="wood-shadow" x="-10%" y="-10%" width="125%" height="125%">
                <feDropShadow dx="2.5" dy="4" stdDeviation="3.2" flood-color="#2A1908" flood-opacity="0.28" />
              </filter>
              <filter id="piece-lift" x="-15%" y="-15%" width="130%" height="130%">
                <feDropShadow dx="1" dy="2.5" stdDeviation="2.2" flood-color="#000000" flood-opacity="0.38" />
              </filter>

              <!-- 4 Authentic Wood Veneer Patterns -->
              <pattern id="wood-walnut" width="44" height="14" patternUnits="userSpaceOnUse" patternTransform="rotate(-12)">
                <rect width="44" height="14" fill="#4E2F1A" />
                <path d="M0 3 Q22 1 44 3 M0 8 Q22 10 44 8 M0 12 Q22 11 44 12" stroke="#3B2110" stroke-width="1" fill="none" opacity="0.7" />
                <path d="M0 5 Q22 6 44 5" stroke="#684126" stroke-width="0.7" fill="none" opacity="0.45" />
              </pattern>

              <pattern id="wood-rosewood" width="44" height="14" patternUnits="userSpaceOnUse" patternTransform="rotate(8)">
                <rect width="44" height="14" fill="#8B4724" />
                <path d="M0 3 Q22 5 44 3 M0 9 Q22 7 44 9 M0 13 Q22 14 44 13" stroke="#6E3416" stroke-width="1" fill="none" opacity="0.6" />
                <path d="M0 6 Q22 4 44 6" stroke="#A65E36" stroke-width="0.7" fill="none" opacity="0.45" />
              </pattern>

              <pattern id="wood-oak" width="44" height="14" patternUnits="userSpaceOnUse" patternTransform="rotate(-6)">
                <rect width="44" height="14" fill="#BC9B72" />
                <path d="M0 3 Q22 2 44 3 M0 8 Q22 10 44 8 M0 12 Q22 11 44 12" stroke="#9F7E55" stroke-width="0.9" fill="none" opacity="0.55" />
                <path d="M0 5 Q22 6 44 5" stroke="#D1B48E" stroke-width="0.7" fill="none" opacity="0.5" />
              </pattern>

              <pattern id="wood-birch" width="44" height="14" patternUnits="userSpaceOnUse" patternTransform="rotate(5)">
                <rect width="44" height="14" fill="#CFCBC4" />
                <path d="M0 4 Q22 2 44 4 M0 10 Q22 12 44 10" stroke="#B7B2AA" stroke-width="0.85" fill="none" opacity="0.55" />
                <path d="M0 7 Q22 6 44 7" stroke="#E0DDD7" stroke-width="0.7" fill="none" opacity="0.5" />
              </pattern>
            </defs>

            <!-- Soft warm gallery cream backdrop -->
            <rect width="600" height="600" fill="#FBF5E7" />

            <!-- Wooden Compass Rose (Middle Left) -->
            <g transform="translate(88, 250)" filter="url(#wood-shadow)" aria-hidden="true">
              <circle cx="0" cy="0" r="29" fill="none" stroke="#8B4724" stroke-width="3.5" />
              <circle cx="0" cy="0" r="24" fill="none" stroke="#BC9B72" stroke-width="1.2" />
              <!-- Minor diagonal rays -->
              <polygon points="0,-24 5,-5 24,0 5,5 0,24 -5,5 -24,0 -5,-5" fill="#BC9B72" stroke="#4E2F1A" stroke-width="0.8" transform="rotate(45)" />
              <!-- Cardinal wood star -->
              <polygon points="0,-40 7,-7 0,0" fill="#8B4724" />
              <polygon points="0,-40 -7,-7 0,0" fill="#BC9B72" />
              <polygon points="40,0 7,7 0,0" fill="#8B4724" />
              <polygon points="40,0 7,-7 0,0" fill="#BC9B72" />
              <polygon points="0,40 -7,7 0,0" fill="#8B4724" />
              <polygon points="0,40 7,7 0,0" fill="#BC9B72" />
              <polygon points="-40,0 -7,-7 0,0" fill="#8B4724" />
              <polygon points="-40,0 -7,7 0,0" fill="#BC9B72" />
              <circle cx="0" cy="0" r="4.5" fill="#4E2F1A" stroke="#FBF5E7" stroke-width="1" />
              <text x="0" y="-46" text-anchor="middle" font-size="14" font-weight="700" fill="#4E2F1A" font-family="Space Grotesk, sans-serif">N</text>
              <text x="0" y="56" text-anchor="middle" font-size="14" font-weight="700" fill="#4E2F1A" font-family="Space Grotesk, sans-serif">S</text>
              <text x="50" y="5" text-anchor="middle" font-size="14" font-weight="700" fill="#4E2F1A" font-family="Space Grotesk, sans-serif">E</text>
              <text x="-50" y="5" text-anchor="middle" font-size="14" font-weight="700" fill="#4E2F1A" font-family="Space Grotesk, sans-serif">W</text>
            </g>

            <!-- Flag & Embossed Wooden VIỆT NAM Title (Upper Right) -->
            <g transform="translate(465, 76)" filter="url(#wood-shadow)" aria-hidden="true">
              <rect x="-24" y="-16" width="48" height="31" rx="1.5" fill="#C91D29" stroke="#6E1218" stroke-width="0.8" />
              <polygon
                points="0,-9 2.6,-2 10,-2 4,2.2 6.3,9.2 0,5 -6.3,9.2 -4,2.2 -10,-2 -2.6,-2"
                fill="#E8C97A"
              />
              <text
                x="0"
                y="54"
                text-anchor="middle"
                font-family="Space Grotesk, sans-serif"
                font-size="34"
                font-weight="700"
                letter-spacing="2"
                fill="#B58955"
                stroke="#4E2F1A"
                stroke-width="1"
              >
                VIỆT NAM
              </text>
            </g>

            <!-- Wooden Mosaic Provinces of Vietnam -->
            <g filter="url(#wood-shadow)">
              {#each VIETNAM_PROVINCES as prov (prov.id)}
                {@const inSelectedRegion = prov.regionId === selectedRegion}
                {@const isHovered = hoveredProvince?.id === prov.id}
                {@const isPicked = selectedProvince?.id === prov.id}
                <path
                  d={prov.d}
                  fill={tonePattern(prov.tone)}
                  stroke={isPicked || isHovered ? '#FF7B02' : inSelectedRegion ? '#3D2800' : '#4E2F1A'}
                  stroke-width={isPicked || isHovered ? 2.1 : inSelectedRegion ? 1.05 : 0.65}
                  stroke-linejoin="round"
                  opacity={inSelectedRegion || isHovered ? 1 : 0.78}
                  class="province-piece"
                  class:active-piece={inSelectedRegion}
                  role="button"
                  tabindex="0"
                  aria-label={`${prov.fullName} — ${$locale === 'vi' ? REGION_META[prov.regionId].vi : REGION_META[prov.regionId].en}`}
                  onmouseenter={() => (hoveredProvince = prov)}
                  onmouseleave={() => {
                    if (hoveredProvince?.id === prov.id) hoveredProvince = null;
                  }}
                  onclick={() => selectRegion(prov.regionId, prov)}
                  onkeydown={(e) => (e.key === 'Enter' || e.key === ' ') && selectRegion(prov.regionId, prov)}
                />
              {/each}
            </g>

            <!-- Crisp Province Labels on Key Wooden Pieces -->
            <g pointer-events="none">
              {#each VIETNAM_PROVINCES.filter((p) => p.showLabel) as prov (prov.id)}
                <text
                  x={prov.cx}
                  y={prov.cy}
                  text-anchor="middle"
                  dominant-baseline="middle"
                  font-family="Inter, sans-serif"
                  font-size="6.4"
                  font-weight="700"
                  fill={labelColor(prov.tone)}
                  opacity={prov.regionId === selectedRegion ? 1 : 0.84}
                >
                  {prov.name}
                </text>
              {/each}
            </g>

            <!-- Hoàng Sa Wooden Island Cluster -->
            <g transform="translate(462, 266)" filter="url(#wood-shadow)">
              <text
                x="0"
                y="-24"
                text-anchor="middle"
                font-family="Space Grotesk, sans-serif"
                font-size="13"
                font-weight="700"
                fill="#4E2F1A"
                stroke="#FBF5E7"
                stroke-width="2.5"
                paint-order="stroke"
              >
                Hoàng Sa
              </text>
              <path
                d="M-16,-6 C-12,-14 -4,-14 0,-8 C4,-15 16,-14 18,-6 C22,0 16,10 10,8 C6,15 -6,16 -10,10 C-18,12 -22,2 -16,-6 Z M-6,14 C-2,12 4,14 2,20 C-2,22 -8,18 -6,14 Z"
                fill="url(#wood-rosewood)"
                stroke="#3D2800"
                stroke-width="1.2"
              />
            </g>

            <!-- Biển Đông Tilted Wooden-Silver Plaque -->
            <g transform="translate(486, 368) rotate(-42)" filter="url(#wood-shadow)" aria-hidden="true">
              <rect x="-44" y="-12" width="88" height="22" rx="3" fill="#CFCBC4" stroke="#4E2F1A" stroke-width="1.1" />
              <text
                x="0"
                y="3"
                text-anchor="middle"
                font-family="Space Grotesk, sans-serif"
                font-size="13"
                font-weight="700"
                fill="#2B1C0E"
              >
                Biển Đông
              </text>
            </g>

            <!-- Trường Sa Wooden Island Cluster -->
            <g transform="translate(524, 468)" filter="url(#wood-shadow)">
              <text
                x="0"
                y="-34"
                text-anchor="middle"
                font-family="Space Grotesk, sans-serif"
                font-size="13"
                font-weight="700"
                fill="#4E2F1A"
                stroke="#FBF5E7"
                stroke-width="2.5"
                paint-order="stroke"
              >
                Trường Sa
              </text>
              <path
                d="M-6,-20 C4,-24 14,-16 12,-6 C20,-4 24,6 16,14 C10,18 6,12 2,16 C0,24 -12,26 -18,18 C-24,10 -14,4 -10,0 C-18,-6 -14,-16 -6,-20 Z M18,18 C22,16 26,22 22,26 C18,28 14,22 18,18 Z"
                fill="url(#wood-rosewood)"
                stroke="#3D2800"
                stroke-width="1.2"
              />
            </g>
          </svg>

          <!-- Floating Hover / Active Province Readout -->
          <div class="map-readout">
            {#if hoveredProvince}
              <strong>{hoveredProvince.fullName}</strong>
              <span>· {$locale === 'vi' ? REGION_META[hoveredProvince.regionId].vi : REGION_META[hoveredProvince.regionId].en}</span>
            {:else if selectedProvince}
              <strong>{selectedProvince.fullName}</strong>
              <span>· {$locale === 'vi' ? regionInfo.vi : regionInfo.en}</span>
            {:else}
              <strong>{$locale === 'vi' ? regionInfo.vi : regionInfo.en}</strong>
              <span>· {$locale === 'vi' ? 'Bấm trực tiếp vào tỉnh trên bản đồ gỗ' : 'Click any wooden province piece'}</span>
            {/if}
          </div>
        </div>

        <div class="region-pills">
          {#each Object.entries(REGION_META) as [id, meta]}
            {@const regId = id as RegionId}
            {@const visited = $passport.visitedRegions.includes(regId)}
            <button
              type="button"
              class="region-pill"
              class:active={selectedRegion === regId}
              onclick={() => selectRegion(regId)}
            >
              {#if visited}✓ {/if}{$locale === 'vi' ? meta.vi : meta.en}
            </button>
          {/each}
        </div>
      </div>

      <div class="region-detail-card">
        <div class="detail-top">
          <div>
            <span class="detail-tag">
              {regionGroups.length} {$locale === 'vi' ? 'dân tộc phân bố chính' : 'ethnic communities'}
              {#if selectedProvince}
                · {selectedProvince.fullName}
              {/if}
            </span>
            <h3 class="serif-heading detail-title">
              {$locale === 'vi' ? regionInfo.vi : regionInfo.en}
            </h3>
          </div>
          <button
            type="button"
            class="play-region-btn"
            onclick={() => selectRegion(selectedRegion, selectedProvince ?? undefined)}
          >
            ▶ {$locale === 'vi' ? 'Phát âm thanh vùng' : 'Play Regional Sound'}
          </button>
        </div>

        <p class="provinces-line">
          <strong>{$locale === 'vi' ? 'Tỉnh / Thành phố:' : 'Provinces:'}</strong> {regionInfo.provinces}
        </p>
        <p class="soundscape-line">
          <strong>{$locale === 'vi' ? 'Âm cảnh đặc trưng:' : 'Signature Soundscape:'}</strong> {regionInfo.soundscape}
        </p>

        <div class="region-list">
          {#each regionGroups as g (g.id)}
            <div class="region-row">
              <div>
                <strong>{g.name}</strong>
                <span class="row-inst">{g.primaryInstrument}</span>
              </div>
              <p>{g.nativeNote}</p>
            </div>
          {/each}
        </div>
      </div>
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
    font-size: clamp(1.85rem, 3.2vw, 2.7rem);
    line-height: 1.04;
    margin-top: 0.45rem;
  }

  .section-lead {
    margin: 0;
    color: var(--ink-secondary);
    max-width: 54ch;
    font-size: 0.95rem;
  }

  .map-layout {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.5rem;
    align-items: start;
  }

  .map-canvas-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-md);
    padding: 1.25rem;
    box-shadow: var(--shadow-placard);
  }

  .map-stage {
    position: relative;
    background-color: var(--cream);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    overflow: hidden;
  }

  .vietnam-svg {
    width: 100%;
    height: auto;
    max-height: 580px;
    margin-inline: auto;
  }

  .province-piece {
    cursor: pointer;
    transition: opacity 0.16s ease, stroke 0.16s ease, filter 0.16s ease;
  }

  .province-piece:hover {
    filter: brightness(1.08);
  }

  .map-readout {
    position: absolute;
    left: 0.85rem;
    bottom: 0.85rem;
    padding: 0.4rem 0.75rem;
    background-color: var(--bg-paper-translucent);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-sm);
    font-size: 0.78rem;
    color: var(--ink-primary);
    display: inline-flex;
    align-items: center;
    gap: 0.35rem;
    pointer-events: none;
  }

  .map-readout span {
    color: var(--ink-muted);
    font-family: var(--font-mono);
    font-size: 0.72rem;
  }

  .region-pills {
    display: flex;
    flex-wrap: wrap;
    gap: 0.45rem;
    margin-top: 1rem;
    padding-top: 1rem;
    border-top: 1px solid var(--border-hairline);
  }

  .region-pill {
    font-size: 0.78rem;
    font-weight: 500;
    padding: 0.35rem 0.7rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-parchment);
    color: var(--ink-secondary);
  }

  .region-pill.active {
    background-color: var(--coffee);
    border-color: var(--coffee);
    color: var(--cream);
  }

  .region-detail-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.5rem;
  }

  .detail-top {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-start;
    gap: 0.75rem;
    padding-bottom: 1rem;
    border-bottom: 1px solid var(--border-hairline);
  }

  .detail-tag {
    font-family: var(--font-mono);
    font-size: 0.72rem;
    text-transform: uppercase;
    color: var(--ink-muted);
  }

  .detail-title {
    font-size: 1.85rem;
    margin-top: 0.25rem;
  }

  .play-region-btn {
    padding: 0.6rem 1rem;
    background-color: var(--coffee);
    color: var(--cream);
    border-radius: var(--radius-sm);
    font-size: 0.84rem;
    font-weight: 600;
  }

  .provinces-line,
  .soundscape-line {
    margin: 0.8rem 0 0;
    font-size: 0.9rem;
    color: var(--ink-secondary);
  }

  .region-list {
    margin-top: 1.25rem;
    display: flex;
    flex-direction: column;
    gap: 0.75rem;
    max-height: 460px;
    overflow-y: auto;
    padding-right: 0.25rem;
  }

  .region-row {
    padding: 0.75rem 0.9rem;
    background-color: var(--bg-parchment);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
  }

  .region-row > div {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 0.5rem;
    margin-bottom: 0.3rem;
  }

  .region-row strong {
    font-family: var(--font-display);
    color: var(--ink-primary);
  }

  .row-inst {
    font-family: var(--font-mono);
    font-size: 0.75rem;
    color: var(--coffee);
  }

  .region-row p {
    margin: 0;
    font-size: 0.82rem;
    color: var(--ink-secondary);
  }

  @media (min-width: 960px) {
    .section-header {
      grid-template-columns: 1fr 1fr;
      gap: 2.5rem;
    }

    .map-layout {
      grid-template-columns: 1.15fr 0.95fr;
    }
  }
</style>
