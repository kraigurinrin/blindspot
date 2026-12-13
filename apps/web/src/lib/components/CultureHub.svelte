<script lang="ts">
  import { locale } from '$lib/i18n/store';
  import { t } from '$lib/i18n/types';
  import {
    SOUNDSCAPE_TRACKS,
    MICRO_STORIES,
    ARTISAN_PORTRAITS,
    CREATOR_PACKS,
    type SoundscapeTrack,
    type CreatorSamplePack
  } from '$lib/data/platform';
  import { REGION_META } from '$lib/data/ethnic54';
  import {
    exportBeatToWav,
    playAssetOrSynth,
    playInstrumentPhrase,
    stopActiveAudio
  } from '$lib/audio/synth';
  import {
    passport,
    recordInstrumentInteraction,
    recordRegionVisit,
    togglePlaylistTrack
  } from '$lib/stores/passport';

  let activeTab = $state<'soundscape' | 'stories' | 'creator'>('soundscape');
  let activeTrackId = $state(SOUNDSCAPE_TRACKS[0].id);
  let remixMode = $state<'traditional' | 'modern'>('traditional');
  let playingWave = $state(false);
  let playerNote = $state('');
  let downloadingPackId = $state<string | null>(null);

  let activeTrack = $derived(
    SOUNDSCAPE_TRACKS.find((tr) => tr.id === activeTrackId) ?? SOUNDSCAPE_TRACKS[0]
  );

  let playlistTracks = $derived(
    SOUNDSCAPE_TRACKS.filter((tr) => $passport.playlistIds.includes(tr.id))
  );

  const WAVE_BARS = [
    24, 42, 68, 52, 84, 74, 46, 92, 62, 54, 78, 88, 44, 60, 96, 70,
    48, 82, 64, 56, 90, 76, 40, 66, 86, 58, 72, 94, 50, 62, 44, 30
  ];

  async function playTrack(track: SoundscapeTrack) {
    activeTrackId = track.id;
    playingWave = true;
    recordRegionVisit(track.regionId);
    recordInstrumentInteraction(track.synthInstrument);

    const url = remixMode === 'traditional' ? track.traditionalAssetUrl : track.modernRemixAssetUrl;
    const mode = await playAssetOrSynth(
      url,
      () =>
        playInstrumentPhrase(track.synthInstrument, {
          modernBeat: remixMode === 'modern',
          bpm: track.bpm,
          layer: 'solo'
        }),
      {
        sampleId: track.id,
        modernBeat: remixMode === 'modern',
        bpm: track.bpm,
        onEnded: () => {
          playingWave = false;
          if (activeTrackId === track.id) {
            playerNote = '';
          }
        }
      }
    );
    if (mode === 'cancelled') return;
    playerNote =
      mode === 'asset'
        ? $locale === 'vi'
          ? `Đang phát bản thu thật (${remixMode === 'traditional' ? 'Bản gốc Truyền thống' : 'Bản gốc + Nhịp phối Hiện đại'}) · ${track.bpm} BPM`
          : `Playing real recording (${remixMode === 'traditional' ? 'Traditional Original' : 'Original + Modern Beat'}) · ${track.bpm} BPM`
        : $locale === 'vi'
          ? `Đang phát (${remixMode === 'traditional' ? 'Bản gốc Truyền thống' : 'Bản phối Hiện đại'}) · ${track.bpm} BPM`
          : `Playing (${remixMode === 'traditional' ? 'Traditional Original' : 'Modern Remix'}) · ${track.bpm} BPM`;
  }

  function stopTrack() {
    stopActiveAudio();
    playingWave = false;
    playerNote = '';
  }

  function previewCreatorPack(pack: CreatorSamplePack) {
    playInstrumentPhrase(pack.instrumentKey, { bpm: pack.bpm, modernBeat: true, layer: 'solo' });
    recordInstrumentInteraction(pack.instrumentKey);
  }

  async function downloadCreatorSample(pack: CreatorSamplePack) {
    downloadingPackId = pack.id;
    try {
      const blob = await exportBeatToWav(
        [
          {
            id: pack.id,
            label: pack.id,
            kind: 'instrument',
            instrument: pack.instrumentKey,
            notes: pack.previewNotes,
            steps: [true, false, true, false, false, true, false, false, true, false, true, false, false, true, true, false]
          }
        ],
        pack.bpm,
        2
      );
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `${pack.id}-${pack.bpm}bpm.wav`;
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
    } finally {
      downloadingPackId = null;
    }
  }
