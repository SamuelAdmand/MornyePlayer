// STANDALONE-SHIM: Extensions are disabled in Mornye Player.
// Keeps shared metadata/lyrics/library callers aligned with upstream Mornye.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/models/extension.dart';

export 'package:mornye/models/extension.dart';

final extensionSettingsProvider = FutureProvider.autoDispose
    .family<Map<String, dynamic>, String>((ref, extensionId) async => const {});

class ExtensionNotifier extends Notifier<ExtensionState> {
  @override
  ExtensionState build() => const ExtensionState(isInitialized: true);

  Future<void> ensureInitialized() async {}
  Future<void> waitForInitialization({Duration? timeout}) async {}
  Future<void> refreshExtensions() async {}
  Future<void> setProviderPriority(List<String> priority) async {}
  Future<void> setMetadataProviderPriority(List<String> priority) async {}
  Future<bool> setHomeFeedRegion(String extensionId, String region) async =>
      false;
  Future<void> setExtensionEnabled(String id, bool enabled) async {}
  Future<void> setExtensionSettings(
    String extensionId,
    Map<String, dynamic> settings,
  ) async {}
  Future<ExtensionHealthStatus?> checkExtensionHealth(
    String id, {
    bool force = false,
  }) async => null;
  List<String> getAllDownloadProviders() => const [];
  List<String> getAllMetadataProviders() => const [];
  List<String> getAllLyricsProviders() => const [];
  Map<String, dynamic> providerPriorityBackup() => const {};
  Future<Map<String, dynamic>> exportBackup({bool includeSecrets = false}) async => const {};
  Future<ExtensionRestoreResult> restoreFromBackup(Object? data) async =>
      const ExtensionRestoreResult();
  Future<void> restoreProviderPriorityBackup(
    Map<String, dynamic> backup,
  ) async {}
  String? getExtensionName(String id) => null;
  Extension? getExtensionById(String id) => null;

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

final extensionProvider = NotifierProvider<ExtensionNotifier, ExtensionState>(
  ExtensionNotifier.new,
);
