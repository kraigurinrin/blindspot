# Module Inventory (`MODULE_INVENTORY.md`)

| Module | Location | Responsibility | Status | Notes |
|---|---|---|---|---|
| `blindspot-core` | `crates/blindspot-core/` | Language, `LocalizedText`, `AppInfo`, `AppConfig`, `BlindspotError` | **IMPLEMENTED** | Clean, zero UI deps, 2 unit tests |
| `blindspot-instruments` | `crates/blindspot-instruments/` | Instrument model, provenance, validation, `SampleInstrumentRepository`, `canonical_homepage_data()` | **IMPLEMENTED** | In-memory sample data only; formatting diff in `lib.rs:398` |
| `blindspot-ffi` | `crates/blindspot-ffi/` | FRB v2.11.1 bindings for Flutter | **IMPLEMENTED** | Exposes 5 functions; 1 unit test |
| `apps/windows` | `apps/windows/` | Native Rust + Slint homepage | **IMPLEMENTED** | Consumes `blindspot-core` & `blindspot-instruments`; formatting diff in `main.rs:83` |
| `apps/mobile` | `apps/mobile/` | Flutter Android/iOS homepage + FRB | **IMPLEMENTED** | 2 widget tests pass; `flutter analyze` has 12 deprecation info notices (`package:flutter/material.dart`) |
| `apps/web` | `apps/web/` | SvelteKit + TS web app | **IMPLEMENTED** | `svelte-check` (0 errors/warnings) + `vite build` pass |
| `apps/server` | `apps/server/` | Backend API | **NOT_IMPLEMENTED** | Empty directory |
| Local & Server SQLite | — | Persistence & migrations | **NOT_IMPLEMENTED** | No SQLite crate or `.sql` migrations |
| Auth & Identity | — | Username/password, Argon2id, sessions | **NOT_IMPLEMENTED** | — |
| Audio & Storage | — | WAV/FLAC master, MP3/Opus derivatives, S3 | **NOT_IMPLEMENTED** | — |
| Offline Sync | — | Entity/op sync & resumable uploads | **NOT_IMPLEMENTED** | — |
