// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'referee_create.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RefereeCreate extends RefereeCreate {
  @override
  final String commandId;
  @override
  final String displayName;
  @override
  final int expectedRevision;
  @override
  final String password;
  @override
  final String reason;
  @override
  final String refereeId;
  @override
  final String userId;
  @override
  final String username;

  factory _$RefereeCreate([void Function(RefereeCreateBuilder)? updates]) =>
      (RefereeCreateBuilder()..update(updates))._build();

  _$RefereeCreate._({
    required this.commandId,
    required this.displayName,
    required this.expectedRevision,
    required this.password,
    required this.reason,
    required this.refereeId,
    required this.userId,
    required this.username,
  }) : super._();
  @override
  RefereeCreate rebuild(void Function(RefereeCreateBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RefereeCreateBuilder toBuilder() => RefereeCreateBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefereeCreate &&
        commandId == other.commandId &&
        displayName == other.displayName &&
        expectedRevision == other.expectedRevision &&
        password == other.password &&
        reason == other.reason &&
        refereeId == other.refereeId &&
        userId == other.userId &&
        username == other.username;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, password.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, refereeId.hashCode);
    _$hash = $jc(_$hash, userId.hashCode);
    _$hash = $jc(_$hash, username.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefereeCreate')
          ..add('commandId', commandId)
          ..add('displayName', displayName)
          ..add('expectedRevision', expectedRevision)
          ..add('password', password)
          ..add('reason', reason)
          ..add('refereeId', refereeId)
          ..add('userId', userId)
          ..add('username', username))
        .toString();
  }
}

class RefereeCreateBuilder
    implements Builder<RefereeCreate, RefereeCreateBuilder> {
  _$RefereeCreate? _$v;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _password;
  String? get password => _$this._password;
  set password(String? password) => _$this._password = password;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _refereeId;
  String? get refereeId => _$this._refereeId;
  set refereeId(String? refereeId) => _$this._refereeId = refereeId;

  String? _userId;
  String? get userId => _$this._userId;
  set userId(String? userId) => _$this._userId = userId;

  String? _username;
  String? get username => _$this._username;
  set username(String? username) => _$this._username = username;

  RefereeCreateBuilder() {
    RefereeCreate._defaults(this);
  }

  RefereeCreateBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _commandId = $v.commandId;
      _displayName = $v.displayName;
      _expectedRevision = $v.expectedRevision;
      _password = $v.password;
      _reason = $v.reason;
      _refereeId = $v.refereeId;
      _userId = $v.userId;
      _username = $v.username;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefereeCreate other) {
    _$v = other as _$RefereeCreate;
  }

  @override
  void update(void Function(RefereeCreateBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefereeCreate build() => _build();

  _$RefereeCreate _build() {
    final _$result =
        _$v ??
        _$RefereeCreate._(
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'RefereeCreate',
            'commandId',
          ),
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'RefereeCreate',
            'displayName',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'RefereeCreate',
            'expectedRevision',
          ),
          password: BuiltValueNullFieldError.checkNotNull(
            password,
            r'RefereeCreate',
            'password',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'RefereeCreate',
            'reason',
          ),
          refereeId: BuiltValueNullFieldError.checkNotNull(
            refereeId,
            r'RefereeCreate',
            'refereeId',
          ),
          userId: BuiltValueNullFieldError.checkNotNull(
            userId,
            r'RefereeCreate',
            'userId',
          ),
          username: BuiltValueNullFieldError.checkNotNull(
            username,
            r'RefereeCreate',
            'username',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
