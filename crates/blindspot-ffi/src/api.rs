use blindspot_core::{AppInfo, Language};
use blindspot_instruments::{
    assets::list_3d_assets, homepage::canonical_homepage_data, sound_map::sound_map_data,
    Instrument, InstrumentCategory, InstrumentRepository, ProvenanceStatus,
    SampleInstrumentRepository,
};

/// Bilingual string DTO exposed across the Flutter–Rust Bridge.
#[derive(Debug, Clone)]
pub struct FfiLocalizedText {
    pub vi: String,
    pub en: String,
}

/// Application metadata DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiAppInfo {
    pub name: String,
    pub version: String,
    pub tagline: FfiLocalizedText,
    pub default_language_code: String,
}

/// Supported language option DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiLanguageOption {
    pub code: String,
    pub native_name: String,
}

/// Instrument record DTO exposed to Flutter without coupling UI to internal Rust structs.
#[derive(Debug, Clone)]
pub struct FfiInstrument {
    pub id: String,
    pub catalog_code: String,
    pub name: FfiLocalizedText,
    pub english_subtitle: String,
    pub category_code: String,
    pub category_label: FfiLocalizedText,
    pub region: FfiLocalizedText,
    pub description: FfiLocalizedText,
    pub acoustic_highlight: FfiLocalizedText,
    pub illustration_key: String,
    pub provenance_status: String,
}

/// Returns application metadata from the shared Rust core.
pub fn get_app_info() -> FfiAppInfo {
    let info = AppInfo::default();
    FfiAppInfo {
        name: info.name,
        version: info.version,
        tagline: FfiLocalizedText {
            vi: info.tagline.vi,
            en: info.tagline.en,
        },
        default_language_code: info.default_language.code().to_string(),
    }
}

/// Returns all supported UI/content languages.
pub fn get_supported_languages() -> Vec<FfiLanguageOption> {
    [Language::Vi, Language::En]
        .into_iter()
        .map(|lang| FfiLanguageOption {
            code: lang.code().to_string(),
            native_name: lang.native_name().to_string(),
        })
        .collect()
}

/// Returns the curated development instruments from the shared Rust repository.
pub fn get_instruments() -> Result<Vec<FfiInstrument>, String> {
    let repo = SampleInstrumentRepository::new();
    let list = repo.list_all().map_err(|e| e.to_string())?;
    Ok(list.into_iter().map(map_instrument).collect())
}

/// Hero section copy DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiHeroContent {
    pub eyebrow: FfiLocalizedText,
    pub title: FfiLocalizedText,
    pub subtitle: FfiLocalizedText,
    pub primary_cta: FfiLocalizedText,
    pub secondary_cta: FfiLocalizedText,
    pub placard_note: FfiLocalizedText,
}

/// Organological family DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiFamilySummary {
    pub id: String,
    pub vi_name: String,
    pub en_name: String,
    pub hornbostel: String,
    pub examples: FfiLocalizedText,
}

/// Cultural region DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiRegionSummary {
    pub id: String,
    pub name: FfiLocalizedText,
    pub tradition: FfiLocalizedText,
    pub summary: FfiLocalizedText,
}

/// Scale interval DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiScaleInterval {
    pub label: String,
    pub ratio: String,
    pub freq_hz: f64,
}

/// Music Lab scale preview DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiScalePreview {
    pub id: String,
    pub name: FfiLocalizedText,
    pub system_note: FfiLocalizedText,
    pub intervals: Vec<FfiScaleInterval>,
}

/// AI recognition workflow step DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiAiWorkflowStep {
    pub number: String,
    pub title: FfiLocalizedText,
    pub body: FfiLocalizedText,
}

/// Cultural heritage pillar DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiHeritagePillar {
    pub numeral: String,
    pub title: FfiLocalizedText,
    pub body: FfiLocalizedText,
}

