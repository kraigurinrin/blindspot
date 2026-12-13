//! Shared core domain types, configuration, language primitives, and errors for Blindspot.

use serde::{Deserialize, Serialize};
use thiserror::Error;

/// Supported UI and content languages across all Blindspot platforms.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize, Default)]
#[serde(rename_all = "lowercase")]
pub enum Language {
    Vi,
    #[default]
    En,
}

/// Supported UI theme preferences across all Blindspot platforms.
#[derive(Debug, Clone, Copy, PartialEq, Eq, Hash, Serialize, Deserialize, Default)]
#[serde(rename_all = "lowercase")]
pub enum ThemePreference {
    #[default]
    System,
    Light,
    Dark,
}

impl ThemePreference {
    /// Returns the canonical preference string (`"system"`, `"light"`, or `"dark"`).
    pub const fn code(self) -> &'static str {
        match self {
            Self::System => "system",
            Self::Light => "light",
            Self::Dark => "dark",
        }
    }

    /// Parses a theme preference code case-insensitively.
    pub fn from_code(code: &str) -> Result<Self, BlindspotError> {
        match code.trim().to_ascii_lowercase().as_str() {
            "system" => Ok(Self::System),
            "light" => Ok(Self::Light),
            "dark" => Ok(Self::Dark),
            other => Err(BlindspotError::Validation(format!(
                "Unsupported theme preference: {other}"
            ))),
        }
    }
}

impl Language {
    /// Returns the BCP-47 / ISO-639-1 language code (`"vi"` or `"en"`).
    pub const fn code(self) -> &'static str {
        match self {
            Self::Vi => "vi",
            Self::En => "en",
        }
    }

    /// Returns the native display label for the language.
    pub const fn native_name(self) -> &'static str {
        match self {
            Self::Vi => "Tiếng Việt",
            Self::En => "English",
        }
    }

    /// Parses a language code case-insensitively.
    pub fn from_code(code: &str) -> Result<Self, BlindspotError> {
        match code.trim().to_ascii_lowercase().as_str() {
            "vi" => Ok(Self::Vi),
            "en" => Ok(Self::En),
            other => Err(BlindspotError::UnsupportedLanguage(other.to_string())),
        }
    }
}

/// Bilingual text container ensuring Vietnamese and English parity.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct LocalizedText {
    pub vi: String,
    pub en: String,
}

impl LocalizedText {
    /// Creates a new bilingual text pair.
    pub fn new(vi: impl Into<String>, en: impl Into<String>) -> Self {
        Self {
            vi: vi.into(),
            en: en.into(),
        }
    }

    /// Resolves the text for the requested [`Language`].
    pub fn resolve(&self, lang: Language) -> &str {
        match lang {
            Language::Vi => &self.vi,
            Language::En => &self.en,
        }
    }

    /// Returns true if both Vietnamese and English strings are non-empty after trimming.
    pub fn is_complete(&self) -> bool {
        !self.vi.trim().is_empty() && !self.en.trim().is_empty()
    }
}

/// Metadata describing the Blindspot application and active core version.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AppInfo {
    pub name: String,
    pub version: String,
    pub tagline: LocalizedText,
    pub default_language: Language,
}

impl Default for AppInfo {
    fn default() -> Self {
        Self {
            name: "Blindspot".to_string(),
            version: env!("CARGO_PKG_VERSION").to_string(),
            tagline: LocalizedText::new(
                "Bảo tàng số & Phòng thí nghiệm Âm học Nhạc cụ Dân tộc Việt Nam",
                "Digital Museum & Acoustic Laboratory for Vietnamese Traditional Instruments",
            ),
            default_language: Language::En,
        }
    }
}

/// Runtime configuration shared across client applications.
#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct AppConfig {
    #[serde(default)]
    pub language: Language,
    #[serde(default)]
    pub theme_preference: ThemePreference,
    pub offline_mode_preferred: bool,
}

impl Default for AppConfig {
    fn default() -> Self {
        Self {
            language: Language::En,
            theme_preference: ThemePreference::System,
            offline_mode_preferred: true,
        }
    }
}

/// Shared domain error type for Blindspot core crates.
#[derive(Debug, Error, Clone, PartialEq, Eq)]
pub enum BlindspotError {
    #[error("Unsupported language code: {0}")]
    UnsupportedLanguage(String),

    #[error("Instrument not found for id: {0}")]
    NotFound(String),

    #[error("Validation error: {0}")]
    Validation(String),
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn language_roundtrip_and_resolution() {
        assert_eq!(Language::from_code("VI"), Ok(Language::Vi));
        assert_eq!(Language::from_code("en"), Ok(Language::En));
        assert!(Language::from_code("fr").is_err());

        let text = LocalizedText::new("Xin chào", "Hello");
        assert_eq!(text.resolve(Language::Vi), "Xin chào");
        assert_eq!(text.resolve(Language::En), "Hello");
        assert!(text.is_complete());
    }

    #[test]
    fn default_app_info_is_bilingual() {
        let info = AppInfo::default();
        assert_eq!(info.name, "Blindspot");
        assert_eq!(info.default_language, Language::En);
        assert!(info.tagline.is_complete());
    }

    #[test]
    fn default_config_and_theme_preference_work() {
        let cfg = AppConfig::default();
        assert_eq!(cfg.language, Language::En);
        assert_eq!(cfg.theme_preference, ThemePreference::System);
        assert_eq!(
            ThemePreference::from_code("DARK"),
            Ok(ThemePreference::Dark)
        );
        assert_eq!(
            ThemePreference::from_code("light"),
            Ok(ThemePreference::Light)
        );
        assert_eq!(
            ThemePreference::from_code("system"),
            Ok(ThemePreference::System)
        );
        assert!(ThemePreference::from_code("sepia").is_err());
    }
}
