// STANDALONE-SHIM: Mornye Link devices sheet is removed in Mornye Player.
import 'package:flutter/widgets.dart';

class LinkDevicesButton extends StatelessWidget {
  const LinkDevicesButton({super.key, this.color, this.size});
  final Color? color;
  final double? size;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

Future<void> showLinkDevicesSheet(BuildContext context) async {}
