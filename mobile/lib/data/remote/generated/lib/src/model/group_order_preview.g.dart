// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'group_order_preview.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const GroupOrderPreviewStatusEnum _$groupOrderPreviewStatusEnum_FOUND =
    const GroupOrderPreviewStatusEnum._('FOUND');
const GroupOrderPreviewStatusEnum _$groupOrderPreviewStatusEnum_PROVEN_UNSAT =
    const GroupOrderPreviewStatusEnum._('PROVEN_UNSAT');
const GroupOrderPreviewStatusEnum _$groupOrderPreviewStatusEnum_SEARCH_LIMIT =
    const GroupOrderPreviewStatusEnum._('SEARCH_LIMIT');

GroupOrderPreviewStatusEnum _$groupOrderPreviewStatusEnumValueOf(String name) {
  switch (name) {
    case 'FOUND':
      return _$groupOrderPreviewStatusEnum_FOUND;
    case 'PROVEN_UNSAT':
      return _$groupOrderPreviewStatusEnum_PROVEN_UNSAT;
    case 'SEARCH_LIMIT':
      return _$groupOrderPreviewStatusEnum_SEARCH_LIMIT;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<GroupOrderPreviewStatusEnum>
_$groupOrderPreviewStatusEnumValues = BuiltSet<GroupOrderPreviewStatusEnum>(
  const <GroupOrderPreviewStatusEnum>[
    _$groupOrderPreviewStatusEnum_FOUND,
    _$groupOrderPreviewStatusEnum_PROVEN_UNSAT,
    _$groupOrderPreviewStatusEnum_SEARCH_LIMIT,
  ],
);

Serializer<GroupOrderPreviewStatusEnum>
_$groupOrderPreviewStatusEnumSerializer =
    _$GroupOrderPreviewStatusEnumSerializer();

class _$GroupOrderPreviewStatusEnumSerializer
    implements PrimitiveSerializer<GroupOrderPreviewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'FOUND': 'FOUND',
    'PROVEN_UNSAT': 'PROVEN_UNSAT',
    'SEARCH_LIMIT': 'SEARCH_LIMIT',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'FOUND': 'FOUND',
    'PROVEN_UNSAT': 'PROVEN_UNSAT',
    'SEARCH_LIMIT': 'SEARCH_LIMIT',
  };

  @override
  final Iterable<Type> types = const <Type>[GroupOrderPreviewStatusEnum];
  @override
  final String wireName = 'GroupOrderPreviewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    GroupOrderPreviewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  GroupOrderPreviewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => GroupOrderPreviewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$GroupOrderPreview extends GroupOrderPreview {
  @override
  final int exhaustedStates;
  @override
  final int generationRevision;
  @override
  final String groupId;
  @override
  final int groupRevision;
  @override
  final BuiltList<String> lockedMatchIds;
  @override
  final BuiltList<String> orderedMatchIds;
  @override
  final int searchBudget;
  @override
  final int seed;
  @override
  final String sourceFingerprint;
  @override
  final GroupOrderPreviewStatusEnum status;
  @override
  final int steps;

  factory _$GroupOrderPreview([
    void Function(GroupOrderPreviewBuilder)? updates,
  ]) => (GroupOrderPreviewBuilder()..update(updates))._build();

  _$GroupOrderPreview._({
    required this.exhaustedStates,
    required this.generationRevision,
    required this.groupId,
    required this.groupRevision,
    required this.lockedMatchIds,
    required this.orderedMatchIds,
    required this.searchBudget,
    required this.seed,
    required this.sourceFingerprint,
    required this.status,
    required this.steps,
  }) : super._();
  @override
  GroupOrderPreview rebuild(void Function(GroupOrderPreviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  GroupOrderPreviewBuilder toBuilder() =>
      GroupOrderPreviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is GroupOrderPreview &&
        exhaustedStates == other.exhaustedStates &&
        generationRevision == other.generationRevision &&
        groupId == other.groupId &&
        groupRevision == other.groupRevision &&
        lockedMatchIds == other.lockedMatchIds &&
        orderedMatchIds == other.orderedMatchIds &&
        searchBudget == other.searchBudget &&
        seed == other.seed &&
        sourceFingerprint == other.sourceFingerprint &&
        status == other.status &&
        steps == other.steps;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, exhaustedStates.hashCode);
    _$hash = $jc(_$hash, generationRevision.hashCode);
    _$hash = $jc(_$hash, groupId.hashCode);
    _$hash = $jc(_$hash, groupRevision.hashCode);
    _$hash = $jc(_$hash, lockedMatchIds.hashCode);
    _$hash = $jc(_$hash, orderedMatchIds.hashCode);
    _$hash = $jc(_$hash, searchBudget.hashCode);
    _$hash = $jc(_$hash, seed.hashCode);
    _$hash = $jc(_$hash, sourceFingerprint.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, steps.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'GroupOrderPreview')
          ..add('exhaustedStates', exhaustedStates)
          ..add('generationRevision', generationRevision)
          ..add('groupId', groupId)
          ..add('groupRevision', groupRevision)
          ..add('lockedMatchIds', lockedMatchIds)
          ..add('orderedMatchIds', orderedMatchIds)
          ..add('searchBudget', searchBudget)
          ..add('seed', seed)
          ..add('sourceFingerprint', sourceFingerprint)
          ..add('status', status)
          ..add('steps', steps))
        .toString();
  }
}

