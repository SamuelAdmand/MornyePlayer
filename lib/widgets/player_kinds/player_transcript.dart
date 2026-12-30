// STANDALONE-SHIM: Spoken audio transcripts are removed in Mornye Player.
import 'package:audio_service/audio_service.dart';
import 'package:flutter/widgets.dart';

class PlayerTranscript extends StatelessWidget {
  const PlayerTranscript({
    super.key,
    this.item,
    this.mediaItem,
    this.color,
    this.colorScheme,
    this.accentColor,
    this.onOpenQueue,
    this.onOpenChapters,
    this.onSeek,
    this.seekPreview,
    this.options,
    this.padding,
    this.bottomPadding,
    this.header,
  });

  final MediaItem? item, mediaItem;
  final Color? color, accentColor;
  final Object? colorScheme, seekPreview, options;
  final VoidCallback? onOpenQueue, onOpenChapters;
  final ValueChanged<Duration>? onSeek;
  final EdgeInsetsGeometry? padding;
  final double? bottomPadding;
  final Widget? header;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class TranscriptOptionsButton extends StatelessWidget {
  const TranscriptOptionsButton({
    super.key,
    this.item,
    this.color,
    this.colorScheme,
    this.onSelected,
    this.onOpenChanged,
  });

  final MediaItem? item;
  final Color? color;
  final Object? colorScheme;
  final VoidCallback? onSelected;
  final ValueChanged<bool>? onOpenChanged;

  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
