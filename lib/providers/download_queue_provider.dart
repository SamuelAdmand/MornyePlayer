// STANDALONE-SHIM: Download queue is removed in Mornye Player.
// Re-exports downloadHistoryProvider so merged local library metadata still
// works cleanly while keeping diffs minimal against upstream Mornye.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/providers/download_queue_policy.dart';
import 'package:mornye/providers/download_queue_state.dart';
import 'package:mornye/services/library_reorganizer.dart';
import 'package:mornye/services/outside/notice.dart' show RunSong;

export 'package:mornye/providers/download_history_provider.dart';
export 'package:mornye/providers/download_queue_policy.dart';
export 'package:mornye/providers/download_queue_state.dart';
export 'package:mornye/services/download_metadata_resolver.dart';
export 'package:mornye/services/download_queue_persistence.dart';
export 'package:mornye/services/history_database.dart';
export 'package:mornye/services/library_reorganizer.dart';

class DownloadQueueNotifier extends Notifier<DownloadQueueState> {
  @override
  DownloadQueueState build() => const DownloadQueueState();

  bool get hasActiveDownloads => false;
  ({int completed, int failed}) runResults() => (completed: 0, failed: 0);

  void dismissItem(String id) {}
  void cancelItem(String id) {}
  void removeItem(String id) {}
  Future<void> retryItem(String id) async {}
  void retryAllFailed({bool networkOnly = false}) {}
  void downloadNext(String id) {}
  void moveQueuedItem(String id, int delta) {}
  Future<void> clearAll() async {}
  void togglePause() {}
  List<RunSong> runSongs({int? limit}) => const [];
  Future<int> addBatchesToQueue(
    Object? batches,
    String service, {
    Object? qualityOverride,
    bool networkOnly = false,
  }) async => 0;
  void resumePendingDownloadsOnForeground() {}
  Future<void> flushQueuePersistence() async {}
  Future<void> handleVerificationNotificationTap(dynamic target) async {}
  Future<LibraryReorganizationPlan> planLibraryReorganization() async =>
      const LibraryReorganizationPlan(root: '', safMode: false, moves: []);
  Future<LibraryReorganizationResult> applyLibraryReorganization(
    LibraryReorganizationPlan plan, {
    void Function(int done, LibraryReorganizationMove move)? onProgress,
    bool Function()? isCancelled,
  }) async => const LibraryReorganizationResult(moved: 0, failed: 0, missing: 0);
  Future<void> addToQueue(
    Object track,
    String service, {
    String? playlistName,
    String? folderName,
    Object? quality,
    Object? qualityOverride,
    int? playlistPosition,
    bool keepBoth = false,
    Object? replacesMissingFiles,
  }) async {}
  Future<int> addMultipleToQueue(
    List<dynamic> tracks,
    String service, {
    String? playlistName,
    String? folderName,
    Object? quality,
    Object? qualityOverride,
    Object? replacesMissingFiles,
  }) async => 0;
  Future<int> addIndividualTracksToQueue(
    List<dynamic> tracks,
    String service, {
    Object? quality,
    Object? qualityOverride,
    Object? replacesMissingFiles,
  }) async => 0;

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

final downloadQueueProvider =
    NotifierProvider<DownloadQueueNotifier, DownloadQueueState>(
      DownloadQueueNotifier.new,
    );

final downloadQueueLookupProvider = Provider<DownloadQueueLookup>(
  (ref) => DownloadQueueLookup.empty(),
);
