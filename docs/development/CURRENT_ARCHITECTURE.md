# Current Architecture (`CURRENT_ARCHITECTURE.md`)

## 1. Actual vs. Intended Architecture

### What Actually Exists
- **Shared Rust Core (`crates/`):**
  - `blindspot-core`: `Language`, `LocalizedText`, `AppInfo`, `AppConfig`, `BlindspotError`.
  - `blindspot-instruments`: `Instrument`, `InstrumentCategory`, `ProvenanceStatus`, `MediaReference`, `InstrumentRepository` trait, `SampleInstrumentRepository` (in-memory), and `canonical_homepage_data()`.
  - `blindspot-ffi`: Exposes `get_app_info()`, `get_supported_languages()`, `get_homepage_data()`, `get_instruments()`, `get_instrument_by_id(id)` via `flutter_rust_bridge` `2.11.1`.
- **Native Clients:**
  - `apps/windows`: Native Rust + Slint (`ui/home.slint`, `src/main.rs`) directly linking `blindspot-core` and `blindspot-instruments`.
  - `apps/mobile`: Flutter (`android/`, `ios/`) calling `crates/blindspot-ffi` via `FrbBlindspotGateway` (`lib/services/rust_bridge_service.dart`).
- **Web Client (`apps/web`):**
  - SvelteKit + TypeScript consuming local TS data (`src/lib/data/homepage.ts`) and static assets.

### What Does NOT Exist Yet
- **Backend (`apps/server/`):** Empty directory. No HTTP framework, no auth, no moderation, no audio upload/transcoding, no sync endpoints.
- **Database (Local & Server SQLite):** No `rusqlite` / `sqlx` / migrations / WAL configuration anywhere in `Cargo.toml` or `crates/`.
- **Audio & Storage:** No WAV/FLAC preservation pipeline, no FFmpeg/transcoding, no S3/local storage abstraction.
- **Offline-first & Sync:** No outbox/inbox, no sync queue, no resumable uploads.
