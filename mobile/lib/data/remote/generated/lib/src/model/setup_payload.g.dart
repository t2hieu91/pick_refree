// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'setup_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$SetupPayload extends SetupPayload {
  @override
  final GameSetup setup;

  factory _$SetupPayload([void Function(SetupPayloadBuilder)? updates]) =>
      (SetupPayloadBuilder()..update(updates))._build();

  _$SetupPayload._({required this.setup}) : super._();
  @override
  SetupPayload rebuild(void Function(SetupPayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SetupPayloadBuilder toBuilder() => SetupPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SetupPayload && setup == other.setup;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, setup.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(
      r'SetupPayload',
    )..add('setup', setup)).toString();
  }
}

class SetupPayloadBuilder
    implements Builder<SetupPayload, SetupPayloadBuilder> {
  _$SetupPayload? _$v;

  GameSetupBuilder? _setup;
  GameSetupBuilder get setup => _$this._setup ??= GameSetupBuilder();
  set setup(GameSetupBuilder? setup) => _$this._setup = setup;

  SetupPayloadBuilder() {
    SetupPayload._defaults(this);
  }

  SetupPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _setup = $v.setup.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SetupPayload other) {
    _$v = other as _$SetupPayload;
  }

  @override
  void update(void Function(SetupPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SetupPayload build() => _build();

  _$SetupPayload _build() {
    _$SetupPayload _$result;
    try {
      _$result = _$v ?? _$SetupPayload._(setup: setup.build());
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'setup';
        setup.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'SetupPayload',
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
