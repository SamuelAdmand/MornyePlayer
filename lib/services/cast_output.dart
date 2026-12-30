// STANDALONE-SHIM: Cast and DLNA output are removed in Mornye Player.
// Keeps playback services and route widgets aligned with upstream Mornye.
import 'package:flutter/foundation.dart';

enum CastKind {
  cast,
  dlna,
  airplay,
  bluos;

  static const Set<CastKind> named = {cast, dlna, airplay, bluos};
  String get label => name;

  static const Set<CastKind> others = {dlna, airplay};

  static CastKind fromWire(String? value) => switch (value) {
    'dlna' => CastKind.dlna,
    'airplay' => CastKind.airplay,
    _ => CastKind.cast,
  };
}

class CastDevice {
  const CastDevice({
    required this.id,
    required this.name,
    this.model = '',
    this.kind = CastKind.cast,
  });

  final String id;
  final String name;
  final String model;
  final CastKind kind;
}

abstract interface class CastTransport {
  Stream<Object?> get events;
  Future<Map<String, dynamic>> call(
    String method, [
    Map<String, dynamic>? arguments,
  ]);
}

class CastOutput extends ChangeNotifier {
  CastOutput._();

  static final CastOutput instance = CastOutput._();
  static bool supported = false;
  static bool get available => false;

  bool get connected => false;
  bool get connecting => false;
  bool get discovering => false;
  bool get nativePicker => false;
  bool get hasVolume => false;
  bool get volumeSupported => false;
  double get volume => 0;
  int get revision => 0;
  String? get deviceId => null;
  String? get deviceName => null;
  CastKind get kind => CastKind.cast;
  List<CastDevice> get devices => const [];
  Set<CastKind> get kinds => const {};
  Map<String, dynamic> get status => const {'connected': false};

  void startDiscovery({Set<CastKind>? kinds}) {}
  void stopDiscovery() {}
  Future<bool> connect(String deviceId, {CastKind? kind}) async => false;
  Future<void> disconnect() async {}
  Future<void> setVolume(double value) async {}
  Future<void> openNativePicker() async {}
  Future<void> refresh() async {}
  Future<void> discover(bool on, {Set<CastKind>? kinds}) async {}
  Future<bool> showPicker() async => false;
  Stream<Map<String, dynamic>> get updates => const Stream.empty();
  Future<void> initialize() async {}
  String? get host => null;
  Future<Map<String, dynamic>> command(
    String name, [
    Map<String, dynamic>? arguments,
  ]) async => const {};
}

class CastSongRefused implements Exception {
  const CastSongRefused([this.message = 'Cast disabled', this.format]);
  final String message;
  final String? format;
  @override
  String toString() => message;
}

class CastUnsupportedMedia implements Exception {
  const CastUnsupportedMedia([this.message = 'Cast disabled', this.format]);
  final String message;
  final String? format;
  @override
  String toString() => message;
}
