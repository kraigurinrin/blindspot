# Cross-Platform 3D Instrument Assets (`CROSS_PLATFORM_3D_ASSETS.md`)

## 1. Canonical Asset Directory & Manifest
- **Canonical Source:** `assets/instruments/<instrument-id>/model.glb` and `assets/instruments/<instrument-id>/VISUAL_ATTRIBUTION.md` (31 instruments total).
- **Manifest:** `assets/instruments/manifest.json` (`id`, `model_path`, `format: "glb"`, `compression: "draco"`, `attribution_path`, `size_bytes`, `sha256`).
- **Rust Core Access:** `crates/blindspot-instruments/src/assets.rs` embeds `manifest.json` via `list_3d_assets()` / `find_3d_asset(id)` with zero filesystem or UI dependencies, and `crates/blindspot-ffi` exposes `get_3d_assets()`.

---

## 2. Platform Packaging Strategy

| Platform | Packaging Mechanism | Runtime Path |
|---|---|---|
| **Web (`apps/web`)** | Synced to `apps/web/static/assets/instruments/` via `scripts/sync-3d-assets.sh`; included in static build (`build/`) | `/assets/instruments/<id>/model.glb` |
| **Android & iOS (`apps/mobile`)** | Synced to `apps/mobile/assets/instruments/` and declared in `pubspec.yaml` `assets:` | `rootBundle.load('assets/instruments/<id>/model.glb')` |
| **Windows (`apps/windows`)** | `build.rs` copies `../../assets/instruments/` into `target/<profile>/assets/instruments/` | `assets/instruments/<id>/model.glb` (next to `.exe` in release, `CARGO_MANIFEST_DIR` in dev) |

---

## 3. Draco Compatibility & Rendering Limitations
All 31 `model.glb` files are **glTF 2.0 binary (`glTF` v2) with Draco mesh compression**.
- **Web (`apps/web`):** Currently serves all 31 `.glb` and `VISUAL_ATTRIBUTION.md` files statically and displays the 3D slot URL alongside the interactive SVG anatomy inspector (no Three.js/Draco decoder added yet).
- **Android & iOS (`apps/mobile`):** Packages all 31 `.glb` + attribution files and validates GLB v2 headers at runtime via `Instrument3dAssetService`, displaying asset status and honest notice that interactive Draco 3D mesh rendering requires a WebGL/Filament viewer in a future phase.
- **Windows (`apps/windows`):** Packages all 31 `.glb` + attribution files next to the binary and validates GLB v2 headers at runtime via `assets::inspect_instrument_3d_asset`, noting honestly that Slint does not natively render Draco-compressed GLB meshes.

---

## 4. Asset Update & Validation Procedure
1. Add or update `model.glb` and `VISUAL_ATTRIBUTION.md` under `assets/instruments/<id>/`.
2. Regenerate `assets/instruments/manifest.json`.
3. Sync to Web and Mobile:
   ```bash
   bash scripts/sync-3d-assets.sh
   ```
4. Validate all 31 GLB headers, attributions, and SHA-256 checksums:
   ```bash
   python3 scripts/validate-3d-assets.py
   ```