/// Complete canonical homepage DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiHomepageData {
    pub hero: FfiHeroContent,
    pub families: Vec<FfiFamilySummary>,
    pub regions: Vec<FfiRegionSummary>,
    pub scales: Vec<FfiScalePreview>,
    pub ai_steps: Vec<FfiAiWorkflowStep>,
    pub heritage_pillars: Vec<FfiHeritagePillar>,
}

fn map_text(t: blindspot_core::LocalizedText) -> FfiLocalizedText {
    FfiLocalizedText { vi: t.vi, en: t.en }
}

/// Returns canonical bilingual homepage content from the shared Rust core.
pub fn get_homepage_data() -> FfiHomepageData {
    let data = canonical_homepage_data();
    FfiHomepageData {
        hero: FfiHeroContent {
            eyebrow: map_text(data.hero.eyebrow),
            title: map_text(data.hero.title),
            subtitle: map_text(data.hero.subtitle),
            primary_cta: map_text(data.hero.primary_cta),
            secondary_cta: map_text(data.hero.secondary_cta),
            placard_note: map_text(data.hero.placard_note),
        },
        families: data
            .families
            .into_iter()
            .map(|f| FfiFamilySummary {
                id: f.id,
                vi_name: f.vi_name,
                en_name: f.en_name,
                hornbostel: f.hornbostel,
                examples: map_text(f.examples),
            })
            .collect(),
        regions: data
            .regions
            .into_iter()
            .map(|r| FfiRegionSummary {
                id: r.id,
                name: map_text(r.name),
                tradition: map_text(r.tradition),
                summary: map_text(r.summary),
            })
            .collect(),
        scales: data
            .scales
            .into_iter()
            .map(|s| FfiScalePreview {
                id: s.id,
                name: map_text(s.name),
                system_note: map_text(s.system_note),
                intervals: s
                    .intervals
                    .into_iter()
                    .map(|i| FfiScaleInterval {
                        label: i.label,
                        ratio: i.ratio,
                        freq_hz: i.freq_hz,
                    })
                    .collect(),
            })
            .collect(),
        ai_steps: data
            .ai_steps
            .into_iter()
            .map(|a| FfiAiWorkflowStep {
                number: a.number,
                title: map_text(a.title),
                body: map_text(a.body),
            })
            .collect(),
        heritage_pillars: data
            .heritage_pillars
            .into_iter()
            .map(|h| FfiHeritagePillar {
                numeral: h.numeral,
                title: map_text(h.title),
                body: map_text(h.body),
            })
            .collect(),
    }
}

/// 3D model asset reference DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiModelAssetRef {
    pub id: String,
    pub model_path: String,
    pub format: String,
    pub compression: String,
    pub attribution_path: String,
    pub size_bytes: u64,
    pub sha256: String,
}

/// Returns all 31 canonical 3D instrument asset references from Rust Core.
pub fn get_3d_assets() -> Result<Vec<FfiModelAssetRef>, String> {
    let assets = list_3d_assets().map_err(|e| e.to_string())?;
    Ok(assets
        .into_iter()
        .map(|a| FfiModelAssetRef {
            id: a.id,
            model_path: a.model_path,
            format: a.format,
            compression: a.compression,
            attribution_path: a.attribution_path,
            size_bytes: a.size_bytes,
            sha256: a.sha256,
        })
        .collect())
}

/// Sound Map region DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiSoundMapRegion {
    pub id: String,
    pub name: FfiLocalizedText,
    pub provinces: String,
    pub soundscape: String,
    pub synth_key: String,
    pub map_x: f64,
    pub map_y: f64,
}

/// Sound Map province DTO exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiSoundMapProvince {
    pub id: String,
    pub name: String,
    pub full_name: String,
    pub region_id: String,
    pub tone: String,
    pub show_label: bool,
    pub cx: f64,
    pub cy: f64,
}

/// Ethnic group summary DTO exposed to Flutter for Sound Map regional lookup.
#[derive(Debug, Clone)]
pub struct FfiSoundMapEthnicGroup {
    pub index: u8,
    pub id: String,
    pub name: String,
    pub primary_instrument: String,
    pub notes: String,
    pub region_id: String,
}

