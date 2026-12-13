//! Platform-agnostic 3D instrument asset manifest references.

use blindspot_core::BlindspotError;
use serde::{Deserialize, Serialize};

const MANIFEST_JSON: &str = include_str!("../../../assets/instruments/manifest.json");

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct ModelAssetRef {
    pub id: String,
    pub model_path: String,
    pub format: String,
    pub compression: String,
    pub attribution_path: String,
    pub size_bytes: u64,
    pub sha256: String,
}

#[derive(Debug, Deserialize)]
struct RawManifest {
    instruments: Vec<ModelAssetRef>,
}

/// Returns all 31 canonical 3D instrument asset references from the embedded manifest.
pub fn list_3d_assets() -> Result<Vec<ModelAssetRef>, BlindspotError> {
    let parsed: RawManifest = serde_json::from_str(MANIFEST_JSON)
        .map_err(|e| BlindspotError::Validation(format!("invalid 3D asset manifest: {e}")))?;
    Ok(parsed.instruments)
}

/// Finds a canonical 3D instrument asset reference by instrument ID.
pub fn find_3d_asset(id: &str) -> Result<ModelAssetRef, BlindspotError> {
    list_3d_assets()?
        .into_iter()
        .find(|entry| entry.id == id)
        .ok_or_else(|| BlindspotError::NotFound(id.to_string()))
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn manifest_contains_31_draco_glb_assets() {
        let assets = list_3d_assets().expect("manifest should parse");
        assert_eq!(assets.len(), 31);
        for item in &assets {
            assert_eq!(item.format, "glb");
            assert_eq!(item.compression, "draco");
            assert!(item.size_bytes > 0);
            assert_eq!(item.sha256.len(), 64);
        }
        let dan_bau = find_3d_asset("dan-bau").expect("dan-bau asset should exist");
        assert_eq!(dan_bau.model_path, "instruments/dan-bau/model.glb");
    }
}
