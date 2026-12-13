import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blindspot_mobile/l10n/homepage_data.dart';
import 'package:blindspot_mobile/main.dart';
import 'package:blindspot_mobile/services/preferences_service.dart';
import 'package:blindspot_mobile/services/rust_bridge_service.dart';
import 'package:blindspot_mobile/src/rust/api.dart';

class _TestGateway implements BlindspotCoreGateway {
  final bool shouldFail;
  final bool emptyInstruments;

  _TestGateway({this.shouldFail = false, this.emptyInstruments = false});

  @override
  Future<FfiAppInfo> fetchAppInfo() async => const FfiAppInfo(
        name: 'Blindspot',
        version: '0.1.0',
        tagline: FfiLocalizedText(vi: 'Bảo tàng số', en: 'Digital Museum'),
        defaultLanguageCode: 'en',
      );

  @override
  Future<List<FfiLanguageOption>> fetchSupportedLanguages() async => const [
        FfiLanguageOption(code: 'vi', nativeName: 'Tiếng Việt'),
        FfiLanguageOption(code: 'en', nativeName: 'English'),
      ];

  @override
  Future<FfiHomepageData> fetchHomepageData() async => const FfiHomepageData(
        hero: FfiHeroContent(
          eyebrow: FfiLocalizedText(vi: 'Bảo tàng số', en: 'Digital Museum'),
          title: FfiLocalizedText(vi: 'Lắng nghe thanh âm', en: 'Preserve acoustics'),
          subtitle: FfiLocalizedText(vi: 'Mô tả', en: 'Subtitle'),
          primaryCta: FfiLocalizedText(vi: 'Khám phá Bảo tàng', en: 'Explore the Museum'),
          secondaryCta: FfiLocalizedText(vi: 'Khám phá Thanh âm', en: 'Discover the Sounds'),
          placardNote: FfiLocalizedText(vi: 'Ghi chú', en: 'Note'),
        ),
        families: [],
        regions: [],
        scales: [],
        aiSteps: [],
        heritagePillars: [],
      );

  @override
  Future<FfiSoundMapData> fetchSoundMapData() async => const FfiSoundMapData(
        regions: [
          FfiSoundMapRegion(
            id: 'tay-nguyen',
            name: FfiLocalizedText(vi: 'Tây Nguyên', en: 'Central Highlands'),
            provinces: 'Kon Tum, Gia Lai, Đắk Lắk',
            soundscape: 'Cồng chiêng đại ngàn',
            synthKey: 'dan-trung',
            mapX: 214,
            mapY: 288,
          ),
        ],
        provinces: [
          FfiSoundMapProvince(
            id: 'daklakdaclac',
            name: 'Đắk Lắk',
            fullName: 'Đắk Lắk',
            regionId: 'tay-nguyen',
            tone: 'walnut',
            showLabel: true,
            cx: 310,
            cy: 410,
          ),
        ],
        ethnicGroups: [
          FfiSoundMapEthnicGroup(
            index: 10,
            id: 'gia-rai',
            name: 'Gia-rai',
            primaryInstrument: 'Đàn T’rưng',
            notes: 'Cồng chiêng',
            regionId: 'tay-nguyen',
          ),
        ],
      );

  @override
  Future<List<FeaturedInstrument>> fetchInstruments() async {
    if (shouldFail) throw Exception('Rust FFI error');
    if (emptyInstruments) return const [];
    return featuredInstruments;
  }

  @override
  Future<FeaturedInstrument> fetchInstrumentById(String id) async =>
      featuredInstruments.firstWhere((item) => item.id == id);
}

void main() {
  testWidgets('First launch defaults to English + System theme and switches VI/EN', (tester) async {
    final store = InMemoryPreferencesStore();
    await tester.pumpWidget(
      BlindspotApp(
        gateway: _TestGateway(),
        preferencesStore: store,
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('BLINDSPOT'), findsWidgets);
    expect(find.text('Đàn bầu'), findsWidgets);
    expect(find.text('Explore the Museum'), findsOneWidget);
    expect(find.text('INTERACTIVE VIETNAM SOUND MAP'), findsOneWidget);

    final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.system);

    await tester.tap(find.text('VI'));
    await tester.pumpAndSettle();

    expect(find.text('Khám phá Bảo tàng'), findsOneWidget);
    expect(find.text('BẢN ĐỒ ÂM THANH VIỆT NAM'), findsOneWidget);

    final saved = await store.load();
    expect(saved.locale, AppLocale.vi);
    expect(saved.themeMode, ThemeMode.system);
  });

  testWidgets('Theme switches Light/Dark/System independently and persists across restarts', (tester) async {
    final store = InMemoryPreferencesStore();
    await tester.pumpWidget(
      BlindspotApp(
        gateway: _TestGateway(),
        preferencesStore: store,
      ),
    );
    await tester.pumpAndSettle();

    // Switch language to VI first
    await tester.tap(find.text('VI'));
    await tester.pumpAndSettle();

    // Switch theme to Dark via header theme menu
    await tester.tap(find.byKey(const Key('theme-menu-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Tối').last);
    await tester.pumpAndSettle();

    var materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
    expect(find.text('Khám phá Bảo tàng'), findsOneWidget);

    // Simulate restart by loading from same store
    final restored = await store.load();
    expect(restored.themeMode, ThemeMode.dark);
    expect(restored.locale, AppLocale.vi);

    await tester.pumpWidget(
      BlindspotApp(
        key: UniqueKey(),
        gateway: _TestGateway(),
        preferencesStore: store,
        initialPreferences: restored,
      ),
    );
    await tester.pumpAndSettle();

    materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(materialApp.themeMode, ThemeMode.dark);
    expect(find.text('Khám phá Bảo tàng'), findsOneWidget);

    // Switch to Light then System
    await tester.tap(find.byKey(const Key('theme-menu-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sáng').last);
    await tester.pumpAndSettle();
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode, ThemeMode.light);

    await tester.tap(find.byKey(const Key('theme-menu-button')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hệ thống').last);
    await tester.pumpAndSettle();
    expect(tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode, ThemeMode.system);
  });

  testWidgets('Blindspot mobile homepage handles empty and error states in English default', (tester) async {
    await tester.pumpWidget(BlindspotApp(gateway: _TestGateway(emptyInstruments: true)));
    await tester.pumpAndSettle();
    expect(find.text('No instruments available.'), findsOneWidget);

    await tester.pumpWidget(BlindspotApp(key: UniqueKey(), gateway: _TestGateway(shouldFail: true)));
    await tester.pumpAndSettle();
    expect(find.textContaining('Rust FFI error'), findsWidgets);
  });
}
