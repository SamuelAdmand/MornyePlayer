// STANDALONE-SHIM: Mornye Link source names are removed in Mornye Player.
import 'package:flutter_riverpod/flutter_riverpod.dart';

final linkSourceNamesProvider = Provider<Map<String, String>>(
  (ref) => const {},
);

String? linkSourceName(Map<String, String> names, String source) => null;
