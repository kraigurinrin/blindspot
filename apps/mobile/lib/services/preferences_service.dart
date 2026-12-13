import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';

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

class LocalFilePreferencesStore implements PreferencesStore {
  final File _file;

  LocalFilePreferencesStore({File? file}) : _file = file ?? _defaultFile();

  static File _defaultFile() {
    final base = Platform.environment['XDG_CONFIG_HOME'] ??
        Platform.environment['HOME'] ??
        Directory.systemTemp.path;
    return File('$base/.blindspot/preferences.json');
  }

  @override
  Future<BlindspotPreferences> load() async {
    try {
      if (!await _file.exists()) {
        return const BlindspotPreferences();
      }
      final raw = await _file.readAsString();
      final jsonMap = jsonDecode(raw) as Map<String, dynamic>;
      return BlindspotPreferences(
        themeMode: BlindspotPreferences.decodeThemeMode(jsonMap['theme'] as String?),
        locale: BlindspotPreferences.decodeLocale(jsonMap['locale'] as String?),
      );
    } catch (_) {
      return const BlindspotPreferences();
    }
  }

  @override
  Future<void> save(BlindspotPreferences prefs) async {
    try {
      await _file.parent.create(recursive: true);
      final payload = jsonEncode({
        'theme': BlindspotPreferences.encodeThemeMode(prefs.themeMode),
        'locale': BlindspotPreferences.encodeLocale(prefs.locale),
      });
      await _file.writeAsString(payload);
    } catch (_) {
      // Ignore disk write errors in restricted environments.
    }
  }
}
