// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_review.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ResultReviewStatusEnum _$resultReviewStatusEnum_SUBMITTED =
    const ResultReviewStatusEnum._('SUBMITTED');
const ResultReviewStatusEnum _$resultReviewStatusEnum_AWAITING_APPROVAL =
    const ResultReviewStatusEnum._('AWAITING_APPROVAL');
const ResultReviewStatusEnum _$resultReviewStatusEnum_CONFIRMED =
    const ResultReviewStatusEnum._('CONFIRMED');
const ResultReviewStatusEnum _$resultReviewStatusEnum_CORRECTION_REQUIRED =
    const ResultReviewStatusEnum._('CORRECTION_REQUIRED');

ResultReviewStatusEnum _$resultReviewStatusEnumValueOf(String name) {
  switch (name) {
    case 'SUBMITTED':
      return _$resultReviewStatusEnum_SUBMITTED;
    case 'AWAITING_APPROVAL':
      return _$resultReviewStatusEnum_AWAITING_APPROVAL;
    case 'CONFIRMED':
      return _$resultReviewStatusEnum_CONFIRMED;
    case 'CORRECTION_REQUIRED':
      return _$resultReviewStatusEnum_CORRECTION_REQUIRED;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ResultReviewStatusEnum> _$resultReviewStatusEnumValues =
    BuiltSet<ResultReviewStatusEnum>(const <ResultReviewStatusEnum>[
      _$resultReviewStatusEnum_SUBMITTED,
      _$resultReviewStatusEnum_AWAITING_APPROVAL,
      _$resultReviewStatusEnum_CONFIRMED,
      _$resultReviewStatusEnum_CORRECTION_REQUIRED,
    ]);

const ResultReviewWinningSideEnum _$resultReviewWinningSideEnum_A =
    const ResultReviewWinningSideEnum._('A');
const ResultReviewWinningSideEnum _$resultReviewWinningSideEnum_B =
    const ResultReviewWinningSideEnum._('B');

ResultReviewWinningSideEnum _$resultReviewWinningSideEnumValueOf(String name) {
  switch (name) {
    case 'A':
      return _$resultReviewWinningSideEnum_A;
    case 'B':
      return _$resultReviewWinningSideEnum_B;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ResultReviewWinningSideEnum>
_$resultReviewWinningSideEnumValues = BuiltSet<ResultReviewWinningSideEnum>(
  const <ResultReviewWinningSideEnum>[
    _$resultReviewWinningSideEnum_A,
    _$resultReviewWinningSideEnum_B,
  ],
);

Serializer<ResultReviewStatusEnum> _$resultReviewStatusEnumSerializer =
    _$ResultReviewStatusEnumSerializer();
Serializer<ResultReviewWinningSideEnum>
_$resultReviewWinningSideEnumSerializer =
    _$ResultReviewWinningSideEnumSerializer();

class _$ResultReviewStatusEnumSerializer
    implements PrimitiveSerializer<ResultReviewStatusEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SUBMITTED': 'SUBMITTED',
    'AWAITING_APPROVAL': 'AWAITING_APPROVAL',
    'CONFIRMED': 'CONFIRMED',
    'CORRECTION_REQUIRED': 'CORRECTION_REQUIRED',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SUBMITTED': 'SUBMITTED',
    'AWAITING_APPROVAL': 'AWAITING_APPROVAL',
    'CONFIRMED': 'CONFIRMED',
    'CORRECTION_REQUIRED': 'CORRECTION_REQUIRED',
  };

  @override
  final Iterable<Type> types = const <Type>[ResultReviewStatusEnum];
  @override
  final String wireName = 'ResultReviewStatusEnum';

  @override
  Object serialize(
    Serializers serializers,
    ResultReviewStatusEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ResultReviewStatusEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ResultReviewStatusEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ResultReviewWinningSideEnumSerializer
    implements PrimitiveSerializer<ResultReviewWinningSideEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'A': 'A',
    'B': 'B',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'A': 'A',
    'B': 'B',
  };

  @override
  final Iterable<Type> types = const <Type>[ResultReviewWinningSideEnum];
  @override
  final String wireName = 'ResultReviewWinningSideEnum';

  @override
  Object serialize(
    Serializers serializers,
    ResultReviewWinningSideEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ResultReviewWinningSideEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ResultReviewWinningSideEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ResultReview extends ResultReview {
  @override
  final int confirmedEventSeq;
  @override
  final BuiltList<GameScore> gameScores;
  @override
  final String matchId;
  @override
  final int matchRevision;
  @override
  final String resultId;
  @override
  final int resultVersion;
  @override
  final ResultReviewStatusEnum status;
  @override
  final String submissionEventId;
  @override
  final int submissionResultVersion;
  @override
  final ResultReviewWinningSideEnum winningSide;
  @override
  final String winningTeamId;

  factory _$ResultReview([void Function(ResultReviewBuilder)? updates]) =>
      (ResultReviewBuilder()..update(updates))._build();

  _$ResultReview._({
    required this.confirmedEventSeq,
    required this.gameScores,
    required this.matchId,
    required this.matchRevision,
    required this.resultId,
    required this.resultVersion,
    required this.status,
    required this.submissionEventId,
    required this.submissionResultVersion,
    required this.winningSide,
    required this.winningTeamId,
  }) : super._();
  @override
  ResultReview rebuild(void Function(ResultReviewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResultReviewBuilder toBuilder() => ResultReviewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultReview &&
        confirmedEventSeq == other.confirmedEventSeq &&
        gameScores == other.gameScores &&
        matchId == other.matchId &&
        matchRevision == other.matchRevision &&
        resultId == other.resultId &&
        resultVersion == other.resultVersion &&
        status == other.status &&
        submissionEventId == other.submissionEventId &&
        submissionResultVersion == other.submissionResultVersion &&
        winningSide == other.winningSide &&
        winningTeamId == other.winningTeamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, confirmedEventSeq.hashCode);
    _$hash = $jc(_$hash, gameScores.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, matchRevision.hashCode);
    _$hash = $jc(_$hash, resultId.hashCode);
    _$hash = $jc(_$hash, resultVersion.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, submissionEventId.hashCode);
    _$hash = $jc(_$hash, submissionResultVersion.hashCode);
    _$hash = $jc(_$hash, winningSide.hashCode);
    _$hash = $jc(_$hash, winningTeamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultReview')
          ..add('confirmedEventSeq', confirmedEventSeq)
          ..add('gameScores', gameScores)
          ..add('matchId', matchId)
          ..add('matchRevision', matchRevision)
          ..add('resultId', resultId)
          ..add('resultVersion', resultVersion)
          ..add('status', status)
          ..add('submissionEventId', submissionEventId)
          ..add('submissionResultVersion', submissionResultVersion)
          ..add('winningSide', winningSide)
          ..add('winningTeamId', winningTeamId))
        .toString();
  }
}

class ResultReviewBuilder
    implements Builder<ResultReview, ResultReviewBuilder> {
  _$ResultReview? _$v;

  int? _confirmedEventSeq;
  int? get confirmedEventSeq => _$this._confirmedEventSeq;
  set confirmedEventSeq(int? confirmedEventSeq) =>
      _$this._confirmedEventSeq = confirmedEventSeq;

  ListBuilder<GameScore>? _gameScores;
  ListBuilder<GameScore> get gameScores =>
      _$this._gameScores ??= ListBuilder<GameScore>();
  set gameScores(ListBuilder<GameScore>? gameScores) =>
      _$this._gameScores = gameScores;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _matchRevision;
  int? get matchRevision => _$this._matchRevision;
  set matchRevision(int? matchRevision) =>
      _$this._matchRevision = matchRevision;

  String? _resultId;
  String? get resultId => _$this._resultId;
  set resultId(String? resultId) => _$this._resultId = resultId;

  int? _resultVersion;
  int? get resultVersion => _$this._resultVersion;
  set resultVersion(int? resultVersion) =>
      _$this._resultVersion = resultVersion;

  ResultReviewStatusEnum? _status;
  ResultReviewStatusEnum? get status => _$this._status;
  set status(ResultReviewStatusEnum? status) => _$this._status = status;

  String? _submissionEventId;
  String? get submissionEventId => _$this._submissionEventId;
  set submissionEventId(String? submissionEventId) =>
      _$this._submissionEventId = submissionEventId;

  int? _submissionResultVersion;
  int? get submissionResultVersion => _$this._submissionResultVersion;
  set submissionResultVersion(int? submissionResultVersion) =>
      _$this._submissionResultVersion = submissionResultVersion;

  ResultReviewWinningSideEnum? _winningSide;
  ResultReviewWinningSideEnum? get winningSide => _$this._winningSide;
  set winningSide(ResultReviewWinningSideEnum? winningSide) =>
      _$this._winningSide = winningSide;

  String? _winningTeamId;
  String? get winningTeamId => _$this._winningTeamId;
  set winningTeamId(String? winningTeamId) =>
      _$this._winningTeamId = winningTeamId;

  ResultReviewBuilder() {
    ResultReview._defaults(this);
  }

  ResultReviewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _confirmedEventSeq = $v.confirmedEventSeq;
      _gameScores = $v.gameScores.toBuilder();
      _matchId = $v.matchId;
      _matchRevision = $v.matchRevision;
      _resultId = $v.resultId;
      _resultVersion = $v.resultVersion;
      _status = $v.status;
      _submissionEventId = $v.submissionEventId;
      _submissionResultVersion = $v.submissionResultVersion;
      _winningSide = $v.winningSide;
      _winningTeamId = $v.winningTeamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultReview other) {
    _$v = other as _$ResultReview;
  }

  @override
  void update(void Function(ResultReviewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultReview build() => _build();

  _$ResultReview _build() {
    _$ResultReview _$result;
    try {
      _$result =
          _$v ??
          _$ResultReview._(
            confirmedEventSeq: BuiltValueNullFieldError.checkNotNull(
              confirmedEventSeq,
              r'ResultReview',
              'confirmedEventSeq',
            ),
            gameScores: gameScores.build(),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'ResultReview',
              'matchId',
            ),
            matchRevision: BuiltValueNullFieldError.checkNotNull(
              matchRevision,
              r'ResultReview',
              'matchRevision',
            ),
            resultId: BuiltValueNullFieldError.checkNotNull(
              resultId,
              r'ResultReview',
              'resultId',
            ),
            resultVersion: BuiltValueNullFieldError.checkNotNull(
              resultVersion,
              r'ResultReview',
              'resultVersion',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'ResultReview',
              'status',
            ),
            submissionEventId: BuiltValueNullFieldError.checkNotNull(
              submissionEventId,
              r'ResultReview',
              'submissionEventId',
            ),
            submissionResultVersion: BuiltValueNullFieldError.checkNotNull(
              submissionResultVersion,
              r'ResultReview',
              'submissionResultVersion',
            ),
            winningSide: BuiltValueNullFieldError.checkNotNull(
              winningSide,
              r'ResultReview',
              'winningSide',
            ),
            winningTeamId: BuiltValueNullFieldError.checkNotNull(
              winningTeamId,
              r'ResultReview',
              'winningTeamId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'gameScores';
        gameScores.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ResultReview',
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
