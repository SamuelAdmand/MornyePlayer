// STANDALONE-SHIM: Mornye Link library actions are removed in Mornye Player.
import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/models/unified_library_item.dart';

enum LinkLibraryAction {
  convert,
  delete,
  editMetadata,
  reEnrich,
  removeReplayGain,
  replayGain,
  saveCover,
  saveLyrics,
  transfer,
}

bool hasLinkLibrarySongs(
  ProviderContainer container,
  Iterable<UnifiedLibraryItem> items,
) => false;

Future<bool> runLinkLibraryAction(
  BuildContext context,
  ProviderContainer container,
  List<UnifiedLibraryItem> items,
  LinkLibraryAction action, {
  VoidCallback? onAccepted,
  Object? metadata,
  Object? task,
}) async => false;

IconData linkLibraryActionIcon(LinkLibraryAction action) => Icons.link_off;
String linkLibraryActionLabel(BuildContext context, LinkLibraryAction action) =>
    '';
