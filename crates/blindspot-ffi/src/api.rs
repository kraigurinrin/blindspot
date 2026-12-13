use blindspot_core::{AppInfo, Language};
use blindspot_instruments::{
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
        assert_eq!(instruments.len(), 4);

        let dan_bau = get_instrument_by_id("dan-bau".to_string()).expect("dan-bau should exist");
        assert_eq!(dan_bau.catalog_code, "BS-CHORD-01");
        assert!(get_instrument_by_id("unknown".to_string()).is_err());
    }
}
