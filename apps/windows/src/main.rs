mod assets;
mod prefs;

use std::rc::Rc;

use blindspot_core::{Language, ThemePreference};
use blindspot_instruments::{
    ethnic_54::all_54_ethnic_groups, homepage::canonical_homepage_data, sound_map::sound_map_data,
    InstrumentRepository, ProvenanceStatus, SampleInstrumentRepository,
};
use slint::{ModelRc, SharedString, VecModel};

slint::include_modules!();

fn provenance_label(status: ProvenanceStatus, lang: Language) -> &'static str {
    match (status, lang) {
        (ProvenanceStatus::DevelopmentSample, Language::Vi) => "Mẫu phát triển · Bảo tàng sắp mở",
        (ProvenanceStatus::DevelopmentSample, Language::En) => "Development Sample · Museum Phase",
        (ProvenanceStatus::Reviewed, Language::Vi) => "Đã đối chiếu nguồn",
        (ProvenanceStatus::Reviewed, Language::En) => "Source Reviewed",
        (ProvenanceStatus::Verified, Language::Vi) => "Đã kiểm chứng",
        (ProvenanceStatus::Verified, Language::En) => "Verified",
    }
}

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
            origin: SharedString::from(item.origin.resolve(lang)),
            ethnic_group: SharedString::from(item.ethnic_group.resolve(lang)),
            region: SharedString::from(item.region.resolve(lang)),
            description: SharedString::from(item.description.resolve(lang)),
            introduction: SharedString::from(item.introduction.resolve(lang)),
            acoustic_highlight: SharedString::from(item.acoustic_highlight.resolve(lang)),
            provenance_label: SharedString::from(provenance_label(item.provenance, lang)),
        })
        .collect())
}

fn region_display(code: &str) -> &'static str {
    match code {
        "tay-bac" => "Tây Bắc",
        "dong-bac" => "Đông Bắc",
        "dong-bang-bac-bo" => "Đồng bằng Bắc Bộ",
        "bac-trung-bo" => "Bắc Trung Bộ",
        "nam-trung-bo" => "Duyên hải Nam Trung Bộ",
        "tay-nguyen" => "Tây Nguyên",
        "dong-nam-bo" => "Đông Nam Bộ",
        "dong-bang-scl" => "Đồng bằng Sông Cửu Long",
        _ => "Việt Nam",
    }
}

fn build_ethnic_rows(region_filter: &str) -> Vec<EthnicRowData> {
    all_54_ethnic_groups()
        .into_iter()
        .filter(|g| region_filter == "all" || g.region_id == region_filter)
        .map(|g| EthnicRowData {
            index_label: SharedString::from(format!("#{:02}", g.index)),
            name: SharedString::from(g.name),
            primary_instrument: SharedString::from(g.primary_instrument),
            notes: SharedString::from(g.notes),
            region_label: SharedString::from(region_display(g.region_id)),
            facets: SharedString::from(format!(
                "{} · {} · {} · {}",
                g.family, g.material, g.mood, g.context
            )),
        })
        .collect()
}

fn apply_ethnic_filter(window: &BlindspotHomeWindow, region_filter: &str) {
    let rows = build_ethnic_rows(region_filter);
    window.set_selected_ethnic_region(SharedString::from(region_filter));
    window.set_ethnic_count(rows.len() as i32);
    window.set_ethnic_groups(ModelRc::from(Rc::new(VecModel::from(rows))));
}

fn apply_selected_instrument(window: &BlindspotHomeWindow, lang: Language, id: &str) {
    let repo = SampleInstrumentRepository::new();
    let item = repo.find_by_id(id).or_else(|_| repo.find_by_id("dan-bau"));
    if let Ok(item) = item {
        window.set_selected_instrument_id(SharedString::from(item.id.as_str()));
        window.set_selected_instrument_name(SharedString::from(item.name.resolve(lang)));
        window.set_selected_instrument_subtitle(SharedString::from(item.english_subtitle.as_str()));
        window.set_selected_instrument_origin(SharedString::from(item.origin.resolve(lang)));
        window.set_selected_instrument_ethnic(SharedString::from(item.ethnic_group.resolve(lang)));
        window.set_selected_instrument_region(SharedString::from(item.region.resolve(lang)));
        let asset_status =
            assets::inspect_instrument_3d_asset(item.id.as_str(), lang == Language::Vi);
        let full_intro = format!("{}\n\n{}", item.introduction.resolve(lang), asset_status);
        window.set_selected_instrument_intro(SharedString::from(full_intro));
    }
}