class GroupOrderPreviewBuilder
    implements Builder<GroupOrderPreview, GroupOrderPreviewBuilder> {
  _$GroupOrderPreview? _$v;

  int? _exhaustedStates;
  int? get exhaustedStates => _$this._exhaustedStates;
  set exhaustedStates(int? exhaustedStates) =>
      _$this._exhaustedStates = exhaustedStates;

  int? _generationRevision;
  int? get generationRevision => _$this._generationRevision;
  set generationRevision(int? generationRevision) =>
      _$this._generationRevision = generationRevision;

  String? _groupId;
  String? get groupId => _$this._groupId;
  set groupId(String? groupId) => _$this._groupId = groupId;

  int? _groupRevision;
  int? get groupRevision => _$this._groupRevision;
  set groupRevision(int? groupRevision) =>
      _$this._groupRevision = groupRevision;

  ListBuilder<String>? _lockedMatchIds;
  ListBuilder<String> get lockedMatchIds =>
      _$this._lockedMatchIds ??= ListBuilder<String>();
  set lockedMatchIds(ListBuilder<String>? lockedMatchIds) =>
      _$this._lockedMatchIds = lockedMatchIds;

  ListBuilder<String>? _orderedMatchIds;
  ListBuilder<String> get orderedMatchIds =>
      _$this._orderedMatchIds ??= ListBuilder<String>();
  set orderedMatchIds(ListBuilder<String>? orderedMatchIds) =>
      _$this._orderedMatchIds = orderedMatchIds;

  int? _searchBudget;
  int? get searchBudget => _$this._searchBudget;
  set searchBudget(int? searchBudget) => _$this._searchBudget = searchBudget;

  int? _seed;
  int? get seed => _$this._seed;
  set seed(int? seed) => _$this._seed = seed;

  String? _sourceFingerprint;
  String? get sourceFingerprint => _$this._sourceFingerprint;
  set sourceFingerprint(String? sourceFingerprint) =>
      _$this._sourceFingerprint = sourceFingerprint;

  GroupOrderPreviewStatusEnum? _status;
  GroupOrderPreviewStatusEnum? get status => _$this._status;
  set status(GroupOrderPreviewStatusEnum? status) => _$this._status = status;

  int? _steps;
  int? get steps => _$this._steps;
  set steps(int? steps) => _$this._steps = steps;

  GroupOrderPreviewBuilder() {
    GroupOrderPreview._defaults(this);
  }

  GroupOrderPreviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _exhaustedStates = $v.exhaustedStates;
      _generationRevision = $v.generationRevision;
      _groupId = $v.groupId;
      _groupRevision = $v.groupRevision;
      _lockedMatchIds = $v.lockedMatchIds.toBuilder();
      _orderedMatchIds = $v.orderedMatchIds.toBuilder();
      _searchBudget = $v.searchBudget;
      _seed = $v.seed;
      _sourceFingerprint = $v.sourceFingerprint;
      _status = $v.status;
      _steps = $v.steps;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(GroupOrderPreview other) {
    _$v = other as _$GroupOrderPreview;
  }

  @override
  void update(void Function(GroupOrderPreviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  GroupOrderPreview build() => _build();

  _$GroupOrderPreview _build() {
    _$GroupOrderPreview _$result;
    try {
      _$result =
          _$v ??
          _$GroupOrderPreview._(
            exhaustedStates: BuiltValueNullFieldError.checkNotNull(
              exhaustedStates,
              r'GroupOrderPreview',
              'exhaustedStates',
            ),
            generationRevision: BuiltValueNullFieldError.checkNotNull(
              generationRevision,
              r'GroupOrderPreview',
              'generationRevision',
            ),
            groupId: BuiltValueNullFieldError.checkNotNull(
              groupId,
              r'GroupOrderPreview',
              'groupId',
            ),
            groupRevision: BuiltValueNullFieldError.checkNotNull(
              groupRevision,
              r'GroupOrderPreview',
              'groupRevision',
            ),
            lockedMatchIds: lockedMatchIds.build(),
            orderedMatchIds: orderedMatchIds.build(),
            searchBudget: BuiltValueNullFieldError.checkNotNull(
              searchBudget,
              r'GroupOrderPreview',
              'searchBudget',
            ),
            seed: BuiltValueNullFieldError.checkNotNull(
              seed,
              r'GroupOrderPreview',
              'seed',
            ),
            sourceFingerprint: BuiltValueNullFieldError.checkNotNull(
              sourceFingerprint,
              r'GroupOrderPreview',
              'sourceFingerprint',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'GroupOrderPreview',
              'status',
            ),
            steps: BuiltValueNullFieldError.checkNotNull(
              steps,
              r'GroupOrderPreview',
              'steps',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'lockedMatchIds';
        lockedMatchIds.build();
        _$failedField = 'orderedMatchIds';
        orderedMatchIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'GroupOrderPreview',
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
