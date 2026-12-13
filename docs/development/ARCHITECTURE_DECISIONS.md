# Architecture Decisions (`ARCHITECTURE_DECISIONS.md`)

- **Phase:** 1 (Architecture Foundation)
- **Branch:** `ntthanng`

## 1. Modular Monolith in Rust (`apps/server`)
- **Decision:** Build `apps/server` as a single deployable Rust + Axum modular monolith depending on `crates/blindspot-core` and `crates/blindspot-instruments`.
- **Rationale:** Matches confirmed architecture, avoids microservices overhead, and shares domain types/validation directly with native clients.
- **Alternatives Considered:** Separate microservices (rejected as premature for offline-first SQLite architecture).

## 2. Dependency Direction
- **Decision:** Enforce `Clients → Backend API → Application Services → Core Domain`. Core crates (`blindspot-core`, `blindspot-instruments`) must never depend on Axum, SQLite, FFmpeg, Flutter, Slint, or SvelteKit.

## 3. API & Error Conventions
- **Versioning:** All HTTP endpoints live under `/api/v1`.
- **Error Envelope:** `{ "error": { "code": "<snake_case>", "message": "<human_readable>" } }` mapped from `BlindspotError` via `ApiError::IntoResponse`.
- **Pagination (Future):** Cursor or `limit`/`offset` with explicit `total` metadata.
- **Identifiers & Timestamps (Future):** Stable string/UUID IDs and ISO-8601 UTC timestamps (`YYYY-MM-DDTHH:MM:SSZ`).

## 4. Deferred to Phase 2+
- SQLite persistence & migrations (`blindspot-storage`), Argon2id auth & multi-device sessions, audio storage/transcoding (self-hosted → S3), moderation, rights/consent, and offline sync.
