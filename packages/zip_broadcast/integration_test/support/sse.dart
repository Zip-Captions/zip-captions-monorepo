import 'dart:async';
import 'dart:convert';
import 'dart:io';

/// A browser source client that keeps only counts, never caption text.
class CaptionClient {
  CaptionClient._(this._client);

  final HttpClient _client;
  int captions = 0;
  int stopped = 0;

  static Future<CaptionClient> connect(Uri page) async {
    final client = HttpClient();
    final request = await client.getUrl(page.resolve('captions'));
    final response = await request.close();
    final result = CaptionClient._(client);
    response.transform(utf8.decoder).transform(const LineSplitter()).listen(
      (line) {
        if (line.startsWith('data: {') && !line.contains('"text":""')) {
          result.captions++;
        }
        if (line == 'data: stopped') result.stopped++;
      },
      onError: (Object _) {},
    );
    return result;
  }

  void close() => _client.close(force: true);
}

/// The status code and content type of [url], or null if nothing answers.
Future<(int, String)?> probe(Uri url) async {
  final client = HttpClient()..connectionTimeout = const Duration(seconds: 2);
  try {
    final response = await (await client.getUrl(url)).close();
    return (response.statusCode, '${response.headers.contentType?.mimeType}');
  } on Object {
    return null;
  } finally {
    client.close(force: true);
  }
}
