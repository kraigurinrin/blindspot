//! Canonical Wooden Sound Map domain models (8 regions, 63 provinces) matching Web `vietnamMap.ts`.

use blindspot_core::{BlindspotError, LocalizedText};
use serde::{Deserialize, Serialize};

use crate::ethnic_54::{all_54_ethnic_groups, EthnicGroupRecord};

const PROVINCES_JSON: &str = include_str!("../data/vietnam_provinces.json");

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct SoundMapRegion {
    pub id: String,
    pub name: LocalizedText,
    pub provinces: String,
    pub soundscape: String,
    pub synth_key: String,
    pub map_x: f64,
    pub map_y: f64,
}

#[derive(Debug, Clone, PartialEq, Serialize, Deserialize)]
pub struct SoundMapProvince {
    pub id: String,
    pub name: String,
    #[serde(rename = "fullName")]
    pub full_name: String,
    #[serde(rename = "regionId")]
    pub region_id: String,
    pub tone: String,
    #[serde(rename = "showLabel")]
    pub show_label: bool,
    pub cx: f64,
    pub cy: f64,
    #[serde(rename = "d")]
    pub svg_path: String,
}

#[derive(Debug, Clone, PartialEq, Serialize)]
pub struct SoundMapData {
    pub regions: Vec<SoundMapRegion>,
    pub provinces: Vec<SoundMapProvince>,
    pub ethnic_groups: Vec<EthnicGroupRecord>,
}

/// Returns the 8 canonical cultural soundscape regions matching Web `REGION_META`.
pub fn sound_map_regions() -> Vec<SoundMapRegion> {
    vec![
        SoundMapRegion {
            id: "tay-bac".into(),
            name: LocalizedText::new("Tây Bắc", "Northwest Highlands"),
            provinces: "Lào Cai, Yên Bái, Điện Biên, Hòa Bình, Lai Châu, Sơn La".into(),
            soundscape: "Tiếng khèn Mông gọi bạn, múa xòe khèn bè, tăng-bu lễ hội".into(),
            synth_key: "khen-mong".into(),
            map_x: 112.0,
            map_y: 74.0,
        },
        SoundMapRegion {
            id: "dong-bac".into(),
            name: LocalizedText::new("Đông Bắc", "Northeast Mountains"),
            provinces:
                "Hà Giang, Cao Bằng, Bắc Kạn, Lạng Sơn, Tuyên Quang, Thái Nguyên, Quảng Ninh".into(),
            soundscape: "Tiếng đàn tính Hát Then, trống đồng Lô Lô, kèn Pí lè lễ Cấp sắc".into(),
            synth_key: "dan-tinh".into(),
            map_x: 204.0,
            map_y: 64.0,
        },
        SoundMapRegion {
            id: "dong-bang-bac-bo".into(),
            name: LocalizedText::new("Đồng bằng Bắc Bộ", "Red River Delta"),
            provinces: "Hà Nội, Bắc Ninh, Nam Định, Thái Bình, Ninh Bình, Hải Phòng".into(),
            soundscape: "Độc huyền đàn bầu, trống chầu Ca trù, Quan họ Kinh Bắc & tiếng rao đêm"
                .into(),
            synth_key: "dan-bau".into(),
            map_x: 184.0,
            map_y: 112.0,
        },
        SoundMapRegion {
            id: "bac-trung-bo".into(),
            name: LocalizedText::new("Bắc Trung Bộ", "North Central & Huế"),
            provinces: "Thanh Hóa, Nghệ An, Hà Tĩnh, Quảng Bình, Quảng Trị, Thừa Thiên Huế".into(),
            soundscape: "Nhã nhạc cung đình Huế, Ca Huế sông Hương, chạm đuống & đàn Ta-lư".into(),
            synth_key: "dan-tranh".into(),
            map_x: 196.0,
            map_y: 184.0,
        },
        SoundMapRegion {
            id: "nam-trung-bo".into(),
            name: LocalizedText::new("Duyên hải Nam Trung Bộ", "South Central Coast"),
            provinces:
                "Đà Nẵng, Quảng Nam, Quảng Ngãi, Bình Định, Khánh Hòa, Ninh Thuận, Bình Thuận"
                    .into(),
            soundscape:
                "Bộ ba Ghi-năng · Paranưng · Saranai lễ hội Katê, đàn Chapi & đấu chiêng Co".into(),
            synth_key: "cong-chieng".into(),
            map_x: 256.0,
            map_y: 268.0,
        },
        SoundMapRegion {
            id: "tay-nguyen".into(),
            name: LocalizedText::new("Tây Nguyên", "Central Highlands"),
            provinces: "Kon Tum, Gia Lai, Đắk Lắk, Đắk Nông, Lâm Đồng".into(),
            soundscape: "Cồng chiêng đại ngàn, đàn T’rưng thác đổ, K’lông pút & đàn đá tiền sử"
                .into(),
            synth_key: "dan-trung".into(),
            map_x: 214.0,
            map_y: 288.0,
        },
        SoundMapRegion {
            id: "dong-nam-bo".into(),
            name: LocalizedText::new("Đông Nam Bộ", "Southeast"),
            provinces:
                "TP. Hồ Chí Minh, Đồng Nai, Bình Dương, Bình Phước, Tây Ninh, Bà Rịa – Vũng Tàu"
                    .into(),
            soundscape: "Chiêng 6 Xtiêng, đàn tre Goong Cla Chơ-ro & nhạc lễ Tỳ bà – Nhị hồ".into(),
            synth_key: "dan-tranh".into(),
            map_x: 198.0,
            map_y: 362.0,
        },
        SoundMapRegion {
            id: "dong-bang-scl".into(),
            name: LocalizedText::new("Đồng bằng Sông Cửu Long", "Mekong Delta"),
            provinces: "Cần Thơ, Bạc Liêu, Tiền Giang, Vĩnh Long, Sóc Trăng, Trà Vinh, An Giang"
                .into(),
            soundscape:
                "Đờn ca tài tử tứ tuyệt, dàn Ngũ âm Pinpeat chùa Khơ-me & ghe xuồng chợ nổi".into(),
            synth_key: "dan-tranh".into(),
            map_x: 146.0,
            map_y: 408.0,
        },
    ]
}

