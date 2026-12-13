# Blindspot — Cross-Platform Architecture (`ARCHITECTURE.md`)

> **Status:** Foundation Implemented (v0.1.0)  
> **Target Platforms:** Web (SvelteKit + TS), Android & iOS (Flutter + Rust FFI), Windows Desktop (Rust + Slint)

---

## 1. Platform Responsibilities & Architecture

| Platform | Technology | Entrypoint | Shared Rust Integration |
|---|---|---|---|
| **Web** | SvelteKit + TypeScript | `apps/web/` | Retains TS data contracts; future WASM via `blindspot-wasm` |
| **Android** | Flutter + Dart | `apps/mobile/android/` | Calls `crates/blindspot-ffi` via `flutter_rust_bridge` |
| **iOS** | Flutter + Dart | `apps/mobile/ios/` | Calls `crates/blindspot-ffi` via `flutter_rust_bridge` |
| **Windows** | Native Rust + Slint | `apps/windows/` | Directly links `blindspot-core` and `blindspot-instruments` |
| **Shared Core** | Rust Workspace | `crates/` | Platform-agnostic domain, validation, and data models |

---

## 2. Repository Structure

```text
blindspot/
├── Cargo.toml                        # Rust workspace manifest
├── DESIGN.md                         # Canonical visual identity & design tokens
├── ARCHITECTURE.md                   # This document
├── apps/
│   ├── web/                          # SvelteKit + TypeScript homepage
│   ├── mobile/                       # Flutter Android & iOS app + FRB bindings
│   └── windows/                      # Native Rust + Slint Windows desktop app
└── crates/
    ├── blindspot-core/               # Language, LocalizedText, AppInfo, AppConfig, BlindspotError
    ├── blindspot-instruments/        # Instrument, InstrumentCategory, ProvenanceStatus, Repository
    └── blindspot-ffi/                # Flutter–Rust Bridge API & generated glue
```

---

## 3. Data Flow Between Layers

```mermaid
flowchart TB
  subgraph Core["Shared Rust Core"]
    CoreCrate["blindspot-core\n(Language, AppInfo, Errors)"]
    InstCrate["blindspot-instruments\n(Instrument, Validation, SampleRepo)"]
  end

  subgraph Clients["Native & Web Clients"]
    Win["apps/windows\n(Rust + Slint)"]
    Ffi["crates/blindspot-ffi\n(FRB v2.11.1)"]
    Mob["apps/mobile\n(Flutter Android / iOS)"]
    Web["apps/web\n(SvelteKit + TS)"]
  end

  InstCrate --> CoreCrate
  Win --> CoreCrate
  Win --> InstCrate
  Ffi --> CoreCrate
  Ffi --> InstCrate
  Mob -->|Generated Dart FFI| Ffi
```

### Cross-Platform Data Consistency
All clients use compatible instrument structures:
- Stable `id` and `catalog_code` (`dan-bau` / `BS-CHORD-01`, etc.)
- Bilingual `vi` / `en` `LocalizedText` (`name`, `region`, `description`, `acoustic_highlight`)
- Organological `InstrumentCategory` (`Chordophone`, `Aerophone`, `Idiophone`, `Membranophone`)
- `MediaReference` (`illustration_key`, optional 3D `.glb` URI, optional audio URI, attribution)
- `ProvenanceStatus` (`DevelopmentSample`, `Reviewed`, `Verified`) so sample development records are never presented as peer-reviewed archival claims.

---

## 4. Flutter–Rust Bridge (`crates/blindspot-ffi`)

Exposed minimal API in `crates/blindspot-ffi/src/api.rs`:
- `get_app_info() -> FfiAppInfo`
- `get_supported_languages() -> Vec<FfiLanguageOption>`
- `get_instruments() -> Result<Vec<FfiInstrument>, String>`
- `get_instrument_by_id(id: String) -> Result<FfiInstrument, String>`

`apps/mobile/lib/services/rust_bridge_service.dart` defines `BlindspotCoreGateway` and `FrbBlindspotGateway` so Flutter UI widgets never depend directly on generated FRB internals.

### Regenerating Bindings
```bash
cd apps/mobile
flutter_rust_bridge_codegen generate
```
Configuration lives in `apps/mobile/flutter_rust_bridge.yaml`.

---

## 5. Build & Verification Commands

### Rust Workspace (`crates/*` and `apps/windows`)
```bash
cargo fmt --check
cargo check --workspace
cargo test --workspace
```

### Flutter Android / iOS (`apps/mobile`)
```bash
cd apps/mobile
flutter pub get
flutter analyze
flutter test
# On host with Android SDK:
flutter build apk --debug
# On macOS with Xcode:
flutter build ios --no-codesign
```

### Windows Native (`apps/windows`)
```bash
# On Windows (or cross-check on Linux):
cargo check -p blindspot-windows
cargo build -p blindspot-windows --release
```

### Web (`apps/web`)
```bash
cd apps/web
npm run check
npm run build
```

---

## 6. Toolchain Requirements & Known Limitations
- **Rust (`1.100.1+`) & `flutter_rust_bridge_codegen (2.11.1)`**: Required for workspace builds and binding regeneration.
- **Flutter (`3.50+`)**: Required for Dart analysis, widget tests, and mobile builds.
- **Android SDK / NDK**: Not installed in this Linux container; `flutter build apk` requires Android SDK + `cargo-ndk` / NDK.
- **iOS (Xcode / CocoaPods)**: Requires macOS with Xcode; cannot be built in a Linux container.
- **Windows Native EXE**: `apps/windows` compiles and passes `cargo check` / `cargo test` on Linux, while producing a Windows `.exe` requires a Windows host or `x86_64-pc-windows-msvc`/`gnu` target toolchain.
- **Future Modules (Not Implemented in Phase 1):** Full Digital Museum detail pages, Three.js `.glb` 3D Explorer, Rust DSP Music Lab, AI Recognition service, Heritage Map, CMS, SQLite offline cache, and BLE/Wi-Fi Local Sync.
