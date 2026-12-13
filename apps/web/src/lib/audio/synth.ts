// Real Sample-Based Acoustic Engine + Field Recording Player + Offline WAV Exporter.
// Plays authentic recorded Vietnamese instrument samples (/assets/instruments/<id>/)
// with pitch-calibrated Web Audio AudioBufferSourceNode sampling and clean fallback.

import { base } from '$app/paths';
import { readable } from 'svelte/store';
import type { SynthInstrumentKey } from '$lib/data/platform';
import {
  sampleCoordinator,
  type SamplePlaybackHandle,
  type SamplePlaybackState
} from './sampleCoordinator';

export { sampleCoordinator };

export const activeSamplePlayback = readable<SamplePlaybackState>(
  sampleCoordinator.getState(),
  (set) => sampleCoordinator.subscribe(set)
);

function withBase(url: string): string {
  if (!url.startsWith('/') || !base) return url;
  return `${base}${url}`;
}

let sharedCtx: AudioContext | null = null;
let sharedAnalyser: AnalyserNode | null = null;

// Calibrated base frequencies (Hz) of each real recorded one-shot.wav sample
const SAMPLE_BASE_HZ: Record<SynthInstrumentKey, number> = {
  'dan-bau': 363.6,
  'dan-tranh': 523.25,
  'dan-tinh': 261.63,
  'khen-mong': 293.66,
  'cong-chieng': 196.0,
  'dan-trung': 440.0
};

const decodedOneShots = new Map<SynthInstrumentKey, AudioBuffer>();
const pendingLoads = new Map<SynthInstrumentKey, Promise<AudioBuffer | null>>();

export function getAudioContext(): AudioContext | null {
  if (typeof window === 'undefined') return null;
  if (!sharedCtx) {
    const AudioCtx =
      window.AudioContext ||
      (window as unknown as { webkitAudioContext: typeof AudioContext }).webkitAudioContext;
    if (!AudioCtx) return null;
    sharedCtx = new AudioCtx();
    sharedAnalyser = sharedCtx.createAnalyser();
    sharedAnalyser.fftSize = 128;
    sharedAnalyser.connect(sharedCtx.destination);
    // Warm up real recorded one-shot samples in background
    preloadAllSamples();
  }
  if (sharedCtx.state === 'suspended') {
    sharedCtx.resume().catch(() => {});
  }
  return sharedCtx;
}

export function getAudioAnalyser(): AnalyserNode | null {
  getAudioContext();
  return sharedAnalyser;
}

export function stopActiveAudio(): void {
  sampleCoordinator.stop();
}

export async function ensureSampleLoaded(
  instrument: SynthInstrumentKey
): Promise<AudioBuffer | null> {
  if (decodedOneShots.has(instrument)) {
    return decodedOneShots.get(instrument)!;
  }
  if (pendingLoads.has(instrument)) {
    return pendingLoads.get(instrument)!;
  }
  const ctx = getAudioContext();
  if (!ctx) return null;

  const task = (async () => {
    try {
      const res = await fetch(withBase(`/assets/instruments/${instrument}/one-shot.wav`));
      if (!res.ok) return null;
      const arr = await res.arrayBuffer();
      const buf = await ctx.decodeAudioData(arr);
      decodedOneShots.set(instrument, buf);
      return buf;
    } catch {
      return null;
    }
  })();

  pendingLoads.set(instrument, task);
  return task;
}

export function preloadAllSamples(): void {
  const keys: SynthInstrumentKey[] = [
    'dan-bau',
    'dan-tranh',
    'dan-tinh',
    'khen-mong',
    'cong-chieng',
    'dan-trung'
  ];
  for (const k of keys) {
    void ensureSampleLoaded(k);
  }
}

function connectDestination(ctx: BaseAudioContext, node: AudioNode): void {
  if (ctx === sharedCtx && sharedAnalyser) {
    node.connect(sharedAnalyser);
  } else {
    node.connect(ctx.destination);
  }
}

/**
 * Triggers a note using the REAL recorded instrument sample buffer (pitch-shifted cleanly),
 * falling back to lightweight acoustic synth only if the sample buffer is still decoding.
 */
