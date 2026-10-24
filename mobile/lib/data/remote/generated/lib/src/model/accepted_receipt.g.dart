// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'accepted_receipt.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$AcceptedReceipt extends AcceptedReceipt {
  @override
  final DateTime acceptedAt;
  @override
  final int acceptedMatchRevision;
  @override
  final String acceptedRecoveryGeneration;
  @override
  final String eventId;
  @override
  final int eventSeq;
  @override
  final String fingerprint;
  @override
  final String matchId;
  @override
  final int writerEpochAtAcceptance;

  factory _$AcceptedReceipt([void Function(AcceptedReceiptBuilder)? updates]) =>
      (AcceptedReceiptBuilder()..update(updates))._build();

  _$AcceptedReceipt._({
    required this.acceptedAt,
    required this.acceptedMatchRevision,
    required this.acceptedRecoveryGeneration,
    required this.eventId,
    required this.eventSeq,
    required this.fingerprint,
    required this.matchId,
    required this.writerEpochAtAcceptance,
  }) : super._();
  @override
  AcceptedReceipt rebuild(void Function(AcceptedReceiptBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  AcceptedReceiptBuilder toBuilder() => AcceptedReceiptBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is AcceptedReceipt &&
        acceptedAt == other.acceptedAt &&
        acceptedMatchRevision == other.acceptedMatchRevision &&
        acceptedRecoveryGeneration == other.acceptedRecoveryGeneration &&
        eventId == other.eventId &&
        eventSeq == other.eventSeq &&
        fingerprint == other.fingerprint &&
        matchId == other.matchId &&
        writerEpochAtAcceptance == other.writerEpochAtAcceptance;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, acceptedAt.hashCode);
    _$hash = $jc(_$hash, acceptedMatchRevision.hashCode);
    _$hash = $jc(_$hash, acceptedRecoveryGeneration.hashCode);
    _$hash = $jc(_$hash, eventId.hashCode);
    _$hash = $jc(_$hash, eventSeq.hashCode);
    _$hash = $jc(_$hash, fingerprint.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, writerEpochAtAcceptance.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'AcceptedReceipt')
          ..add('acceptedAt', acceptedAt)
          ..add('acceptedMatchRevision', acceptedMatchRevision)
          ..add('acceptedRecoveryGeneration', acceptedRecoveryGeneration)
          ..add('eventId', eventId)
          ..add('eventSeq', eventSeq)
          ..add('fingerprint', fingerprint)
          ..add('matchId', matchId)
          ..add('writerEpochAtAcceptance', writerEpochAtAcceptance))
        .toString();
  }
}

class AcceptedReceiptBuilder
    implements Builder<AcceptedReceipt, AcceptedReceiptBuilder> {
  _$AcceptedReceipt? _$v;

  DateTime? _acceptedAt;
  DateTime? get acceptedAt => _$this._acceptedAt;
  set acceptedAt(DateTime? acceptedAt) => _$this._acceptedAt = acceptedAt;

  int? _acceptedMatchRevision;
  int? get acceptedMatchRevision => _$this._acceptedMatchRevision;
  set acceptedMatchRevision(int? acceptedMatchRevision) =>
      _$this._acceptedMatchRevision = acceptedMatchRevision;

  String? _acceptedRecoveryGeneration;
  String? get acceptedRecoveryGeneration => _$this._acceptedRecoveryGeneration;
  set acceptedRecoveryGeneration(String? acceptedRecoveryGeneration) =>
      _$this._acceptedRecoveryGeneration = acceptedRecoveryGeneration;

  String? _eventId;
  String? get eventId => _$this._eventId;
  set eventId(String? eventId) => _$this._eventId = eventId;

  int? _eventSeq;
  int? get eventSeq => _$this._eventSeq;
  set eventSeq(int? eventSeq) => _$this._eventSeq = eventSeq;

  String? _fingerprint;
  String? get fingerprint => _$this._fingerprint;
  set fingerprint(String? fingerprint) => _$this._fingerprint = fingerprint;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _writerEpochAtAcceptance;
  int? get writerEpochAtAcceptance => _$this._writerEpochAtAcceptance;
  set writerEpochAtAcceptance(int? writerEpochAtAcceptance) =>
      _$this._writerEpochAtAcceptance = writerEpochAtAcceptance;

  AcceptedReceiptBuilder() {
    AcceptedReceipt._defaults(this);
  }

  AcceptedReceiptBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _acceptedAt = $v.acceptedAt;
      _acceptedMatchRevision = $v.acceptedMatchRevision;
      _acceptedRecoveryGeneration = $v.acceptedRecoveryGeneration;
      _eventId = $v.eventId;
      _eventSeq = $v.eventSeq;
      _fingerprint = $v.fingerprint;
      _matchId = $v.matchId;
      _writerEpochAtAcceptance = $v.writerEpochAtAcceptance;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(AcceptedReceipt other) {
    _$v = other as _$AcceptedReceipt;
  }

  @override
  void update(void Function(AcceptedReceiptBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  AcceptedReceipt build() => _build();

  _$AcceptedReceipt _build() {
    final _$result =
        _$v ??
        _$AcceptedReceipt._(
          acceptedAt: BuiltValueNullFieldError.checkNotNull(
            acceptedAt,
            r'AcceptedReceipt',
            'acceptedAt',
          ),
          acceptedMatchRevision: BuiltValueNullFieldError.checkNotNull(
            acceptedMatchRevision,
            r'AcceptedReceipt',
            'acceptedMatchRevision',
          ),
          acceptedRecoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            acceptedRecoveryGeneration,
            r'AcceptedReceipt',
            'acceptedRecoveryGeneration',
          ),
          eventId: BuiltValueNullFieldError.checkNotNull(
            eventId,
            r'AcceptedReceipt',
            'eventId',
          ),
          eventSeq: BuiltValueNullFieldError.checkNotNull(
            eventSeq,
            r'AcceptedReceipt',
            'eventSeq',
          ),
          fingerprint: BuiltValueNullFieldError.checkNotNull(
            fingerprint,
            r'AcceptedReceipt',
            'fingerprint',
          ),
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'AcceptedReceipt',
            'matchId',
          ),
          writerEpochAtAcceptance: BuiltValueNullFieldError.checkNotNull(
            writerEpochAtAcceptance,
            r'AcceptedReceipt',
            'writerEpochAtAcceptance',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
