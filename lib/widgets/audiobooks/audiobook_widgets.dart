// STANDALONE-SHIM: Audiobook widgets are removed in Mornye Player.
import 'package:flutter/widgets.dart';

class AudiobookCover extends StatelessWidget {
  const AudiobookCover({super.key, this.book, this.size = 56});
  final Object? book;
  final double size;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
