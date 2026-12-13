#!/usr/bin/env python3
"""Verifies cross-platform consistency across Web, Rust Core, Flutter, and Windows."""

import json
import os
import re
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))


def read(rel: str) -> str:
    with open(os.path.join(ROOT, rel), "r", encoding="utf-8") as f:
        return f.read()


def main() -> int:
    # 1. Verify 6 Featured Instrument IDs match between Web and Rust Core
    web_hp = read("apps/web/src/lib/data/homepage.ts")
    rust_inst = read("crates/blindspot-instruments/src/lib.rs")

    expected_featured = [
        "dan-bau",
        "dan-tranh",
        "dan-tinh",
        "khen-mong",
        "cong-chieng",
        "dan-trung",
    ]
    for fid in expected_featured:
        assert f"id: '{fid}'" in web_hp, f"Missing '{fid}' in Web homepage.ts"
        assert f'id: "{fid}".to_string()' in rust_inst, f"Missing '{fid}' in Rust lib.rs"

    # 2. Verify 54 Ethnic Group count in both Web and Rust Core
    web_ethnic = read("apps/web/src/lib/data/ethnic54.ts")
    rust_ethnic = read("crates/blindspot-instruments/src/ethnic_54.rs")
    web_ethnic_ids = set(re.findall(r"index:\s*\d+,\s*id:\s*'([^']+)'", web_ethnic))
    rust_ethnic_ids = set(re.findall(r'EthnicGroupRecord\s*\{\s*index:\s*\d+,\s*id:\s*"([^"]+)"', rust_ethnic))
    assert len(web_ethnic_ids) == 54, f"Expected 54 Web ethnic IDs, got {len(web_ethnic_ids)}"
    assert len(rust_ethnic_ids) == 54, f"Expected 54 Rust ethnic IDs, got {len(rust_ethnic_ids)}"
    assert web_ethnic_ids == rust_ethnic_ids, "Web and Rust 54 ethnic IDs diverged!"

    # 3. Verify 31 3D GLB manifest entries
    manifest = json.loads(read("assets/instruments/manifest.json"))
    assert len(manifest["instruments"]) == 31, "Expected 31 3D models in manifest.json"

    # 4. Verify Cream, Coffee & Ink palette tokens across Web, Flutter, and Windows
    web_css = read("apps/web/src/lib/styles/tokens.css").lower()
    flutter_theme = read("apps/mobile/lib/theme/blindspot_theme.dart").lower()
    slint_ui = read("apps/windows/ui/home.slint").lower()

    for hex_code in ["fbf5e7", "3d2800", "604106", "000000"]:
        assert hex_code in web_css, f"Missing #{hex_code} in Web tokens.css"
        assert hex_code in flutter_theme, f"Missing 0xFF{hex_code} in Flutter theme"
        assert hex_code in slint_ui, f"Missing #{hex_code} in Windows home.slint"

    # 5. Verify 8 Sound Map regions and 63 provinces match between Web and Rust Core
    web_map = read("apps/web/src/lib/data/vietnamMap.ts")
    rust_sound_map = read("crates/blindspot-instruments/src/sound_map.rs")
    rust_provinces = json.loads(read("crates/blindspot-instruments/data/vietnam_provinces.json"))

    web_prov_ids = set(re.findall(r'"id":\s*"([^"]+)"', web_map))
    rust_prov_ids = {p["id"] for p in rust_provinces}
    assert len(web_prov_ids) == 63, f"Expected 63 Web province IDs, got {len(web_prov_ids)}"
    assert len(rust_prov_ids) == 63, f"Expected 63 Rust province IDs, got {len(rust_prov_ids)}"
    assert web_prov_ids == rust_prov_ids, "Web and Rust 63 province IDs diverged!"

    expected_regions = [
        "tay-bac",
        "dong-bac",
        "dong-bang-bac-bo",
        "bac-trung-bo",
        "nam-trung-bo",
        "tay-nguyen",
        "dong-nam-bo",
        "dong-bang-scl",
    ]
    for rid in expected_regions:
        assert f'id: "{rid}".into()' in rust_sound_map, f"Missing region '{rid}' in Rust sound_map.rs"

    # 6. Verify English default & Dark Mode across Web, Rust Core, Flutter, and Windows
    rust_core = read("crates/blindspot-core/src/lib.rs")
    web_i18n = read("apps/web/src/lib/i18n/store.ts")
    web_theme = read("apps/web/src/lib/theme/store.ts")
    flutter_prefs = read("apps/mobile/lib/services/preferences_service.dart")
    win_prefs = read("apps/windows/src/prefs.rs")

    assert "default_language: Language::En" in rust_core, "Rust Core must default to English"
    assert "return 'en';" in web_i18n, "Web i18n store must default to English"
    assert "[data-theme='dark']" in web_css, "Web tokens.css missing dark theme"
    assert "readInitialPreference" in web_theme and "'system'" in web_theme, "Web theme store must default to system"
    assert "BlindspotTheme.dark()" in read("apps/mobile/lib/main.dart"), "Flutter MaterialApp missing darkTheme"
    assert "this.locale = AppLocale.en" in flutter_prefs, "Flutter prefs must default to English"
    assert "this.themeMode = ThemeMode.system" in flutter_prefs, "Flutter prefs must default to System"
    assert "language: Language::En" in win_prefs, "Windows prefs must default to English"
    assert "theme: ThemePreference::System" in win_prefs, "Windows prefs must default to System"
    assert "is-dark" in slint_ui and "set-theme-mode" in slint_ui, "Windows Slint UI missing dark mode"

    print("Cross-platform consistency verified: 6 featured IDs, 54 ethnic IDs, 63 provinces, 8 regions, 31 3D models, design tokens, English default, and Dark Mode match.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
