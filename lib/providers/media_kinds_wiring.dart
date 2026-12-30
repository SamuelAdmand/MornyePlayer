import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/services/streaming/relay_stream_gateway.dart';

/// Sets up playback support for local music streams.
/// Podcasts, audiobooks, and radio are removed in Mornye Player.
void installMediaKindPlayback() {
  RelayStreamGateway.install();
}

void installAppPodcastChapters(WidgetRef ref) {}

String? podcastFeedLink(String link) => null;

void Function() noteBrowserStarts(WidgetRef ref) => () {};

void watchStationMoves(WidgetRef ref) {}