fn apply_scale(window: &BlindspotHomeWindow, lang: Language, scale_id: &str) {
    let data = canonical_homepage_data();
    let selected = data
        .scales
        .iter()
        .find(|s| s.id == scale_id)
        .unwrap_or(&data.scales[0]);

    window.set_selected_scale_id(SharedString::from(selected.id.as_str()));
    window.set_active_scale_note(SharedString::from(selected.system_note.resolve(lang)));

    let intervals: Vec<ScaleIntervalData> = selected
        .intervals
        .iter()
        .map(|iv| ScaleIntervalData {
            label: SharedString::from(iv.label.as_str()),
            ratio: SharedString::from(iv.ratio.as_str()),
            freq_hz: iv.freq_hz as f32,
            bar_ratio: (iv.freq_hz / 750.0).clamp(0.08, 1.0) as f32,
        })
        .collect();
    window.set_active_intervals(ModelRc::from(Rc::new(VecModel::from(intervals))));
}

fn apply_sound_region(window: &BlindspotHomeWindow, lang: Language, region_id: &str) {
    let Ok(sm) = sound_map_data() else {
        return;
    };
    let selected = sm
        .regions
        .iter()
        .find(|r| r.id == region_id)
        .or_else(|| sm.regions.first());
    let Some(reg) = selected else {
        return;
    };

    window.set_selected_sound_region_id(SharedString::from(reg.id.as_str()));
    window.set_active_sound_region_name(SharedString::from(reg.name.resolve(lang)));
    window.set_active_sound_provinces(SharedString::from(reg.provinces.as_str()));
    window.set_active_sound_soundscape(SharedString::from(reg.soundscape.as_str()));
    window.set_active_sound_instrument(SharedString::from(reg.synth_key.as_str()));

    let ethnic_names: Vec<String> = sm
        .ethnic_groups
        .iter()
        .filter(|g| g.region_id == reg.id)
        .map(|g| format!("{} ({})", g.name, g.primary_instrument))
        .collect();
    let summary = if ethnic_names.is_empty() {
        match lang {
            Language::Vi => "Đang cập nhật dữ liệu cộng đồng".to_string(),
            Language::En => "Community data pending".to_string(),
        }
    } else {
        ethnic_names.join(" · ")
    };
    window.set_active_sound_ethnic_summary(SharedString::from(summary));
}

