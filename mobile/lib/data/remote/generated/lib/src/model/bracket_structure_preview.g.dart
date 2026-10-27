// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_structure_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketStructurePreviewPublicationStatusEnum
_$bracketStructurePreviewPublicationStatusEnum_POLICY_NOT_CONFIGURED =
    const BracketStructurePreviewPublicationStatusEnum._(
      'POLICY_NOT_CONFIGURED',
    );

BracketStructurePreviewPublicationStatusEnum
_$bracketStructurePreviewPublicationStatusEnumValueOf(String name) {
  switch (name) {
    case 'POLICY_NOT_CONFIGURED':
      return _$bracketStructurePreviewPublicationStatusEnum_POLICY_NOT_CONFIGURED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketStructurePreviewPublicationStatusEnum>
_$bracketStructurePreviewPublicationStatusEnumValues =
    BuiltSet<BracketStructurePreviewPublicationStatusEnum>(
      const <BracketStructurePreviewPublicationStatusEnum>[
        _$bracketStructurePreviewPublicationStatusEnum_POLICY_NOT_CONFIGURED,
      ],
    );

const BracketStructurePreviewStructuralStatusEnum
_$bracketStructurePreviewStructuralStatusEnum_VALID =
    const BracketStructurePreviewStructuralStatusEnum._('VALID');
const BracketStructurePreviewStructuralStatusEnum
_$bracketStructurePreviewStructuralStatusEnum_INVALID =
    const BracketStructurePreviewStructuralStatusEnum._('INVALID');

BracketStructurePreviewStructuralStatusEnum
_$bracketStructurePreviewStructuralStatusEnumValueOf(String name) {
  switch (name) {
    case 'VALID':
      return _$bracketStructurePreviewStructuralStatusEnum_VALID;
    case 'INVALID':
      return _$bracketStructurePreviewStructuralStatusEnum_INVALID;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketStructurePreviewStructuralStatusEnum>
_$bracketStructurePreviewStructuralStatusEnumValues =
    BuiltSet<BracketStructurePreviewStructuralStatusEnum>(
      const <BracketStructurePreviewStructuralStatusEnum>[
        _$bracketStructurePreviewStructuralStatusEnum_VALID,
        _$bracketStructurePreviewStructuralStatusEnum_INVALID,
      ],
    );

Serializer<BracketStructurePreviewPublicationStatusEnum>
_$bracketStructurePreviewPublicationStatusEnumSerializer =
    _$BracketStructurePreviewPublicationStatusEnumSerializer();
Serializer<BracketStructurePreviewStructuralStatusEnum>
_$bracketStructurePreviewStructuralStatusEnumSerializer =
    _$BracketStructurePreviewStructuralStatusEnumSerializer();

class _$BracketStructurePreviewPublicationStatusEnumSerializer
    implements
        PrimitiveSerializer<BracketStructurePreviewPublicationStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'POLICY_NOT_CONFIGURED': 'POLICY_NOT_CONFIGURED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'POLICY_NOT_CONFIGURED': 'POLICY_NOT_CONFIGURED',
  };

  @override
  final Iterable<Type> types = const <Type>[
    BracketStructurePreviewPublicationStatusEnum,
  ];
  @override
  final String wireName = 'BracketStructurePreviewPublicationStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketStructurePreviewPublicationStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketStructurePreviewPublicationStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketStructurePreviewPublicationStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketStructurePreviewStructuralStatusEnumSerializer
    implements
        PrimitiveSerializer<BracketStructurePreviewStructuralStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'VALID': 'VALID',
    'INVALID': 'INVALID',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'VALID': 'VALID',
    'INVALID': 'INVALID',
  };

  @override
  final Iterable<Type> types = const <Type>[
    BracketStructurePreviewStructuralStatusEnum,
  ];
  @override
  final String wireName = 'BracketStructurePreviewStructuralStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketStructurePreviewStructuralStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketStructurePreviewStructuralStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketStructurePreviewStructuralStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketStructurePreview extends BracketStructurePreview {
  @override
  final String bracketId;
  @override
  final BuiltList<BracketDiagnostic> diagnostics;
  @override
  final bool? persisted;
  @override
  final BracketStructurePreviewPublicationStatusEnum? publicationStatus;
  @override
  final BracketStructurePreviewStructuralStatusEnum structuralStatus;
  @override
  final BuiltList<String> topologicalOrder;

  factory _$BracketStructurePreview([
    void Function(BracketStructurePreviewBuilder)? updates,
  ]) => (BracketStructurePreviewBuilder()..update(updates))._build();

  _$BracketStructurePreview._({
    required this.bracketId,
    required this.diagnostics,
    this.persisted,
    this.publicationStatus,
    required this.structuralStatus,
    required this.topologicalOrder,
  }) : super._();
  @override
  BracketStructurePreview rebuild(
    void Function(BracketStructurePreviewBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketStructurePreviewBuilder toBuilder() =>
      BracketStructurePreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketStructurePreview &&
        bracketId == other.bracketId &&
        diagnostics == other.diagnostics &&
        persisted == other.persisted &&
        publicationStatus == other.publicationStatus &&
        structuralStatus == other.structuralStatus &&
        topologicalOrder == other.topologicalOrder;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bracketId.hashCode);
    _$hash = $jc(_$hash, diagnostics.hashCode);
    _$hash = $jc(_$hash, persisted.hashCode);
    _$hash = $jc(_$hash, publicationStatus.hashCode);
    _$hash = $jc(_$hash, structuralStatus.hashCode);
    _$hash = $jc(_$hash, topologicalOrder.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketStructurePreview')
          ..add('bracketId', bracketId)
          ..add('diagnostics', diagnostics)
          ..add('persisted', persisted)
          ..add('publicationStatus', publicationStatus)
          ..add('structuralStatus', structuralStatus)
          ..add('topologicalOrder', topologicalOrder))
        .toString();
  }
}

class BracketStructurePreviewBuilder
    implements
        Builder<BracketStructurePreview, BracketStructurePreviewBuilder> {
  _$BracketStructurePreview? _$v;

  String? _bracketId;
  String? get bracketId => _$this._bracketId;
  set bracketId(String? bracketId) => _$this._bracketId = bracketId;

  ListBuilder<BracketDiagnostic>? _diagnostics;
  ListBuilder<BracketDiagnostic> get diagnostics =>
      _$this._diagnostics ??= ListBuilder<BracketDiagnostic>();
  set diagnostics(ListBuilder<BracketDiagnostic>? diagnostics) =>
      _$this._diagnostics = diagnostics;

  bool? _persisted;
  bool? get persisted => _$this._persisted;
  set persisted(bool? persisted) => _$this._persisted = persisted;

  BracketStructurePreviewPublicationStatusEnum? _publicationStatus;
  BracketStructurePreviewPublicationStatusEnum? get publicationStatus =>
      _$this._publicationStatus;
  set publicationStatus(
    BracketStructurePreviewPublicationStatusEnum? publicationStatus,
  ) => _$this._publicationStatus = publicationStatus;

  BracketStructurePreviewStructuralStatusEnum? _structuralStatus;
  BracketStructurePreviewStructuralStatusEnum? get structuralStatus =>
      _$this._structuralStatus;
  set structuralStatus(
    BracketStructurePreviewStructuralStatusEnum? structuralStatus,
  ) => _$this._structuralStatus = structuralStatus;

  ListBuilder<String>? _topologicalOrder;
  ListBuilder<String> get topologicalOrder =>
      _$this._topologicalOrder ??= ListBuilder<String>();
  set topologicalOrder(ListBuilder<String>? topologicalOrder) =>
      _$this._topologicalOrder = topologicalOrder;

  BracketStructurePreviewBuilder() {
    BracketStructurePreview._defaults(this);
  }

  BracketStructurePreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bracketId = $v.bracketId;
      _diagnostics = $v.diagnostics.toBuilder();
      _persisted = $v.persisted;
      _publicationStatus = $v.publicationStatus;
      _structuralStatus = $v.structuralStatus;
      _topologicalOrder = $v.topologicalOrder.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketStructurePreview other) {
    _$v = other as _$BracketStructurePreview;
  }

  @override
  void update(void Function(BracketStructurePreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketStructurePreview build() => _build();

  _$BracketStructurePreview _build() {
    _$BracketStructurePreview _$result;
    try {
      _$result =
          _$v ??
          _$BracketStructurePreview._(
            bracketId: BuiltValueNullFieldError.checkNotNull(
              bracketId,
              r'BracketStructurePreview',
              'bracketId',
            ),
            diagnostics: diagnostics.build(),
            persisted: persisted,
            publicationStatus: publicationStatus,
            structuralStatus: BuiltValueNullFieldError.checkNotNull(
              structuralStatus,
              r'BracketStructurePreview',
              'structuralStatus',
            ),
            topologicalOrder: topologicalOrder.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'diagnostics';
        diagnostics.build();

        _$failedField = 'topologicalOrder';
        topologicalOrder.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'BracketStructurePreview',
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
