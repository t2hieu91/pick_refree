// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'execution_head.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ExecutionHead extends ExecutionHead {
  @override
  final int eventSeq;
  @override
  final String matchId;
  @override
  final int matchRevision;
  @override
  final String recoveryGeneration;
  @override
  final int writerEpoch;

  factory _$ExecutionHead([void Function(ExecutionHeadBuilder)? updates]) =>
      (ExecutionHeadBuilder()..update(updates))._build();

  _$ExecutionHead._({
    required this.eventSeq,
    required this.matchId,
    required this.matchRevision,
    required this.recoveryGeneration,
    required this.writerEpoch,
  }) : super._();
  @override
  ExecutionHead rebuild(void Function(ExecutionHeadBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ExecutionHeadBuilder toBuilder() => ExecutionHeadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ExecutionHead &&
        eventSeq == other.eventSeq &&
        matchId == other.matchId &&
        matchRevision == other.matchRevision &&
        recoveryGeneration == other.recoveryGeneration &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, eventSeq.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ExecutionHead')
          ..add('eventSeq', eventSeq)
          ..add('matchId', matchId)
          ..add('matchRevision', matchRevision)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class ExecutionHeadBuilder
    implements Builder<ExecutionHead, ExecutionHeadBuilder> {
  _$ExecutionHead? _$v;

  int? _eventSeq;
  int? get eventSeq => _$this._eventSeq;
  set eventSeq(int? eventSeq) => _$this._eventSeq = eventSeq;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  String? _recoveryGeneration;
  String? get recoveryGeneration => _$this._recoveryGeneration;
  set recoveryGeneration(String? recoveryGeneration) =>
      _$this._recoveryGeneration = recoveryGeneration;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  ExecutionHeadBuilder() {
    ExecutionHead._defaults(this);
  }

  ExecutionHeadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _eventSeq = $v.eventSeq;
      _matchId = $v.matchId;
      _matchRevision = $v.matchRevision;
      _recoveryGeneration = $v.recoveryGeneration;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ExecutionHead other) {
    _$v = other as _$ExecutionHead;
  }

  @override
  void update(void Function(ExecutionHeadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ExecutionHead build() => _build();

  _$ExecutionHead _build() {
    final _$result =
        _$v ??
        _$ExecutionHead._(
          eventSeq: BuiltValueNullFieldError.checkNotNull(
            eventSeq,
            r'ExecutionHead',
            'eventSeq',
          ),
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'ExecutionHead',
            'matchId',
          ),
          matchRevision: BuiltValueNullFieldError.checkNotNull(
            matchRevision,
            r'ExecutionHead',
            'matchRevision',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'ExecutionHead',
            'recoveryGeneration',
          ),
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'ExecutionHead',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
