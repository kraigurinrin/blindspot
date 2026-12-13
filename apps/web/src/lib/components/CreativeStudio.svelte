<script lang="ts">
  import { onDestroy, onMount } from 'svelte';
  import { locale } from '$lib/i18n/store';
  import {
    exportBeatToWav,
    getAudioContext,
    preloadAllSamples,
    triggerDrumHit,
    triggerInstrumentNote,
    type BeatmakerTrack
  } from '$lib/audio/synth';
  import type { SynthInstrumentKey } from '$lib/data/platform';
  import { recordInstrumentInteraction } from '$lib/stores/passport';

  type VirtualKey = 'dan-bau' | 'dan-tranh' | 'dan-trung' | 'cong-chieng';

  interface PadDef {
    keyChar: string;
    label: string;
    freqHz: number;
  }

  const VIRTUAL_PADS: Record<VirtualKey, PadDef[]> = {
    'dan-bau': [
      { keyChar: 'A', label: 'f₂ · D4', freqHz: 293.66 },
      { keyChar: 'S', label: 'f₃ · E4', freqHz: 329.63 },
      { keyChar: 'D', label: 'f₄ · G4', freqHz: 392.0 },
      { keyChar: 'F', label: 'f₅ · A4', freqHz: 440.0 },
      { keyChar: 'G', label: 'f₆ · C5', freqHz: 523.25 },
      { keyChar: 'H', label: 'f₇ · D5', freqHz: 587.33 },
      { keyChar: 'J', label: 'f₈ · E5', freqHz: 659.25 },
      { keyChar: 'K', label: 'f₉ · A5', freqHz: 880.0 }
    ],
    'dan-tranh': [
      { keyChar: 'A', label: 'Hò · D4', freqHz: 293.66 },
      { keyChar: 'S', label: 'Xự · E4', freqHz: 329.63 },
      { keyChar: 'D', label: 'Xang · G4', freqHz: 392.0 },
      { keyChar: 'F', label: 'Xê · A4', freqHz: 440.0 },
      { keyChar: 'G', label: 'Cống · B4', freqHz: 493.88 },
      { keyChar: 'H', label: 'Lưu · D5', freqHz: 587.33 },
      { keyChar: 'J', label: 'Ú · E5', freqHz: 659.25 },
      { keyChar: 'K', label: 'Xáng · G5', freqHz: 783.99 }
    ],
    'dan-trung': [
      { keyChar: 'A', label: 'Ống 1 · C4', freqHz: 261.63 },
      { keyChar: 'S', label: 'Ống 2 · D4', freqHz: 293.66 },
      { keyChar: 'D', label: 'Ống 3 · E4', freqHz: 329.63 },
      { keyChar: 'F', label: 'Ống 4 · G4', freqHz: 392.0 },
      { keyChar: 'G', label: 'Ống 5 · A4', freqHz: 440.0 },
      { keyChar: 'H', label: 'Ống 6 · C5', freqHz: 523.25 },
      { keyChar: 'J', label: 'Ống 7 · D5', freqHz: 587.33 },
      { keyChar: 'K', label: 'Ống 8 · E5', freqHz: 659.25 }
    ],
    'cong-chieng': [
      { keyChar: 'A', label: 'Cồng Mẹ', freqHz: 146.83 },
      { keyChar: 'S', label: 'Cồng Cha', freqHz: 164.81 },
      { keyChar: 'D', label: 'Chiêng 3', freqHz: 196.0 },
      { keyChar: 'F', label: 'Chiêng 4', freqHz: 220.0 },
      { keyChar: 'G', label: 'Chiêng 5', freqHz: 261.63 },
      { keyChar: 'H', label: 'Chiêng 6', freqHz: 293.66 }
    ]
  };

  let virtualInstrument = $state<VirtualKey>('dan-bau');
  let danBauBend = $state(0);
  let activeKey = $state<string | null>(null);
  let keyboardArmed = $state(false);

  function playPad(pad: PadDef) {
    const ctx = getAudioContext();
    if (!ctx) return;
    triggerInstrumentNote(ctx, virtualInstrument, pad.freqHz, ctx.currentTime + 0.005, {
      bendSemitones: virtualInstrument === 'dan-bau' ? danBauBend : 0
    });
    activeKey = pad.keyChar;
    recordInstrumentInteraction(virtualInstrument);
    setTimeout(() => {
      if (activeKey === pad.keyChar) activeKey = null;
    }, 180);
  }

  function handleKeyDown(e: KeyboardEvent) {
    if (!keyboardArmed) return;
    const tag = (e.target as HTMLElement | null)?.tagName;
    if (tag === 'INPUT' || tag === 'TEXTAREA' || tag === 'SELECT') return;
    const key = e.key.toUpperCase();
    const pad = VIRTUAL_PADS[virtualInstrument].find((p) => p.keyChar === key);
    if (pad) {
      e.preventDefault();
      playPad(pad);
    }
  }

  // Mini Beatmaker / Remix Studio
  type GenrePreset = 'lofi' | 'hiphop' | 'edm';

  function makePreset(preset: GenrePreset): { bpm: number; tracks: BeatmakerTrack[] } {
    if (preset === 'lofi') {
      return {
        bpm: 82,
        tracks: [
          { id: 't-bau', label: 'Đàn bầu', kind: 'instrument', instrument: 'dan-bau', notes: [293.66, 329.63, 440, 392], steps: [true, false, false, false, false, false, true, false, true, false, false, false, false, false, false, false] },
          { id: 't-tranh', label: 'Đàn tranh', kind: 'instrument', instrument: 'dan-tranh', notes: [440, 523.25, 587.33, 659.25], steps: [false, false, true, false, false, true, false, false, false, false, true, false, false, false, true, false] },
          { id: 't-trung', label: "Đàn T'rưng", kind: 'instrument', instrument: 'dan-trung', notes: [392, 440, 523.25, 587.33], steps: [false, false, false, false, false, false, false, true, false, false, false, false, false, true, false, false] },
          { id: 't-gong', label: 'Cồng chiêng', kind: 'instrument', instrument: 'cong-chieng', notes: [146.83, 196], steps: [true, false, false, false, false, false, false, false, false, false, false, false, false, false, false, false] },
          { id: 't-kick', label: 'Kick (Lo-fi)', kind: 'drum', drum: 'kick', steps: [true, false, false, false, false, false, false, true, false, false, true, false, false, false, false, false] },
          { id: 't-snare', label: 'Snare', kind: 'drum', drum: 'snare', steps: [false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false] },
          { id: 't-hat', label: 'Hi-hat', kind: 'drum', drum: 'hihat', steps: [true, false, true, false, true, false, true, false, true, false, true, false, true, false, true, true] }
        ]
      };
    }
    if (preset === 'hiphop') {
      return {
        bpm: 94,
        tracks: [
          { id: 't-bau', label: 'Đàn bầu', kind: 'instrument', instrument: 'dan-bau', notes: [293.66, 440, 392, 329.63], steps: [true, false, false, true, false, false, false, false, true, false, false, false, false, false, true, false] },
          { id: 't-tranh', label: 'Đàn tranh', kind: 'instrument', instrument: 'dan-tranh', notes: [587.33, 523.25, 440, 392], steps: [false, false, true, false, false, false, true, false, false, false, true, false, false, true, false, false] },
          { id: 't-trung', label: "Đàn T'rưng", kind: 'instrument', instrument: 'dan-trung', notes: [440, 523.25, 659.25, 587.33], steps: [false, true, false, false, false, false, false, true, false, true, false, false, false, false, false, true] },
          { id: 't-gong', label: 'Cồng chiêng', kind: 'instrument', instrument: 'cong-chieng', notes: [146.83, 220], steps: [true, false, false, false, false, false, false, false, false, false, true, false, false, false, false, false] },
          { id: 't-kick', label: 'Kick (808)', kind: 'drum', drum: 'kick', steps: [true, false, false, true, false, false, true, false, false, false, true, false, false, false, false, false] },
          { id: 't-snare', label: 'Snare', kind: 'drum', drum: 'snare', steps: [false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, true] },
          { id: 't-hat', label: 'Hi-hat', kind: 'drum', drum: 'hihat', steps: [true, true, true, false, true, true, true, false, true, true, true, false, true, true, true, true] }
        ]
      };
    }
    return {
      bpm: 124,
      tracks: [
        { id: 't-bau', label: 'Khèn Mông', kind: 'instrument', instrument: 'khen-mong', notes: [220, 261.63, 293.66, 329.63], steps: [true, false, false, false, true, false, false, false, true, false, true, false, true, false, false, false] },
        { id: 't-tranh', label: 'Đàn tranh', kind: 'instrument', instrument: 'dan-tranh', notes: [440, 523.25, 659.25, 783.99], steps: [false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, false] },
        { id: 't-trung', label: "Đàn T'rưng", kind: 'instrument', instrument: 'dan-trung', notes: [523.25, 587.33, 659.25, 783.99], steps: [true, false, true, true, false, true, false, true, true, false, true, true, false, true, true, false] },
        { id: 't-gong', label: 'Cồng chiêng', kind: 'instrument', instrument: 'cong-chieng', notes: [146.83, 196, 220], steps: [true, false, false, false, false, false, false, false, true, false, false, false, false, false, false, false] },
        { id: 't-kick', label: 'Kick (4/4)', kind: 'drum', drum: 'kick', steps: [true, false, false, false, true, false, false, false, true, false, false, false, true, false, false, false] },
        { id: 't-snare', label: 'Snare / Clap', kind: 'drum', drum: 'snare', steps: [false, false, false, false, true, false, false, false, false, false, false, false, true, false, false, false] },
        { id: 't-hat', label: 'Hi-hat', kind: 'drum', drum: 'hihat', steps: [false, false, true, false, false, false, true, false, false, false, true, false, false, false, true, true] }
      ]
    };
  }

  let activePreset = $state<GenrePreset>('lofi');
  let bpm = $state(82);
  let tracks = $state<BeatmakerTrack[]>(makePreset('lofi').tracks);
  let isPlaying = $state(false);
  let currentStep = $state(-1);
  let isExporting = $state(false);
  let exportMessage = $state('');
  let timerId: ReturnType<typeof setInterval> | null = null;

  function applyPreset(preset: GenrePreset) {
    activePreset = preset;
    const p = makePreset(preset);
    bpm = p.bpm;
    tracks = p.tracks;
    if (isPlaying) {
      stopBeat();
      startBeat();
    }
  }

  function toggleStep(trackIndex: number, stepIndex: number) {
    tracks[trackIndex].steps[stepIndex] = !tracks[trackIndex].steps[stepIndex];
  }

  function startBeat() {
    const ctx = getAudioContext();
    if (!ctx) return;
    isPlaying = true;
    currentStep = -1;
    const intervalMs = (60 / bpm / 4) * 1000;
    timerId = setInterval(() => {
      currentStep = (currentStep + 1) % 16;
      const now = ctx.currentTime + 0.01;
      for (const tr of tracks) {
        if (!tr.steps[currentStep]) continue;
        if (tr.kind === 'drum' && tr.drum) {
          triggerDrumHit(ctx, tr.drum, now, 0.3);
        } else if (tr.kind === 'instrument' && tr.instrument) {
          const notes = tr.notes ?? [293.66, 392, 440];
          const freq = notes[currentStep % notes.length];
          triggerInstrumentNote(ctx, tr.instrument as SynthInstrumentKey, freq, now, {
            duration: 0.45,
            gain: 0.22
          });
        }
      }
    }, intervalMs);
  }

  function stopBeat() {
    isPlaying = false;
    currentStep = -1;
    if (timerId) {
      clearInterval(timerId);
      timerId = null;
    }
  }

  async function handleExportWav() {
    isExporting = true;
    exportMessage = '';
    try {
      const blob = await exportBeatToWav(tracks, bpm, 4);
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `resonance-remix-${activePreset}-${bpm}bpm.wav`;
      a.click();
      setTimeout(() => URL.revokeObjectURL(url), 4000);
      exportMessage =
        $locale === 'vi'
          ? `Đã xuất file WAV (${bpm} BPM · 4 bar) sẵn sàng đăng TikTok / YouTube!`
          : `Exported WAV (${bpm} BPM · 4 bars) ready to share!`;
    } finally {
      isExporting = false;
    }
  }

  onMount(() => preloadAllSamples());
  onDestroy(() => stopBeat());
