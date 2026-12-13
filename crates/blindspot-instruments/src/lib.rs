//! Shared instrument domain models, provenance, validation, and sample repository.

pub mod homepage;

use blindspot_core::{BlindspotError, LocalizedText};
use serde::{Deserialize, Serialize};

/// Organological instrument family aligned with Vietnamese classification and Hornbostel–Sachs.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum InstrumentCategory {
    Chordophone,
    Aerophone,
    Idiophone,
    Membranophone,
}

impl InstrumentCategory {
    /// Returns the bilingual category label.
    pub fn label(self) -> LocalizedText {
        match self {
            Self::Chordophone => LocalizedText::new("Bộ Dây", "Chordophones"),
            Self::Aerophone => LocalizedText::new("Bộ Hơi", "Aerophones"),
            Self::Idiophone => LocalizedText::new("Bộ Gõ Tự Thân Vang", "Idiophones"),
            Self::Membranophone => LocalizedText::new("Bộ Màng Rung", "Membranophones"),
        }
    }
}

/// Cultural provenance and verification status of an instrument record.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize)]
#[serde(rename_all = "snake_case")]
pub enum ProvenanceStatus {
    /// Sample/development record for initial preview; not yet peer-reviewed against archival sources.
    DevelopmentSample,
    /// Reviewed against at least one cited cultural/musicological reference.
    Reviewed,
    /// Verified by domain experts with full archival bibliography.
    Verified,
}

/// Media asset references associated with an instrument.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize, Default)]
pub struct MediaReference {
    pub illustration_key: String,
    pub model_3d_uri: Option<String>,
    pub audio_sample_uri: Option<String>,
    pub attribution: Option<String>,
}

/// Core instrument record shared across Web, Mobile, and Windows clients.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct Instrument {
    pub id: String,
    pub catalog_code: String,
    pub name: LocalizedText,
    pub english_subtitle: String,
    pub category: InstrumentCategory,
    pub region: LocalizedText,
    pub description: LocalizedText,
    pub acoustic_highlight: LocalizedText,
    pub media: MediaReference,
    pub provenance: ProvenanceStatus,
}

impl Instrument {
    /// Validates required fields and bilingual completeness.
    pub fn validate(&self) -> Result<(), BlindspotError> {
        if self.id.trim().is_empty() {
            return Err(BlindspotError::Validation(
                "instrument id cannot be empty".into(),
            ));
        }
        if self.catalog_code.trim().is_empty() {
            return Err(BlindspotError::Validation(
                "catalog_code cannot be empty".into(),
            ));
        }
        if !self.name.is_complete() {
            return Err(BlindspotError::Validation(format!(
                "instrument '{}' must have both vi and en names",
                self.id
            )));
        }
        if !self.description.is_complete() {
            return Err(BlindspotError::Validation(format!(
                "instrument '{}' must have both vi and en descriptions",
                self.id
            )));
        }
        if !self.region.is_complete() {
            return Err(BlindspotError::Validation(format!(
                "instrument '{}' must have both vi and en regions",
                self.id
            )));
        }
        Ok(())
    }
}

/// Repository abstraction for querying instruments across offline SQLite or in-memory stores.
pub trait InstrumentRepository {
    fn list_all(&self) -> Result<Vec<Instrument>, BlindspotError>;
    fn find_by_id(&self, id: &str) -> Result<Instrument, BlindspotError>;
}

/// In-memory development repository containing clearly marked sample records.
#[derive(Debug, Default, Clone)]
pub struct SampleInstrumentRepository {
    records: Vec<Instrument>,
}

