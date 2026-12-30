// STANDALONE-SHIM: Downloader removed.
import 'package:flutter/widgets.dart';

Future<void> showDownloadFromSheet(BuildContext context) async {}

class DownloadFromSheet {
  const DownloadFromSheet._();
  static Future<bool> show(
    BuildContext context, {
    Object? flow,
    String? title,
    String? artist,
    List<String>? covers,
    String? recommended,
    bool lifts = true,
    void Function(String quality, String service)? onSelect,
  }) async => false;
}
