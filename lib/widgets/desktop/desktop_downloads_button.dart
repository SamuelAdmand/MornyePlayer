// STANDALONE-SHIM: Downloads UI is removed in Mornye Player.
import 'package:flutter/widgets.dart';

void showDesktopDownloads() {}

class DesktopDownloadsButton extends StatelessWidget {
  const DesktopDownloadsButton({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
