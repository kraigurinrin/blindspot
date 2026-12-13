# Blindspot — Build & Release Guide

This document describes how Blindspot builds and distributes packages for **Web**, **Android**, **iOS**, and **Windows** via [build-release.yml](../.github/workflows/build-release.yml).

---

## 1. Trigger & Distribution Behavior

| Trigger / Selection | Public Upload (`Filebin → Sendit.sh`) | GitHub Artifacts |
|---|---|---|
| **Push to `main`** | **Yes (default)** | No (skipped) |
| **Manual (`filebin`, default)** | **Yes** | No (skipped) |
| **Manual (`artifacts`)** | No (skipped) | **Yes** (14-day retention) |
| **Manual (`both`)** | **Yes** | **Yes** (14-day retention) |
| **Pull request to `main`** | No (never published publicly) | No (build & test validation only) |

> **No Silent Artifact Fallback:** If both Filebin.net and Sendit.sh fail, the workflow fails visibly and does **not** silently fall back to GitHub Artifacts.

---

## 2. Triggering a Manual Build

1. Open **Actions → Build & Release** in GitHub.
2. Click **Run workflow**.
3. Choose `upload_method`:
   - `filebin` *(default)* — Uploads all platform packages to `https://filebin.net/blindspot-<run_id>/`.
   - `artifacts` — Uploads packages to GitHub Actions Artifacts only.
   - `both` — Uploads to both Filebin.net and GitHub Actions Artifacts.

---

## 3. Output Packages

| Platform | Runner | Package Name |
|---|---|---|
| **Web** | `ubuntu-latest` | `blindspot-web-<version>-<sha>.zip` |
| **Android** | `ubuntu-latest` | `blindspot-android-<version>-<sha>.apk` (includes `libblindspot_ffi.so` for `arm64-v8a`, `armeabi-v7a`, `x86_64`) |
| **iOS** | `macos-latest` | `blindspot-ios-<version>-<sha>-unsigned.ipa` |
| **Windows** | `windows-latest` | `blindspot-windows-<version>-<sha>.zip` (contains `blindspot-windows.exe`) |

---

## 4. Downloading Packages & Automatic Fallback (Filebin.net → Sendit.sh)

1. **Primary (Filebin.net):** Packages are uploaded to `https://filebin.net/blindspot-<run_id>/<filename>`.
2. **Automatic Fallback (Sendit.sh):** If Filebin.net returns **HTTP 507 (Insufficient Storage)** or a `4xx` error (immediate fallback, no wasted retries), or fails after 3 attempts on transient `5xx`/connection errors, `.github/scripts/upload-package.sh` automatically uploads the package to `https://sendit.sh` via `curl -T`.
3. **Retrieving Links:** Open the workflow run's **Summary** tab. The **Platform Matrix** table lists the actual `Upload Provider` (`filebin` or `sendit`), `Download URL`, and any `Filebin Notes` for each platform independently.
4. **Temporary Storage:** Both Filebin.net and Sendit.sh are temporary external file-sharing services with no guaranteed retention or availability—download packages promptly.
5. **If Both Providers Fail:** The job fails with both provider errors. Rerun the workflow manually with `upload_method=artifacts` or `upload_method=both`.
6. **From GitHub Artifacts:** When `artifacts` or `both` is selected, download `blindspot-web`, `blindspot-android`, `blindspot-ios`, or `blindspot-windows` from the **Artifacts** section at the bottom of the workflow run.

---

## 5. Platform Requirements & Limitations

- **Linux Rust Core (`ubuntu-latest`):** Requires `pkg-config` and `libfontconfig1-dev` for `yeslogic-fontconfig-sys` (pulled in by `slint` in `apps/windows`).
- **Android (`apps/mobile`):** Requires Java 17, Android SDK (`platform-tools`, `platforms;android-35`, `build-tools;35.0.0`, `ndk;26.3.11579264`), Flutter stable, Rust Android targets (`aarch64-linux-android`, `armv7-linux-androideabi`, `x86_64-linux-android`), and `cargo-ndk`.
- **iOS (`apps/mobile`):** Built unsigned (`--no-codesign`) on `macos-latest` without Apple signing secrets. An unsigned `.ipa` **cannot** be installed directly on stock iOS devices or submitted to the App Store without re-signing with a valid Apple Developer certificate and provisioning profile.
- **Windows (`apps/windows`):** Built natively with Rust MSVC (`stable-x86_64-pc-windows-msvc`) and Slint (`blindspot-windows.exe` + standard Windows system runtime).

---

## 6. Reproducing Builds Locally

- **Shared Rust Core:**
  ```bash
  cargo fmt --check && cargo check --workspace && cargo test --workspace
  ```
- **Web (`apps/web`):**
  ```bash
  cd apps/web && npm ci && npm run check && npm run build
  ```
- **Android (`apps/mobile`):**
  ```bash
  cargo ndk -t arm64-v8a -t armeabi-v7a -t x86_64 -o apps/mobile/android/app/src/main/jniLibs build -p blindspot-ffi --release
  cd apps/mobile && flutter pub get && flutter build apk --release
  ```
- **iOS (`apps/mobile`, macOS + Xcode):**
  ```bash
  cargo build -p blindspot-ffi --target aarch64-apple-ios --release
  cd apps/mobile && flutter pub get && flutter build ios --release --no-codesign
  ```
- **Windows (`apps/windows`, Windows MSVC):**
  ```bash
  cargo build -p blindspot-windows --release
  ```