/// Returns all 63 canonical provinces from the embedded Vietnam mosaic dataset.
pub fn sound_map_provinces() -> Result<Vec<SoundMapProvince>, BlindspotError> {
    serde_json::from_str(PROVINCES_JSON)
        .map_err(|e| BlindspotError::Validation(format!("invalid provinces JSON: {e}")))
}

/// Returns the complete Sound Map bundle (8 regions, 63 provinces, 54 ethnic groups).
pub fn sound_map_data() -> Result<SoundMapData, BlindspotError> {
    Ok(SoundMapData {
        regions: sound_map_regions(),
        provinces: sound_map_provinces()?,
        ethnic_groups: all_54_ethnic_groups(),
    })
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sound_map_has_8_regions_and_63_valid_provinces() {
        let data = sound_map_data().expect("sound map data should load");
        assert_eq!(data.regions.len(), 8);
        assert_eq!(data.provinces.len(), 63);
        assert_eq!(data.ethnic_groups.len(), 54);

        let region_ids: std::collections::HashSet<&str> =
            data.regions.iter().map(|r| r.id.as_str()).collect();
        for r in &data.regions {
            assert!(r.name.is_complete());
            assert!(!r.synth_key.is_empty());
        }
        for p in &data.provinces {
            assert!(region_ids.contains(p.region_id.as_str()));
            assert!((0.0..=600.0).contains(&p.cx));
            assert!((0.0..=600.0).contains(&p.cy));
            assert!(!p.svg_path.is_empty());
        }
    }
}
