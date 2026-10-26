// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'journal_envelope.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$JournalEnvelope extends JournalEnvelope {
  @override
  final BuiltList<JournalChange> changes;
  @override
  final int cursor;
  @override
  final String streamId;

  factory _$JournalEnvelope([void Function(JournalEnvelopeBuilder)? updates]) =>
      (JournalEnvelopeBuilder()..update(updates))._build();

  _$JournalEnvelope._({
    required this.changes,
    required this.cursor,
    required this.streamId,
  }) : super._();
  @override
  JournalEnvelope rebuild(void Function(JournalEnvelopeBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  JournalEnvelopeBuilder toBuilder() => JournalEnvelopeBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is JournalEnvelope &&
        changes == other.changes &&
        cursor == other.cursor &&
        streamId == other.streamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, changes.hashCode);
    _$hash = $jc(_$hash, cursor.hashCode);
    _$hash = $jc(_$hash, streamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'JournalEnvelope')
          ..add('changes', changes)
          ..add('cursor', cursor)
          ..add('streamId', streamId))
        .toString();
  }
}

class JournalEnvelopeBuilder
    implements Builder<JournalEnvelope, JournalEnvelopeBuilder> {
  _$JournalEnvelope? _$v;

  ListBuilder<JournalChange>? _changes;
  ListBuilder<JournalChange> get changes =>
      _$this._changes ??= ListBuilder<JournalChange>();
  set changes(ListBuilder<JournalChange>? changes) => _$this._changes = changes;

  int? _cursor;
  int? get cursor => _$this._cursor;
  set cursor(int? cursor) => _$this._cursor = cursor;

  String? _streamId;
  String? get streamId => _$this._streamId;
  set streamId(String? streamId) => _$this._streamId = streamId;

  JournalEnvelopeBuilder() {
    JournalEnvelope._defaults(this);
  }

  JournalEnvelopeBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _changes = $v.changes.toBuilder();
      _cursor = $v.cursor;
      _streamId = $v.streamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(JournalEnvelope other) {
    _$v = other as _$JournalEnvelope;
  }

  @override
  void update(void Function(JournalEnvelopeBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  JournalEnvelope build() => _build();

  _$JournalEnvelope _build() {
    _$JournalEnvelope _$result;
    try {
      _$result =
          _$v ??
          _$JournalEnvelope._(
            changes: changes.build(),
            cursor: BuiltValueNullFieldError.checkNotNull(
              cursor,
              r'JournalEnvelope',
              'cursor',
            ),
            streamId: BuiltValueNullFieldError.checkNotNull(
              streamId,
              r'JournalEnvelope',
              'streamId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'changes';
        changes.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'JournalEnvelope',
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
