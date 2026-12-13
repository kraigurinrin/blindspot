# Technical Debt (`TECHNICAL_DEBT.md`)

## CRITICAL
- **No Backend or Database Layer:** `apps/server/` is empty and no SQLite schema/migrations exist, blocking identity, persistence, audio storage, moderation, and sync.

## HIGH
- **No Authentication or Authorization:** No username/password registration, Argon2id hashing, session/device management, or role enforcement (`Member`, `Curator`, `Moderator`, `Admin`).
- **No Audio Storage Abstraction:** No preservation master (WAV/FLAC) vs. streaming derivative (MP3/OGG/Opus) pipeline or self-hosted/S3-compatible storage backend.

## MEDIUM
- **`cargo fmt --check` Failing:** Formatting diffs exist in `apps/windows/src/main.rs:83` and `crates/blindspot-instruments/src/lib.rs:398`.
- **Unused Workspace Field Warning:** `Cargo.toml:14` (`authors = ["Blindspot Contributors"]`) triggers `cargo::unused_workspace_package_fields`.
- **Flutter Deprecation Notices:** `flutter analyze` reports 12 `deprecated_member_use` info notices for `package:flutter/material.dart` in Flutter 3.50.3 (`package:material_ui/material_ui.dart` recommended).
- **Web Data Duplication:** `apps/web/src/lib/data/homepage.ts` duplicates `crates/blindspot-instruments` data in TypeScript rather than consuming a generated contract.

## LOW
- **Uncommitted `README.md`:** `git status` shows `M README.md` on `main`.
