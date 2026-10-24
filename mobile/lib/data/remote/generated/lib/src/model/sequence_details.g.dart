// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sequence_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const SequenceDetailsKindEnum _$sequenceDetailsKindEnum_SEQUENCE =
    const SequenceDetailsKindEnum._('SEQUENCE');

SequenceDetailsKindEnum _$sequenceDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'SEQUENCE':
      return _$sequenceDetailsKindEnum_SEQUENCE;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<SequenceDetailsKindEnum> _$sequenceDetailsKindEnumValues =
    BuiltSet<SequenceDetailsKindEnum>(const <SequenceDetailsKindEnum>[
      _$sequenceDetailsKindEnum_SEQUENCE,
    ]);

Serializer<SequenceDetailsKindEnum> _$sequenceDetailsKindEnumSerializer =
    _$SequenceDetailsKindEnumSerializer();

class _$SequenceDetailsKindEnumSerializer
    implements PrimitiveSerializer<SequenceDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SEQUENCE': 'SEQUENCE',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SEQUENCE': 'SEQUENCE',
  };

  @override
  final Iterable<Type> types = const <Type>[SequenceDetailsKindEnum];
  @override
  final String wireName = 'SequenceDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    SequenceDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  SequenceDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => SequenceDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$SequenceDetails extends SequenceDetails {
  @override
  final int expectedEventSeq;
  @override
  final SequenceDetailsKindEnum kind;
  @override
  final int receivedEventSeq;

  factory _$SequenceDetails([void Function(SequenceDetailsBuilder)? updates]) =>
      (SequenceDetailsBuilder()..update(updates))._build();

  _$SequenceDetails._({
    required this.expectedEventSeq,
    required this.kind,
    required this.receivedEventSeq,
  }) : super._();
  @override
  SequenceDetails rebuild(void Function(SequenceDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  SequenceDetailsBuilder toBuilder() => SequenceDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is SequenceDetails &&
        expectedEventSeq == other.expectedEventSeq &&
        kind == other.kind &&
        receivedEventSeq == other.receivedEventSeq;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, expectedEventSeq.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, receivedEventSeq.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'SequenceDetails')
          ..add('expectedEventSeq', expectedEventSeq)
          ..add('kind', kind)
          ..add('receivedEventSeq', receivedEventSeq))
        .toString();
  }
}

class SequenceDetailsBuilder
    implements Builder<SequenceDetails, SequenceDetailsBuilder> {
  _$SequenceDetails? _$v;

  int? _expectedEventSeq;
  int? get expectedEventSeq => _$this._expectedEventSeq;
  set expectedEventSeq(int? expectedEventSeq) =>
      _$this._expectedEventSeq = expectedEventSeq;

  SequenceDetailsKindEnum? _kind;
  SequenceDetailsKindEnum? get kind => _$this._kind;
  set kind(SequenceDetailsKindEnum? kind) => _$this._kind = kind;

  int? _receivedEventSeq;
  int? get receivedEventSeq => _$this._receivedEventSeq;
  set receivedEventSeq(int? receivedEventSeq) =>
      _$this._receivedEventSeq = receivedEventSeq;

  SequenceDetailsBuilder() {
    SequenceDetails._defaults(this);
  }

  SequenceDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _expectedEventSeq = $v.expectedEventSeq;
      _kind = $v.kind;
      _receivedEventSeq = $v.receivedEventSeq;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(SequenceDetails other) {
    _$v = other as _$SequenceDetails;
  }

  @override
  void update(void Function(SequenceDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  SequenceDetails build() => _build();

  _$SequenceDetails _build() {
    final _$result =
        _$v ??
        _$SequenceDetails._(
          expectedEventSeq: BuiltValueNullFieldError.checkNotNull(
            expectedEventSeq,
            r'SequenceDetails',
            'expectedEventSeq',
          ),
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'SequenceDetails',
            'kind',
          ),
          receivedEventSeq: BuiltValueNullFieldError.checkNotNull(
            receivedEventSeq,
            r'SequenceDetails',
            'receivedEventSeq',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
