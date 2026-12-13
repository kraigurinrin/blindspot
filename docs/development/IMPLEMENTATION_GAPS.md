# Implementation Gaps (`IMPLEMENTATION_GAPS.md`)

| Requirement | Status | Existing Implementation | Missing Components |
|---|---|---|---|
| **Homepage (Web, Mobile, Windows)** | **IMPLEMENTED** | `apps/web`, `apps/mobile`, `apps/windows` | — |
| **Bilingual Localization (`vi`/`en`)** | **IMPLEMENTED** | `blindspot-core::Language`, `LocalizedText`, Web/Mobile/Windows switchers | — |
| **Shared Rust Core & FRB** | **IMPLEMENTED** | `crates/blindspot-core`, `crates/blindspot-instruments`, `crates/blindspot-ffi` | — |
| **Identity & Auth (Username/Password, Argon2id, Roles, Multi-device)** | **NOT_IMPLEMENTED** | None | `apps/server` auth endpoints, Argon2id, session/device tables, client token storage |
| **Archive Visibility (Public/Private/Restricted)** | **NOT_IMPLEMENTED** | `ProvenanceStatus` only | Visibility enum, ACL enforcement in backend & SQLite |
| **Audio Storage (WAV/FLAC Master + MP3/Opus Derivatives, Self-hosted → S3)** | **NOT_IMPLEMENTED** | `MediaReference` URI fields only | Storage trait, local/S3 backends, FFmpeg transcoding, checksums |
| **Community (Submit a Sound, Showcase, Timestamp Comments)** | **NOT_IMPLEMENTED** | UI preview placeholders only | Backend routes, DB tables, client forms |
| **Moderation Workflow** | **NOT_IMPLEMENTED** | None | Moderation queue, curator/moderator endpoints & UI |
| **Rights & Licensing (CC, Attribution, Consent, Derivative Rules)** | **NOT_IMPLEMENTED** | None | License & consent models, derivative permission validation |
| **Offline-First SQLite & Entity/Op Sync** | **NOT_IMPLEMENTED** | `InstrumentRepository` trait | `blindspot-storage` (SQLite + WAL), `blindspot-sync` (outbox/inbox, resumable uploads) |