/// Complete Sound Map payload exposed to Flutter.
#[derive(Debug, Clone)]
pub struct FfiSoundMapData {
    pub regions: Vec<FfiSoundMapRegion>,
    pub provinces: Vec<FfiSoundMapProvince>,
    pub ethnic_groups: Vec<FfiSoundMapEthnicGroup>,
}

/// Returns the canonical Wooden Sound Map (8 regions, 63 provinces, 54 ethnic groups).
pub fn get_sound_map_data() -> Result<FfiSoundMapData, String> {
    let data = sound_map_data().map_err(|e| e.to_string())?;
    Ok(FfiSoundMapData {
        regions: data
            .regions
            .into_iter()
            .map(|r| FfiSoundMapRegion {
                id: r.id,
                name: map_text(r.name),
                provinces: r.provinces,
                soundscape: r.soundscape,
                synth_key: r.synth_key,
                map_x: r.map_x,
                map_y: r.map_y,
            })
            .collect(),
        provinces: data
            .provinces
            .into_iter()
            .map(|p| FfiSoundMapProvince {
                id: p.id,
                name: p.name,
                full_name: p.full_name,
                region_id: p.region_id,
                tone: p.tone,
                show_label: p.show_label,
                cx: p.cx,
                cy: p.cy,
            })
            .collect(),
        ethnic_groups: data
            .ethnic_groups
            .into_iter()
            .map(|e| FfiSoundMapEthnicGroup {
                index: e.index,
                id: e.id.to_string(),
                name: e.name.to_string(),
                primary_instrument: e.primary_instrument.to_string(),
                notes: e.notes.to_string(),
                region_id: e.region_id.to_string(),
            })
            .collect(),
    })
}

/// Looks up a single instrument by stable ID.
pub fn get_instrument_by_id(id: String) -> Result<FfiInstrument, String> {
    let repo = SampleInstrumentRepository::new();
    let item = repo.find_by_id(&id).map_err(|e| e.to_string())?;
    Ok(map_instrument(item))
}

fn map_instrument(item: Instrument) -> FfiInstrument {
    let cat_code = match item.category {
        InstrumentCategory::Chordophone => "chordophone",
        InstrumentCategory::Aerophone => "aerophone",
        InstrumentCategory::Idiophone => "idiophone",
        InstrumentCategory::Membranophone => "membranophone",
    };
    let cat_label = item.category.label();
    let provenance = match item.provenance {
        ProvenanceStatus::DevelopmentSample => "development_sample",
        ProvenanceStatus::Reviewed => "reviewed",
        ProvenanceStatus::Verified => "verified",
    };

    FfiInstrument {
        id: item.id,
        catalog_code: item.catalog_code,
        name: FfiLocalizedText {
            vi: item.name.vi,
            en: item.name.en,
        },
        english_subtitle: item.english_subtitle,
        category_code: cat_code.to_string(),
        category_label: FfiLocalizedText {
            vi: cat_label.vi,
            en: cat_label.en,
        },
        region: FfiLocalizedText {
            vi: item.region.vi,
            en: item.region.en,
        },
        description: FfiLocalizedText {
            vi: item.description.vi,
            en: item.description.en,
        },
        acoustic_highlight: FfiLocalizedText {
            vi: item.acoustic_highlight.vi,
            en: item.acoustic_highlight.en,
        },
        illustration_key: item.media.illustration_key,
        provenance_status: provenance.to_string(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn ffi_api_returns_expected_data() {
        let info = get_app_info();
        assert_eq!(info.name, "Blindspot");

        let langs = get_supported_languages();
        assert_eq!(langs.len(), 2);

        let instruments = get_instruments().expect("get_instruments should succeed");
        assert_eq!(instruments.len(), 6);

        let dan_bau = get_instrument_by_id("dan-bau".to_string()).expect("dan-bau should exist");
        assert_eq!(dan_bau.catalog_code, "BS-CHORD-01");
        assert!(get_instrument_by_id("unknown".to_string()).is_err());
    }
}
