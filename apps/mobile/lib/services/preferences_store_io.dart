import 'dart:convert';
import 'dart:io';

import 'preferences_service.dart';

PreferencesStore createPlatformPreferencesStore() => LocalFilePreferencesStore();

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
