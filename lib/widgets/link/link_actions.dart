// STANDALONE-SHIM: Mornye Link actions are removed in Mornye Player.
import 'package:flutter/widgets.dart';
import 'package:mornye/widgets/desktop/context_menu.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Widget? linkTrackTransferAction(BuildContext context, WidgetRef ref, Object? tracks) => null;
Widget? linkKeepAction(BuildContext context, WidgetRef ref, Object? collection) => null;
ContextMenuAction? linkDownloadOnDesktopAction(BuildContext context, WidgetRef ref, Object? tracks, {String? service, String? playlistName}) => null;
Future<void> showLinkSharedUrlSheet(BuildContext context, WidgetRef ref, String url) async {}
IconData linkSendToHostIcon(Object client) => const IconData(0xe047, fontFamily: 'MaterialIcons');
String linkDesktopName(Object client) => '';
bool linkTakesSharedUrls(Object client) => false;
Future<void> linkSendSongsToDesktop(BuildContext context, WidgetRef ref, Object? songs) async {}
Future<void> linkSaveSongsToPhone(BuildContext context, WidgetRef ref, Object? songs) async {}
Future<Object?> linkTransferSongsOfPlaying(WidgetRef ref, {required String mediaId, required String source}) async => null;

Future<void> linkDownloadTracksOnDesktop(BuildContext context, WidgetRef ref, Object? tracks) async {}
List<dynamic> linkPhoneSongItemsOf(Object? item) => const [];
List<ContextMenuAction> desktopLinkTransferActions(BuildContext context, WidgetRef ref, Object? tracks) => const [];
List<ContextMenuAction> linkTransferActions(
  BuildContext context,
  WidgetRef ref,
  Object? items, {
  VoidCallback? onDone,
}) => const [];
List<Widget> linkTransferSelectionActions(
  BuildContext context,
  WidgetRef ref,
  Object? items, {
  VoidCallback? onClose,
}) => const [];
