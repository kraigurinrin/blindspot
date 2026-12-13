import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import 'preferences_store_stub.dart'
    if (dart.library.io) 'preferences_store_io.dart' as platform_store;

class BlindspotPreferences {
  final ThemeMode themeMode;
  final AppLocale locale;

  const BlindspotPreferences({
    this.themeMode = ThemeMode.system,
    this.locale = AppLocale.en,
  });

  BlindspotPreferences copyWith({
    ThemeMode? themeMode,
    AppLocale? locale,
  }) {
    return BlindspotPreferences(
      themeMode: themeMode ?? this.themeMode,
      locale: locale ?? this.locale,
    );
  }

  static String encodeThemeMode(ThemeMode mode) {
    return switch (mode) {
      ThemeMode.light => 'light',
      ThemeMode.dark => 'dark',
      ThemeMode.system => 'system',
    };
  }

  static ThemeMode decodeThemeMode(String? raw) {
    return switch (raw?.trim().toLowerCase()) {
      'light' => ThemeMode.light,
      'dark' => ThemeMode.dark,
      _ => ThemeMode.system,
    };
  }

  static String encodeLocale(AppLocale locale) {
    return locale == AppLocale.vi ? 'vi' : 'en';
  }

  static AppLocale decodeLocale(String? raw) {
    return raw?.trim().toLowerCase() == 'vi' ? AppLocale.vi : AppLocale.en;
  }
}

abstract class PreferencesStore {
  Future<BlindspotPreferences> load();
  Future<void> save(BlindspotPreferences prefs);
}

PreferencesStore createDefaultPreferencesStore() =>
    platform_store.createPlatformPreferencesStore();

class InMemoryPreferencesStore implements PreferencesStore {
  BlindspotPreferences _current;

  InMemoryPreferencesStore([this._current = const BlindspotPreferences()]);

  @override
  Future<BlindspotPreferences> load() async => _current;

  @override
  Future<void> save(BlindspotPreferences prefs) async {
    _current = prefs;
  }
}
