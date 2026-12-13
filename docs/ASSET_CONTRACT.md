# Blindspot — Instrument Asset Drop-In Contract

To allow parallel development and clean Git merges without conflicts, all instrument audio stems, 360° image sequences, and 3D models follow a deterministic path convention under `apps/web/static/assets/`.

When an asset file is not yet merged, the UI automatically falls back to the built-in Web Audio acoustic synthesizer and interactive vector anatomy inspector. As soon as teammate assets are pushed and merged into these paths, the players and viewers use them automatically.

## 1. Per-Instrument Preservation Assets

Directory: `apps/web/static/assets/instruments/<instrument_id>/`

Canonical IDs:
- `dan-bau`
- `dan-tranh`
- `dan-tinh`
- `khen-mong`
- `cong-chieng`
- `dan-trung`
- (and any additional IDs from the 54 Ethnic Groups table in `apps/web/src/lib/data/ethnic54.ts`)

| Slot | Path | Format | Description |
|---|---|---|---|
| Layer 1 — One-shot | `one-shot.wav` | 24-bit/48kHz WAV | Clean isolated single notes |
| Layer 2 — Technique | `technique.wav` | 24-bit/48kHz WAV | Characteristic bends, vibrato, rolls, damping |
| Layer 3 — Solo / Ensemble | `solo.wav` | 24-bit/48kHz WAV | 30–60s performance excerpt |
| 3D Model | `model.glb` | glTF 2.0 binary (`.glb`) | Interactive 3D geometry for the 3D/360° inspector |
| 360° Frames | `360/frame_01.webp` … `frame_24.webp` | WebP / PNG | Optional turntable frames |

## 2. Soundscapes & Performing Arts

Directory: `apps/web/static/assets/soundscapes/`
- `<track_id>-original.wav` — Traditional field / archival recording
- `<track_id>-modern.wav` — Contemporary remix / arrangement version

## 3. Creator Sample Packs

Directory: `apps/web/static/assets/creator-packs/`
- `<pack_id>.zip` — Standardized BPM/Key WAV stems under CC BY 4.0 Open Creator license
