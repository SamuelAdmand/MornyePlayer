// STANDALONE-SHIM: Network storage metadata reads are disabled in Mornye Player.
import 'package:mornye/services/network_storage_service.dart';

class NetworkMetadataService {
  NetworkMetadataService({NetworkStorageService? storage});

  static final NetworkMetadataService instance = NetworkMetadataService();

  Future<Map<String, dynamic>?> readNullable(
    String source, {
    String hint = '',
    bool refreshArtwork = false,
  }) async => null;

  Future<Map<String, dynamic>> read(
    String source, {
    String hint = '',
    bool refreshArtwork = false,
  }) async => const {};

  Future<List<int>?> readCover(String source) async => null;
  Future<void> clearCache() async {}
  Future<void> invalidate(
    Object? a, {
    bool refreshArtwork = false,
  }) async {}

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
