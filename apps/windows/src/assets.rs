use std::fs;
use std::path::PathBuf;

use blindspot_instruments::assets::find_3d_asset;

/// Resolves the `assets/instruments` directory in both release (next to `.exe`) and dev (`CARGO_MANIFEST_DIR`).
pub fn resolve_instruments_asset_dir() -> Option<PathBuf> {
    if let Ok(exe) = std::env::current_exe() {
        if let Some(parent) = exe.parent() {
            let candidate = parent.join("assets/instruments");
            if candidate.is_dir() {
                return Some(candidate);
            }
        }
    }

    let dev_candidate = PathBuf::from(env!("CARGO_MANIFEST_DIR")).join("../../assets/instruments");
    if dev_candidate.is_dir() {
        return Some(dev_candidate);
    }

    None
}

/// Validates that the instrument's GLB model is accessible at runtime and returns a bilingual status summary.
pub fn inspect_instrument_3d_asset(id: &str, is_vi: bool) -> String {
    let Ok(entry) = find_3d_asset(id) else {
        return if is_vi {
            "Chưa có mô hình 3D trong manifest.".to_string()
        } else {
            "No 3D model entry in manifest.".to_string()
        };
    };

    let Some(base_dir) = resolve_instruments_asset_dir() else {
        return if is_vi {
            "Không tìm thấy thư mục assets/instruments.".to_string()
        } else {
            "assets/instruments directory not found.".to_string()
        };
    };

    let glb_path = base_dir.join(id).join("model.glb");
    let attr_path = base_dir.join(id).join("VISUAL_ATTRIBUTION.md");

    let valid_glb = fs::read(&glb_path)
        .map(|bytes| bytes.len() >= 12 && &bytes[0..4] == b"glTF")
        .unwrap_or(false);
    let has_attr = attr_path.is_file();
    let kb = entry.size_bytes as f64 / 1024.0;

    if is_vi {
        format!(
            "3D GLB ({}, {}, {:.1} KB) · Kiểm tra tệp: {} · Ghi nhận: {} · Lưu ý: Slint chưa hỗ trợ dựng lưới 3D Draco trực tiếp.",
            entry.format,
            entry.compression,
            kb,
            if valid_glb { "OK" } else { "Lỗi" },
            if has_attr { "Có" } else { "Thiếu" },
        )
    } else {
        format!(
            "3D GLB ({}, {}, {:.1} KB) · File check: {} · Attribution: {} · Note: Slint does not natively render Draco-compressed GLB meshes.",
            entry.format,
            entry.compression,
            kb,
            if valid_glb { "OK" } else { "Missing" },
            if has_attr { "Present" } else { "Missing" },
        )
    }
}
