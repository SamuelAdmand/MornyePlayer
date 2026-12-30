// STANDALONE-SHIM: Spoken audio widgets are removed in Mornye Player.
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SpokenWindow {
  const SpokenWindow({this.from = Duration.zero, this.to = Duration.zero, this.chapter});
  final Duration from, to;
  final Object? chapter;
}

final spokenWindowProvider = Provider<SpokenWindow?>((ref) => null);
final spokenLeftProvider = Provider<Duration?>((ref) => null);

String audiobookLength(Object? length, [Object? extra]) => '';
Widget spokenNowBadge(BuildContext context, {Object? item}) =>
    const SizedBox.shrink();
