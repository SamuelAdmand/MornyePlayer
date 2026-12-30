// STANDALONE-SHIM: Network storage (SMB/WebDAV/HTTP/Subsonic) is removed in Mornye Player.
// Keeps local library, cover store, and playback services aligned with upstream Mornye.
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:mornye/services/source_deletion_events.dart';

enum NetworkProtocol { smb, webdav, http, subsonic }

class NetworkListingException extends HttpException {
  const NetworkListingException()
    : super('Network storage is disabled in Mornye Player');
}

enum SubsonicAuth { saltedToken, password, apiKey }

class NetworkConnection {
  const NetworkConnection({
    required this.id,
    required this.name,
    required this.protocol,
    required this.address,
    this.username = '',
    this.password = '',
    this.domain = '',
    this.trustedCertificateSha256,
    this.onlyTrustedCertificate = false,
    this.subsonicAuth = SubsonicAuth.saltedToken,
    this.apiKey = '',
    this.smbEncrypt = false,
    this.streamWifiKbps = 0,
    this.streamMobileKbps = 0,
  });

  final String id, name, address, username, password, domain, apiKey;
  final NetworkProtocol protocol;
  final String? trustedCertificateSha256;
  final bool onlyTrustedCertificate, smbEncrypt;
  final SubsonicAuth subsonicAuth;
  final int streamWifiKbps, streamMobileKbps;

  bool get isSubsonic => protocol == NetworkProtocol.subsonic;
  bool get supportsUpload => false;
  Uri get root => Uri.parse(address);

  int streamKbps({required bool mobile}) => 0;
  Map<String, dynamic> toJson() => const {};
}

class NetworkEntry {
  const NetworkEntry(
    this.path,
    this.name, {
    this.directory = false,
    this.size,
    this.modifiedTime,
    this.etag,
    this.song,
  });

  final String path, name;
  final bool directory;
  final int? size, modifiedTime;
  final String? etag;
  final dynamic song;

  String get extension => name.split('.').last.toLowerCase();
  bool get audio => false;
}

String networkPath(String path) => path;

String networkContentType(String name) => 'application/octet-stream';

typedef NetworkVirtualSong = ({
  String path,
  Map<String, dynamic> tags,
  String? coverPath,
  int? size,
  int? modifiedTime,
});

abstract interface class NetworkVirtualSources {
  bool owns(String id);
  Stream<NetworkVirtualSong> songs(String id);
  Future<String> resolve(String id, String path);
  Future<Map<String, dynamic>> metadata(String id, String path);
  bool reachable(String id);
}

abstract interface class NetworkLocalCopies implements NetworkVirtualSources {
  Future<String?> recover(String path);
}

abstract interface class NetworkVirtualFileDeletion
    implements NetworkVirtualSources {
  Future<bool> canDeleteFile(String id, String path);
  Future<bool> deleteFile(String id, String path);
}

class NetworkMediaUnavailable extends HttpException {
  const NetworkMediaUnavailable(super.message);
}

class NetworkStorageService {
  NetworkStorageService();

  static final NetworkStorageService instance = NetworkStorageService();
  static const int maxCoverBytes = 16 * 1024 * 1024;
  static const Duration timeout = Duration(seconds: 20);
  static const Duration uploadChunkTimeout = Duration(minutes: 2);
  static const Duration uploadResponseTimeout = Duration(minutes: 30);
  static const List<Duration> editRecoveryDelays = [];
  static List<Duration>? debugEditRecoveryDelaysOverride;
  static Duration? debugTimeoutOverride;
  static Duration? debugUploadChunkTimeoutOverride;
  static Duration? debugUploadResponseTimeoutOverride;

  NetworkVirtualSources? virtualSources;

  static int _seq = 0;
  static String newId() {
    _seq++;
    return '${DateTime.now().microsecondsSinceEpoch.toRadixString(36)}_'
        '${_seq.toRadixString(36)}_${Random().nextInt(1 << 20).toRadixString(36)}';
  }

  static String source(String connectionId, String path) =>
      'network://$connectionId/$path';

  static String? physicalFileKey(
    String path,
    Object connections,
  ) => null;

  static bool isNetworkSource(String path) => path.startsWith('network://');

  List<NetworkConnection>? get knownConnections => const [];
  Future<List<NetworkConnection>> connections({bool refresh = false}) async =>
      const [];
  Future<NetworkConnection?> connectionById(String id) async => null;
  Future<NetworkConnection?> connection(String id) async => null;
  final SourceDeletionEvents connectionRemovals = SourceDeletionEvents();
  Future<String> prepareUpload(Object? a, [Object? b, Object? c]) async => '';
  Future<bool> replaceFile(Object? a, Object? b, {Object? original, Object? checkpoint, Object? progress}) async => false;
  Future<bool> editableFileExists(Object? a, [Object? b]) async => false;
  Future<List<NetworkEntry>> list(Object? a, [Object? b, Object? c]) async => const [];
  Future<String> publishUpload(
    Object? a,
    Object? b,
    Object? c, {
    Object? checkpoint,
    Object? progress,
  }) async => '';
  Future<String> resolve(String source, {bool playback = false}) async =>
      source;
  Future<Stream<List<int>>?> readNasFile(String source) async => null;
  Future<bool> isOrphanedSource(String source) async => false;
  bool reachable(String source) => false;
  Future<bool> canEditFile(String source) async => false;
  Future<bool> canDeleteFile(String source) async => false;
  Future<bool> deleteFile(String source) async => false;
  Future<void> downloadCover(String url, File destination) async =>
      throw const NetworkMediaUnavailable('Network storage disabled');

  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}

String? subsonicSongIdFromPath(String path) => null;

class NetworkFileDownload {
  NetworkFileDownload(NetworkStorageService storage, {bool playback = false});
  Future<String?> identity(String source) async => null;
  Future<void> download(
    String source,
    File destination, {
    required void Function() checkpoint,
    required void Function(int received, int? total) progress,
  }) async {}
  void close() {}
  @override
  dynamic noSuchMethod(Invocation invocation) => null;
}
