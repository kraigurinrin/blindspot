# Repository Audit (`REPOSITORY_AUDIT.md`)

- **Audit Date:** 2026-12-13
- **Repository:** `/workspaces/blindspot`
- **Mode:** Strictly Read-Only Phase 0 Audit

---

## 1. Git State
- **Current Branch:** `main` (`main...origin/main`)
- **Requested Branch (`ntthanng`):** Does **not** exist locally or on `origin`.
- **Other Remote Branches:** `origin/feat/54-ethnic-library` (commit `3aa63f2`).
- **Uncommitted Changes:** `M README.md` (modified, unstaged).
- **Untracked Files:** None.
- **Recent Commits:**
  - `1738639` — `docs: expand README with architecture, features, and local setup`
  - `c841543` — `docs: add kraigurinrin to contributors in README.md`
  - `3aa63f2` — `feat: 54 ethnic library, wooden sound map, studio, quiz, real audio assets`
  - `8785e72` — `chore(ci): add conditional path-based builds for GitLab CI and GitHub Actions`
  - `d170357` — `ci: add path-based conditional builds to build-release workflow`
  - `c84ef88` — `feat: unify cross-platform homepage, Rust core, FFI, and CI/CD release`

**Safety Assessment:** Working tree is safe for development, provided the uncommitted `README.md` change is committed or intentionally preserved before switching branches.

---

## 2. Directory Structure & Technologies

| Path | Purpose | Technology |
|---|---|---|
| `Cargo.toml` | Rust workspace manifest | Rust (edition 2021) |
| `crates/blindspot-core/` | Shared domain primitives, `Language`, `LocalizedText`, `AppInfo`, `BlindspotError` | Rust (`serde`, `thiserror`) |
| `crates/blindspot-instruments/` | Instrument models, `ProvenanceStatus`, `SampleInstrumentRepository`, `canonical_homepage_data()` | Rust (`serde`) |
| `crates/blindspot-ffi/` | Flutter–Rust Bridge v2.11.1 API & generated glue | Rust (`flutter_rust_bridge`) |
| `apps/web/` | Web application (homepage + merged `feat/54-ethnic-library` features) | SvelteKit + TypeScript + Vite |
| `apps/mobile/` | Android & iOS application + generated `android/` and `ios/` runners | Flutter 3.50 + Dart 3.14 + FRB |
| `apps/windows/` | Native Windows desktop application | Rust + Slint 1.9 |
| `apps/server/` | Empty directory (no `Cargo.toml`, no source files) | None |
| `.github/workflows/` | CI, PR validation, security, and multi-platform `build-release.yml` | GitHub Actions |
| `.gitlab-ci.yml`, `.gitlab/ci/` | GitLab CI validation, security, conditional builds, and release | GitLab CI |
| `docs/` | `ASSET_CONTRACT.md`, `BUILD_AND_RELEASE.md` | Markdown |
| `DESIGN.md`, `ARCHITECTURE.md`, `AGENTS.md` | Canonical design system, architecture, and agent rules | Markdown |

---

## 3. Major Observations
1. **No Backend or Database Exists:** `apps/server/` is completely empty; there is no Axum/HTTP server, no SQLite database, no migrations, no authentication, and no sync engine.
2. **Homepage & Shared Core Implemented:** `crates/blindspot-core`, `crates/blindspot-instruments`, `crates/blindspot-ffi`, `apps/windows`, `apps/mobile`, and `apps/web` all compile and share canonical bilingual (`vi`/`en`) homepage/instrument data.
3. **CI/CD Ready:** Both GitHub Actions (`.github/workflows/build-release.yml` with Filebin → Sendit.sh fallback and path filtering) and GitLab CI (`.gitlab/ci/build.yml`) are configured.