fn apply_state(window: &BlindspotHomeWindow, lang: Language) {
    let data = canonical_homepage_data();
    window.set_current_lang(SharedString::from(lang.code()));

    window.set_hero_eyebrow(SharedString::from(data.hero.eyebrow.resolve(lang)));
    window.set_hero_title(SharedString::from(data.hero.title.resolve(lang)));
    window.set_hero_subtitle(SharedString::from(data.hero.subtitle.resolve(lang)));
    window.set_hero_primary_cta(SharedString::from(data.hero.primary_cta.resolve(lang)));
    window.set_hero_secondary_cta(SharedString::from(data.hero.secondary_cta.resolve(lang)));
    window.set_hero_placard_note(SharedString::from(data.hero.placard_note.resolve(lang)));
    window.set_is_loading(false);

    let families: Vec<FamilyCardData> = data
        .families
        .iter()
        .map(|f| FamilyCardData {
            hornbostel: SharedString::from(f.hornbostel.as_str()),
            title: SharedString::from(match lang {
                Language::Vi => f.vi_name.as_str(),
                Language::En => f.en_name.as_str(),
            }),
            subtitle: SharedString::from(match lang {
                Language::Vi => f.en_name.as_str(),
                Language::En => f.vi_name.as_str(),
            }),
            examples: SharedString::from(f.examples.resolve(lang)),
        })
        .collect();
    window.set_families(ModelRc::from(Rc::new(VecModel::from(families))));

    let regions: Vec<RegionCardData> = data
        .regions
        .iter()
        .map(|r| RegionCardData {
            tradition: SharedString::from(r.tradition.resolve(lang)),
            title: SharedString::from(r.name.resolve(lang)),
            summary: SharedString::from(r.summary.resolve(lang)),
        })
        .collect();
    window.set_regions(ModelRc::from(Rc::new(VecModel::from(regions))));

    let scales: Vec<ScalePreviewData> = data
        .scales
        .iter()
        .map(|s| ScalePreviewData {
            id: SharedString::from(s.id.as_str()),
            name: SharedString::from(s.name.resolve(lang)),
            system_note: SharedString::from(s.system_note.resolve(lang)),
        })
        .collect();
    window.set_scales(ModelRc::from(Rc::new(VecModel::from(scales))));

    let active_scale = window.get_selected_scale_id();
    apply_scale(
        window,
        lang,
        if active_scale.is_empty() {
            "hoi-bac"
        } else {
            active_scale.as_str()
        },
    );

    let ai_steps: Vec<AiStepData> = data
        .ai_steps
        .iter()
        .map(|a| AiStepData {
            number: SharedString::from(a.number.as_str()),
            title: SharedString::from(a.title.resolve(lang)),
            body: SharedString::from(a.body.resolve(lang)),
        })
        .collect();
    window.set_ai_steps(ModelRc::from(Rc::new(VecModel::from(ai_steps))));

    let pillars: Vec<HeritagePillarData> = data
        .heritage_pillars
        .iter()
        .map(|p| HeritagePillarData {
            numeral: SharedString::from(p.numeral.as_str()),
            title: SharedString::from(p.title.resolve(lang)),
            body: SharedString::from(p.body.resolve(lang)),
        })
        .collect();
    window.set_heritage_pillars(ModelRc::from(Rc::new(VecModel::from(pillars))));

    if let Ok(sm) = sound_map_data() {
        let sound_regions: Vec<SoundMapRegionData> = sm
            .regions
            .iter()
            .map(|r| {
                let ethnic_summary = sm
                    .ethnic_groups
                    .iter()
                    .filter(|g| g.region_id == r.id)
                    .map(|g| format!("{} ({})", g.name, g.primary_instrument))
                    .collect::<Vec<_>>()
                    .join(" · ");
                SoundMapRegionData {
                    id: SharedString::from(r.id.as_str()),
                    name: SharedString::from(r.name.resolve(lang)),
                    provinces: SharedString::from(r.provinces.as_str()),
                    soundscape: SharedString::from(r.soundscape.as_str()),
                    synth_key: SharedString::from(r.synth_key.as_str()),
                    ethnic_summary: SharedString::from(ethnic_summary),
                }
            })
            .collect();
        window.set_sound_regions(ModelRc::from(Rc::new(VecModel::from(sound_regions))));

        let sound_provinces: Vec<SoundMapProvinceData> = sm
            .provinces
            .iter()
            .map(|p| SoundMapProvinceData {
                id: SharedString::from(p.id.as_str()),
                name: SharedString::from(p.name.as_str()),
                full_name: SharedString::from(p.full_name.as_str()),
                region_id: SharedString::from(p.region_id.as_str()),
                tone: SharedString::from(p.tone.as_str()),
                cx: p.cx as f32,
                cy: p.cy as f32,
            })
            .collect();
        window.set_sound_provinces(ModelRc::from(Rc::new(VecModel::from(sound_provinces))));

        let active_sound_region = window.get_selected_sound_region_id();
        apply_sound_region(
            window,
            lang,
            if active_sound_region.is_empty() {
                "tay-nguyen"
            } else {
                active_sound_region.as_str()
            },
        );
    }

    match build_cards(lang) {
        Ok(cards) => {
            window.set_error_message(SharedString::from(""));
            window.set_instruments(ModelRc::from(Rc::new(VecModel::from(cards))));
            let current_selected = window.get_selected_instrument_id();
            apply_selected_instrument(
                window,
                lang,
                if current_selected.is_empty() {
                    "dan-bau"
                } else {
                    current_selected.as_str()
                },
            );
            let current_region = window.get_selected_ethnic_region();
            apply_ethnic_filter(
                window,
                if current_region.is_empty() {
                    "all"
                } else {
                    current_region.as_str()
                },
            );
        }
        Err(err) => {
            window.set_error_message(SharedString::from(err));
        }
    }
}

fn apply_theme(window: &BlindspotHomeWindow, pref: ThemePreference) {
    window.set_theme_mode(SharedString::from(pref.code()));
    window.set_is_dark(prefs::resolve_is_dark(pref));
}

