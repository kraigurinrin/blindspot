use std::rc::Rc;

use blindspot_core::{AppInfo, Language};
use blindspot_instruments::{InstrumentRepository, SampleInstrumentRepository};
use slint::{ModelRc, SharedString, VecModel};

slint::include_modules!();

fn build_cards(lang: Language) -> Result<Vec<InstrumentCardData>, String> {
    let repo = SampleInstrumentRepository::new();
    let items = repo.list_all().map_err(|e| e.to_string())?;
    Ok(items
        .into_iter()
        .map(|item| InstrumentCardData {
            id: SharedString::from(item.id),
            catalog_code: SharedString::from(item.catalog_code),
            name: SharedString::from(item.name.resolve(lang)),
            english_subtitle: SharedString::from(item.english_subtitle),
            category_label: SharedString::from(item.category.label().resolve(lang)),
            region: SharedString::from(item.region.resolve(lang)),
            description: SharedString::from(item.description.resolve(lang)),
            acoustic_highlight: SharedString::from(item.acoustic_highlight.resolve(lang)),
        })
        .collect())
}

fn apply_state(window: &BlindspotHomeWindow, lang: Language) {
    let info = AppInfo::default();
    window.set_current_lang(SharedString::from(lang.code()));
    window.set_app_tagline(SharedString::from(info.tagline.resolve(lang)));
    window.set_is_loading(false);

    match build_cards(lang) {
        Ok(cards) => {
            window.set_error_message(SharedString::from(""));
            let model = Rc::new(VecModel::from(cards));
            window.set_instruments(ModelRc::from(model));
        }
        Err(err) => {
            window.set_error_message(SharedString::from(err));
        }
    }
}

fn main() -> Result<(), slint::PlatformError> {
    let window = BlindspotHomeWindow::new()?;
    apply_state(&window, Language::Vi);

    let weak_lang = window.as_weak();
    window.on_toggle_language(move |code| {
        if let Some(win) = weak_lang.upgrade() {
            let lang = Language::from_code(code.as_str()).unwrap_or(Language::Vi);
            apply_state(&win, lang);
        }
    });

    let weak_retry = window.as_weak();
    window.on_retry_load(move || {
        if let Some(win) = weak_retry.upgrade() {
            let lang = Language::from_code(win.get_current_lang().as_str()).unwrap_or(Language::Vi);
            apply_state(&win, lang);
        }
    });

    let weak_select = window.as_weak();
    window.on_select_instrument(move |id| {
        if let Some(win) = weak_select.upgrade() {
            win.set_selected_instrument_id(id);
        }
    });

    window.run()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn builds_bilingual_cards_from_shared_core() {
        let vi_cards = build_cards(Language::Vi).expect("VI cards should load");
        let en_cards = build_cards(Language::En).expect("EN cards should load");
        assert_eq!(vi_cards.len(), 4);
        assert_eq!(en_cards.len(), 4);
        assert_eq!(vi_cards[0].id.as_str(), "dan-bau");
        assert_eq!(vi_cards[0].category_label.as_str(), "Bộ Dây");
        assert_eq!(en_cards[0].category_label.as_str(), "Chordophones");
    }
}
