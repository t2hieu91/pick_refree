// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bracket_create_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const BracketCreateCommandTemplateVersionEnum
_$bracketCreateCommandTemplateVersionEnum_TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1 =
    const BracketCreateCommandTemplateVersionEnum._(
      'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1',
    );

BracketCreateCommandTemplateVersionEnum
_$bracketCreateCommandTemplateVersionEnumValueOf(String name) {
  switch (name) {
    case 'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1':
      return _$bracketCreateCommandTemplateVersionEnum_TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<BracketCreateCommandTemplateVersionEnum>
_$bracketCreateCommandTemplateVersionEnumValues =
    BuiltSet<BracketCreateCommandTemplateVersionEnum>(const <
      BracketCreateCommandTemplateVersionEnum
    >[
      _$bracketCreateCommandTemplateVersionEnum_TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1,
    ]);

Serializer<BracketCreateCommandTemplateVersionEnum>
_$bracketCreateCommandTemplateVersionEnumSerializer =
    _$BracketCreateCommandTemplateVersionEnumSerializer();

class _$BracketCreateCommandTemplateVersionEnumSerializer
    implements PrimitiveSerializer<BracketCreateCommandTemplateVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1': 'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1': 'TWO_GROUPS_TOP2_CROSS_SF_FINAL_V1',
  };

  @override
  final Iterable<Type> types = const <Type>[
    BracketCreateCommandTemplateVersionEnum,
  ];
  @override
  final String wireName = 'BracketCreateCommandTemplateVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    BracketCreateCommandTemplateVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  BracketCreateCommandTemplateVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => BracketCreateCommandTemplateVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$BracketCreateCommand extends BracketCreateCommand {
  @override
  final String bracketId;
  @override
  final String commandId;
  @override
  final int expectedGroupARevision;
  @override
  final int expectedGroupBRevision;
  @override
  final int expectedRevision;
  @override
  final String groupAId;
  @override
  final String groupBId;
  @override
  final String name;
  @override
  final String reason;
  @override
  final String sourceFingerprint;
  @override
  final BracketCreateCommandTemplateVersionEnum templateVersion;

  factory _$BracketCreateCommand([
    void Function(BracketCreateCommandBuilder)? updates,
  ]) => (BracketCreateCommandBuilder()..update(updates))._build();

  _$BracketCreateCommand._({
    required this.bracketId,
    required this.commandId,
    required this.expectedGroupARevision,
    required this.expectedGroupBRevision,
    required this.expectedRevision,
    required this.groupAId,
    required this.groupBId,
    required this.name,
    required this.reason,
    required this.sourceFingerprint,
    required this.templateVersion,
  }) : super._();
  @override
  BracketCreateCommand rebuild(
    void Function(BracketCreateCommandBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  BracketCreateCommandBuilder toBuilder() =>
      BracketCreateCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is BracketCreateCommand &&
        bracketId == other.bracketId &&
        commandId == other.commandId &&
        expectedGroupARevision == other.expectedGroupARevision &&
        expectedGroupBRevision == other.expectedGroupBRevision &&
        expectedRevision == other.expectedRevision &&
        groupAId == other.groupAId &&
        groupBId == other.groupBId &&
        name == other.name &&
        reason == other.reason &&
        sourceFingerprint == other.sourceFingerprint &&
        templateVersion == other.templateVersion;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, bracketId.hashCode);
    _$hash = $jc(_$hash, commandId.hashCode);
    _$hash = $jc(_$hash, expectedGroupARevision.hashCode);
    _$hash = $jc(_$hash, expectedGroupBRevision.hashCode);
    _$hash = $jc(_$hash, expectedRevision.hashCode);
    _$hash = $jc(_$hash, groupAId.hashCode);
    _$hash = $jc(_$hash, groupBId.hashCode);
    _$hash = $jc(_$hash, name.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, templateVersion.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'BracketCreateCommand')
          ..add('bracketId', bracketId)
          ..add('commandId', commandId)
          ..add('expectedGroupARevision', expectedGroupARevision)
          ..add('expectedGroupBRevision', expectedGroupBRevision)
          ..add('expectedRevision', expectedRevision)
          ..add('groupAId', groupAId)
          ..add('groupBId', groupBId)
          ..add('name', name)
          ..add('reason', reason)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('templateVersion', templateVersion))
        .toString();
  }
}

