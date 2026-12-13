import 'package:flutter/material.dart';
import 'l10n/homepage_data.dart';
import 'pages/home_page.dart';
import 'services/preferences_service.dart';
import 'services/rust_bridge_service.dart';
import 'theme/blindspot_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  String? initError;
  try {
    await FrbBlindspotGateway.initialize();
  } catch (err, st) {
    FlutterError.reportError(
      FlutterErrorDetails(
        exception: err,
        stack: st,
        library: 'blindspot_mobile',
        context: ErrorDescription('during Flutter-Rust Bridge initialization'),
      ),
    );
    initError = '$err\n$st';
  }
  final store = createDefaultPreferencesStore();
  final initialPreferences = await store.load();
  runApp(
    BlindspotApp(
      initError: initError,
      preferencesStore: store,
      initialPreferences: initialPreferences,
    ),
  );
}

class BlindspotApp extends StatefulWidget {
  final String? initError;
  final BlindspotCoreGateway? gateway;
  final PreferencesStore? preferencesStore;
  final BlindspotPreferences? initialPreferences;

  const BlindspotApp({
    super.key,
    this.initError,
    this.gateway,
    this.preferencesStore,
    this.initialPreferences,
  });

  @override
  State<BlindspotApp> createState() => _BlindspotAppState();
}

class _BlindspotAppState extends State<BlindspotApp> {
  late final PreferencesStore _store;
  late BlindspotPreferences _prefs;

  @override
  void initState() {
    super.initState();
    _store = widget.preferencesStore ?? InMemoryPreferencesStore();
    _prefs = widget.initialPreferences ?? const BlindspotPreferences();
    if (widget.initialPreferences == null && widget.preferencesStore != null) {
      _loadSavedPreferences();
    }
  }

  Future<void> _loadSavedPreferences() async {
    final loaded = await _store.load();
    if (!mounted) return;
    setState(() {
      _prefs = loaded;
    });
  }

  void _updateThemeMode(ThemeMode mode) {
    final next = _prefs.copyWith(themeMode: mode);
    setState(() => _prefs = next);
    _store.save(next);
  }

  void _updateLocale(AppLocale locale) {
    final next = _prefs.copyWith(locale: locale);
    setState(() => _prefs = next);
    _store.save(next);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blindspot — Vietnamese Instrument Museum',
      debugShowCheckedModeBanner: false,
      theme: BlindspotTheme.light(),
      darkTheme: BlindspotTheme.dark(),
      themeMode: _prefs.themeMode,
      home: HomePage(
        gateway: widget.gateway ?? FrbBlindspotGateway(),
        initialError: widget.initError,
        locale: _prefs.locale,
        themeMode: _prefs.themeMode,
        onLocaleChanged: _updateLocale,
        onThemeModeChanged: _updateThemeMode,
      ),
    );
  }
}
