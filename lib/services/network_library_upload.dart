// STANDALONE-SHIM: Network upload removed.
import 'dart:io';

class NetworkLibraryUpload {
  const NetworkLibraryUpload._();
}

class NetworkUploadFile {
  NetworkUploadFile(this.file);
  final File file;
  Future<void> close() async {}
  Future<void> release() async {}
}

Future<NetworkUploadFile> openNetworkUploadFile(String source) async =>
    NetworkUploadFile(File(source));
