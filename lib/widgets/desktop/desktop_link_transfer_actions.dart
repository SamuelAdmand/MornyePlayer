// STANDALONE-SHIM: Mornye Link transfers are removed in Mornye Player.
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/widgets/desktop/context_menu.dart';

List<ContextMenuAction> desktopLinkTransferActions(
  BuildContext context,
  WidgetRef ref,
  Object? items, {
  VoidCallback? onDone,
}) => const [];
