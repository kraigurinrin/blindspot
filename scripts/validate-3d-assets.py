#!/usr/bin/env python3
"""Validates canonical 3D instrument assets, GLB headers, attributions, and platform sync."""

import hashlib
import json
import os
import struct
import sys

ROOT = os.path.abspath(os.path.join(os.path.dirname(__file__), ".."))
CANON_DIR = os.path.join(ROOT, "assets", "instruments")
WEB_DIR = os.path.join(ROOT, "apps", "web", "static", "assets", "instruments")
MOBILE_DIR = os.path.join(ROOT, "apps", "mobile", "assets", "instruments")


def sha256_file(path: str) -> str:
    h = hashlib.sha256()
    with open(path, "rb") as f:
        for chunk in iter(lambda: f.read(65536), b""):
            h.update(chunk)
    return h.hexdigest()


def verify_glb(path: str) -> int:
    with open(path, "rb") as f:
        header = f.read(12)
        if len(header) < 12:
            raise ValueError(f"Truncated GLB header: {path}")
        magic, version, length = struct.unpack("<4sII", header)
        if magic != b"glTF" or version != 2:
            raise ValueError(f"Invalid GLB header ({magic!r}, v{version}): {path}")
        actual = os.path.getsize(path)
        if length != actual:
            raise ValueError(f"GLB length mismatch ({length} != {actual}): {path}")
        return actual


def main() -> int:
    manifest_path = os.path.join(CANON_DIR, "manifest.json")
    with open(manifest_path, "r") as f:
        manifest = json.load(f)

    entries = manifest["instruments"]
    if len(entries) != 31:
        raise ValueError(f"Expected 31 instruments in manifest, found {len(entries)}")

    for entry in entries:
        inst_id = entry["id"]
        canon_glb = os.path.join(CANON_DIR, inst_id, "model.glb")
        canon_attr = os.path.join(CANON_DIR, inst_id, "VISUAL_ATTRIBUTION.md")

        size = verify_glb(canon_glb)
        if size == 0 or size != entry["size_bytes"]:
            raise ValueError(f"Size mismatch for {inst_id}")
        if not os.path.isfile(canon_attr) or os.path.getsize(canon_attr) == 0:
            raise ValueError(f"Missing/empty attribution for {inst_id}")

        expected_sha = entry["sha256"]
        if sha256_file(canon_glb) != expected_sha:
            raise ValueError(f"Canonical SHA mismatch for {inst_id}")

        for target_name, target_dir in [("web", WEB_DIR), ("mobile", MOBILE_DIR)]:
            t_glb = os.path.join(target_dir, inst_id, "model.glb")
            t_attr = os.path.join(target_dir, inst_id, "VISUAL_ATTRIBUTION.md")
            if not os.path.isfile(t_glb) or sha256_file(t_glb) != expected_sha:
                raise ValueError(f"{target_name} GLB missing/stale for {inst_id}")
            if not os.path.isfile(t_attr) or os.path.getsize(t_attr) == 0:
                raise ValueError(f"{target_name} attribution missing for {inst_id}")

    print(f"Validated {len(entries)} 3D instrument models across canonical, web, and mobile.")
    return 0


if __name__ == "__main__":
    sys.exit(main())
