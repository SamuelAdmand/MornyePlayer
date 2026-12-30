// STANDALONE-SHIM: Cast/DLNA deck removed in Mornye Player.
import 'package:audio_service/audio_service.dart';
import 'package:mornye/services/cast_output.dart';
import 'package:mornye/services/playback_deck.dart';

class CastPlaybackDeck implements PlaybackDeck {
  CastPlaybackDeck({
    required CastOutput output,
    required MediaItem? Function() metadata,
  });

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