fn main() -> Result<(), slint::PlatformError> {
    let prefs_path = prefs::default_prefs_path();
    let initial_prefs = prefs::load_preferences(&prefs_path);

    let window = BlindspotHomeWindow::new()?;
    apply_theme(&window, initial_prefs.theme);
    apply_state(&window, initial_prefs.language);

    let weak_lang = window.as_weak();
    let prefs_path_lang = prefs_path.clone();
    window.on_toggle_language(move |code| {
        if let Some(win) = weak_lang.upgrade() {
            let lang = Language::from_code(code.as_str()).unwrap_or(Language::En);
            let theme = ThemePreference::from_code(win.get_theme_mode().as_str())
                .unwrap_or(ThemePreference::System);
            prefs::save_preferences(
                &prefs_path_lang,
                &prefs::WindowPreferences {
                    language: lang,
                    theme,
                },
            );
            apply_state(&win, lang);
        }
    });

    let weak_theme = window.as_weak();
    let prefs_path_theme = prefs_path.clone();
    window.on_set_theme_mode(move |mode| {
        if let Some(win) = weak_theme.upgrade() {
            let theme =
                ThemePreference::from_code(mode.as_str()).unwrap_or(ThemePreference::System);
            let lang = Language::from_code(win.get_current_lang().as_str()).unwrap_or(Language::En);
            prefs::save_preferences(
                &prefs_path_theme,
                &prefs::WindowPreferences {
                    language: lang,
                    theme,
                },
            );
            apply_theme(&win, theme);
        }
    });

    let weak_retry = window.as_weak();
    window.on_retry_load(move || {
        if let Some(win) = weak_retry.upgrade() {
            let lang = Language::from_code(win.get_current_lang().as_str()).unwrap_or(Language::En);
            apply_state(&win, lang);
        }
    });

    let weak_select = window.as_weak();
    window.on_select_instrument(move |id| {
        if let Some(win) = weak_select.upgrade() {
            let lang = Language::from_code(win.get_current_lang().as_str()).unwrap_or(Language::En);
            apply_selected_instrument(&win, lang, id.as_str());
        }
    });

    let weak_scale = window.as_weak();
    window.on_select_scale(move |scale_id| {
        if let Some(win) = weak_scale.upgrade() {
            let lang = Language::from_code(win.get_current_lang().as_str()).unwrap_or(Language::En);
            apply_scale(&win, lang, scale_id.as_str());
        }
    });

    let weak_eth = window.as_weak();
    window.on_filter_ethnic_region(move |region| {
        if let Some(win) = weak_eth.upgrade() {
            apply_ethnic_filter(&win, region.as_str());
        }
    });

    let weak_sound = window.as_weak();
    window.on_select_sound_region(move |region_id| {
        if let Some(win) = weak_sound.upgrade() {
            let lang = Language::from_code(win.get_current_lang().as_str()).unwrap_or(Language::Vi);
            apply_sound_region(&win, lang, region_id.as_str());
        }
    });

    let weak_nav = window.as_weak();
    window.on_navigate_section(move |_section| {
        if let Some(_win) = weak_nav.upgrade() {
            // Section navigation is handled natively via the scrollable window;
            // future phases will route to dedicated sub-views.
        }
    });

    window.run()
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn builds_canonical_bilingual_cards_and_sections() {
        let vi_cards = build_cards(Language::Vi).expect("VI cards should load");
        let en_cards = build_cards(Language::En).expect("EN cards should load");
        assert_eq!(vi_cards.len(), 6);
        assert_eq!(en_cards.len(), 6);
        assert_eq!(vi_cards[0].id.as_str(), "dan-bau");
        assert_eq!(vi_cards[5].id.as_str(), "dan-trung");
        assert!(!vi_cards[0].introduction.is_empty());
        assert_eq!(vi_cards[0].category_label.as_str(), "Bộ Dây");
        assert_eq!(en_cards[0].category_label.as_str(), "Chordophones");

        let home = canonical_homepage_data();
        assert_eq!(home.families.len(), 4);
        assert_eq!(home.regions.len(), 4);
        assert_eq!(home.scales.len(), 3);
        assert_eq!(home.ai_steps.len(), 3);
        assert_eq!(home.heritage_pillars.len(), 3);
        assert_eq!(build_ethnic_rows("all").len(), 54);
        assert!(!build_ethnic_rows("tay-nguyen").is_empty());

        let sm = sound_map_data().expect("sound map data should load");
        assert_eq!(sm.regions.len(), 8);
        assert_eq!(sm.provinces.len(), 63);
    }
}