export function triggerInstrumentNote(
  ctx: BaseAudioContext,
  instrument: SynthInstrumentKey,
  freqHz: number,
  startTime = ctx.currentTime,
  options?: { bendSemitones?: number; duration?: number; gain?: number }
): SamplePlaybackHandle {
  const bend = options?.bendSemitones ?? 0;
  const vol = options?.gain ?? 0.72;
  const sample = decodedOneShots.get(instrument);

  if (sample) {
    const src = ctx.createBufferSource();
    src.buffer = sample;
    const baseHz = SAMPLE_BASE_HZ[instrument];
    const ratio = Math.max(0.45, Math.min(2.2, freqHz / baseHz));
    src.playbackRate.setValueAtTime(ratio, startTime);

    if (bend !== 0) {
      const cents = bend * 100;
      const dur = Math.min(options?.duration ?? 1.2, sample.duration / ratio);
      src.detune.setValueAtTime(0, startTime);
      src.detune.linearRampToValueAtTime(cents, startTime + dur * 0.45);
    }

    const dur = Math.min(options?.duration ?? sample.duration / ratio, sample.duration / ratio);
    const g = ctx.createGain();
    g.gain.setValueAtTime(0.001, startTime);
    g.gain.linearRampToValueAtTime(vol, startTime + 0.012);
    g.gain.setValueAtTime(vol, startTime + Math.max(0.05, dur - 0.14));
    g.gain.exponentialRampToValueAtTime(0.001, startTime + dur);

    src.connect(g);
    connectDestination(ctx, g);
    src.start(startTime);
    src.stop(startTime + dur + 0.03);
    return {
      stop: () => {
        try {
          src.stop();
          src.disconnect();
          g.disconnect();
        } catch {
          // Ignore already stopped/disconnected Web Audio nodes.
        }
      }
    };
  }

  // Trigger background decode for subsequent hits and play immediate fallback
  if (ctx === sharedCtx) {
    void ensureSampleLoaded(instrument);
  }

  const dur = options?.duration ?? 0.9;
  const osc = ctx.createOscillator();
  const g = ctx.createGain();
  osc.type = instrument === 'dan-bau' ? 'sine' : 'triangle';
  osc.frequency.setValueAtTime(freqHz, startTime);
  if (bend !== 0) {
    osc.frequency.exponentialRampToValueAtTime(
      Math.max(55, freqHz * Math.pow(2, bend / 12)),
      startTime + dur * 0.45
    );
  }
  g.gain.setValueAtTime(0.0001, startTime);
  g.gain.linearRampToValueAtTime(0.24, startTime + 0.015);
  g.gain.exponentialRampToValueAtTime(0.001, startTime + dur);
  osc.connect(g);
  connectDestination(ctx, g);
  osc.start(startTime);
  osc.stop(startTime + dur + 0.04);
  return {
    stop: () => {
      try {
        osc.stop();
        osc.disconnect();
        g.disconnect();
      } catch {
        // Ignore already stopped/disconnected Web Audio nodes.
      }
    }
  };
}

export function triggerDrumHit(
  ctx: BaseAudioContext,
  type: 'kick' | 'snare' | 'hihat',
  startTime = ctx.currentTime,
  gain = 0.34
): void {
  if (type === 'kick') {
    const osc = ctx.createOscillator();
    const g = ctx.createGain();
    osc.type = 'sine';
    osc.frequency.setValueAtTime(132, startTime);
    osc.frequency.exponentialRampToValueAtTime(42, startTime + 0.14);
    g.gain.setValueAtTime(gain, startTime);
    g.gain.exponentialRampToValueAtTime(0.001, startTime + 0.24);
    osc.connect(g);
    connectDestination(ctx, g);
    osc.start(startTime);
    osc.stop(startTime + 0.26);
    return;
  }

  const bufferSize = Math.floor(ctx.sampleRate * (type === 'snare' ? 0.14 : 0.042));
  const buffer = ctx.createBuffer(1, bufferSize, ctx.sampleRate);
  const data = buffer.getChannelData(0);
  for (let i = 0; i < bufferSize; i++) {
    data[i] = Math.random() * 2 - 1;
  }
  const noise = ctx.createBufferSource();
  noise.buffer = buffer;
  const filter = ctx.createBiquadFilter();
  filter.type = type === 'snare' ? 'bandpass' : 'highpass';
  filter.frequency.setValueAtTime(type === 'snare' ? 1600 : 7200, startTime);
  const g = ctx.createGain();
  g.gain.setValueAtTime(type === 'snare' ? gain * 0.62 : gain * 0.32, startTime);
  g.gain.exponentialRampToValueAtTime(0.001, startTime + (type === 'snare' ? 0.14 : 0.042));
  noise.connect(filter);
  filter.connect(g);
  connectDestination(ctx, g);
  noise.start(startTime);
}

