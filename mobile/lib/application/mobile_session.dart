import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

import '../scoring/scoring_engine.dart';

JsonMap object(Object? value) => Map<String, Object?>.from(value as Map);

final class MobileApiFailure implements Exception {
  const MobileApiFailure(this.code);
  final String code;
  @override
  String toString() => code;
}

/// A single secure record replaces the rotating refresh secret and its binding.
/// Access tokens are memory-only. SQLite/preferences never receive credentials.
final class MobileSession {
  static const _key = 'pickle-referee.mobile-session.v1';
  final FlutterSecureStorage _secure = const FlutterSecureStorage();
  JsonMap? _record;
  String? _access;
  Future<void>? _refreshing;
  Uri? origin;
  JsonMap? get view => _record == null ? null : object(_record!['session']);
  String? get deviceId => view?['device_id'] as String?;
  String? get actorId => view?['actor_id'] as String?;
  bool get authenticated => _access != null;

  static Uri validateOrigin(String value) {
    final uri = Uri.parse(value.trim());
    const localEvent = bool.fromEnvironment('LOCAL_EVENT');
    const localHttp = bool.fromEnvironment('LOCAL_EVENT_ALLOW_HTTP');
    final address = InternetAddress.tryParse(uri.host);
    final bytes = address?.rawAddress;
    final private =
        address?.type == InternetAddressType.IPv4 &&
        bytes != null &&
        (bytes[0] == 10 ||
            (bytes[0] == 172 && bytes[1] >= 16 && bytes[1] <= 31) ||
            (bytes[0] == 192 && bytes[1] == 168));
    final eventHttp =
        localEvent &&
        localHttp &&
        (uri.host == 'localhost' || address?.isLoopback == true || private);
    if (!{'http', 'https'}.contains(uri.scheme) ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty ||
        uri.hasQuery ||
        uri.hasFragment ||
        !{'', '/'}.contains(uri.path) ||
        (kReleaseMode && uri.scheme != 'https' && !eventHttp)) {
      throw const MobileApiFailure('INVALID_ORIGIN');
    }
    return Uri.parse(uri.origin);
  }

  Future<void> restore() async {
    final stored = await _secure.read(key: _key);
    if (stored == null) return;
    _record = object(jsonDecode(stored));
    origin = validateOrigin(_record!['origin'] as String);
    // Restore identity even without a network. Offline permission is checked
    // separately from API authentication by the preparation feature.
  }

  Future<void> login(String address, String username, String password) async {
    if (_record != null) throw const MobileApiFailure('LOGOUT_FIRST');
    origin = validateOrigin(address);
    final response = object(
      await request(
        'POST',
        '/api/v1/auth/login',
        body: {
          'username': username.trim(),
          'password': password,
          'client': 'MOBILE',
          'device_label': 'Pickle Referee Android',
        },
        authenticated: false,
      ),
    );
    await _replace(response);
  }

  Future<void> _replace(JsonMap response) async {
    final hadIdentity = _record != null;
    final session = object(response['session']);
    if (session['client'] != 'MOBILE' ||
        session['device_id'] == null ||
        response['access_token'] is! String ||
        response['refresh_token'] is! String) {
      throw const MobileApiFailure('VALIDATION_FAILED');
    }
    final next = <String, Object?>{
      'origin': origin!.origin,
      'session': session,
      'refresh': response['refresh_token'],
    };
    try {
      await _secure.write(key: _key, value: jsonEncode(next));
    } catch (_) {
      _access = null;
      // The old refresh was already consumed. Never fall back to it.
      _record = hadIdentity ? {...next, 'refresh': null} : null;
      throw const MobileApiFailure('SECURE_STORAGE_FAILED');
    }
    _record = next;
    _access = response['access_token'] as String;
  }

  Future<String?> token() async {
    final expires = view?['access_expires_at'];
    if (_access != null &&
        expires is String &&
        DateTime.now().toUtc().isBefore(DateTime.parse(expires)))
      return _access;
    await refresh();
    return _access;
  }

  /// T25 treats absent authentication as AUTH_REQUIRED, never storage failure.
  Future<String?> uploadToken() async {
    try {
      return await token();
    } on MobileApiFailure catch (error) {
      if ({
        'AUTH_REQUIRED',
        'FORBIDDEN',
        'SECURE_STORAGE_FAILED',
      }.contains(error.code))
        return null;
      rethrow;
    }
  }

  Future<void> refresh() async {
    if (_refreshing != null) return _refreshing;
    final task = _refresh();
    _refreshing = task;
    try {
      await task;
    } finally {
      _refreshing = null;
    }
  }

  Future<void> _refresh() async {
    final record = _record;
    final refresh = record?['refresh'];
    if (record == null || refresh == null) {
      throw const MobileApiFailure('AUTH_REQUIRED');
    }
    _access = null;
    final response = object(
      await request(
        'POST',
        '/api/v1/auth/refresh',
        authenticated: false,
        body: {'refresh_token': refresh, 'device_id': deviceId},
        beforeSend: () async {
          // Connection failure before any request can be sent retains the
          // secret for offline restart/reconnect. Once sending is possible,
          // consume it durably first; a lost response must never cause reuse.
          _record = {...record, 'refresh': null};
          await _secure.write(key: _key, value: jsonEncode(_record));
        },
      ),
    );
    await _replace(response);
  }

  Future<void> logout() async {
    // Network failure leaves the explicit logout incomplete, with local data
    // retained. The user can retry; no hidden deletion or identity switch.
    await request('POST', '/api/v1/auth/logout');
    await forgetCredentials();
  }

  Future<void> forgetCredentials() async {
    await _secure.delete(key: _key);
    _record = null;
    _access = null;
    origin = null;
  }

  Future<Object?> request(
    String method,
    String path, {
    JsonMap? body,
    bool authenticated = true,
    Future<void> Function()? beforeSend,
  }) async {
    final base = origin;
    if (base == null || !path.startsWith('/api/v1/')) {
      throw const MobileApiFailure('INVALID_ORIGIN');
    }
    final access = authenticated ? await token() : null;
    final client = HttpClient()
      ..connectionTimeout = const Duration(seconds: 10);
    try {
      return await (() async {
        final req = await client.openUrl(method, base.resolve(path));
        req.followRedirects = false;
        req.headers.contentType = ContentType.json;
        if (access != null) {
          req.headers.set('Authorization', 'Bearer $access');
          req.headers.set('X-Device-Id', deviceId!);
        }
        await beforeSend?.call();
        if (body != null) req.write(jsonEncode(body));
        final res = await req.close();
        final bytes = <int>[];
        await for (final part in res) {
          bytes.addAll(part);
          if (bytes.length > 4 * 1024 * 1024) {
            throw const MobileApiFailure('VALIDATION_FAILED');
          }
        }
        final data = jsonDecode(utf8.decode(bytes));
        if (res.statusCode < 200 || res.statusCode >= 300) {
          if (res.statusCode == 401) _access = null;
          throw MobileApiFailure(
            data is Map
                ? data['code'] as String? ?? 'HTTP_ERROR'
                : 'HTTP_ERROR',
          );
        }
        return data;
      })().timeout(const Duration(seconds: 15));
    } finally {
      client.close(force: true);
    }
  }
}
