// STANDALONE-SHIM: Network storage uploads are removed in Mornye Player.
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/models/unified_library_item.dart';
import 'package:mornye/services/network_storage_service.dart';
import 'package:mornye/widgets/desktop/context_menu.dart';

bool networkUploadOffered(
  Object? connections, [
  Iterable<UnifiedLibraryItem>? items,
]) => false;

Future<void> uploadLibraryItemsToNetwork(
  BuildContext context,
  WidgetRef ref,
  List<UnifiedLibraryItem> items, {
  Object? onDone,
}) async {}

ContextMenuAction? networkUploadAction(
  BuildContext context,
  WidgetRef ref,
  List<UnifiedLibraryItem> items,
) => null;

String networkUploadOutcome(BuildContext context, Object? result) => '';

Future<void> uploadToNetworkStorage(BuildContext context, WidgetRef ref, Object? items) async {}
