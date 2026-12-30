// STANDALONE-SHIM: Network library scanning is disabled in Mornye Player.
import 'package:mornye/services/network_storage_service.dart';

class NetworkLibraryScanner {
  NetworkLibraryScanner({
    NetworkStorageService? storage,
    Future<Map<String, Map<String, dynamic>>> Function(List<String> paths)?
    readCachedRows,
  });

  static final NetworkLibraryScanner instance = NetworkLibraryScanner();

  Future<void> cancelPending([Object? a]) async {}

  Future<dynamic> scan(
    Object? source, {
    bool forceFullScan = false,
    Object? checkpoint,
    Object? onProgress,
    Object? onOutput,
  }) async => null;

  Future<List<Map<String, dynamic>>> scanSource(
    Object? source, {
    Object? onProgress,
    Object? cancelToken,
  }) async => const [];

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

Future<String?> promoteNetworkLibraryCover(
  String coverPath,
  String targetDir,
) async => null;

Map<String, dynamic> networkLibraryRow(
  String filePath,
  NetworkEntry entry,
  Map<String, dynamic> metadata,
) => const {};
