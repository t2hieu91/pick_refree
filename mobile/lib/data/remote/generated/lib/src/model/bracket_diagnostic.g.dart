// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_diagnostic.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketDiagnosticSeverityEnum _$bracketDiagnosticSeverityEnum_ERROR =
    const BracketDiagnosticSeverityEnum._('ERROR');
const BracketDiagnosticSeverityEnum _$bracketDiagnosticSeverityEnum_WARNING =
    const BracketDiagnosticSeverityEnum._('WARNING');
const BracketDiagnosticSeverityEnum _$bracketDiagnosticSeverityEnum_UNRESOLVED =
    const BracketDiagnosticSeverityEnum._('UNRESOLVED');

BracketDiagnosticSeverityEnum _$bracketDiagnosticSeverityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'ERROR':
      return _$bracketDiagnosticSeverityEnum_ERROR;
    case 'WARNING':
      return _$bracketDiagnosticSeverityEnum_WARNING;
    case 'UNRESOLVED':
      return _$bracketDiagnosticSeverityEnum_UNRESOLVED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketDiagnosticSeverityEnum>
_$bracketDiagnosticSeverityEnumValues = BuiltSet<BracketDiagnosticSeverityEnum>(
  const <BracketDiagnosticSeverityEnum>[
    _$bracketDiagnosticSeverityEnum_ERROR,
    _$bracketDiagnosticSeverityEnum_WARNING,
    _$bracketDiagnosticSeverityEnum_UNRESOLVED,
  ],
);

Serializer<BracketDiagnosticSeverityEnum>
_$bracketDiagnosticSeverityEnumSerializer =
    _$BracketDiagnosticSeverityEnumSerializer();

class _$BracketDiagnosticSeverityEnumSerializer
    implements PrimitiveSerializer<BracketDiagnosticSeverityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'ERROR': 'ERROR',
    'WARNING': 'WARNING',
    'UNRESOLVED': 'UNRESOLVED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'ERROR': 'ERROR',
    'WARNING': 'WARNING',
    'UNRESOLVED': 'UNRESOLVED',
  };

  @override
  final Iterable<Type> types = const <Type>[BracketDiagnosticSeverityEnum];
  @override
  final String wireName = 'BracketDiagnosticSeverityEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketDiagnosticSeverityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketDiagnosticSeverityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketDiagnosticSeverityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketDiagnostic extends BracketDiagnostic {
  @override
  final String code;
  @override
  final String? matchId;
  @override
  final BracketDiagnosticSeverityEnum severity;
  @override
  final String? slotId;

  factory _$BracketDiagnostic([
    void Function(BracketDiagnosticBuilder)? updates,
  ]) => (BracketDiagnosticBuilder()..update(updates))._build();

  _$BracketDiagnostic._({
    required this.code,
    this.matchId,
    required this.severity,
    this.slotId,
  }) : super._();
  @override
  BracketDiagnostic rebuild(void Function(BracketDiagnosticBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  BracketDiagnosticBuilder toBuilder() =>
      BracketDiagnosticBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketDiagnostic &&
        code == other.code &&
        matchId == other.matchId &&
        severity == other.severity &&
        slotId == other.slotId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, code.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, severity.hashCode);
    _$hash = $jc(_$hash, slotId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketDiagnostic')
          ..add('code', code)
          ..add('matchId', matchId)
          ..add('severity', severity)
          ..add('slotId', slotId))
        .toString();
  }
}

class BracketDiagnosticBuilder
    implements Builder<BracketDiagnostic, BracketDiagnosticBuilder> {
  _$BracketDiagnostic? _$v;

  String? _code;
  String? get code => _$this._code;
  set code(String? code) => _$this._code = code;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  BracketDiagnosticSeverityEnum? _severity;
  BracketDiagnosticSeverityEnum? get severity => _$this._severity;
  set severity(BracketDiagnosticSeverityEnum? severity) =>
      _$this._severity = severity;

  String? _slotId;
  String? get slotId => _$this._slotId;
  set slotId(String? slotId) => _$this._slotId = slotId;

  BracketDiagnosticBuilder() {
    BracketDiagnostic._defaults(this);
  }

  BracketDiagnosticBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _code = $v.code;
      _matchId = $v.matchId;
      _severity = $v.severity;
      _slotId = $v.slotId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketDiagnostic other) {
    _$v = other as _$BracketDiagnostic;
  }

  @override
  void update(void Function(BracketDiagnosticBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketDiagnostic build() => _build();

  _$BracketDiagnostic _build() {
    final _$result =
        _$v ??
        _$BracketDiagnostic._(
          code: BuiltValueNullFieldError.checkNotNull(
            code,
            r'BracketDiagnostic',
            'code',
          ),
          matchId: matchId,
          severity: BuiltValueNullFieldError.checkNotNull(
            severity,
            r'BracketDiagnostic',
            'severity',
          ),
          slotId: slotId,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
