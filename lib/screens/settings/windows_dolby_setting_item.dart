// STANDALONE-SHIM: Windows Dolby setting is unused on Android.
import 'package:flutter/widgets.dart';
Future<Object?> windowsDolbySupport() async => null;
class WindowsDolbySettingItem extends StatelessWidget {
  const WindowsDolbySettingItem({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}
