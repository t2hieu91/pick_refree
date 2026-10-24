// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'end_change_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const EndChangePayloadTeamAEndAfterEnum
_$endChangePayloadTeamAEndAfterEnum_END_A =
    const EndChangePayloadTeamAEndAfterEnum._('END_A');
const EndChangePayloadTeamAEndAfterEnum
_$endChangePayloadTeamAEndAfterEnum_END_B =
    const EndChangePayloadTeamAEndAfterEnum._('END_B');

EndChangePayloadTeamAEndAfterEnum _$endChangePayloadTeamAEndAfterEnumValueOf(
  String name,
) {
  switch (name) {
    case 'END_A':
      return _$endChangePayloadTeamAEndAfterEnum_END_A;
    case 'END_B':
      return _$endChangePayloadTeamAEndAfterEnum_END_B;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EndChangePayloadTeamAEndAfterEnum>
_$endChangePayloadTeamAEndAfterEnumValues =
    BuiltSet<EndChangePayloadTeamAEndAfterEnum>(
      const <EndChangePayloadTeamAEndAfterEnum>[
        _$endChangePayloadTeamAEndAfterEnum_END_A,
        _$endChangePayloadTeamAEndAfterEnum_END_B,
      ],
    );

const EndChangePayloadTeamAEndBeforeEnum
_$endChangePayloadTeamAEndBeforeEnum_END_A =
    const EndChangePayloadTeamAEndBeforeEnum._('END_A');
const EndChangePayloadTeamAEndBeforeEnum
_$endChangePayloadTeamAEndBeforeEnum_END_B =
    const EndChangePayloadTeamAEndBeforeEnum._('END_B');

EndChangePayloadTeamAEndBeforeEnum _$endChangePayloadTeamAEndBeforeEnumValueOf(
  String name,
) {
  switch (name) {
    case 'END_A':
      return _$endChangePayloadTeamAEndBeforeEnum_END_A;
    case 'END_B':
      return _$endChangePayloadTeamAEndBeforeEnum_END_B;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<EndChangePayloadTeamAEndBeforeEnum>
_$endChangePayloadTeamAEndBeforeEnumValues =
    BuiltSet<EndChangePayloadTeamAEndBeforeEnum>(
      const <EndChangePayloadTeamAEndBeforeEnum>[
        _$endChangePayloadTeamAEndBeforeEnum_END_A,
        _$endChangePayloadTeamAEndBeforeEnum_END_B,
      ],
    );

Serializer<EndChangePayloadTeamAEndAfterEnum>
_$endChangePayloadTeamAEndAfterEnumSerializer =
    _$EndChangePayloadTeamAEndAfterEnumSerializer();
Serializer<EndChangePayloadTeamAEndBeforeEnum>
_$endChangePayloadTeamAEndBeforeEnumSerializer =
    _$EndChangePayloadTeamAEndBeforeEnumSerializer();

class _$EndChangePayloadTeamAEndAfterEnumSerializer
    implements PrimitiveSerializer<EndChangePayloadTeamAEndAfterEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };

  @override
  final Iterable<Type> types = const <Type>[EndChangePayloadTeamAEndAfterEnum];
  @override
  final String wireName = 'EndChangePayloadTeamAEndAfterEnum';

  @override
  Object serialize(
    Serializers serializers,
    EndChangePayloadTeamAEndAfterEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EndChangePayloadTeamAEndAfterEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EndChangePayloadTeamAEndAfterEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EndChangePayloadTeamAEndBeforeEnumSerializer
    implements PrimitiveSerializer<EndChangePayloadTeamAEndBeforeEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'END_A': 'END_A',
    'END_B': 'END_B',
  };

  @override
  final Iterable<Type> types = const <Type>[EndChangePayloadTeamAEndBeforeEnum];
  @override
  final String wireName = 'EndChangePayloadTeamAEndBeforeEnum';

  @override
  Object serialize(
    Serializers serializers,
    EndChangePayloadTeamAEndBeforeEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  EndChangePayloadTeamAEndBeforeEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => EndChangePayloadTeamAEndBeforeEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$EndChangePayload extends EndChangePayload {
  @override
  final int gameNumber;
  @override
  final String reason;
  @override
  final EndChangePayloadTeamAEndAfterEnum teamAEndAfter;
  @override
  final EndChangePayloadTeamAEndBeforeEnum teamAEndBefore;

  factory _$EndChangePayload([
    void Function(EndChangePayloadBuilder)? updates,
  ]) => (EndChangePayloadBuilder()..update(updates))._build();

  _$EndChangePayload._({
    required this.gameNumber,
    required this.reason,
    required this.teamAEndAfter,
    required this.teamAEndBefore,
  }) : super._();
  @override
  EndChangePayload rebuild(void Function(EndChangePayloadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  EndChangePayloadBuilder toBuilder() =>
      EndChangePayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is EndChangePayload &&
        gameNumber == other.gameNumber &&
        reason == other.reason &&
        teamAEndAfter == other.teamAEndAfter &&
        teamAEndBefore == other.teamAEndBefore;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, gameNumber.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, teamAEndAfter.hashCode);
    _$hash = $jc(_$hash, teamAEndBefore.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'EndChangePayload')
          ..add('gameNumber', gameNumber)
          ..add('reason', reason)
          ..add('teamAEndAfter', teamAEndAfter)
          ..add('teamAEndBefore', teamAEndBefore))
        .toString();
  }
}

class EndChangePayloadBuilder
    implements Builder<EndChangePayload, EndChangePayloadBuilder> {
  _$EndChangePayload? _$v;

  int? _gameNumber;
  int? get gameNumber => _$this._gameNumber;
  set gameNumber(int? gameNumber) => _$this._gameNumber = gameNumber;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  EndChangePayloadTeamAEndAfterEnum? _teamAEndAfter;
  EndChangePayloadTeamAEndAfterEnum? get teamAEndAfter => _$this._teamAEndAfter;
  set teamAEndAfter(EndChangePayloadTeamAEndAfterEnum? teamAEndAfter) =>
      _$this._teamAEndAfter = teamAEndAfter;

  EndChangePayloadTeamAEndBeforeEnum? _teamAEndBefore;
  EndChangePayloadTeamAEndBeforeEnum? get teamAEndBefore =>
      _$this._teamAEndBefore;
  set teamAEndBefore(EndChangePayloadTeamAEndBeforeEnum? teamAEndBefore) =>
      _$this._teamAEndBefore = teamAEndBefore;

  EndChangePayloadBuilder() {
    EndChangePayload._defaults(this);
  }

  EndChangePayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _gameNumber = $v.gameNumber;
      _reason = $v.reason;
      _teamAEndAfter = $v.teamAEndAfter;
      _teamAEndBefore = $v.teamAEndBefore;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(EndChangePayload other) {
    _$v = other as _$EndChangePayload;
  }

  @override
  void update(void Function(EndChangePayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  EndChangePayload build() => _build();

  _$EndChangePayload _build() {
    final _$result =
        _$v ??
        _$EndChangePayload._(
          gameNumber: BuiltValueNullFieldError.checkNotNull(
            gameNumber,
            r'EndChangePayload',
            'gameNumber',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'EndChangePayload',
            'reason',
          ),
          teamAEndAfter: BuiltValueNullFieldError.checkNotNull(
            teamAEndAfter,
            r'EndChangePayload',
            'teamAEndAfter',
          ),
          teamAEndBefore: BuiltValueNullFieldError.checkNotNull(
            teamAEndBefore,
            r'EndChangePayload',
            'teamAEndBefore',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
