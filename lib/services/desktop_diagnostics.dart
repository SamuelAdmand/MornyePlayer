// STANDALONE-SHIM: Desktop diagnostics are unused in Android-only Mornye Player.
class _NoopDiagnostics {
  const _NoopDiagnostics();
  Future<Map<String, dynamic>?> pendingCrash() async => null;
  Future<void> dismiss([Object? id]) async {}
  Future<Map<String, dynamic>?> latestCrash() async => null;
  Future<void> markShown([Object? id]) async {}
  Future<void> recordRuntimeError({
    Object? error,
    Object? stack,
    bool handled = false,
    Object? logs,
  }) async {}
  dynamic noSuchMethod(Invocation invocation) => null;
}

class DesktopDiagnostics {
  const DesktopDiagnostics._();

  static const _NoopDiagnostics ready = _NoopDiagnostics();
  static Future<void> initialize() async {}
  static Future<void> recordCrash(Object error, StackTrace? stack) async {}
  static Future<String?> reportDirectory() async => null;
  static Future<void> clearReports() async {}
  static Future<bool> hadUncleanExit() async => false;
  static Future<void> markCleanExit() async {}
}