</script>

<svelte:window onkeydown={handleKeyDown} />

<section id="studio" class="studio-section">
  <div class="container">
    <div class="section-header">
      <div>
        <p class="eyebrow studio-eyebrow">
          {$locale === 'vi' ? 'Nhóm B · Tương tác & Sáng tạo' : 'Group B · Interactive & Creative Studio'}
        </p>
        <h2 class="serif-heading studio-title">
          {$locale === 'vi'
            ? 'Phòng thử Nhạc cụ ảo & Bàn phối nhạc nhanh'
            : 'Virtual Instrument Room & Mini Remix Studio'}
        </h2>
      </div>
      <p class="studio-lead">
        {$locale === 'vi'
          ? 'Chơi trực tiếp bằng chuột, cảm ứng hoặc bàn phím A–K, sau đó kéo thả vòng lặp nhạc cụ dân tộc cùng nhịp Lo-fi, Hip-hop, EDM và xuất file WAV.'
          : 'Play Đàn bầu, Đàn tranh, Đàn T’rưng, and Gongs directly with touch or keys A–K, then remix traditional loops with Lo-fi, Hip-hop, or EDM and export WAV.'}
      </p>
    </div>

    <!-- 1. Virtual Instrument Room -->
    <div class="panel">
      <div class="panel-top">
        <div>
          <span class="panel-kicker">VIRTUAL INSTRUMENT · WEB AUDIO</span>
          <h3 class="serif-heading panel-title">
            {$locale === 'vi' ? 'Chơi thử Nhạc cụ Dân tộc trực tiếp' : 'Play Traditional Instruments Live'}
          </h3>
        </div>

        <div class="inst-switch">
          <button type="button" class="sw-btn" class:active={virtualInstrument === 'dan-bau'} onclick={() => (virtualInstrument = 'dan-bau')}>Đàn bầu</button>
          <button type="button" class="sw-btn" class:active={virtualInstrument === 'dan-tranh'} onclick={() => (virtualInstrument = 'dan-tranh')}>Đàn tranh</button>
          <button type="button" class="sw-btn" class:active={virtualInstrument === 'dan-trung'} onclick={() => (virtualInstrument = 'dan-trung')}>Đàn T'rưng</button>
          <button type="button" class="sw-btn" class:active={virtualInstrument === 'cong-chieng'} onclick={() => (virtualInstrument = 'cong-chieng')}>Cồng chiêng</button>
        </div>
      </div>

      <div class="virtual-bar">
        <button
          type="button"
          class="kbd-toggle"
          class:armed={keyboardArmed}
          onclick={() => (keyboardArmed = !keyboardArmed)}
        >
          ⌨ {$locale === 'vi'
            ? keyboardArmed
              ? 'Bàn phím A–K: ĐANG BẬT'
              : 'Bật chơi bằng bàn phím (A–K)'
            : keyboardArmed
              ? 'Keyboard A–K: ARMED'
              : 'Enable Keyboard Play (A–K)'}
        </button>

        {#if virtualInstrument === 'dan-bau'}
          <label class="bend-control">
            <span>
              {$locale === 'vi' ? 'Uốn cần Đàn bầu:' : 'Đàn bầu Rod Bend:'}
              <strong>{danBauBend > 0 ? `+${danBauBend}` : danBauBend} st</strong>
            </span>
            <input type="range" min="-4" max="4" step="0.5" bind:value={danBauBend} />
          </label>
        {/if}
      </div>

      <div class="pads-grid">
        {#each VIRTUAL_PADS[virtualInstrument] as pad (pad.keyChar)}
          <button
            type="button"
            class="note-pad"
            class:hit={activeKey === pad.keyChar}
            onpointerdown={() => playPad(pad)}
          >
            <span class="pad-key">{pad.keyChar}</span>
            <strong class="pad-label">{pad.label}</strong>
            <span class="pad-hz">{Math.round(pad.freqHz)} Hz</span>
          </button>
        {/each}
      </div>
    </div>

    <!-- 2. Mini Beatmaker / Remix Studio -->
    <div class="panel beatmaker-panel">
      <div class="panel-top">
        <div>
          <span class="panel-kicker">MINI BEATMAKER · REMIX STUDIO</span>
          <h3 class="serif-heading panel-title">
            {$locale === 'vi'
              ? 'Phối vòng lặp Nhạc cụ Dân tộc + Lo-fi / Hip-hop / EDM'
              : 'Layer Traditional Loops with Lo-fi, Hip-hop & EDM'}
          </h3>
        </div>

        <div class="preset-group">
          <button type="button" class="sw-btn" class:active={activePreset === 'lofi'} onclick={() => applyPreset('lofi')}>Lo-fi</button>
          <button type="button" class="sw-btn" class:active={activePreset === 'hiphop'} onclick={() => applyPreset('hiphop')}>Hip-hop</button>
          <button type="button" class="sw-btn" class:active={activePreset === 'edm'} onclick={() => applyPreset('edm')}>EDM</button>
        </div>
      </div>

      <div class="transport-bar">
        <button type="button" class="play-btn" onclick={() => (isPlaying ? stopBeat() : startBeat())}>
          {isPlaying
            ? $locale === 'vi' ? '■ Dừng phát' : '■ Stop Loop'
            : $locale === 'vi' ? '▶ Phát bản phối' : '▶ Play Remix'}
        </button>

        <label class="bpm-control">
          <span>BPM: <strong>{bpm}</strong></span>
          <input
            type="range"
            min="72"
            max="136"
            step="2"
            bind:value={bpm}
            onchange={() => {
              if (isPlaying) {
                stopBeat();
                startBeat();
              }
            }}
          />
        </label>

        <button type="button" class="export-btn" disabled={isExporting} onclick={handleExportWav}>
          {isExporting
            ? $locale === 'vi' ? 'Đang kết xuất WAV...' : 'Rendering WAV...'
            : $locale === 'vi' ? '↓ Xuất file WAV (chia sẻ)' : '↓ Export WAV'}
        </button>
      </div>

      {#if exportMessage}
        <p class="export-msg">{exportMessage}</p>
      {/if}

      <div class="seq-scroll">
        <div class="seq-grid">
          {#each tracks as track, tIdx (track.id)}
            <div class="seq-row">
              <span class="seq-label" class:is-drum={track.kind === 'drum'}>{track.label}</span>
              <div class="seq-steps">
                {#each track.steps as on, sIdx}
                  <button
                    type="button"
                    class="step-cell"
                    class:on
                    class:playing={currentStep === sIdx}
                    class:beat-start={sIdx % 4 === 0}
                    aria-label={`${track.label} step ${sIdx + 1}`}
                    aria-pressed={on}
                    onclick={() => toggleStep(tIdx, sIdx)}
                  ></button>
                {/each}
              </div>
            </div>
          {/each}
        </div>
      </div>
    </div>
  </div>
</section>

<style>
  .studio-section {
    padding-block: var(--section-py);
    background-color: var(--coffee);
    color: var(--cream);
    border-bottom: 1px solid var(--border-dark-hairline);
  }

  .section-header {
    display: grid;
    grid-template-columns: 1fr;
    gap: 1rem;
    margin-bottom: 2rem;
    align-items: end;
  }

  .studio-eyebrow {
    color: var(--tangerine);
  }

  .studio-title {
    font-size: clamp(1.85rem, 3.2vw, 2.75rem);
    line-height: 1.04;
    margin-top: 0.45rem;
    color: var(--cream);
  }

  .studio-lead {
    margin: 0;
    color: var(--ash);
    max-width: 56ch;
    font-size: 0.95rem;
  }

  .panel {
    background-color: rgba(0, 0, 0, 0.24);
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-md);
    padding: clamp(1.25rem, 3vw, 1.85rem);
  }

  .beatmaker-panel {
    margin-top: 1.75rem;
  }

  .panel-top {
    display: flex;
    flex-wrap: wrap;
    justify-content: space-between;
    align-items: flex-end;
    gap: 1rem;
    padding-bottom: 1rem;
    border-bottom: 1px solid var(--border-dark-hairline);
  }

  .panel-kicker {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    color: var(--tangerine);
    letter-spacing: 0.08em;
  }

  .panel-title {
    font-size: clamp(1.35rem, 2.2vw, 1.8rem);
    color: var(--cream);
    margin-top: 0.25rem;
  }

  .inst-switch,
  .preset-group {
    display: flex;
    flex-wrap: wrap;
    gap: 0.45rem;
  }

  .sw-btn {
    padding: 0.45rem 0.85rem;
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-sm);
    font-size: 0.82rem;
    font-weight: 500;
    color: var(--ash);
  }

  .sw-btn.active {
    background-color: var(--tangerine);
    border-color: var(--tangerine);
    color: var(--ink);
    font-weight: 700;
  }

  .virtual-bar,
  .transport-bar {
    display: flex;
    flex-wrap: wrap;
    align-items: center;
    gap: 1rem;
    margin-block: 1.1rem;
  }

  .kbd-toggle {
    padding: 0.45rem 0.85rem;
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-sm);
    font-family: var(--font-mono);
    font-size: 0.75rem;
    color: var(--cream);
  }

  .kbd-toggle.armed {
    background-color: var(--cream);
    color: var(--ink);
    border-color: var(--cream);
    font-weight: 700;
  }

  .bend-control,
  .bpm-control {
    display: inline-flex;
    align-items: center;
    gap: 0.6rem;
    font-family: var(--font-mono);
    font-size: 0.78rem;
    color: var(--cream);
  }

  .bend-control input,
  .bpm-control input {
    accent-color: var(--tangerine);
  }

  .pads-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(112px, 1fr));
    gap: 0.65rem;
  }

  .note-pad {
    background-color: var(--mocha);
    border: 1px solid var(--border-dark-hairline);
    border-radius: var(--radius-sm);
    padding: 1rem 0.75rem;
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    gap: 0.35rem;
    color: var(--cream);
    transition: transform 0.08s ease, background-color 0.08s ease;
  }

  .note-pad:hover {
    border-color: var(--tangerine);
  }

  .note-pad.hit,
  .note-pad:active {
    background-color: var(--tangerine);
    color: var(--ink);
    transform: translateY(2px);
  }

  .pad-key {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    padding: 0.1rem 0.4rem;
    border: 1px solid currentColor;
    border-radius: 2px;
    opacity: 0.85;
  }

  .pad-label {
    font-family: var(--font-display);
    font-size: 0.96rem;
  }

  .pad-hz {
    font-family: var(--font-mono);
    font-size: 0.7rem;
    opacity: 0.78;
  }

  .play-btn {
    padding: 0.6rem 1.2rem;
    background-color: var(--tangerine);
    color: var(--ink);
    font-weight: 700;
    font-size: 0.88rem;
    border-radius: var(--radius-sm);
  }

  .export-btn {
    margin-left: auto;
    padding: 0.58rem 1.1rem;
    border: 1px solid var(--cream);
    color: var(--cream);
    font-weight: 600;
    font-size: 0.84rem;
    border-radius: var(--radius-sm);
  }

  .export-btn:hover {
    background-color: var(--cream);
    color: var(--ink);
  }

  .export-msg {
    margin: 0 0 0.85rem;
    font-family: var(--font-mono);
    font-size: 0.78rem;
    color: var(--tangerine);
  }

  .seq-scroll {
    overflow-x: auto;
    padding-bottom: 0.25rem;
  }

  .seq-grid {
    display: flex;
    flex-direction: column;
    gap: 0.45rem;
    min-width: 620px;
  }

  .seq-row {
    display: grid;
    grid-template-columns: 7.5rem 1fr;
    align-items: center;
    gap: 0.75rem;
  }

  .seq-label {
    font-family: var(--font-mono);
    font-size: 0.76rem;
    color: var(--cream);
  }

  .seq-label.is-drum {
    color: var(--ash);
  }

  .seq-steps {
    display: grid;
    grid-template-columns: repeat(16, 1fr);
    gap: 0.3rem;
  }

  .step-cell {
    height: 28px;
    border-radius: 3px;
    background-color: rgba(251, 245, 231, 0.08);
    border: 1px solid rgba(251, 245, 231, 0.14);
  }

  .step-cell.beat-start {
    border-color: rgba(251, 245, 231, 0.32);
  }

  .step-cell.on {
    background-color: var(--tangerine);
    border-color: var(--tangerine);
  }

  .step-cell.playing {
    box-shadow: 0 0 0 2px var(--cream);
  }

  @media (min-width: 960px) {
    .section-header {
      grid-template-columns: 1fr 1fr;
      gap: 2.5rem;
    }
  }
</style>
