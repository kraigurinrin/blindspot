import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../services/rust_bridge_service.dart';
import '../src/rust/api.dart' show FfiHomepageData, FfiSoundMapData;
import '../theme/blindspot_theme.dart';
import '../widgets/ai_recognition_preview_section.dart';
import '../widgets/blindspot_app_bar.dart';
import '../widgets/categories_regions_section.dart';
import '../widgets/ethnic_library_section.dart';
import '../widgets/featured_instruments_section.dart';
import '../widgets/heritage_mission_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/music_lab_preview_section.dart';
import '../widgets/site_footer.dart';
import '../widgets/sound_map_section.dart';

class HomePage extends StatefulWidget {
  final BlindspotCoreGateway gateway;
  final String? initialError;
  final AppLocale locale;
  final ThemeMode themeMode;
  final ValueChanged<AppLocale>? onLocaleChanged;
  final ValueChanged<ThemeMode>? onThemeModeChanged;

  const HomePage({
    super.key,
    required this.gateway,
    this.initialError,
    this.locale = AppLocale.en,
    this.themeMode = ThemeMode.system,
    this.onLocaleChanged,
    this.onThemeModeChanged,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  bool _isLoading = true;
  String? _errorMessage;
  List<FeaturedInstrument> _instruments = const [];
  FfiHomepageData? _homepageData;
  FfiSoundMapData? _soundMapData;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  AppLocale get _locale => widget.locale;

  final _featuredKey = GlobalKey();
  final _soundMapKey = GlobalKey();
  final _regionsKey = GlobalKey();
  final _musicLabKey = GlobalKey();
  final _aiKey = GlobalKey();
  final _heritageKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    if (widget.initialError != null) {
      _isLoading = false;
      _errorMessage = widget.initialError;
    } else {
      _loadFromRustCore();
    }
  }

  Future<void> _loadFromRustCore() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      await widget.gateway.ensureReady();
      await widget.gateway.fetchAppInfo();
      await widget.gateway.fetchSupportedLanguages();
      final homeData = await widget.gateway.fetchHomepageData();
      final soundMap = await widget.gateway.fetchSoundMapData();
      final items = await widget.gateway.fetchInstruments();
      if (!mounted) return;
      setState(() {
        _homepageData = homeData;
        _soundMapData = soundMap;
        _instruments = items;
        _isLoading = false;
      });
    } catch (err) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _errorMessage = err.toString();
      });
    }
  }

  void _scrollTo(String sectionId) {
    final targetKey = switch (sectionId) {
      'featured' => _featuredKey,
      'sound-map' => _soundMapKey,
      'regions' => _regionsKey,
      'music-lab' => _musicLabKey,
      'ai-recognition' => _aiKey,
      'heritage' => _heritageKey,
      _ => null,
    };

    final ctx = targetKey?.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 350),
        curve: Curves.easeOutCubic,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final p = BlindspotPalette.of(context);
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: p.bgPaper,
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.symmetric(vertical: 16),
            children: [
              _DrawerNavTile(
                title: _locale == AppLocale.vi ? 'Nhạc cụ tiêu biểu' : 'Instruments',
                onTap: () {
                  Navigator.pop(context);
                  _scrollTo('featured');
                },
              ),
              _DrawerNavTile(
                title: _locale == AppLocale.vi ? 'Vùng & Hệ loại' : 'Regions & Families',
                onTap: () {
                  Navigator.pop(context);
                  _scrollTo('regions');
                },
              ),
              _DrawerNavTile(
                title: _locale == AppLocale.vi ? 'Phòng Âm nhạc' : 'Music Lab',
                onTap: () {
                  Navigator.pop(context);
                  _scrollTo('music-lab');
                },
              ),
              _DrawerNavTile(
                title: _locale == AppLocale.vi ? 'Nhận diện AI' : 'AI Recognition',
                onTap: () {
                  Navigator.pop(context);
                  _scrollTo('ai-recognition');
                },
              ),
              _DrawerNavTile(
                title: _locale == AppLocale.vi ? 'Sứ mệnh di sản' : 'Heritage',
                onTap: () {
                  Navigator.pop(context);
                  _scrollTo('heritage');
                },
              ),
              Divider(color: p.borderHairline),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      _locale == AppLocale.vi ? 'Giao diện' : 'Appearance',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: p.inkMuted,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        ChoiceChip(
                          label: Text(_locale == AppLocale.vi ? 'Hệ thống' : 'System'),
                          selected: widget.themeMode == ThemeMode.system,
                          onSelected: (_) => widget.onThemeModeChanged?.call(ThemeMode.system),
                        ),
                        ChoiceChip(
                          label: Text(_locale == AppLocale.vi ? 'Sáng' : 'Light'),
                          selected: widget.themeMode == ThemeMode.light,
                          onSelected: (_) => widget.onThemeModeChanged?.call(ThemeMode.light),
                        ),
                        ChoiceChip(
                          label: Text(_locale == AppLocale.vi ? 'Tối' : 'Dark'),
                          selected: widget.themeMode == ThemeMode.dark,
                          onSelected: (_) => widget.onThemeModeChanged?.call(ThemeMode.dark),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            BlindspotAppBar(
              locale: _locale,
              themeMode: widget.themeMode,
              onLocaleChanged: (next) => widget.onLocaleChanged?.call(next),
              onThemeModeChanged: (next) => widget.onThemeModeChanged?.call(next),
              onNavigateSection: _scrollTo,
              onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    HeroSection(
                      locale: _locale,
                      onExploreMuseum: () => _scrollTo('featured'),
                      onDiscoverSounds: () => _scrollTo('music-lab'),
                    ),
                    KeyedSubtree(
                      key: _featuredKey,
                      child: FeaturedInstrumentsSection(
                        locale: _locale,
                        instruments: _instruments,
                        isLoading: _isLoading,
                        errorMessage: _errorMessage,
                        onRetry: _loadFromRustCore,
                      ),
                    ),
                    EthnicLibrarySection(locale: _locale),
                    KeyedSubtree(
                      key: _soundMapKey,
                      child: SoundMapSection(
                        locale: _locale,
                        data: _soundMapData,
                        isLoading: _isLoading,
                        errorMessage: _errorMessage,
                      ),
                    ),
                    KeyedSubtree(
                      key: _regionsKey,
                      child: CategoriesRegionsSection(
                        locale: _locale,
                        families: _homepageData?.families,
                        regions: _homepageData?.regions,
                      ),
                    ),
                    KeyedSubtree(
                      key: _musicLabKey,
                      child: MusicLabPreviewSection(
                        locale: _locale,
                        scales: _homepageData?.scales,
                      ),
                    ),
                    KeyedSubtree(
                      key: _aiKey,
                      child: AiRecognitionPreviewSection(locale: _locale),
                    ),
                    KeyedSubtree(
                      key: _heritageKey,
                      child: HeritageMissionSection(locale: _locale),
                    ),
                    SiteFooter(locale: _locale),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerNavTile extends StatelessWidget {
  final String title;
  final VoidCallback onTap;

  const _DrawerNavTile({required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final p = BlindspotPalette.of(context);
    return ListTile(
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w500,
          color: p.inkPrimary,
        ),
      ),
      onTap: onTap,
    );
  }
}
