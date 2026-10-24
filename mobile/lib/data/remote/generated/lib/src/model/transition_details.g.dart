// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'transition_details.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const TransitionDetailsKindEnum _$transitionDetailsKindEnum_TRANSITION =
    const TransitionDetailsKindEnum._('TRANSITION');

TransitionDetailsKindEnum _$transitionDetailsKindEnumValueOf(String name) {
  switch (name) {
    case 'TRANSITION':
      return _$transitionDetailsKindEnum_TRANSITION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<TransitionDetailsKindEnum> _$transitionDetailsKindEnumValues =
    BuiltSet<TransitionDetailsKindEnum>(const <TransitionDetailsKindEnum>[
      _$transitionDetailsKindEnum_TRANSITION,
    ]);

Serializer<TransitionDetailsKindEnum> _$transitionDetailsKindEnumSerializer =
    _$TransitionDetailsKindEnumSerializer();

class _$TransitionDetailsKindEnumSerializer
    implements PrimitiveSerializer<TransitionDetailsKindEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TRANSITION': 'TRANSITION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TRANSITION': 'TRANSITION',
  };

  @override
  final Iterable<Type> types = const <Type>[TransitionDetailsKindEnum];
  @override
  final String wireName = 'TransitionDetailsKindEnum';

  @override
  Object serialize(
    Serializers serializers,
    TransitionDetailsKindEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  TransitionDetailsKindEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => TransitionDetailsKindEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$TransitionDetails extends TransitionDetails {
  @override
  final String eventType;
  @override
  final TransitionDetailsKindEnum kind;
  @override
  final String reasonCode;

  factory _$TransitionDetails([
    void Function(TransitionDetailsBuilder)? updates,
  ]) => (TransitionDetailsBuilder()..update(updates))._build();

  _$TransitionDetails._({
    required this.eventType,
    required this.kind,
    required this.reasonCode,
  }) : super._();
  @override
  TransitionDetails rebuild(void Function(TransitionDetailsBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  TransitionDetailsBuilder toBuilder() =>
      TransitionDetailsBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is TransitionDetails &&
        eventType == other.eventType &&
        kind == other.kind &&
        reasonCode == other.reasonCode;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, eventType.hashCode);
    _$hash = $jc(_$hash, kind.hashCode);
    _$hash = $jc(_$hash, reasonCode.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'TransitionDetails')
          ..add('eventType', eventType)
          ..add('kind', kind)
          ..add('reasonCode', reasonCode))
        .toString();
  }
}

class TransitionDetailsBuilder
    implements Builder<TransitionDetails, TransitionDetailsBuilder> {
  _$TransitionDetails? _$v;

  String? _eventType;
  String? get eventType => _$this._eventType;
  set eventType(String? eventType) => _$this._eventType = eventType;

  TransitionDetailsKindEnum? _kind;
  TransitionDetailsKindEnum? get kind => _$this._kind;
  set kind(TransitionDetailsKindEnum? kind) => _$this._kind = kind;

  String? _reasonCode;
  String? get reasonCode => _$this._reasonCode;
  set reasonCode(String? reasonCode) => _$this._reasonCode = reasonCode;

  TransitionDetailsBuilder() {
    TransitionDetails._defaults(this);
  }

  TransitionDetailsBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _eventType = $v.eventType;
      _kind = $v.kind;
      _reasonCode = $v.reasonCode;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(TransitionDetails other) {
    _$v = other as _$TransitionDetails;
  }

  @override
  void update(void Function(TransitionDetailsBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  TransitionDetails build() => _build();

  _$TransitionDetails _build() {
    final _$result =
        _$v ??
        _$TransitionDetails._(
          eventType: BuiltValueNullFieldError.checkNotNull(
            eventType,
            r'TransitionDetails',
            'eventType',
          ),
          kind: BuiltValueNullFieldError.checkNotNull(
            kind,
            r'TransitionDetails',
            'kind',
          ),
          reasonCode: BuiltValueNullFieldError.checkNotNull(
            reasonCode,
            r'TransitionDetails',
            'reasonCode',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
