import 'dart:async';
import 'dart:typed_data';

import 'package:zip_core/src/local_stt/install/download_transport.dart';

/// One scripted answer.
typedef FakeReply = DownloadResponse Function(Uri url, int startByte);

/// Records requests and answers them from a script; the last answer repeats.
class FakeDownloadTransport {
  FakeDownloadTransport(this.replies);

  /// Serves [bytes], honouring the range, in [chunkSize] pieces.
  FakeDownloadTransport.serving(List<int> bytes, {int chunkSize = 7})
    : replies = [serve(bytes, chunkSize: chunkSize)];

  final List<FakeReply> replies;
  final List<(Uri, int)> requests = [];

  static FakeReply serve(List<int> bytes, {int chunkSize = 7}) =>
      (url, startByte) => DownloadResponse(
        status: startByte == 0 ? 200 : 206,
        body: chunked(bytes.sublist(startByte), chunkSize),
      );

  static FakeReply redirect(String location) =>
      (url, startByte) => DownloadResponse(status: 302, location: location);

  static FakeReply status(int code) =>
      (url, startByte) => DownloadResponse(status: code);

  /// Sends [bytes] then fails, as a lost connection does.
  static FakeReply breaksAfter(List<int> bytes) =>
      (url, startByte) => DownloadResponse(
        status: startByte == 0 ? 200 : 206,
        body: () async* {
          yield Uint8List.fromList(bytes);
          throw const DownloadTransportException();
        }(),
      );

  static Stream<Uint8List> chunked(List<int> bytes, int size) async* {
    for (var i = 0; i < bytes.length; i += size) {
      final end = i + size < bytes.length ? i + size : bytes.length;
      yield Uint8List.fromList(bytes.sublist(i, end));
    }
  }

  Future<DownloadResponse> get(Uri url, {int startByte = 0}) async {
    requests.add((url, startByte));
    final index = requests.length - 1;
    final reply = replies[index < replies.length ? index : replies.length - 1];
    return reply(url, startByte);
  }
}
