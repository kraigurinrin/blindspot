import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:blindspot_mobile/l10n/homepage_data.dart';
import 'package:blindspot_mobile/main.dart';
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
        defaultLanguageCode: 'vi',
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
  testWidgets('Blindspot mobile homepage loads canonical sections and switches VI/EN', (tester) async {
    await tester.pumpWidget(BlindspotApp(gateway: _TestGateway()));
    await tester.pumpAndSettle();

    expect(find.text('BLINDSPOT'), findsWidgets);
    expect(find.text('Đàn Bầu'), findsOneWidget);
    expect(find.text('Khám phá Bảo tàng'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Explore the Museum'), findsOneWidget);
  });

  testWidgets('Blindspot mobile homepage handles empty and error states', (tester) async {
    await tester.pumpWidget(BlindspotApp(gateway: _TestGateway(emptyInstruments: true)));
    await tester.pumpAndSettle();
    expect(find.text('Chưa có hiện vật nào.'), findsOneWidget);

    await tester.pumpWidget(BlindspotApp(key: UniqueKey(), gateway: _TestGateway(shouldFail: true)));
    await tester.pumpAndSettle();
    expect(find.textContaining('Rust FFI error'), findsOneWidget);
  });
}