/**
 * Plays a real recorded audio file (WAV/MP3) cleanly, optionally layering a synchronized
 * modern Lo-fi/Hip-hop beat groove on top when modernBeat=true.
 */
export async function playAssetOrSynth(
  assetUrl: string,
  fallback: () => SamplePlaybackHandle | void,
  options?: {
    sampleId?: string;
    modernBeat?: boolean;
    bpm?: number;
    maxDurationMs?: number;
    onEnded?: () => void;
  }
): Promise<'asset' | 'synth' | 'cancelled'> {
  if (typeof window === 'undefined') return 'synth';
  const session = sampleCoordinator.beginSession(options?.sampleId ?? assetUrl, options?.onEnded);

  let beatTimer: ReturnType<typeof setInterval> | null = null;
  let maxTimer: ReturnType<typeof setTimeout> | null = null;
  let audio: HTMLAudioElement | null = null;

  const cleanupAsset = () => {
    if (beatTimer) {
      clearInterval(beatTimer);
      beatTimer = null;
    }
    if (maxTimer) {
      clearTimeout(maxTimer);
      maxTimer = null;
    }
    if (audio) {
      audio.onended = null;
      audio.onerror = null;
      try {
        audio.pause();
        audio.currentTime = 0;
      } catch {
        // ignore
      }
      audio = null;
    }
  };

  session.attachHandle({ stop: cleanupAsset });

  try {
    audio = new Audio(withBase(assetUrl));
    audio.volume = options?.modernBeat ? 0.85 : 0.95;

    audio.onended = () => {
      session.complete();
    };
    audio.onerror = () => {
      session.fail();
    };

    await audio.play();

    // If another sample preempted us while audio.play() was awaiting, abort cleanly.
    if (!session.isCurrent()) {
      cleanupAsset();
      return 'cancelled';
    }

    session.markPlaying();

    if (options?.modernBeat) {
      const ctx = getAudioContext();
      if (ctx) {
        const bpm = options.bpm ?? 90;
        const stepMs = (60 / bpm / 2) * 1000;
        let step = 0;
        beatTimer = setInterval(() => {
          if (!session.isCurrent()) {
            cleanupAsset();
            return;
          }
          const now = ctx.currentTime + 0.01;
          if (step % 4 === 0 || step % 8 === 3) triggerDrumHit(ctx, 'kick', now, 0.28);
          if (step % 4 === 2) triggerDrumHit(ctx, 'snare', now, 0.2);
          triggerDrumHit(ctx, 'hihat', now, 0.13);
          step = (step + 1) % 8;
        }, stepMs);
      }
    }

    if (options?.maxDurationMs) {
      maxTimer = setTimeout(() => {
        session.complete();
      }, options.maxDurationMs);
    }

    return 'asset';
  } catch {
    cleanupAsset();
    if (!session.isCurrent()) {
      return 'cancelled';
    }
    const fallbackHandle = fallback();
    if (fallbackHandle && session.isCurrent()) {
      session.attachHandle(fallbackHandle);
      session.markPlaying();
    } else if (!fallbackHandle) {
      session.fail();
    }
    return 'synth';
  }
}

/** Plays the real recorded audio clip for the requested instrument & preservation layer. */
export function playInstrumentPhrase(
  instrument: SynthInstrumentKey,
  options?: {
    sampleId?: string;
    modernBeat?: boolean;
    bpm?: number;
    layer?: 'one-shot' | 'technique' | 'solo';
    maxDurationMs?: number;
    onEnded?: () => void;
  }
): void {
  const layer = options?.layer ?? 'solo';
  const fileName =
    layer === 'one-shot'
      ? 'one-shot.wav'
      : layer === 'technique'
        ? 'technique.wav'
        : 'solo.mp3';
  const url = `/assets/instruments/${instrument}/${fileName}`;

  void playAssetOrSynth(
    url,
    () => {
      const ctx = getAudioContext();
      if (!ctx) return;
      return triggerInstrumentNote(ctx, instrument, SAMPLE_BASE_HZ[instrument], ctx.currentTime + 0.02);
    },
    {
      sampleId: options?.sampleId ?? `${instrument}:${layer}`,
      modernBeat: options?.modernBeat,
      bpm: options?.bpm,
      maxDurationMs: options?.maxDurationMs ?? (layer === 'solo' ? 20000 : undefined),
      onEnded: options?.onEnded
    }
  );
}

