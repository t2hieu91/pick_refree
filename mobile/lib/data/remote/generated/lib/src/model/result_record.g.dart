// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_record.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const ResultRecordSource_Enum _$resultRecordSourceEnum_SUBMISSION =
    const ResultRecordSource_Enum._('SUBMISSION');
const ResultRecordSource_Enum _$resultRecordSourceEnum_CONFIRMATION =
    const ResultRecordSource_Enum._('CONFIRMATION');
const ResultRecordSource_Enum _$resultRecordSourceEnum_CORRECTION =
    const ResultRecordSource_Enum._('CORRECTION');

ResultRecordSource_Enum _$resultRecordSourceEnumValueOf(String name) {
  switch (name) {
    case 'SUBMISSION':
      return _$resultRecordSourceEnum_SUBMISSION;
    case 'CONFIRMATION':
      return _$resultRecordSourceEnum_CONFIRMATION;
    case 'CORRECTION':
      return _$resultRecordSourceEnum_CORRECTION;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<ResultRecordSource_Enum> _$resultRecordSourceEnumValues =
    BuiltSet<ResultRecordSource_Enum>(const <ResultRecordSource_Enum>[
      _$resultRecordSourceEnum_SUBMISSION,
      _$resultRecordSourceEnum_CONFIRMATION,
      _$resultRecordSourceEnum_CORRECTION,
    ]);

Serializer<ResultRecordSource_Enum> _$resultRecordSourceEnumSerializer =
    _$ResultRecordSource_EnumSerializer();

class _$ResultRecordSource_EnumSerializer
    implements PrimitiveSerializer<ResultRecordSource_Enum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SUBMISSION': 'SUBMISSION',
    'CONFIRMATION': 'CONFIRMATION',
    'CORRECTION': 'CORRECTION',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SUBMISSION': 'SUBMISSION',
    'CONFIRMATION': 'CONFIRMATION',
    'CORRECTION': 'CORRECTION',
  };

  @override
  final Iterable<Type> types = const <Type>[ResultRecordSource_Enum];
  @override
  final String wireName = 'ResultRecordSource_Enum';

  @override
  Object serialize(
    Serializers serializers,
    ResultRecordSource_Enum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  ResultRecordSource_Enum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => ResultRecordSource_Enum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$ResultRecord extends ResultRecord {
  @override
  final String? actorName;
  @override
  final String? evidenceSource;
  @override
  final BuiltList<GameScore> gameScores;
  @override
  final String id;
  @override
  final bool isCurrent;
  @override
  final String? reason;
  @override
  final DateTime? recordedAt;
  @override
  final int resultVersion;
  @override
  final ResultRecordSource_Enum source_;
  @override
  final String status;
  @override
  final String winningTeamId;

  factory _$ResultRecord([void Function(ResultRecordBuilder)? updates]) =>
      (ResultRecordBuilder()..update(updates))._build();

  _$ResultRecord._({
    this.actorName,
    this.evidenceSource,
    required this.gameScores,
    required this.id,
    required this.isCurrent,
    this.reason,
    this.recordedAt,
    required this.resultVersion,
    required this.source_,
    required this.status,
    required this.winningTeamId,
  }) : super._();
  @override
  ResultRecord rebuild(void Function(ResultRecordBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  ResultRecordBuilder toBuilder() => ResultRecordBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultRecord &&
        actorName == other.actorName &&
        evidenceSource == other.evidenceSource &&
        gameScores == other.gameScores &&
        id == other.id &&
        isCurrent == other.isCurrent &&
        reason == other.reason &&
        recordedAt == other.recordedAt &&
        resultVersion == other.resultVersion &&
        source_ == other.source_ &&
        status == other.status &&
        winningTeamId == other.winningTeamId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorName.hashCode);
    _$hash = $jc(_$hash, evidenceSource.hashCode);
    _$hash = $jc(_$hash, gameScores.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, isCurrent.hashCode);
    _$hash = $jc(_$hash, reason.hashCode);
    _$hash = $jc(_$hash, recordedAt.hashCode);
    _$hash = $jc(_$hash, resultVersion.hashCode);
    _$hash = $jc(_$hash, source_.hashCode);
    _$hash = $jc(_$hash, status.hashCode);
    _$hash = $jc(_$hash, winningTeamId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultRecord')
          ..add('actorName', actorName)
          ..add('evidenceSource', evidenceSource)
          ..add('gameScores', gameScores)
          ..add('id', id)
          ..add('isCurrent', isCurrent)
          ..add('reason', reason)
          ..add('recordedAt', recordedAt)
          ..add('resultVersion', resultVersion)
          ..add('source_', source_)
          ..add('status', status)
          ..add('winningTeamId', winningTeamId))
        .toString();
  }
}

class ResultRecordBuilder
    implements Builder<ResultRecord, ResultRecordBuilder> {
  _$ResultRecord? _$v;

  String? _actorName;
  String? get actorName => _$this._actorName;
  set actorName(String? actorName) => _$this._actorName = actorName;

  String? _evidenceSource;
  String? get evidenceSource => _$this._evidenceSource;
  set evidenceSource(String? evidenceSource) =>
      _$this._evidenceSource = evidenceSource;

  ListBuilder<GameScore>? _gameScores;
  ListBuilder<GameScore> get gameScores =>
      _$this._gameScores ??= ListBuilder<GameScore>();
  set gameScores(ListBuilder<GameScore>? gameScores) =>
      _$this._gameScores = gameScores;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  bool? _isCurrent;
  bool? get isCurrent => _$this._isCurrent;
  set isCurrent(bool? isCurrent) => _$this._isCurrent = isCurrent;

  String? _reason;
  String? get reason => _$this._reason;
  set reason(String? reason) => _$this._reason = reason;

  DateTime? _recordedAt;
  DateTime? get recordedAt => _$this._recordedAt;
  set recordedAt(DateTime? recordedAt) => _$this._recordedAt = recordedAt;

  int? _resultVersion;
  int? get resultVersion => _$this._resultVersion;
  set resultVersion(int? resultVersion) =>
      _$this._resultVersion = resultVersion;

  ResultRecordSource_Enum? _source_;
  ResultRecordSource_Enum? get source_ => _$this._source_;
  set source_(ResultRecordSource_Enum? source_) => _$this._source_ = source_;

  String? _status;
  String? get status => _$this._status;
  set status(String? status) => _$this._status = status;

  String? _winningTeamId;
  String? get winningTeamId => _$this._winningTeamId;
  set winningTeamId(String? winningTeamId) =>
      _$this._winningTeamId = winningTeamId;

  ResultRecordBuilder() {
    ResultRecord._defaults(this);
  }

  ResultRecordBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorName = $v.actorName;
      _evidenceSource = $v.evidenceSource;
      _gameScores = $v.gameScores.toBuilder();
      _id = $v.id;
      _isCurrent = $v.isCurrent;
      _reason = $v.reason;
      _recordedAt = $v.recordedAt;
      _resultVersion = $v.resultVersion;
      _source_ = $v.source_;
      _status = $v.status;
      _winningTeamId = $v.winningTeamId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultRecord other) {
    _$v = other as _$ResultRecord;
  }

  @override
  void update(void Function(ResultRecordBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultRecord build() => _build();

  _$ResultRecord _build() {
    _$ResultRecord _$result;
    try {
      _$result =
          _$v ??
          _$ResultRecord._(
            actorName: actorName,
            evidenceSource: evidenceSource,
            gameScores: gameScores.build(),
            id: BuiltValueNullFieldError.checkNotNull(
              id,
              r'ResultRecord',
              'id',
            ),
            isCurrent: BuiltValueNullFieldError.checkNotNull(
              isCurrent,
              r'ResultRecord',
              'isCurrent',
            ),
            reason: reason,
            recordedAt: recordedAt,
            resultVersion: BuiltValueNullFieldError.checkNotNull(
              resultVersion,
              r'ResultRecord',
              'resultVersion',
            ),
            source_: BuiltValueNullFieldError.checkNotNull(
              source_,
              r'ResultRecord',
              'source_',
            ),
            status: BuiltValueNullFieldError.checkNotNull(
              status,
              r'ResultRecord',
              'status',
            ),
            winningTeamId: BuiltValueNullFieldError.checkNotNull(
              winningTeamId,
              r'ResultRecord',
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
          r'ResultRecord',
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
