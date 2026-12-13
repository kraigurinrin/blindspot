import 'package:flutter/material.dart';
import '../l10n/homepage_data.dart';
import '../services/rust_bridge_service.dart';
import '../src/rust/api.dart' show FfiAppInfo;
import '../theme/blindspot_theme.dart';
import '../widgets/ai_recognition_preview_section.dart';
import '../widgets/blindspot_app_bar.dart';
import '../widgets/categories_regions_section.dart';
import '../widgets/featured_instruments_section.dart';
import '../widgets/heritage_mission_section.dart';
import '../widgets/hero_section.dart';
import '../widgets/music_lab_preview_section.dart';
import '../widgets/site_footer.dart';

class HomePage extends StatefulWidget {
  final BlindspotCoreGateway gateway;
  final String? initialError;

  const HomePage({
    super.key,
    required this.gateway,
    this.initialError,
  });

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  AppLocale _locale = AppLocale.vi;
  bool _isLoading = true;
  String? _errorMessage;
  List<FeaturedInstrument> _instruments = const [];
  FfiAppInfo? _appInfo;
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final _featuredKey = GlobalKey();
  final _regionsKey = GlobalKey();
  final _musicLabKey = GlobalKey();
  final _aiKey = GlobalKey();
  final _heritageKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _errorMessage = widget.initialError;
    _loadFromRustCore();
  }

  Future<void> _loadFromRustCore() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      final info = await widget.gateway.fetchAppInfo();
      await widget.gateway.fetchSupportedLanguages();
      final items = await widget.gateway.fetchInstruments();
      if (!mounted) return;
      setState(() {
        _appInfo = info;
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
    return Scaffold(
      key: _scaffoldKey,
      endDrawer: Drawer(
        backgroundColor: BlindspotColors.bgPaper,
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
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            BlindspotAppBar(
              locale: _locale,
              onLocaleChanged: (next) => setState(() => _locale = next),
              onNavigateSection: _scrollTo,
              onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
            if (_appInfo != null)
              Container(
                width: double.infinity,
                color: BlindspotColors.bgLinen,
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                child: Text(
                  '${_appInfo!.name} v${_appInfo!.version} · Rust Core Connected',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'monospace',
                    fontSize: 11,
                    color: BlindspotColors.accentJade,
                  ),
                ),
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
                    KeyedSubtree(
                      key: _regionsKey,
                      child: CategoriesRegionsSection(locale: _locale),
                    ),
                    KeyedSubtree(
                      key: _musicLabKey,
                      child: MusicLabPreviewSection(locale: _locale),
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
    return ListTile(
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w500,
          color: BlindspotColors.inkPrimary,
        ),
      ),
      onTap: onTap,
    );
  }
}
