import 'package:flutter_test/flutter_test.dart';
import 'package:blindspot_mobile/l10n/homepage_data.dart';
import 'package:blindspot_mobile/main.dart';
import 'package:blindspot_mobile/services/rust_bridge_service.dart';
import 'package:blindspot_mobile/src/rust/api.dart';

class _TestGateway implements BlindspotCoreGateway {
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
  Future<List<FeaturedInstrument>> fetchInstruments() async => featuredInstruments;

  @override
  Future<FeaturedInstrument> fetchInstrumentById(String id) async =>
      featuredInstruments.firstWhere((item) => item.id == id);
}

void main() {
  testWidgets('Blindspot mobile homepage loads instruments and switches VI/EN', (tester) async {
    await tester.pumpWidget(BlindspotApp(gateway: _TestGateway()));
    await tester.pumpAndSettle();

    expect(find.text('BLINDSPOT'), findsWidgets);
    expect(find.text('Đàn Bầu'), findsOneWidget);
    expect(find.text('Khám phá Bảo tàng'), findsOneWidget);

    await tester.tap(find.text('EN'));
    await tester.pumpAndSettle();

    expect(find.text('Explore the Museum'), findsOneWidget);
  });
}
