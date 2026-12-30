// STANDALONE-SHIM: Album gap-fill downloading is removed in Mornye Player.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:mornye/services/album_gap_fill.dart';

export 'package:mornye/services/album_gap_fill.dart' show AlbumGap;

typedef LibraryAlbumId = ({String artist, String key, String name});

final albumGapFillProvider = Provider<Object?>((ref) => null);
final libraryAlbumGapProvider = FutureProvider.autoDispose.family<AlbumGap?, Object?>(
  (ref, arg) async => null,
);
