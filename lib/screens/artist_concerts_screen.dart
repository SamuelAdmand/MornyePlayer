// STANDALONE-SHIM: Concerts screen removed.
import 'package:flutter/widgets.dart';
class ArtistConcertsScreen extends StatelessWidget {
  const ArtistConcertsScreen({
    super.key,
    this.artistName,
    this.artistId,
    this.concerts,
    this.coverUrl,
    this.providerId,
  });
  final Object? artistName, artistId, concerts, coverUrl, providerId;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
