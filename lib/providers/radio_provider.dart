// STANDALONE-SHIM: Radio is removed in Mornye Player.
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RadioStation {
  const RadioStation({this.id = '', this.name = '', this.artUrl, this.country = '', this.region = '', this.tags = const []});
  final String id, name, country, region;
  final String? artUrl;
  final List<String> tags;
}

class RadioState {
  const RadioState({this.stations = const [], this.favorites = const [], this.recent = const []});
  final List<RadioStation> stations, favorites, recent;
  RadioStation? stationById(String id) => null;
  bool isFavorite(String id) => false;
}

class RadioNotifier extends Notifier<RadioState> {
  @override
  RadioState build() => const RadioState();
  Future<void> play(Object? station) async {}
  Future<void> toggleFavorite(Object? station) async {}
}

final radioProvider = NotifierProvider<RadioNotifier, RadioState>(RadioNotifier.new);
List<String> radioStationGenres(RadioStation station) => const [];
