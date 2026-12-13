use std::fs;
use std::path::{Path, PathBuf};

use blindspot_core::{Language, ThemePreference};
use serde::{Deserialize, Serialize};

#[derive(Debug, Clone, PartialEq, Eq, Serialize, Deserialize)]
pub struct WindowPreferences {
    #[serde(default)]
    pub language: Language,
    #[serde(default)]
    pub theme: ThemePreference,
}

impl Default for WindowPreferences {
    fn default() -> Self {
        Self {
            language: Language::En,
            theme: ThemePreference::System,
        }
    }
}

pub fn default_prefs_path() -> PathBuf {
    #[cfg(target_os = "windows")]
    {
        if let Ok(local_app_data) = std::env::var("LOCALAPPDATA") {
            return PathBuf::from(local_app_data)
                .join("Blindspot")
                .join("preferences.json");
        }
    }
    if let Ok(xdg) = std::env::var("XDG_CONFIG_HOME") {
        return PathBuf::from(xdg)
            .join("blindspot")
            .join("preferences.json");
    }
    if let Ok(home) = std::env::var("HOME") {
        return PathBuf::from(home)
            .join(".config")
            .join("blindspot")
            .join("preferences.json");
    }
    std::env::temp_dir().join("blindspot-preferences.json")
}

pub fn load_preferences(path: &Path) -> WindowPreferences {
    let Ok(raw) = fs::read_to_string(path) else {
        return WindowPreferences::default();
    };
    serde_json::from_str(&raw).unwrap_or_default()
}

pub fn save_preferences(path: &Path, prefs: &WindowPreferences) {
    if let Some(parent) = path.parent() {
        let _ = fs::create_dir_all(parent);
    }
    if let Ok(payload) = serde_json::to_string_pretty(prefs) {
        let _ = fs::write(path, payload);
    }
}

/// Isolated OS appearance detector. Returns `true` if the OS prefers dark mode.
pub fn detect_system_dark_mode() -> bool {
    #[cfg(target_os = "windows")]
    {
        use std::process::Command;
        if let Ok(output) = Command::new("reg")
            .args([
                "query",
                r"HKCU\Software\Microsoft\Windows\CurrentVersion\Themes\Personalize",
                "/v",
                "AppsUseLightTheme",
            ])
            .output()
        {
            let stdout = String::from_utf8_lossy(&output.stdout);
            if stdout.contains("0x0") {
                return true;
            }
            if stdout.contains("0x1") {
                return false;
            }
        }
    }

    if let Ok(override_env) = std::env::var("BLINDSPOT_SYSTEM_THEME") {
        return override_env.eq_ignore_ascii_case("dark");
    }
    if let Ok(gtk_theme) = std::env::var("GTK_THEME") {
        return gtk_theme.to_ascii_lowercase().contains("dark");
    }
    false
}

pub fn resolve_is_dark(pref: ThemePreference) -> bool {
    match pref {
        ThemePreference::Dark => true,
        ThemePreference::Light => false,
        ThemePreference::System => detect_system_dark_mode(),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn defaults_to_english_and_system_theme() {
        let prefs = WindowPreferences::default();
        assert_eq!(prefs.language, Language::En);
        assert_eq!(prefs.theme, ThemePreference::System);
    }

    #[test]
    fn persists_and_restores_independent_preferences() {
        let temp_path = std::env::temp_dir().join("blindspot_test_prefs.json");
        let _ = fs::remove_file(&temp_path);

        let initial = load_preferences(&temp_path);
        assert_eq!(initial, WindowPreferences::default());

        let updated = WindowPreferences {
            language: Language::Vi,
            theme: ThemePreference::Dark,
        };
        save_preferences(&temp_path, &updated);

        let restored = load_preferences(&temp_path);
        assert_eq!(restored.language, Language::Vi);
        assert_eq!(restored.theme, ThemePreference::Dark);

        // Changing theme preserves language
        let light_theme = WindowPreferences {
            theme: ThemePreference::Light,
            ..restored
        };
        save_preferences(&temp_path, &light_theme);
        let restored_again = load_preferences(&temp_path);
        assert_eq!(restored_again.language, Language::Vi);
        assert_eq!(restored_again.theme, ThemePreference::Light);

        let _ = fs::remove_file(&temp_path);
    }

    #[test]
    fn resolve_is_dark_respects_explicit_modes() {
        assert!(resolve_is_dark(ThemePreference::Dark));
        assert!(!resolve_is_dark(ThemePreference::Light));
    }

    #[test]
    fn system_mode_follows_os_appearance_adapter() {
        std::env::set_var("BLINDSPOT_SYSTEM_THEME", "dark");
        assert!(resolve_is_dark(ThemePreference::System));
        std::env::set_var("BLINDSPOT_SYSTEM_THEME", "light");
        assert!(!resolve_is_dark(ThemePreference::System));
        std::env::remove_var("BLINDSPOT_SYSTEM_THEME");
    }
}
