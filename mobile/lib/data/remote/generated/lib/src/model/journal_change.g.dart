// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_change.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$JournalChange extends JournalChange {
  @override
  final String entityId;
  @override
  final String entityType;
  @override
  final String operation;
  @override
  final int revision;

  factory _$JournalChange([void Function(JournalChangeBuilder)? updates]) =>
      (JournalChangeBuilder()..update(updates))._build();

  _$JournalChange._({
    required this.entityId,
    required this.entityType,
    required this.operation,
    required this.revision,
  }) : super._();
  @override
  JournalChange rebuild(void Function(JournalChangeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JournalChangeBuilder toBuilder() => JournalChangeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JournalChange &&
        entityId == other.entityId &&
        entityType == other.entityType &&
        operation == other.operation &&
        revision == other.revision;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, entityId.hashCode);
    _$hash = $jc(_$hash, entityType.hashCode);
    _$hash = $jc(_$hash, operation.hashCode);
    _$hash = $jc(_$hash, revision.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JournalChange')
          ..add('entityId', entityId)
          ..add('entityType', entityType)
          ..add('operation', operation)
          ..add('revision', revision))
        .toString();
  }
}

class JournalChangeBuilder
    implements Builder<JournalChange, JournalChangeBuilder> {
  _$JournalChange? _$v;

  String? _entityId;
  String? get entityId => _$this._entityId;
  set entityId(String? entityId) => _$this._entityId = entityId;

  String? _entityType;
  String? get entityType => _$this._entityType;
  set entityType(String? entityType) => _$this._entityType = entityType;

  String? _operation;
  String? get operation => _$this._operation;
  set operation(String? operation) => _$this._operation = operation;

  int? _revision;
  int? get revision => _$this._revision;
  set revision(int? revision) => _$this._revision = revision;

  JournalChangeBuilder() {
    JournalChange._defaults(this);
  }

  JournalChangeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _entityId = $v.entityId;
      _entityType = $v.entityType;
      _operation = $v.operation;
      _revision = $v.revision;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JournalChange other) {
    _$v = other as _$JournalChange;
  }

  @override
  void update(void Function(JournalChangeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JournalChange build() => _build();

  _$JournalChange _build() {
    final _$result =
        _$v ??
        _$JournalChange._(
          entityId: BuiltValueNullFieldError.checkNotNull(
            entityId,
            r'JournalChange',
            'entityId',
          ),
          entityType: BuiltValueNullFieldError.checkNotNull(
            entityType,
            r'JournalChange',
            'entityType',
          ),
          operation: BuiltValueNullFieldError.checkNotNull(
            operation,
            r'JournalChange',
            'operation',
          ),
          revision: BuiltValueNullFieldError.checkNotNull(
            revision,
            r'JournalChange',
            'revision',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
