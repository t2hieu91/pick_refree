import 'dart:async';
import 'dart:convert';
import 'dart:io';

typedef WireDocument = Map<String, Object?>;

final class UploadReply {
  const UploadReply(this.status, this.document);
  final int status;
  final WireDocument document;
}

abstract interface class UploadTransport {
  Future<UploadReply> upload(String matchId, WireDocument command);
  Future<UploadReply> package(String matchId);
}

/// The feature's authenticated session provider supplies a transient access token.
/// Neither this adapter nor the worker logs/persists it. No automatic refresh,
/// redirect, host discovery or online dependency fallback is performed here.
final class MobileUploadTransport implements UploadTransport {
  MobileUploadTransport({
    required this.baseUri,
    required this.deviceId,
    required this.accessToken,
    this.timeout = const Duration(seconds: 15),
  }) {
    if (!{'http', 'https'}.contains(baseUri.scheme) ||
        baseUri.host.isEmpty ||
        baseUri.userInfo.isNotEmpty ||
        baseUri.hasQuery ||
        baseUri.hasFragment ||
        !{'', '/'}.contains(baseUri.path)) {
      throw ArgumentError('An explicit backend origin is required');
    }
  }

  final Uri baseUri;
  final String deviceId;
  final Future<String?> Function() accessToken;
  final Duration timeout;

  @override
  Future<UploadReply> upload(String matchId, WireDocument command) =>
      _request('POST', matchId, 'events:upload', command);

  @override
  Future<UploadReply> package(String matchId) =>
      _request('GET', matchId, 'offline-package', null);

  Future<UploadReply> _request(
    String method,
    String matchId,
    String operation,
    WireDocument? body,
  ) async {
    if (!RegExp(r'^[0-9a-f-]{36}$').hasMatch(matchId)) {
      throw ArgumentError('Invalid match ID');
    }
    final token = await accessToken();
    if (token == null || token.isEmpty) {
      return const UploadReply(401, {'code': 'AUTH_REQUIRED'});
    }
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      return await (() async {
        final request = await client.openUrl(
          method,
          baseUri.resolve('/api/v1/matches/$matchId/$operation'),
        );
        request.followRedirects = false;
        request.headers.set(HttpHeaders.authorizationHeader, 'Bearer $token');
        request.headers.set('x-device-id', deviceId);
        request.headers.contentType = ContentType.json;
        if (body != null) request.write(jsonEncode(body));
        final response = await request.close();
        final bytes = <int>[];
        await for (final part in response) {
          bytes.addAll(part);
          if (bytes.length > 4 * 1024 * 1024) {
            throw const FormatException('Oversized upload response');
          }
        }
        final document = jsonDecode(utf8.decode(bytes));
        if (document is! Map<String, Object?>) {
          throw const FormatException('Invalid upload response');
        }
        return UploadReply(response.statusCode, document);
      })().timeout(timeout);
    } finally {
      client.close(force: true);
    }
  }
}
