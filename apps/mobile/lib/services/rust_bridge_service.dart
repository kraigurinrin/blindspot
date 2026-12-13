import '../l10n/homepage_data.dart';
import '../src/rust/api.dart' as rust_api;
import '../src/rust/frb_generated.dart';

/// Abstraction decoupling Flutter UI widgets from generated FRB internals.
abstract class BlindspotCoreGateway {
  Future<rust_api.FfiAppInfo> fetchAppInfo();
  Future<List<rust_api.FfiLanguageOption>> fetchSupportedLanguages();
  Future<rust_api.FfiHomepageData> fetchHomepageData();
  Future<rust_api.FfiSoundMapData> fetchSoundMapData();
  Future<List<FeaturedInstrument>> fetchInstruments();
  Future<FeaturedInstrument> fetchInstrumentById(String id);
}

/// Production gateway calling the generated Flutter–Rust Bridge bindings.
class FrbBlindspotGateway implements BlindspotCoreGateway {
  static Future<void> initialize() async {
    await RustLib.init();
  }

  @override
  Future<rust_api.FfiAppInfo> fetchAppInfo() => rust_api.getAppInfo();

  @override
  Future<List<rust_api.FfiLanguageOption>> fetchSupportedLanguages() =>
      rust_api.getSupportedLanguages();

  @override
  Future<rust_api.FfiHomepageData> fetchHomepageData() =>
      rust_api.getHomepageData();

  @override
  Future<rust_api.FfiSoundMapData> fetchSoundMapData() =>
      rust_api.getSoundMapData();

  @override
  Future<List<FeaturedInstrument>> fetchInstruments() async {
    final items = await rust_api.getInstruments();
    return items.map(_mapInstrument).toList();
  }

  @override
  Future<FeaturedInstrument> fetchInstrumentById(String id) async {
    final item = await rust_api.getInstrumentById(id: id);
    return _mapInstrument(item);
  }

  FeaturedInstrument _mapInstrument(rust_api.FfiInstrument item) {
    final motif = switch (item.illustrationKey) {
      'dan-bau' => InstrumentMotif.danBau,
      'dan-tranh' => InstrumentMotif.danTranh,
      'dan-tinh' => InstrumentMotif.danTinh,
      'khen-mong' => InstrumentMotif.khenMong,
      'cong-chieng' => InstrumentMotif.congChieng,
      _ => InstrumentMotif.danTrung,
    };

    final curated = featuredInstruments.cast<FeaturedInstrument?>().firstWhere(
          (entry) => entry?.id == item.id,
          orElse: () => null,
        );

    return FeaturedInstrument(
      id: item.id,
      catalogCode: item.catalogCode,
      name: LocalizedText(vi: item.name.vi, en: item.name.en),
      englishSubtitle: item.englishSubtitle,
      family: LocalizedText(
        vi: item.categoryLabel.vi,
        en: item.categoryLabel.en,
      ),
      origin: curated?.origin ?? LocalizedText(vi: item.region.vi, en: item.region.en),
      ethnicGroup: curated?.ethnicGroup ?? const LocalizedText(vi: '', en: ''),
      region: LocalizedText(vi: item.region.vi, en: item.region.en),
      description: LocalizedText(
        vi: item.description.vi,
        en: item.description.en,
      ),
      introduction: curated?.introduction ??
          LocalizedText(vi: item.description.vi, en: item.description.en),
      acousticHighlight: LocalizedText(
        vi: item.acousticHighlight.vi,
        en: item.acousticHighlight.en,
      ),
      motif: motif,
    );
  }
}
