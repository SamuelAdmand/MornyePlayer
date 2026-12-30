// STANDALONE-SHIM: Linux global shortcuts are unused on Android.
class LinuxGlobalShortcuts {
  static bool get usePortal => false;

  Future<Map<String, String>> bind(
    Map<String, Object> keys,
    void Function(String name) onActivated,
    void Function(Map<String, String> labels) onChanged,
  ) async => const {};

  Future<void> close() async {}
}
