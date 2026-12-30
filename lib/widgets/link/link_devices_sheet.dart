// STANDALONE-SHIM: Mornye Link devices sheet is removed in Mornye Player.
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final linkDevicesAvailableProvider = Provider<bool>((ref) => false);

class LinkDevicesButton extends StatelessWidget {
  const LinkDevicesButton({super.key, this.color, this.size});
  final Color? color;
  final double? size;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class LinkDevicesPage extends StatelessWidget {
  const LinkDevicesPage({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

class LinkPlayingOnText extends StatelessWidget {
  const LinkPlayingOnText({
    super.key,
    this.held,
    this.color,
    this.style,
    this.glyphSize,
  });
  final Object? held;
  final Color? color;
  final TextStyle? style;
  final double? glyphSize;
  @override
  Widget build(BuildContext context) => const SizedBox.shrink();
}

Future<void> showLinkDevicesSheet(BuildContext context) async {}