class BracketCreateCommandBuilder
    implements Builder<BracketCreateCommand, BracketCreateCommandBuilder> {
  _$BracketCreateCommand? _$v;

  String? _bracketId;
  String? get bracketId => _$this._bracketId;
  set bracketId(String? bracketId) => _$this._bracketId = bracketId;

  String? _commandId;
  String? get commandId => _$this._commandId;
  set commandId(String? commandId) => _$this._commandId = commandId;

  int? _expectedGroupARevision;
  int? get expectedGroupARevision => _$this._expectedGroupARevision;
  set expectedGroupARevision(int? expectedGroupARevision) =>
      _$this._expectedGroupARevision = expectedGroupARevision;

  int? _expectedGroupBRevision;
  int? get expectedGroupBRevision => _$this._expectedGroupBRevision;
  set expectedGroupBRevision(int? expectedGroupBRevision) =>
      _$this._expectedGroupBRevision = expectedGroupBRevision;

  int? _expectedRevision;
  int? get expectedRevision => _$this._expectedRevision;
  set expectedRevision(int? expectedRevision) =>
      _$this._expectedRevision = expectedRevision;

  String? _groupAId;
  String? get groupAId => _$this._groupAId;
  set groupAId(String? groupAId) => _$this._groupAId = groupAId;

  String? _groupBId;
  String? get groupBId => _$this._groupBId;
  set groupBId(String? groupBId) => _$this._groupBId = groupBId;

  String? _name;
  String? get name => _$this._name;
  set name(String? name) => _$this._name = name;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  BracketCreateCommandTemplateVersionEnum? _templateVersion;
  BracketCreateCommandTemplateVersionEnum? get templateVersion =>
      _$this._templateVersion;
  set templateVersion(
    BracketCreateCommandTemplateVersionEnum? templateVersion,
  ) => _$this._templateVersion = templateVersion;

  BracketCreateCommandBuilder() {
    BracketCreateCommand._defaults(this);
  }

  BracketCreateCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _bracketId = $v.bracketId;
      _commandId = $v.commandId;
      _expectedGroupARevision = $v.expectedGroupARevision;
      _expectedGroupBRevision = $v.expectedGroupBRevision;
      _expectedRevision = $v.expectedRevision;
      _groupAId = $v.groupAId;
      _groupBId = $v.groupBId;
      _name = $v.name;
      _reason = $v.reason;
      _sourceFingerprint = $v.sourceFingerprint;
      _templateVersion = $v.templateVersion;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(BracketCreateCommand other) {
    _$v = other as _$BracketCreateCommand;
  }

  @override
  void update(void Function(BracketCreateCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  BracketCreateCommand build() => _build();

  _$BracketCreateCommand _build() {
    final _$result =
        _$v ??
        _$BracketCreateCommand._(
          bracketId: BuiltValueNullFieldError.checkNotNull(
            bracketId,
            r'BracketCreateCommand',
            'bracketId',
          ),
          commandId: BuiltValueNullFieldError.checkNotNull(
            commandId,
            r'BracketCreateCommand',
            'commandId',
          ),
          expectedGroupARevision: BuiltValueNullFieldError.checkNotNull(
            expectedGroupARevision,
            r'BracketCreateCommand',
            'expectedGroupARevision',
          ),
          expectedGroupBRevision: BuiltValueNullFieldError.checkNotNull(
            expectedGroupBRevision,
            r'BracketCreateCommand',
            'expectedGroupBRevision',
          ),
          expectedRevision: BuiltValueNullFieldError.checkNotNull(
            expectedRevision,
            r'BracketCreateCommand',
            'expectedRevision',
          ),
          groupAId: BuiltValueNullFieldError.checkNotNull(
            groupAId,
            r'BracketCreateCommand',
            'groupAId',
          ),
          groupBId: BuiltValueNullFieldError.checkNotNull(
            groupBId,
            r'BracketCreateCommand',
            'groupBId',
          ),
          name: BuiltValueNullFieldError.checkNotNull(
            name,
            r'BracketCreateCommand',
            'name',
          ),
          reason: BuiltValueNullFieldError.checkNotNull(
            reason,
            r'BracketCreateCommand',
            'reason',
          ),
          sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
            sourceFingerprint,
            r'BracketCreateCommand',
            'sourceFingerprint',
          ),
          templateVersion: BuiltValueNullFieldError.checkNotNull(
            templateVersion,
            r'BracketCreateCommand',
            'templateVersion',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