impl SampleInstrumentRepository {
    /// Builds the sample repository and validates every record.
    pub fn new() -> Self {
        let records = vec![
            Instrument {
                id: "dan-bau".to_string(),
                catalog_code: "BS-CHORD-01".to_string(),
                name: LocalizedText::new("Đàn Bầu", "Đàn Bầu"),
                english_subtitle: "Vietnamese Monochord".to_string(),
                category: InstrumentCategory::Chordophone,
                region: LocalizedText::new(
                    "Đồng bằng Bắc Bộ & Toàn quốc",
                    "Northern Delta & Nationwide",
                ),
                description: LocalizedText::new(
                    "Nhạc cụ độc huyền sử dụng bồi âm tự nhiên và cần đàn uốn dẻo để tạo nên những luyến láy nhấn nhá gần với thanh điệu tiếng Việt.",
                    "A single-string zither producing natural harmonics shaped by a flexible rod, mirroring the tonal inflections of Vietnamese speech.",
                ),
                acoustic_highlight: LocalizedText::new(
                    "Bồi âm bậc 2–6 · Luyến vi cung (nhấn)",
                    "Natural harmonics 2nd–6th · Microtonal pitch bend",
                ),
                media: MediaReference {
                    illustration_key: "dan-bau".to_string(),
                    model_3d_uri: None,
                    audio_sample_uri: None,
                    attribution: Some("Development sample metadata — pending archival citation".into()),
                },
                provenance: ProvenanceStatus::DevelopmentSample,
            },
            Instrument {
                id: "dan-tranh".to_string(),
                catalog_code: "BS-CHORD-02".to_string(),
                name: LocalizedText::new("Đàn Tranh", "Đàn Tranh"),
                english_subtitle: "16-String Plucked Zither".to_string(),
                category: InstrumentCategory::Chordophone,
                region: LocalizedText::new(
                    "Cố đô Huế & Nam Bộ",
                    "Central Court & Southern Vietnam",
                ),
                description: LocalizedText::new(
                    "Đàn hộp cộng hưởng dài với các con nhạn di động, giữ vai trò trụ cột trong Nhã nhạc cung đình Huế và Đờn ca tài tử Nam Bộ.",
                    "A bridged wooden zither with movable bridges, central to Huế royal court music (Nhã nhạc) and Southern Đờn ca tài tử.",
                ),
                acoustic_highlight: LocalizedText::new(
                    "Ngũ cung linh hoạt · Rung & nhấn tay trái",
                    "Movable pentatonic bridges · Left-hand vibrato",
                ),
                media: MediaReference {
                    illustration_key: "dan-tranh".to_string(),
                    model_3d_uri: None,
                    audio_sample_uri: None,
                    attribution: Some("Development sample metadata — pending archival citation".into()),
                },
                provenance: ProvenanceStatus::DevelopmentSample,
            },
            Instrument {
                id: "cong-chieng".to_string(),
                catalog_code: "BS-IDIO-01".to_string(),
                name: LocalizedText::new("Cồng Chiêng Tây Nguyên", "Cồng Chiêng"),
                english_subtitle: "Central Highlands Gong Ensemble".to_string(),
                category: InstrumentCategory::Idiophone,
                region: LocalizedText::new("Tây Nguyên", "Central Highlands"),
                description: LocalizedText::new(
                    "Dàn nhạc cụ đồng gắn liền với đời sống nghi lễ cộng đồng của các dân tộc Ba Na, Gia Rai, Ê Đê, M’nông; mỗi chiếc chiêng giữ một cao độ riêng.",
                    "Cast-bronze gong ensembles central to communal rituals of the Bahnar, Jarai, Ede, and Mnong peoples, where each gong voices a single pitch.",
                ),
                acoustic_highlight: LocalizedText::new(
                    "Hòa âm đa thanh · Chuỗi bồi âm phi tuyến",
                    "Interlocking polyphony · Complex bronze overtones",
                ),
                media: MediaReference {
                    illustration_key: "cong-chieng".to_string(),
                    model_3d_uri: None,
                    audio_sample_uri: None,
                    attribution: Some("Development sample metadata — pending archival citation".into()),
                },
                provenance: ProvenanceStatus::DevelopmentSample,
            },
            Instrument {
                id: "sao-truc".to_string(),
                catalog_code: "BS-AERO-01".to_string(),
                name: LocalizedText::new("Sáo Trúc", "Sáo Trúc"),
                english_subtitle: "Bamboo Transverse Flute".to_string(),
                category: InstrumentCategory::Aerophone,
                region: LocalizedText::new(
                    "Nông thôn Bắc – Trung – Nam",
                    "Rural Northern, Central & Southern",
                ),
                description: LocalizedText::new(
                    "Chế tác từ trúc già tự nhiên với lỗ thổi và hệ thống lỗ bấm truyền thống, nổi bật với âm sắc trong trẻo và kỹ thuật đánh lưỡi, vuốt hơi.",
                    "Crafted from seasoned bamboo with traditional finger-hole spacing, prized for its clear timbre, breath ornaments, and pitch slides.",
                ),
                acoustic_highlight: LocalizedText::new(
                    "Điều biến hơi · Âm vực 2,5 quãng tám",
                    "Breath inflection · ~2.5-octave expressive range",
                ),
                media: MediaReference {
                    illustration_key: "sao-truc".to_string(),
                    model_3d_uri: None,
                    audio_sample_uri: None,
                    attribution: Some("Development sample metadata — pending archival citation".into()),
                },
                provenance: ProvenanceStatus::DevelopmentSample,
            },
        ];

        Self { records }
    }
}

impl InstrumentRepository for SampleInstrumentRepository {
    fn list_all(&self) -> Result<Vec<Instrument>, BlindspotError> {
        Ok(self.records.clone())
    }

    fn find_by_id(&self, id: &str) -> Result<Instrument, BlindspotError> {
        self.records
            .iter()
            .find(|item| item.id == id)
            .cloned()
            .ok_or_else(|| BlindspotError::NotFound(id.to_string()))
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn sample_records_pass_validation() {
        let repo = SampleInstrumentRepository::new();
        let all = repo.list_all().expect("list_all should succeed");
        assert_eq!(all.len(), 4);
        for item in &all {
            assert!(item.validate().is_ok(), "invalid sample: {}", item.id);
            assert_eq!(item.provenance, ProvenanceStatus::DevelopmentSample);
        }
    }

    #[test]
    fn find_by_id_returns_expected_or_not_found() {
        let repo = SampleInstrumentRepository::new();
        let dan_bau = repo.find_by_id("dan-bau").expect("dan-bau should exist");
        assert_eq!(dan_bau.catalog_code, "BS-CHORD-01");
        assert!(matches!(
            repo.find_by_id("nonexistent"),
            Err(BlindspotError::NotFound(_))
        ));
    }

    #[test]
    fn canonical_homepage_data_is_complete() {
        let data = homepage::canonical_homepage_data();
        assert_eq!(data.families.len(), 4);
        assert_eq!(data.regions.len(), 4);
        assert_eq!(data.scales.len(), 3);
        assert_eq!(data.ai_steps.len(), 3);
        assert_eq!(data.heritage_pillars.len(), 3);
        assert!(data.hero.title.is_complete());
    }
}
