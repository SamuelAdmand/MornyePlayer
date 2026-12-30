// STANDALONE-SHIM: Spoken (podcasts/audiobooks/radio) & online new-releases
// shelves are removed in Mornye Player.
part of 'home_tab.dart';

const int _homeSpokenShelfLimit = 0;

enum RadioTabPage { radio, stations, podcasts, audiobooks }

IconData radioTabPageIcon(RadioTabPage page, {bool mornye = false}) =>
    Icons.music_note_outlined;

class _PodcastEpisodeInner {
  const _PodcastEpisodeInner();
  String get id => '';
  String get title => '';
  String? get imageUrl => null;
}

class _PodcastShowInner {
  const _PodcastShowInner();
  String get id => '';
  String get title => '';
  String? get imageUrl => null;
}

class _AudiobookInner {
  const _AudiobookInner();
  String get id => '';
  String get title => '';
  String? get coverPath => null;
}

class _AudiobookViewShim {
  const _AudiobookViewShim();
  _AudiobookInner get book => const _AudiobookInner();
}

class _HomeSpokenItem {
  const _HomeSpokenItem();
  String get id => '';
  String get title => '';
  String get subtitle => '';
  String? get artworkUrl => null;
  int get remainingMs => 0;
  Duration get remaining => Duration.zero;
  double get fraction => 0;
  bool get isEpisode => false;
  bool get isBook => false;
  PodcastEpisodeView? get episode => null;
  _AudiobookViewShim? get book => null;
}

class PodcastEpisodeView {
  const PodcastEpisodeView();
  String get id => '';
  String get title => '';
  String get showTitle => '';
  String? get artworkUrl => null;
  int get durationMs => 0;
  _PodcastEpisodeInner get episode => const _PodcastEpisodeInner();
  _PodcastShowInner get show => const _PodcastShowInner();
}

class RadioStation {
  const RadioStation();
  String get id => '';
  String get name => '';
  String? get favicon => null;
  String? get artUrl => null;
  String get country => '';
  String get region => '';
  List<String> get tags => const [];
}

class _RadioShimState {
  const _RadioShimState();
  List<RadioStation> get stations => const [];
  List<RadioStation> get favorites => const [];
  List<RadioStation> get recent => const [];
  List<RadioStation> get recents => const [];
  bool get isLoading => false;
}

final _homeSpokenContinueProvider = Provider<AsyncValue<List<_HomeSpokenItem>>>(
  (ref) => const AsyncValue.data([]),
);

final podcastLatestProvider = Provider<AsyncValue<List<PodcastEpisodeView>>>(
  (ref) => const AsyncValue.data([]),
);

class _RadioShimNotifier extends Notifier<_RadioShimState> {
  @override
  _RadioShimState build() => const _RadioShimState();
  Future<void> play(Object? station, {Object? among}) async {}
  Future<void> toggleFavorite(Object station) async {}
  Future<void> removeRecent(Object station) async {}
  dynamic noSuchMethod(Invocation invocation) => null;
}

final radioProvider = NotifierProvider<_RadioShimNotifier, _RadioShimState>(
  _RadioShimNotifier.new,
);

final homeNewReleasesProvider = Provider<AsyncValue<List<WeeklyRelease>>>(
  (ref) => const AsyncValue.data([]),
);

const int homeReleaseDays = 0;

final radioStationPlaybackProvider = Provider.family<MediaPlaybackUi, String>(
  (ref, station) => _homeNotPlaying,
);

List<String> radioStationGenres(RadioStation station) => const [];
String _homeTimeLeft(Object l10n, Duration remaining) => '';
Future<void> playEpisode(WidgetRef ref, dynamic ep, [dynamic show]) async {}
Future<void> playBook(WidgetRef ref, dynamic book, [dynamic extra]) async {}
Future<void> playStation(WidgetRef ref, RadioStation station) async {}
Future<String?> openMusicRecognition(
  BuildContext context, {
  BuildContext? from,
  bool listenOnOpen = true,
}) async => null;
Future<void> openPodcastShow(BuildContext context, String url) async {}
Future<void> showLinkDevicesSheet(BuildContext context) async {}
Future<void> showDesktopLinkDevicesSheet(BuildContext context) async {}
Future<void> showPodcastEpisodeMenu(
  BuildContext context,
  WidgetRef ref,
  dynamic ep, {
  Object? position,
}) async {}
Future<void> showAudiobookMenu(
  BuildContext context,
  WidgetRef ref,
  dynamic book, [
  Object? position,
]) async {}
Future<void> showRadioStationMenu(
  BuildContext context,
  WidgetRef ref,
  dynamic st, {
  Object? position,
}) async {}

Widget _HomeSpokenCover({
  Object? item,
  Object? art,
  IconData? icon,
  double size = 56,
}) => const SizedBox.shrink();

Widget _HomeSpokenContinueShelf({
  Object? items,
  Object? inset,
  Object? onSeeAll,
  Object? header,
}) => const SizedBox.shrink();

Widget _HomeNewEpisodesShelf({
  Object? episodes,
  Object? inset,
  Object? onSeeAll,
  Object? header,
}) => const SizedBox.shrink();

Widget _HomeStationsShelf({
  Object? stations,
  Object? inset,
  Object? onSeeAll,
  Object? header,
}) => const SizedBox.shrink();

class PodcastsScreen extends StatelessWidget {
  const PodcastsScreen({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class AudiobooksScreen extends StatelessWidget {
  const AudiobooksScreen({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class ExtensionsPage extends StatelessWidget {
  const ExtensionsPage({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class LinkDesktopSettingsPage extends StatelessWidget {
  const LinkDesktopSettingsPage({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class LinkSettingsPage extends StatelessWidget {
  const LinkSettingsPage({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class RadioScreen extends StatelessWidget {
  const RadioScreen({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class WeeklyReleasesScreen extends StatelessWidget {
  const WeeklyReleasesScreen({super.key, this.days, this.initialReleases});
  final int? days;
  final Object? initialReleases;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class NetworkStorageScreen extends StatelessWidget {
  const NetworkStorageScreen({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
