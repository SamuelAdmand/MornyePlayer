// STANDALONE-SHIM: Network storage uploads are removed in Mornye Player.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/services/network_storage_service.dart';

final networkUploadConnectionsProvider = FutureProvider<List<NetworkConnection>>(
  (ref) async => const [],
);

final networkUploadProvider = Provider<Object?>((ref) => null);
