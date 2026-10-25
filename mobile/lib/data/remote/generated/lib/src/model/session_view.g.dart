// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'session_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SessionViewClientEnum _$sessionViewClientEnum_WEB =
    const SessionViewClientEnum._('WEB');
const SessionViewClientEnum _$sessionViewClientEnum_MOBILE =
    const SessionViewClientEnum._('MOBILE');

SessionViewClientEnum _$sessionViewClientEnumValueOf(String name) {
  switch (name) {
    case 'WEB':
      return _$sessionViewClientEnum_WEB;
    case 'MOBILE':
      return _$sessionViewClientEnum_MOBILE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SessionViewClientEnum> _$sessionViewClientEnumValues =
    BuiltSet<SessionViewClientEnum>(const <SessionViewClientEnum>[
      _$sessionViewClientEnum_WEB,
      _$sessionViewClientEnum_MOBILE,
    ]);

Serializer<SessionViewClientEnum> _$sessionViewClientEnumSerializer =
    _$SessionViewClientEnumSerializer();

class _$SessionViewClientEnumSerializer
    implements PrimitiveSerializer<SessionViewClientEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'WEB': 'WEB',
    'MOBILE': 'MOBILE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'WEB': 'WEB',
    'MOBILE': 'MOBILE',
  };

  @override
  final Iterable<Type> types = const <Type>[SessionViewClientEnum];
  @override
  final String wireName = 'SessionViewClientEnum';

  @override
  Object serialize(
    Serializers serializers,
    SessionViewClientEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SessionViewClientEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SessionViewClientEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SessionView extends SessionView {
  @override
  final DateTime accessExpiresAt;
  @override
  final String actorId;
  @override
  final SessionViewClientEnum client;
  @override
  final String? csrfToken;
  @override
  final String? deviceId;
  @override
  final DateTime familyExpiresAt;
  @override
  final BuiltList<ScopeGrant> grants;

  factory _$SessionView([void Function(SessionViewBuilder)? updates]) =>
      (SessionViewBuilder()..update(updates))._build();

  _$SessionView._({
    required this.accessExpiresAt,
    required this.actorId,
    required this.client,
    this.csrfToken,
    this.deviceId,
    required this.familyExpiresAt,
    required this.grants,
  }) : super._();
  @override
  SessionView rebuild(void Function(SessionViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SessionViewBuilder toBuilder() => SessionViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SessionView &&
        accessExpiresAt == other.accessExpiresAt &&
        actorId == other.actorId &&
        client == other.client &&
        csrfToken == other.csrfToken &&
        deviceId == other.deviceId &&
        familyExpiresAt == other.familyExpiresAt &&
        grants == other.grants;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, accessExpiresAt.hashCode);
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, client.hashCode);
    _$hash = $jc(_$hash, csrfToken.hashCode);
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, familyExpiresAt.hashCode);
    _$hash = $jc(_$hash, grants.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SessionView')
          ..add('accessExpiresAt', accessExpiresAt)
          ..add('actorId', actorId)
          ..add('client', client)
          ..add('csrfToken', csrfToken)
          ..add('deviceId', deviceId)
          ..add('familyExpiresAt', familyExpiresAt)
          ..add('grants', grants))
        .toString();
  }
}

class SessionViewBuilder implements Builder<SessionView, SessionViewBuilder> {
  _$SessionView? _$v;

  DateTime? _accessExpiresAt;
  DateTime? get accessExpiresAt => _$this._accessExpiresAt;
  set accessExpiresAt(DateTime? accessExpiresAt) =>
      _$this._accessExpiresAt = accessExpiresAt;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  SessionViewClientEnum? _client;
  SessionViewClientEnum? get client => _$this._client;
  set client(SessionViewClientEnum? client) => _$this._client = client;

  String? _csrfToken;
  String? get csrfToken => _$this._csrfToken;
  set csrfToken(String? csrfToken) => _$this._csrfToken = csrfToken;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  DateTime? _familyExpiresAt;
  DateTime? get familyExpiresAt => _$this._familyExpiresAt;
  set familyExpiresAt(DateTime? familyExpiresAt) =>
      _$this._familyExpiresAt = familyExpiresAt;

  ListBuilder<ScopeGrant>? _grants;
  ListBuilder<ScopeGrant> get grants =>
      _$this._grants ??= ListBuilder<ScopeGrant>();
  set grants(ListBuilder<ScopeGrant>? grants) => _$this._grants = grants;

  SessionViewBuilder() {
    SessionView._defaults(this);
  }

  SessionViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _accessExpiresAt = $v.accessExpiresAt;
      _actorId = $v.actorId;
      _client = $v.client;
      _csrfToken = $v.csrfToken;
      _deviceId = $v.deviceId;
      _familyExpiresAt = $v.familyExpiresAt;
      _grants = $v.grants.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SessionView other) {
    _$v = other as _$SessionView;
  }

  @override
  void update(void Function(SessionViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SessionView build() => _build();

  _$SessionView _build() {
    _$SessionView _$result;
    try {
      _$result =
          _$v ??
          _$SessionView._(
            accessExpiresAt: BuiltValueNullFieldError.checkNotNull(
              accessExpiresAt,
              r'SessionView',
              'accessExpiresAt',
            ),
            actorId: BuiltValueNullFieldError.checkNotNull(
              actorId,
              r'SessionView',
              'actorId',
            ),
            client: BuiltValueNullFieldError.checkNotNull(
              client,
              r'SessionView',
              'client',
            ),
            csrfToken: csrfToken,
            deviceId: deviceId,
            familyExpiresAt: BuiltValueNullFieldError.checkNotNull(
              familyExpiresAt,
              r'SessionView',
              'familyExpiresAt',
            ),
            grants: grants.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'grants';
        grants.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SessionView',
          _$failedField,
          e.toString(),
        );
      }
      rethrow;
    }
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
