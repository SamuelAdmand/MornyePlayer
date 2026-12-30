// STANDALONE-SHIM: Mornye Link phone client is removed in Mornye Player.
import 'package:flutter_riverpod/flutter_riverpod.dart';

class _LinkServerShim {
  const _LinkServerShim();
  bool supports(String feature) => false;
}

class _LinkPhoneClientShim {
  const _LinkPhoneClientShim();
  _LinkServerShim get server => const _LinkServerShim();
}

final linkPhoneClientProvider = Provider<_LinkPhoneClientShim?>((ref) => null);
final linkClientSupportedProvider = Provider<bool>((ref) => false);