</script>

<section id="culture" class="section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow">
          {$locale === 'vi'
            ? 'Di sản Diễn xướng · Câu chuyện Nghệ nhân · Kho Creator Pack'
            : 'Soundscapes · Cultural Storytelling · Open Creator Packs'}
        </p>
        <h2 class="serif-heading section-title">
          {$locale === 'vi'
            ? 'Âm thanh Đời sống, Góc nhìn Trẻ & Tài nguyên Sáng tạo'
            : 'Living Soundscapes, Artisan Stories & Open Samples'}
        </h2>
      </div>

      <div class="hub-tabs" role="tablist">
        <button type="button" role="tab" class="hub-tab" class:active={activeTab === 'soundscape'} aria-selected={activeTab === 'soundscape'} onclick={() => (activeTab = 'soundscape')}>
          {$locale === 'vi' ? '01 · Soundscape & Audio Player' : '01 · Soundscapes & Player'}
        </button>
        <button type="button" role="tab" class="hub-tab" class:active={activeTab === 'stories'} aria-selected={activeTab === 'stories'} onclick={() => (activeTab = 'stories')}>
          {$locale === 'vi' ? '02 · Câu chuyện & Nghệ nhân' : '02 · Stories & Artisans'}
        </button>
        <button type="button" role="tab" class="hub-tab" class:active={activeTab === 'creator'} aria-selected={activeTab === 'creator'} onclick={() => (activeTab = 'creator')}>
          {$locale === 'vi' ? '03 · Creator Pack (BPM / Key)' : '03 · Creator Sample Packs'}
        </button>
      </div>
    </div>

    {#if activeTab === 'soundscape'}
      <div class="player-layout">
        <!-- Dedicated Waveform Audio Player -->
        <div class="waveform-card">
          <div class="wf-head">
            <div>
              <span class="wf-kicker">
                {activeTrack.kind === 'heritage-art'
                  ? $locale === 'vi' ? 'NGHỆ THUẬT TRUYỀN THỐNG' : 'TRADITIONAL PERFORMING ART'
                  : $locale === 'vi' ? 'ÂM THANH ĐỜI SỐNG BẢN ĐỊA' : 'INDIGENOUS LIVING SOUNDSCAPE'}
                · {activeTrack.bpm} BPM · {activeTrack.keySig}
              </span>
              <h3 class="serif-heading wf-title">{t(activeTrack.title, $locale)}</h3>
            </div>

            <div class="mode-switch" role="group" aria-label="Arrangement mode">
              <button
                type="button"
                class="mode-btn"
                class:active={remixMode === 'traditional'}
                onclick={() => (remixMode = 'traditional')}
              >
                {$locale === 'vi' ? 'Bản gốc Truyền thống' : 'Traditional'}
              </button>
              <button
                type="button"
                class="mode-btn"
                class:active={remixMode === 'modern'}
                onclick={() => (remixMode = 'modern')}
              >
                {$locale === 'vi' ? 'Bản phối Hiện đại' : 'Modern Remix'}
              </button>
            </div>
          </div>

          <p class="wf-desc">{t(activeTrack.summary, $locale)}</p>

          <!-- Waveform Canvas Bars -->
          <div class="waveform-viz" class:playing={playingWave} aria-hidden="true">
            {#each WAVE_BARS as h, i}
              <span class="wf-bar" style="height: {h}%; animation-delay: {i * 35}ms;"></span>
            {/each}
          </div>

          <div class="wf-actions">
            <button type="button" class="wf-play-btn" onclick={() => playTrack(activeTrack)}>
              ▶ {$locale === 'vi' ? 'Phát bản thu thật' : 'Play Real Recording'}
            </button>
            {#if playingWave}
              <button type="button" class="wf-save-btn" onclick={stopTrack}>
                ■ {$locale === 'vi' ? 'Dừng' : 'Stop'}
              </button>
            {/if}
            <button
              type="button"
              class="wf-save-btn"
              onclick={() => togglePlaylistTrack(activeTrack.id)}
            >
              {$passport.playlistIds.includes(activeTrack.id)
                ? $locale === 'vi' ? '✓ Đã lưu vào Playlist' : '✓ In My Playlist'
                : $locale === 'vi' ? '+ Lưu vào Playlist cá nhân' : '+ Add to My Playlist'}
            </button>
          </div>

          {#if playerNote}
            <p class="wf-status">{playerNote}</p>
          {/if}

          {#if activeTrack.archaicGlossary?.length}
            <div class="glossary-box">
              <p class="glossary-title">
                {$locale === 'vi' ? 'Giải nghĩa từ cổ & thuật ngữ diễn xướng' : 'Archaic Terms & Cultural Glossary'}
              </p>
              <div class="glossary-list">
                {#each activeTrack.archaicGlossary as item}
                  <div class="glossary-item">
                    <strong>{item.term}:</strong> {t(item.meaning, $locale)}
                  </div>
                {/each}
              </div>
            </div>
          {/if}
        </div>

        <!-- Track List + Personal Playlist -->
        <div class="tracks-col">
          <div class="track-list-card">
            <p class="col-heading">
              {$locale === 'vi' ? 'Tuyển tập Di sản & Âm cảnh (6 bản thu)' : 'Curated Heritage & Soundscape Tracks'}
            </p>
            {#each SOUNDSCAPE_TRACKS as tr (tr.id)}
              <button
                type="button"
                class="track-row"
                class:active={tr.id === activeTrackId}
                onclick={() => playTrack(tr)}
              >
                <div>
                  <strong>{t(tr.title, $locale)}</strong>
                  <span>{$locale === 'vi' ? REGION_META[tr.regionId].vi : REGION_META[tr.regionId].en} · {tr.keySig}</span>
                </div>
                <span class="track-play-icon">▶</span>
              </button>
            {/each}
          </div>

          <div class="playlist-card">
            <p class="col-heading">
              {$locale === 'vi'
                ? `Playlist cá nhân — Tập trung học bài (${playlistTracks.length})`
                : `Personal Focus Playlist (${playlistTracks.length})`}
            </p>
            {#if playlistTracks.length === 0}
              <p class="playlist-empty">
                {$locale === 'vi' ? 'Chưa có bài nào. Bấm "+ Lưu vào Playlist cá nhân" để thêm.' : 'Empty playlist. Save any track above.'}
              </p>
            {:else}
              <ul class="playlist-items">
                {#each playlistTracks as pt (pt.id)}
                  <li>
                    <button type="button" onclick={() => playTrack(pt)}>▶ {t(pt.title, $locale)}</button>
                    <button type="button" class="rm-btn" onclick={() => togglePlaylistTrack(pt.id)}>×</button>
                  </li>
                {/each}
              </ul>
            {/if}
          </div>
        </div>
      </div>
    {:else if activeTab === 'stories'}
      <div class="stories-wrap">
        <h3 class="sub-block-title">
          {$locale === 'vi' ? 'Góc nhìn trẻ (Micro-content 60–90s)' : 'Youth Micro-Content (60–90s Decodes)'}
        </h3>
        <div class="three-grid">
          {#each MICRO_STORIES as st (st.id)}
            <article class="story-card">
              <span class="story-tag">{t(st.tag, $locale)}</span>
              <h4 class="serif-heading story-title">{t(st.title, $locale)}</h4>
              <p class="story-hook">{t(st.hook, $locale)}</p>
              <p class="story-takeaway">{t(st.takeaway, $locale)}</p>
              <button
                type="button"
                class="story-play-btn"
                onclick={() => playInstrumentPhrase(st.relatedInstrument, { layer: 'technique' })}
              >
                ▶ {$locale === 'vi' ? 'Nghe minh họa âm học' : 'Hear Acoustic Demo'}
              </button>
            </article>
          {/each}
        </div>

        <h3 class="sub-block-title artisan-heading">
          {$locale === 'vi' ? 'Chân dung Nghệ nhân & Làng nghề Giữ lửa' : 'Artisan Portraits & Craft Villages'}
        </h3>
        <div class="three-grid">
          {#each ARTISAN_PORTRAITS as art (art.id)}
            <article class="artisan-card">
              <span class="artisan-loc">{art.location}</span>
              <h4 class="serif-heading artisan-name">{art.name}</h4>
              <p class="artisan-craft">{t(art.craft, $locale)}</p>
              <blockquote class="artisan-quote">{t(art.quote, $locale)}</blockquote>
              <p class="artisan-story">{t(art.story, $locale)}</p>
            </article>
          {/each}
        </div>
      </div>
    {:else}
      <div class="creator-grid">
        {#each CREATOR_PACKS as pack (pack.id)}
          <article class="pack-card">
            <div class="pack-top">
              <span class="pack-meta">{pack.bpm} BPM · {pack.musicalKey}</span>
              <span class="pack-license">{pack.license}</span>
            </div>
            <h3 class="serif-heading pack-title">{t(pack.title, $locale)}</h3>
            <p class="pack-spec">{pack.stemsCount} stems · {pack.format}</p>
            <div class="pack-tags">
              {#each pack.tags as tg}
                <span>{tg}</span>
              {/each}
            </div>
            <div class="pack-actions">
              <button type="button" class="pack-preview-btn" onclick={() => previewCreatorPack(pack)}>
                ▶ {$locale === 'vi' ? 'Nghe thử Loop' : 'Preview Loop'}
              </button>
              <button
                type="button"
                class="pack-dl-btn"
                disabled={downloadingPackId === pack.id}
                onclick={() => downloadCreatorSample(pack)}
              >
                {downloadingPackId === pack.id
                  ? '...'
                  : $locale === 'vi' ? '↓ Tải Sample WAV' : '↓ Download WAV'}
              </button>
            </div>
            <p class="pack-slot">Full ZIP drop-in slot: {pack.assetZipUrl}</p>
          </article>
        {/each}
      </div>
    {/if}
  </div>
</section>

<style>
  .section {
    padding-block: var(--section-py);
    border-bottom: 1px solid var(--border-hairline);
  }

  .section-header {
    display: flex;
    flex-direction: column;
    gap: 1.25rem;
    margin-bottom: 2rem;
  }

  .section-title {
    font-size: clamp(1.85rem, 3.2vw, 2.7rem);
    line-height: 1.04;
    margin-top: 0.45rem;
  }

  .hub-tabs {
    display: flex;
    flex-wrap: wrap;
    gap: 0.5rem;
  }

  .hub-tab {
    padding: 0.6rem 1rem;
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
    background-color: var(--bg-paper);
    color: var(--ink-secondary);
    font-family: var(--font-display);
    font-size: 0.88rem;
    font-weight: 500;
  }

  .hub-tab.active {
    background-color: var(--coffee);
    border-color: var(--coffee);
    color: var(--cream);
  }

  .player-layout {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.5rem;
    align-items: start;
  }

  .waveform-card {
    background-color: var(--coffee);
    color: var(--cream);
    border-radius: var(--radius-md);
    padding: clamp(1.35rem, 3vw, 2rem);
  }

  .wf-head {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-start;
    gap: 1rem;
  }

  .wf-kicker {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    color: var(--tangerine);
    letter-spacing: 0.06em;
  }

  .wf-title {
    font-size: clamp(1.45rem, 2.5vw, 2rem);
    color: var(--cream);
    margin-top: 0.3rem;
  }

  .mode-switch {
    display: inline-flex;
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-sm);
    overflow: hidden;
  }

  .mode-btn {
    padding: 0.42rem 0.75rem;
    font-size: 0.76rem;
    font-weight: 600;
    color: var(--ash);
  }

  .mode-btn.active {
    background-color: var(--tangerine);
    color: var(--ink);
  }

  .wf-desc {
    margin: 0.9rem 0 1.25rem;
    font-size: 0.92rem;
    color: var(--ash);
  }

  .waveform-viz {
    height: 76px;
    display: flex;
    align-items: flex-end;
    gap: 4px;
    padding: 0.75rem;
    background-color: rgba(0, 0, 0, 0.25);
    border-radius: var(--radius-sm);
  }

  .wf-bar {
    flex: 1;
    background-color: var(--tangerine);
    border-radius: 2px;
    opacity: 0.82;
    transition: height 0.2s ease;
  }

  .waveform-viz.playing .wf-bar {
    animation: pulseBar 0.7s ease-in-out infinite alternate;
  }

  @keyframes pulseBar {
    from { transform: scaleY(0.45); opacity: 0.65; }
    to { transform: scaleY(1); opacity: 1; }
  }

  .wf-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 0.75rem;
    margin-top: 1.15rem;
  }

  .wf-play-btn {
    padding: 0.65rem 1.25rem;
    background-color: var(--tangerine);
    color: var(--ink);
    font-weight: 700;
    font-size: 0.88rem;
    border-radius: var(--radius-sm);
  }

  .wf-save-btn {
    padding: 0.65rem 1rem;
    border: 1px solid var(--cream);
    color: var(--cream);
    font-weight: 600;
    font-size: 0.82rem;
    border-radius: var(--radius-sm);
  }

  .wf-status {
    margin: 0.8rem 0 0;
    font-family: var(--font-mono);
    font-size: 0.74rem;
    color: var(--ash);
  }

  .glossary-box {
    margin-top: 1.35rem;
    padding-top: 1rem;
    border-top: 1px solid var(--border-dark-hairline);
  }

  .glossary-title {
    margin: 0 0 0.6rem;
    font-family: var(--font-mono);
    font-size: 0.7rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--tangerine);
  }

  .glossary-list {
    display: flex;
    flex-direction: column;
    gap: 0.45rem;
    font-size: 0.85rem;
    color: var(--cream);
  }

  .tracks-col {
    display: flex;
    flex-direction: column;
    gap: 1rem;
  }

  .track-list-card,
  .playlist-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.15rem;
  }

  .col-heading {
    margin: 0 0 0.85rem;
    font-family: var(--font-mono);
    font-size: 0.72rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
  }

  .track-row {
    width: 100%;
    text-align: left;
    display: flex;
    justify-content: space-between;
    align-items: center;
    gap: 0.75rem;
    padding: 0.65rem 0.75rem;
    border-radius: var(--radius-sm);
    border: 1px solid transparent;
  }

  .track-row + .track-row {
    margin-top: 0.35rem;
  }

  .track-row:hover {
    background-color: var(--bg-parchment);
  }

  .track-row.active {
    background-color: var(--bg-linen);
    border-color: var(--coffee);
  }

  .track-row strong {
    display: block;
    font-size: 0.88rem;
    color: var(--ink-primary);
  }

  .track-row span {
    font-size: 0.75rem;
    color: var(--ink-muted);
  }

  .track-play-icon {
    color: var(--coffee);
    font-weight: 700;
  }

  .playlist-empty {
    margin: 0;
    font-size: 0.84rem;
    color: var(--ink-muted);
  }

  .playlist-items {
    list-style: none;
    padding: 0;
    margin: 0;
    display: flex;
    flex-direction: column;
    gap: 0.45rem;
  }

  .playlist-items li {
    display: flex;
    justify-content: space-between;
    align-items: center;
    font-size: 0.84rem;
    padding: 0.4rem 0.55rem;
    background-color: var(--bg-parchment);
    border-radius: var(--radius-sm);
  }

  .rm-btn {
    font-weight: 700;
    color: var(--ink-muted);
    padding: 0 0.35rem;
  }

  /* Storytelling & Artisans */
  .sub-block-title {
    font-family: var(--font-mono);
    font-size: 0.78rem;
    text-transform: uppercase;
    letter-spacing: 0.08em;
    color: var(--ink-muted);
    margin: 0 0 1rem;
  }

  .artisan-heading {
    margin-top: 2.25rem;
  }

  .three-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.25rem;
  }

  .story-card,
  .artisan-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-md);
    padding: 1.4rem;
    display: flex;
    flex-direction: column;
    gap: 0.55rem;
  }

  .story-tag,
  .artisan-loc {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    text-transform: uppercase;
    color: var(--ink-muted);
  }

  .story-title,
  .artisan-name {
    font-size: 1.28rem;
    line-height: 1.15;
    color: var(--ink-primary);
  }

  .story-hook,
  .story-takeaway,
  .artisan-story {
    margin: 0;
    font-size: 0.88rem;
    color: var(--ink-secondary);
  }

  .story-takeaway {
    padding-left: 0.75rem;
    border-left: 2px solid var(--coffee);
    color: var(--ink-primary);
    flex: 1;
  }

  .story-play-btn {
    align-self: flex-start;
    margin-top: 0.5rem;
    padding: 0.45rem 0.85rem;
    background-color: var(--coffee);
    color: var(--cream);
    font-size: 0.8rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
  }

  .artisan-craft {
    margin: 0;
    font-size: 0.82rem;
    font-weight: 600;
    color: var(--coffee);
  }

  .artisan-quote {
    margin: 0.35rem 0;
    padding: 0.65rem 0.85rem;
    background-color: var(--bg-linen);
    border-left: 3px solid var(--coffee);
    font-style: italic;
    font-size: 0.88rem;
    color: var(--ink-primary);
  }

  /* Creator Packs */
  .creator-grid {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1.25rem;
  }

  .pack-card {
    background-color: var(--bg-paper);
    border: 1px solid var(--border-strong);
    border-radius: var(--radius-md);
    padding: 1.4rem;
    display: flex;
    flex-direction: column;
    gap: 0.6rem;
  }

  .pack-top {
    display: flex;
    justify-content: space-between;
    flex-wrap: wrap;
    gap: 0.5rem;
    font-family: var(--font-mono);
    font-size: 0.72rem;
  }

  .pack-meta {
    color: var(--coffee);
    font-weight: 700;
  }

  .pack-license {
    color: var(--ink-muted);
  }

  .pack-title {
    font-size: 1.35rem;
  }

  .pack-spec {
    margin: 0;
    font-family: var(--font-mono);
    font-size: 0.76rem;
    color: var(--ink-secondary);
  }

  .pack-tags {
    display: flex;
    flex-wrap: wrap;
    gap: 0.4rem;
  }

  .pack-tags span {
    font-family: var(--font-mono);
    font-size: 0.68rem;
    padding: 0.18rem 0.5rem;
    background-color: var(--bg-parchment);
    border: 1px solid var(--border-hairline);
    border-radius: var(--radius-sm);
  }

  .pack-actions {
    display: flex;
    flex-wrap: wrap;
    gap: 0.65rem;
    margin-top: 0.45rem;
  }

  .pack-preview-btn {
    padding: 0.5rem 0.9rem;
    background-color: var(--coffee);
    color: var(--cream);
    font-size: 0.82rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
  }

  .pack-dl-btn {
    padding: 0.5rem 0.9rem;
    border: 1px solid var(--border-strong);
    background-color: var(--bg-parchment);
    color: var(--ink-primary);
    font-size: 0.82rem;
    font-weight: 600;
    border-radius: var(--radius-sm);
  }

  .pack-slot {
    margin: 0.25rem 0 0;
    font-family: var(--font-mono);
    font-size: 0.68rem;
    color: var(--ink-muted);
  }

  @media (min-width: 768px) {
    .three-grid {
      grid-template-columns: repeat(3, 1fr);
    }

    .creator-grid {
      grid-template-columns: repeat(2, 1fr);
    }
  }

  @media (min-width: 960px) {
    .player-layout {
      grid-template-columns: 1.25fr 0.95fr;
    }
  }
</style>
