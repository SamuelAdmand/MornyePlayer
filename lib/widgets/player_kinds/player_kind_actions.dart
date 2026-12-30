// STANDALONE-SHIM: Radio, podcast, and audiobook actions are removed in Mornye Player.
import 'package:audio_service/audio_service.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

Future<void> togglePlayerStationFavorite(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) async {}

Future<void> showPlayerChaptersSheet(BuildContext context) async {}

Future<void> addPlayerBookmark(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) async {}

Future<void> markPlayerEpisodePlayed(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) async {}

Future<void> openPlayerShow(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) async {}

void openPlayerBook(BuildContext context, WidgetRef ref, MediaItem item) {}

Future<void> togglePlayerStation(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) async {}

void showSpokenSleepTimerSheet(BuildContext context, WidgetRef ref) {}

Widget spokenPlayerLeading(BuildContext context, MediaItem item) =>
    const SizedBox.shrink();

String? spokenSubtitle(MediaItem item) => null;

@immutable
class SpokenPlayerAction {
  const SpokenPlayerAction(this.id, this.label, this.icon);
  final String id;
  final String label;
  final IconData icon;
}

List<SpokenPlayerAction> spokenActionsFor(
  BuildContext context,
  WidgetRef ref,
  MediaItem item,
) => const [];
