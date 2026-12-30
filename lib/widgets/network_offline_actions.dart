// STANDALONE-SHIM: Network offline caching is removed in Mornye Player.
import 'package:audio_service/audio_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/models/track.dart';
import 'package:mornye/models/unified_library_item.dart';
import 'package:mornye/widgets/desktop/context_menu.dart';

String offlineDeviceFilterLabel(BuildContext context) => 'On device';

bool canSaveNetworkOfflineSource(String source) => false;

String? networkOfflineOrigin(UnifiedLibraryItem item) => null;

Future<void> saveNetworkOffline(
  BuildContext context,
  WidgetRef ref,
  List<UnifiedLibraryItem> items,
) async {}

Future<void> savePlayingNetworkOffline(
  BuildContext context,
  WidgetRef ref,
  MediaItem mediaItem,
) async {}

ContextMenuAction? networkOfflineItemsAction(
  BuildContext context,
  WidgetRef ref,
  List<UnifiedLibraryItem> items,
) => null;

ContextMenuAction? networkOfflineTracksAction(
  BuildContext context,
  WidgetRef ref,
  List<Track> tracks,
) => null;

class NetworkProgressPrompt extends StatelessWidget {
  const NetworkProgressPrompt({super.key, this.child});
  final Widget? child;

  @override
  Widget build(BuildContext context) => child ?? const SizedBox.shrink();
}

class OfflineAvailabilityCover extends StatelessWidget {
  const OfflineAvailabilityCover({
    super.key,
    required this.child,
    this.item,
    this.offline = false,
    this.badgeSize = 18,
    this.size,
    this.inset,
  });

  final Widget child;
  final UnifiedLibraryItem? item;
  final bool offline;
  final double badgeSize;
  final double? size, inset;

  Widget get badge => const SizedBox.shrink();

  @override
  Widget build(BuildContext context) => child;
}

class OfflineAvailabilityBadge extends StatelessWidget {
  const OfflineAvailabilityBadge({super.key, this.item, this.size = 16});
  final UnifiedLibraryItem? item;
  final double size;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

String offlineAvailabilityLabel(BuildContext context, [Object? item]) => '';
Future<void> deleteOfflineServerCopies(BuildContext context, WidgetRef ref, Object? items) async {}
