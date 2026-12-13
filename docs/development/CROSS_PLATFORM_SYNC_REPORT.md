# Cross-Platform Synchronization Report (`CROSS_PLATFORM_SYNC_REPORT.md`)

## 1. Synchronization Status Summary
- **Fully Synchronized (Web, Android/iOS, Windows):**
  - **Design System & Dark Mode:** Cream, Coffee & Ink Light palette (`#FBF5E7`, `#3D2800`, `#604106`, `#000000`) and Lacquer & Espresso Dark palette (`#14100B`, `#251D14`, `#FBF5E7`, `#E2A856`) with `System | Light | Dark` (default `System`) documented in `CROSS_PLATFORM_DESIGN_SYSTEM.md` and `CROSS_PLATFORM_THEME_AND_LOCALE.md`.
  - **English Default & Local Persistence:** All platforms default to English (`en`) and `System` theme on first launch, preserving explicit `en`/`vi` and `light`/`dark`/`system` selections independently offline.
  - **Core Homepage Sections:** Header (`VI | EN`), Hero, Featured Instruments (6 identical IDs), 54 Ethnic Groups Library, Categories & Cultural Regions (4+4), Music Lab Preview (3 scales), AI Recognition Preview (3 steps), Heritage Mission (3 pillars), and Footer.
  - **Wooden Sound Map (`F-10`, Partial):** 8 cultural regions, 63 provinces, ethnic group links, and soundscape/instrument metadata ported to Rust Core (`sound_map.rs`), Flutter (`SoundMapSection`), and Windows (`home.slint`); Web Audio synth playback remains Web-only.
  - **3D Instrument Assets:** 31 Draco-compressed GLBs + `VISUAL_ATTRIBUTION.md` + `manifest.json` packaged and checksum-validated across Web, Mobile, and Windows.
- **Not Yet Ported from Web (Missing on Mobile & Windows):**
  - `F-11` Culture Hub & Cultural Passport (`CultureHub.svelte` / `passport.ts`)
  - `F-12` Creator Studio & Remix (`CreativeStudio.svelte`)
  - `F-13` Learning Arcade & Quiz (`LearningArcade.svelte`)
  - Web Audio synthesizer & `.wav`/`.mp3` stem playback (Web enforces a global single-sample playback limit via `SamplePlaybackCoordinator`, while keeping Virtual Studio `CreativeStudio.svelte` multi-track playback isolated)
- **Blocked by Environment / Engine Limitations:**
  - Interactive Draco GLB 3D mesh rendering on Mobile & Windows (assets are bundled and validated; rendering requires WebGL/Filament or native 3D viewport).
  - Android APK, iOS IPA, and Windows `.exe` binary compilation (requires Android NDK, macOS/Xcode, and Windows MSVC).

## 2. Automated Verification
- `python3 scripts/verify-cross-platform-sync.py` — verifies 6 featured IDs, 54 ethnic IDs, 63 provinces, 8 regions, 31 3D models, and design tokens match across Web, Rust Core, Flutter, and Windows.
