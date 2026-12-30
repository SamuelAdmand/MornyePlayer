// STANDALONE-SHIM: Mornye Link removed.
import 'package:flutter_riverpod/flutter_riverpod.dart';

class LinkClientControllerShim extends Notifier<Object?> {
  @override
  Object? build() => null;

  Future<void> requestLocalNetworkAccess() async {}
}

final linkClientControllerProvider =
    NotifierProvider<LinkClientControllerShim, Object?>(
      LinkClientControllerShim.new,
    );