export interface BeatmakerTrack {
  id: string;
  label: string;
  kind: 'instrument' | 'drum';
  instrument?: SynthInstrumentKey;
  drum?: 'kick' | 'snare' | 'hihat';
  notes?: number[];
  steps: boolean[];
}

/** Renders a 16-step Mini Beatmaker pattern (using real recorded samples!) to a 16-bit PCM WAV Blob. */
export async function exportBeatToWav(
  tracks: BeatmakerTrack[],
  bpm: number,
  bars = 2
): Promise<Blob> {
  // Ensure all needed real instrument samples are loaded before offline rendering
  const needed = new Set<SynthInstrumentKey>();
  for (const tr of tracks) {
    if (tr.kind === 'instrument' && tr.instrument) needed.add(tr.instrument);
  }
  await Promise.all([...needed].map((k) => ensureSampleLoaded(k)));

  const sampleRate = 44100;
  const stepSec = 60 / bpm / 4;
  const totalSteps = 16 * bars;
  const durationSec = totalSteps * stepSec + 1.4;
  const offline = new OfflineAudioContext(2, Math.ceil(sampleRate * durationSec), sampleRate);

  for (let bar = 0; bar < bars; bar++) {
    for (let step = 0; step < 16; step++) {
      const t = (bar * 16 + step) * stepSec + 0.02;
      for (const track of tracks) {
        if (!track.steps[step]) continue;
        if (track.kind === 'drum' && track.drum) {
          triggerDrumHit(offline, track.drum, t, 0.32);
        } else if (track.kind === 'instrument' && track.instrument) {
          const pool = track.notes ?? [SAMPLE_BASE_HZ[track.instrument]];
          const freq = pool[step % pool.length];
          triggerInstrumentNote(offline, track.instrument, freq, t, {
            duration: Math.max(0.42, stepSec * 3.0),
            gain: 0.62
          });
        }
      }
    }
  }

  const rendered = await offline.startRendering();
  return audioBufferToWavBlob(rendered);
}

function audioBufferToWavBlob(buffer: AudioBuffer): Blob {
  const numChannels = buffer.numberOfChannels;
  const sampleRate = buffer.sampleRate;
  const length = buffer.length;
  const bytesPerSample = 2;
  const blockAlign = numChannels * bytesPerSample;
  const dataSize = length * blockAlign;
  const arrayBuffer = new ArrayBuffer(44 + dataSize);
  const view = new DataView(arrayBuffer);

  const writeStr = (offset: number, s: string) => {
    for (let i = 0; i < s.length; i++) view.setUint8(offset + i, s.charCodeAt(i));
  };

  writeStr(0, 'RIFF');
  view.setUint32(4, 36 + dataSize, true);
  writeStr(8, 'WAVE');
  writeStr(12, 'fmt ');
  view.setUint32(16, 16, true);
  view.setUint16(20, 1, true);
  view.setUint16(22, numChannels, true);
  view.setUint32(24, sampleRate, true);
  view.setUint32(28, sampleRate * blockAlign, true);
  view.setUint16(32, blockAlign, true);
  view.setUint16(34, 16, true);
  writeStr(36, 'data');
  view.setUint32(40, dataSize, true);

  let offset = 44;
  const channels = Array.from({ length: numChannels }, (_, c) => buffer.getChannelData(c));
  for (let i = 0; i < length; i++) {
    for (let c = 0; c < numChannels; c++) {
      const sample = Math.max(-1, Math.min(1, channels[c][i]));
      view.setInt16(offset, sample < 0 ? sample * 0x8000 : sample * 0x7fff, true);
      offset += 2;
    }
  }

  return new Blob([arrayBuffer], { type: 'audio/wav' });
}
