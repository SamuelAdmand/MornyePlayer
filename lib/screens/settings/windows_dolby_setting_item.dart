// STANDALONE-SHIM: Windows Dolby setting is unused on Android.
import 'package:flutter/widgets.dart';
class _WindowsDolbySupport {
  const _WindowsDolbySupport();
  bool get loudness => false;
}

Future<_WindowsDolbySupport?> windowsDolbySupport() async => null;
class WindowsDolbySettingItem extends StatelessWidget {
  const WindowsDolbySettingItem({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
