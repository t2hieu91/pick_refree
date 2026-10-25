// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'refresh_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$RefreshCommand extends RefreshCommand {
  @override
  final String deviceId;
  @override
  final String refreshToken;

  factory _$RefreshCommand([void Function(RefreshCommandBuilder)? updates]) =>
      (RefreshCommandBuilder()..update(updates))._build();

  _$RefreshCommand._({required this.deviceId, required this.refreshToken})
    : super._();
  @override
  RefreshCommand rebuild(void Function(RefreshCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  RefreshCommandBuilder toBuilder() => RefreshCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is RefreshCommand &&
        deviceId == other.deviceId &&
        refreshToken == other.refreshToken;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, refreshToken.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'RefreshCommand')
          ..add('deviceId', deviceId)
          ..add('refreshToken', refreshToken))
        .toString();
  }
}

class RefreshCommandBuilder
    implements Builder<RefreshCommand, RefreshCommandBuilder> {
  _$RefreshCommand? _$v;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  String? _refreshToken;
  String? get refreshToken => _$this._refreshToken;
  set refreshToken(String? refreshToken) => _$this._refreshToken = refreshToken;

  RefreshCommandBuilder() {
    RefreshCommand._defaults(this);
  }

  RefreshCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _deviceId = $v.deviceId;
      _refreshToken = $v.refreshToken;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(RefreshCommand other) {
    _$v = other as _$RefreshCommand;
  }

  @override
  void update(void Function(RefreshCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  RefreshCommand build() => _build();

  _$RefreshCommand _build() {
    final _$result =
        _$v ??
        _$RefreshCommand._(
          deviceId: BuiltValueNullFieldError.checkNotNull(
            deviceId,
            r'RefreshCommand',
            'deviceId',
          ),
          refreshToken: BuiltValueNullFieldError.checkNotNull(
            refreshToken,
            r'RefreshCommand',
            'refreshToken',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
