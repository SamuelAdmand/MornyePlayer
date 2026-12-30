// STANDALONE-SHIM: Network offline caching is removed in Mornye Player.
bool canSaveNetworkOfflineSource(String source) => false;

class NetworkOfflineSaver {
  const NetworkOfflineSaver._();
  static Future<void> clear() async {}
}
