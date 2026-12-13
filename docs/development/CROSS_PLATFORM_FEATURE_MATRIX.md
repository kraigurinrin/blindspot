# Cross-Platform Feature Matrix (`CROSS_PLATFORM_FEATURE_MATRIX.md`)

**Reference Product:** Web (`apps/web/`, SvelteKit + TypeScript)

| Feature ID | Feature Name | Web (`apps/web`) | Android / iOS (`apps/mobile`) | Windows (`apps/windows`) | Shared Rust Core | Status | Differences & Notes |
|---|---|---|---|---|---|---|---|
| `F-01` | **Header, Bilingual (`EN \| VI`) & Theme (`System \| Light \| Dark`)** | `SiteHeader.svelte` + `theme/store.ts` + `i18n/store.ts` | `BlindspotAppBar` + `BlindspotPalette` + `PreferencesStore` | `home.slint` + `prefs.rs` | `blindspot-core::Language`, `ThemePreference` | **COMPLETE** | English + System theme default on first launch; Light/Dark/System & EN/VI persist locally and independently |
| `F-02` | **Hero Section** | `HeroSection.svelte` | `HeroSection` (`hero_section.dart`) | `home.slint` hero band | `canonical_homepage_data()` | **COMPLETE** | Identical copy, CTAs, and lacquer emblem motif |
| `F-03` | **Featured Instruments (6)** | `FeaturedInstruments.svelte` | `FeaturedInstrumentsSection` | `home.slint` + `main.rs` | `SampleInstrumentRepository` | **COMPLETE** | Same 6 IDs (`dan-bau`, `dan-tranh`, `dan-tinh`, `khen-mong`, `cong-chieng`, `dan-trung`) |
| `F-04` | **54 Ethnic Groups Library** | `LibraryExplorer.svelte` | `EthnicLibrarySection` | `home.slint` + `main.rs` | `ethnic_54.rs` (54 groups) | **PARTIAL** | Web includes Web Audio playback & 3D slot inspector; Mobile/Windows show catalog + 3D GLB status |
| `F-05` | **3D Instrument GLB Assets (31)** | `static/assets/instruments/` | `assets/instruments/` + `asset_3d_service.dart` | `build.rs` + `assets.rs` | `assets.rs` + `blindspot-ffi` | **PARTIAL** | All 4 platforms bundle & validate 31 Draco GLBs; interactive 3D mesh rendering deferred |
| `F-06` | **Categories & Cultural Regions** | `CategoriesRegions.svelte` | `CategoriesRegionsSection` | `home.slint` | `canonical_homepage_data()` | **COMPLETE** | 4 families + 4 regions synchronized |
| `F-07` | **Music Lab Preview** | `MusicLabPreview.svelte` | `MusicLabPreviewSection` | `home.slint` | `canonical_homepage_data()` | **COMPLETE** | Interactive 3-scale switcher (`hoi-bac`, `hoi-nam`, `dan-bau-harmonics`) |
| `F-08` | **AI Recognition Preview** | `AiRecognitionPreview.svelte` | `AiRecognitionPreviewSection` | `home.slint` | `canonical_homepage_data()` | **COMPLETE** | Conceptual 3-step roadmap preview (inference inactive) |
| `F-09` | **Cultural Heritage Mission** | `HeritageMission.svelte` | `HeritageMissionSection` | `home.slint` | `canonical_homepage_data()` | **COMPLETE** | 3 preservation pillars (`I`, `II`, `III`) |
| `F-10` | **Wooden Sound Map** | `SoundMap.svelte` (`vietnamMap.ts`) | `SoundMapSection` (`sound_map_section.dart`) | `home.slint` + `main.rs` | `sound_map.rs` (8 regions, 63 provinces) | **PARTIAL** | Interactive 63-province / 8-region map, search, ethnic links, and soundscape/instrument metadata ported offline; Web Audio synth playback remains Web-only |
| `F-11` | **Culture Hub & Passport** | `CultureHub.svelte` (`passport.ts`) | — | — | — | **MISSING** | Web-only (`CultureHub` + localStorage passport) |
| `F-12` | **Creator Studio & Remix** | `CreativeStudio.svelte` | — | — | — | **MISSING** | Web-only (Web Audio API sequencer & sample packs; explicitly excluded from global single-sample playback limit) |
| `F-13` | **Learning Arcade & Quiz** | `LearningArcade.svelte` | — | — | — | **MISSING** | Web-only (listening quiz & score tracking; uses `SamplePlaybackCoordinator`) |
| `F-14` | **Global Single Sample Playback Limit** | `SamplePlaybackCoordinator` (`sampleCoordinator.ts` + `synth.ts`) | — (no audio engine) | — (no audio engine) | — | **NOT_APPLICABLE** | Enforces at most 1 active sample (`playAssetOrSynth`, `playInstrumentPhrase`, hotspot previews) on Web; Virtual Studio (`F-12`) isolated; Mobile/Windows have no audio engine yet |
