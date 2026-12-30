// STANDALONE-SHIM: Album gap-fill downloading is removed in Mornye Player.
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/widgets/desktop/context_menu.dart';

class AlbumGapFillButton extends StatelessWidget {
  const AlbumGapFillButton({
    super.key,
    this.albumName,
    this.artistName,
    this.tracks,
    this.gap,
    this.onTap,
    this.compact = false,
  });

  final String? albumName, artistName;
  final Object? tracks, gap;
  final VoidCallback? onTap;
  final bool compact;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

Future<dynamic> readLibraryAlbumGap(
  Object? ref, [
  Object? arg2,
  Object? arg3,
]) async => null;

List<ContextMenuAction> albumGapMenuActions(
  BuildContext context,
  Object? refOrGap, [
  Object? gapOrAlbum,
  Object? extra,
]) => const [];

Future<void> showAlbumGapFill(
  BuildContext context,
  Object? refOrGap, [
  Object? gap,
  Object? extra,
]) async {}

class AlbumMissingSongsSliver extends StatelessWidget {
  const AlbumMissingSongsSliver({super.key, this.gap});
  final Object? gap;
  @override
  Widget build(BuildContext context) => const SliverToBoxAdapter();
}
