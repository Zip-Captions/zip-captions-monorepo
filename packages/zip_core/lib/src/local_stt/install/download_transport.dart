import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:meta/meta.dart';

/// The connection failed.
class DownloadTransportException implements Exception {
  /// Creates a [DownloadTransportException].
  const DownloadTransportException();
}

/// One HTTP answer. Redirects are returned, not followed.
@immutable
class DownloadResponse {
  /// Creates a [DownloadResponse].
  const DownloadResponse({required this.status, this.location, this.body});

  /// The status code.
  final int status;

  /// The redirect target, as sent.
  final String? location;

  /// The bytes, if any.
  final Stream<Uint8List>? body;
}

/// The seam between the downloader and the network: requests [url] from
/// [startByte] onwards.
typedef DownloadTransport =
    Future<DownloadResponse> Function(Uri url, {int startByte});

/// A [DownloadTransport] over `dio`.
class DioDownloadTransport {
  /// Creates a [DioDownloadTransport].
  DioDownloadTransport([Dio? dio])
    : _dio =
          dio ??
          // A silent network ends the request, so that a cancel or a retry
          // is not left waiting on it.
          Dio(
            BaseOptions(
              connectTimeout: const Duration(seconds: 30),
              receiveTimeout: const Duration(seconds: 30),
            ),
          );

  final Dio _dio;

  /// Requests [url] from [startByte] onwards.
  Future<DownloadResponse> get(Uri url, {int startByte = 0}) async {
    try {
      final response = await _dio.getUri<ResponseBody>(
        url,
        options: Options(
          responseType: ResponseType.stream,
          followRedirects: false,
          validateStatus: (_) => true,
          headers: {if (startByte > 0) 'range': 'bytes=$startByte-'},
        ),
      );
      return DownloadResponse(
        status: response.statusCode ?? 0,
        location: response.headers.value('location'),
        body: response.data?.stream,
      );
    } on DioException {
      // The exception names the address; none of it is carried (BR5.5).
      throw const DownloadTransportException();
    }
  }
}
