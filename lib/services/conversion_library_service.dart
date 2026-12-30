// STANDALONE-SHIM: Format conversion tool is removed in Mornye Player.
class ConversionLibraryService {
  const ConversionLibraryService._();
  static const bool available = false;
  static Future<void> convert(Object? args) async {}
  static Future<String?> copySafSourceToTemp(Object? a, [Object? b]) async => null;
  static Future<({String uri})?> publishSafConversion({
    Object? treeUri,
    Object? relativeDir,
    Object? originalFileName,
    Object? targetFormat,
    Object? sourcePath,
    Object? keepOriginal,
  }) async => null;
  static Future<void> persistHistoryConversion({
    Object? source,
    Object? newFilePath,
    Object? newQuality,
    Object? targetFormat,
    Object? bitrate,
    Object? bitDepth,
    Object? sampleRate,
    Object? keepOriginal,
    Object? newSafFileName,
  }) async {}
}
