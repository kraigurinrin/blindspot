# Blindspot — Build & Release Guide

This document describes how Blindspot builds and distributes packages for **Web**, **Android**, **iOS**, and **Windows** via [build-release.yml](../.github/workflows/build-release.yml).

---

## 1. Triggering a Manual Build

1. Open **Actions → Build & Release** in GitHub.
2. Click **Run workflow**.
3. Select `upload_method`:
   - **`filebin`** *(default)* — Uploads all built packages to a unique `https://filebin.net/blindspot-<run_id>/` bin and prints direct download URLs in the workflow summary.
   - **`artifacts`** — Retains packages only as GitHub Actions Artifacts (14-day retention).
   - **`both`** — Uploads to both Filebin.net and GitHub Actions Artifacts.

Automatic triggers:
- **Push to `main`:** Runs all jobs and distributes to Filebin.net + GitHub Artifacts.
- **Pull requests targeting `main`:** Runs all jobs and uploads **GitHub Artifacts only** (untrusted PRs never upload to public Filebin.net).

---

## 2. Output Packages

| Platform | Runner | Package Name |
|---|---|---|
| **Web** | `ubuntu-latest` | `blindspot-web-<version>-<sha>.zip` |
| **Android** | `ubuntu-latest` | `blindspot-android-<version>-<sha>.apk` (includes `libblindspot_ffi.so` for `arm64-v8a`, `armeabi-v7a`, `x86_64`) |
| **iOS** | `macos-latest` | `blindspot-ios-<version>-<sha>-unsigned.ipa` |
| **Windows** | `windows-latest` | `blindspot-windows-<version>-<sha>.zip` (contains `blindspot-windows.exe`) |

---

## 3. Downloading Packages

- **From Filebin.net:** Open the workflow run's **Summary** tab and click the direct `https://filebin.net/blindspot-<run_id>/<filename>` links. **Note:** Filebin.net is temporary storage; download packages promptly.
- **From GitHub Artifacts:** Scroll to **Artifacts** at the bottom of the workflow run summary and download `blindspot-web`, `blindspot-android`, `blindspot-ios`, or `blindspot-windows`.

---

## 4. iOS Signing Limitations

The iOS job produces an **unsigned IPA** (`--no-codesign`) without requiring Apple Developer certificates or provisioning profiles. An unsigned IPA **cannot** be installed directly on stock iOS devices or submitted to the App Store without re-signing with a valid Apple Developer identity.

---

## 5. Reproducing Builds Locally

- **Shared Rust Core:**
  ```bash
  cargo fmt --check && cargo check --workspace && cargo test --workspace
  ```
- **Web (`apps/web`):**
  ```bash
  cd apps/web && npm ci && npm run check && npm run build
  ```
- **Android (`apps/mobile`):** Requires Flutter SDK, Java 17, Android SDK + NDK, and `cargo-ndk`:
  ```bash
  cargo ndk -t arm64-v8a -t armeabi-v7a -t x86_64 -o apps/mobile/android/app/src/main/jniLibs build -p blindspot-ffi --release
  cd apps/mobile && flutter pub get && flutter build apk --release
  ```
- **iOS (`apps/mobile`):** Requires macOS + Xcode + CocoaPods + `aarch64-apple-ios` Rust target:
  ```bash
  cargo build -p blindspot-ffi --target aarch64-apple-ios --release
  cd apps/mobile && flutter pub get && flutter build ios --release --no-codesign
  ```
- **Windows (`apps/windows`):** Requires Rust MSVC toolchain on Windows:
  ```bash
  cargo build -p blindspot-windows --release
  ```
