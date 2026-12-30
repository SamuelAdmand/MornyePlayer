// STANDALONE-SHIM: Extension collection screens are removed in Mornye Player.
import 'package:flutter/widgets.dart';

class ExtensionAlbumScreen extends StatelessWidget {
  const ExtensionAlbumScreen({
    super.key,
    this.album,
    this.providerId,
    this.extensionId,
    this.albumId,
    this.albumName,
    this.coverUrl,
    this.initialAlbumType,
    this.initialTotalTracks,
    this.previewCacheWidth,
    this.id,
  });
  final Object? album, providerId, extensionId, albumId, albumName, coverUrl;
  final Object? initialAlbumType, initialTotalTracks, previewCacheWidth, id;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class ExtensionArtistScreen extends StatelessWidget {
  const ExtensionArtistScreen({
    super.key,
    this.artist,
    this.providerId,
    this.extensionId,
    this.artistId,
    this.artistName,
    this.coverUrl,
    this.id,
  });
  final Object? artist, providerId, extensionId, artistId, artistName, coverUrl, id;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class ExtensionPlaylistScreen extends StatelessWidget {
  const ExtensionPlaylistScreen({
    super.key,
    this.playlist,
    this.providerId,
    this.extensionId,
    this.playlistId,
    this.playlistName,
    this.coverUrl,
    this.id,
  });
  final Object? playlist, providerId, extensionId, playlistId, playlistName, coverUrl, id;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
