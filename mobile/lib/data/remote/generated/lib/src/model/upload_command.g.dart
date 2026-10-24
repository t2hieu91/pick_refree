// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_command.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UploadCommandContractVersionEnum _$uploadCommandContractVersionEnum_n1 =
    const UploadCommandContractVersionEnum._('n1');

UploadCommandContractVersionEnum _$uploadCommandContractVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$uploadCommandContractVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UploadCommandContractVersionEnum>
_$uploadCommandContractVersionEnumValues =
    BuiltSet<UploadCommandContractVersionEnum>(
      const <UploadCommandContractVersionEnum>[
        _$uploadCommandContractVersionEnum_n1,
      ],
    );

Serializer<UploadCommandContractVersionEnum>
_$uploadCommandContractVersionEnumSerializer =
    _$UploadCommandContractVersionEnumSerializer();

class _$UploadCommandContractVersionEnumSerializer
    implements PrimitiveSerializer<UploadCommandContractVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[UploadCommandContractVersionEnum];
  @override
  final String wireName = 'UploadCommandContractVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    UploadCommandContractVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UploadCommandContractVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UploadCommandContractVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UploadCommand extends UploadCommand {
  @override
  final int anchorEventSeq;
  @override
  final String anchorReceiptOrSnapshotId;
  @override
  final int baseMatchRevision;
  @override
  final BuiltList<CandidatesInner> candidates;
  @override
  final UploadCommandContractVersionEnum contractVersion;
  @override
  final String deviceId;
  @override
  final String grantId;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final String recoveryGeneration;
  @override
  final String requestId;
  @override
  final int writerEpoch;

  factory _$UploadCommand([void Function(UploadCommandBuilder)? updates]) =>
      (UploadCommandBuilder()..update(updates))._build();

  _$UploadCommand._({
    required this.anchorEventSeq,
    required this.anchorReceiptOrSnapshotId,
    required this.baseMatchRevision,
    required this.candidates,
    required this.contractVersion,
    required this.deviceId,
    required this.grantId,
    required this.manifestId,
    required this.manifestRevision,
    required this.matchId,
    required this.recoveryGeneration,
    required this.requestId,
    required this.writerEpoch,
  }) : super._();
  @override
  UploadCommand rebuild(void Function(UploadCommandBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UploadCommandBuilder toBuilder() => UploadCommandBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UploadCommand &&
        anchorEventSeq == other.anchorEventSeq &&
        anchorReceiptOrSnapshotId == other.anchorReceiptOrSnapshotId &&
        baseMatchRevision == other.baseMatchRevision &&
        candidates == other.candidates &&
        contractVersion == other.contractVersion &&
        deviceId == other.deviceId &&
        grantId == other.grantId &&
        manifestId == other.manifestId &&
        manifestRevision == other.manifestRevision &&
        matchId == other.matchId &&
        recoveryGeneration == other.recoveryGeneration &&
        requestId == other.requestId &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, anchorEventSeq.hashCode);
    _$hash = $jc(_$hash, anchorReceiptOrSnapshotId.hashCode);
    _$hash = $jc(_$hash, baseMatchRevision.hashCode);
    _$hash = $jc(_$hash, candidates.hashCode);
    _$hash = $jc(_$hash, contractVersion.hashCode);
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, grantId.hashCode);
    _$hash = $jc(_$hash, manifestId.hashCode);
    _$hash = $jc(_$hash, manifestRevision.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, requestId.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UploadCommand')
          ..add('anchorEventSeq', anchorEventSeq)
          ..add('anchorReceiptOrSnapshotId', anchorReceiptOrSnapshotId)
          ..add('baseMatchRevision', baseMatchRevision)
          ..add('candidates', candidates)
          ..add('contractVersion', contractVersion)
          ..add('deviceId', deviceId)
          ..add('grantId', grantId)
          ..add('manifestId', manifestId)
          ..add('manifestRevision', manifestRevision)
          ..add('matchId', matchId)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('requestId', requestId)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class UploadCommandBuilder
    implements Builder<UploadCommand, UploadCommandBuilder> {
  _$UploadCommand? _$v;

  int? _anchorEventSeq;
  int? get anchorEventSeq => _$this._anchorEventSeq;
  set anchorEventSeq(int? anchorEventSeq) =>
      _$this._anchorEventSeq = anchorEventSeq;

  String? _anchorReceiptOrSnapshotId;
  String? get anchorReceiptOrSnapshotId => _$this._anchorReceiptOrSnapshotId;
  set anchorReceiptOrSnapshotId(String? anchorReceiptOrSnapshotId) =>
      _$this._anchorReceiptOrSnapshotId = anchorReceiptOrSnapshotId;

  int? _baseMatchRevision;
  int? get baseMatchRevision => _$this._baseMatchRevision;
  set baseMatchRevision(int? baseMatchRevision) =>
      _$this._baseMatchRevision = baseMatchRevision;

  ListBuilder<CandidatesInner>? _candidates;
  ListBuilder<CandidatesInner> get candidates =>
      _$this._candidates ??= ListBuilder<CandidatesInner>();
  set candidates(ListBuilder<CandidatesInner>? candidates) =>
      _$this._candidates = candidates;

  UploadCommandContractVersionEnum? _contractVersion;
  UploadCommandContractVersionEnum? get contractVersion =>
      _$this._contractVersion;
  set contractVersion(UploadCommandContractVersionEnum? contractVersion) =>
      _$this._contractVersion = contractVersion;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  String? _grantId;
  String? get grantId => _$this._grantId;
  set grantId(String? grantId) => _$this._grantId = grantId;

  String? _manifestId;
  String? get manifestId => _$this._manifestId;
  set manifestId(String? manifestId) => _$this._manifestId = manifestId;

  int? _manifestRevision;
  int? get manifestRevision => _$this._manifestRevision;
  set manifestRevision(int? manifestRevision) =>
      _$this._manifestRevision = manifestRevision;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  String? _recoveryGeneration;
  String? get recoveryGeneration => _$this._recoveryGeneration;
  set recoveryGeneration(String? recoveryGeneration) =>
      _$this._recoveryGeneration = recoveryGeneration;

  String? _requestId;
  String? get requestId => _$this._requestId;
  set requestId(String? requestId) => _$this._requestId = requestId;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  UploadCommandBuilder() {
    UploadCommand._defaults(this);
  }

  UploadCommandBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _anchorEventSeq = $v.anchorEventSeq;
      _anchorReceiptOrSnapshotId = $v.anchorReceiptOrSnapshotId;
      _baseMatchRevision = $v.baseMatchRevision;
      _candidates = $v.candidates.toBuilder();
      _contractVersion = $v.contractVersion;
      _deviceId = $v.deviceId;
      _grantId = $v.grantId;
      _manifestId = $v.manifestId;
      _manifestRevision = $v.manifestRevision;
      _matchId = $v.matchId;
      _recoveryGeneration = $v.recoveryGeneration;
      _requestId = $v.requestId;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UploadCommand other) {
    _$v = other as _$UploadCommand;
  }

  @override
  void update(void Function(UploadCommandBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UploadCommand build() => _build();

  _$UploadCommand _build() {
    _$UploadCommand _$result;
    try {
      _$result =
          _$v ??
          _$UploadCommand._(
            anchorEventSeq: BuiltValueNullFieldError.checkNotNull(
              anchorEventSeq,
              r'UploadCommand',
              'anchorEventSeq',
            ),
            anchorReceiptOrSnapshotId: BuiltValueNullFieldError.checkNotNull(
              anchorReceiptOrSnapshotId,
              r'UploadCommand',
              'anchorReceiptOrSnapshotId',
            ),
            baseMatchRevision: BuiltValueNullFieldError.checkNotNull(
              baseMatchRevision,
              r'UploadCommand',
              'baseMatchRevision',
            ),
            candidates: candidates.build(),
            contractVersion: BuiltValueNullFieldError.checkNotNull(
              contractVersion,
              r'UploadCommand',
              'contractVersion',
            ),
            deviceId: BuiltValueNullFieldError.checkNotNull(
              deviceId,
              r'UploadCommand',
              'deviceId',
            ),
            grantId: BuiltValueNullFieldError.checkNotNull(
              grantId,
              r'UploadCommand',
              'grantId',
            ),
            manifestId: BuiltValueNullFieldError.checkNotNull(
              manifestId,
              r'UploadCommand',
              'manifestId',
            ),
            manifestRevision: BuiltValueNullFieldError.checkNotNull(
              manifestRevision,
              r'UploadCommand',
              'manifestRevision',
            ),
            matchId: BuiltValueNullFieldError.checkNotNull(
              matchId,
              r'UploadCommand',
              'matchId',
            ),
            recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
              recoveryGeneration,
              r'UploadCommand',
              'recoveryGeneration',
            ),
            requestId: BuiltValueNullFieldError.checkNotNull(
              requestId,
              r'UploadCommand',
              'requestId',
            ),
            writerEpoch: BuiltValueNullFieldError.checkNotNull(
              writerEpoch,
              r'UploadCommand',
              'writerEpoch',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'candidates';
        candidates.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UploadCommand',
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
