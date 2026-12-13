import 'dart:async';

import 'package:flutter/foundation.dart';
import '../l10n/homepage_data.dart';
import '../src/rust/api.dart' as rust_api;
import '../src/rust/frb_generated.dart';

/// Abstraction decoupling Flutter UI widgets from generated FRB internals.
abstract class BlindspotCoreGateway {
  Future<void> ensureReady() async {}
  Future<rust_api.FfiAppInfo> fetchAppInfo();
  Future<List<rust_api.FfiLanguageOption>> fetchSupportedLanguages();
  Future<rust_api.FfiHomepageData> fetchHomepageData();
  Future<rust_api.FfiSoundMapData> fetchSoundMapData();
  Future<List<FeaturedInstrument>> fetchInstruments();
  Future<FeaturedInstrument> fetchInstrumentById(String id);
}

/// Production gateway calling the generated Flutter–Rust Bridge bindings.
class FrbBlindspotGateway implements BlindspotCoreGateway {
  static Future<void>? _inFlightInit;
  static Future<void> Function() _initRunner = () => RustLib.init();
  static bool Function() _isInitializedCheck = () => RustLib.instance.initialized;

  static bool get isInitialized => _isInitializedCheck();

  @visibleForTesting
  static void configureForTest({
    Future<void> Function()? initRunner,
    bool Function()? isInitializedCheck,
  }) {
    _inFlightInit = null;
    _initRunner = initRunner ?? (() => RustLib.init());
    _isInitializedCheck = isInitializedCheck ?? (() => RustLib.instance.initialized);
  }

  /// Authoritative single-flight initialization entry point for FRB.
  static Future<void> initialize() async {
    if (_isInitializedCheck()) {
      return;
    }
    final existing = _inFlightInit;
    if (existing != null) {
      return existing;
    }

    final future = () async {
      try {
        await _initRunner();
      } finally {
        _inFlightInit = null;
      }
    }();
    _inFlightInit = future;
    return future;
  }

  @override
  Future<void> ensureReady() => initialize();

  @override
  Future<rust_api.FfiAppInfo> fetchAppInfo() async {
    await ensureReady();
    return rust_api.getAppInfo();
  }

  @override
  Future<List<rust_api.FfiLanguageOption>> fetchSupportedLanguages() async {
    await ensureReady();
    return rust_api.getSupportedLanguages();
  }

  @override
  Future<rust_api.FfiHomepageData> fetchHomepageData() async {
    await ensureReady();
    return rust_api.getHomepageData();
  }

  @override
  Future<rust_api.FfiSoundMapData> fetchSoundMapData() async {
    await ensureReady();
    return rust_api.getSoundMapData();
  }

  @override
  Future<List<FeaturedInstrument>> fetchInstruments() async {
    await ensureReady();
    final items = await rust_api.getInstruments();
    return items.map(_mapInstrument).toList();
  }

  @override
  Future<FeaturedInstrument> fetchInstrumentById(String id) async {
    await ensureReady();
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
