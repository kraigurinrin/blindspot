import 'dart:typed_data';
import 'package:flutter/services.dart' show rootBundle;

class Loaded3dAsset {
  final String instrumentId;
  final String assetPath;
  final int sizeBytes;
  final bool validGlbHeader;
  final String attributionMarkdown;

  const Loaded3dAsset({
    required this.instrumentId,
    required this.assetPath,
    required this.sizeBytes,
    required this.validGlbHeader,
    required this.attributionMarkdown,
  });
}

/// Loads packaged 3D GLB models and attribution files from Flutter's asset bundle.
class Instrument3dAssetService {
  static Future<Loaded3dAsset> loadInstrumentAsset(String instrumentId) async {
    final modelAssetPath = 'assets/instruments/$instrumentId/model.glb';
    final attrAssetPath = 'assets/instruments/$instrumentId/VISUAL_ATTRIBUTION.md';

    final byteData = await rootBundle.load(modelAssetPath);
    final bytes = byteData.buffer.asUint8List(
      byteData.offsetInBytes,
      byteData.lengthInBytes,
    );

    final validHeader = _isValidGlbV2(bytes);
    String attribution;
    try {
      attribution = await rootBundle.loadString(attrAssetPath);
    } catch (_) {
      attribution = 'Attribution file unavailable for $instrumentId.';
    }

    return Loaded3dAsset(
      instrumentId: instrumentId,
      assetPath: modelAssetPath,
      sizeBytes: bytes.lengthInBytes,
      validGlbHeader: validHeader,
      attributionMarkdown: attribution.trim(),
    );
  }

  static bool _isValidGlbV2(Uint8List bytes) {
    if (bytes.lengthInBytes < 12) return false;
    final view = ByteData.sublistView(bytes);
    // "glTF" little-endian = 0x46546C67, version == 2
    final magic = view.getUint32(0, Endian.little);
    final version = view.getUint32(4, Endian.little);
    final length = view.getUint32(8, Endian.little);
    return magic == 0x46546C67 && version == 2 && length == bytes.lengthInBytes;
  }
}
