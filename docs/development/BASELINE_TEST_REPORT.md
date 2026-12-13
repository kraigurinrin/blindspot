# Baseline Test Report (`BASELINE_TEST_REPORT.md`)

## Environment & Toolchains
- **OS:** Linux (GitHub Codespace)
- **Rust:** `rustc 1.100.1`, `cargo 1.100.1`
- **Flutter / Dart:** `Flutter 3.50.3` (`stable`), `Dart 3.14.3`
- **Node / npm:** `v24.22.2` / `11.19.1`

## Commands Executed

| Target | Command | Exit Code | Result |
|---|---|---|---|
| **Rust Formatting** | `cargo fmt --check` | `1` | **FAILED** — formatting diffs in `apps/windows/src/main.rs:83` and `crates/blindspot-instruments/src/lib.rs:398` |
| **Flutter Tests** | `cd apps/mobile && flutter test` | `0` | **PASSED** — 2/2 widget tests passed |
| **Web Check & Build** | `cd apps/web && npm run check && npm run build` | `0` | **PASSED** — `svelte-check` 0 errors/0 warnings; `vite build` succeeded |

## Build Limitations
- **Android APK / iOS IPA / Windows `.exe`:** Cannot be compiled in this Linux container without Android NDK, macOS/Xcode, or Windows MSVC.
