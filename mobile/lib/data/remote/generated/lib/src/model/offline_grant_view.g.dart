// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_grant_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OfflineGrantViewCapabilityEnum
_$offlineGrantViewCapabilityEnum_SETUP_ONLY =
    const OfflineGrantViewCapabilityEnum._('SETUP_ONLY');
const OfflineGrantViewCapabilityEnum
_$offlineGrantViewCapabilityEnum_EXECUTE_MATCH =
    const OfflineGrantViewCapabilityEnum._('EXECUTE_MATCH');

OfflineGrantViewCapabilityEnum _$offlineGrantViewCapabilityEnumValueOf(
  String name,
) {
  switch (name) {
    case 'SETUP_ONLY':
      return _$offlineGrantViewCapabilityEnum_SETUP_ONLY;
    case 'EXECUTE_MATCH':
      return _$offlineGrantViewCapabilityEnum_EXECUTE_MATCH;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OfflineGrantViewCapabilityEnum>
_$offlineGrantViewCapabilityEnumValues =
    BuiltSet<OfflineGrantViewCapabilityEnum>(
      const <OfflineGrantViewCapabilityEnum>[
        _$offlineGrantViewCapabilityEnum_SETUP_ONLY,
        _$offlineGrantViewCapabilityEnum_EXECUTE_MATCH,
      ],
    );

Serializer<OfflineGrantViewCapabilityEnum>
_$offlineGrantViewCapabilityEnumSerializer =
    _$OfflineGrantViewCapabilityEnumSerializer();

class _$OfflineGrantViewCapabilityEnumSerializer
    implements PrimitiveSerializer<OfflineGrantViewCapabilityEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{
    'SETUP_ONLY': 'SETUP_ONLY',
    'EXECUTE_MATCH': 'EXECUTE_MATCH',
  };
  static const Map<Object, String> _fromWire = const <Object, String>{
    'SETUP_ONLY': 'SETUP_ONLY',
    'EXECUTE_MATCH': 'EXECUTE_MATCH',
  };

  @override
  final Iterable<Type> types = const <Type>[OfflineGrantViewCapabilityEnum];
  @override
  final String wireName = 'OfflineGrantViewCapabilityEnum';

  @override
  Object serialize(
    Serializers serializers,
    OfflineGrantViewCapabilityEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OfflineGrantViewCapabilityEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OfflineGrantViewCapabilityEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OfflineGrantView extends OfflineGrantView {
  @override
  final String actorId;
  @override
  final OfflineGrantViewCapabilityEnum capability;
  @override
  final String? courtId;
  @override
  final String deviceId;
  @override
  final DateTime expiresAt;
  @override
  final String id;
  @override
  final DateTime issuedAt;
  @override
  final String manifestId;
  @override
  final int manifestRevision;
  @override
  final String matchId;
  @override
  final String recoveryGeneration;
  @override
  final DateTime? revokedAt;
  @override
  final int writerEpoch;

  factory _$OfflineGrantView([
    void Function(OfflineGrantViewBuilder)? updates,
  ]) => (OfflineGrantViewBuilder()..update(updates))._build();

  _$OfflineGrantView._({
    required this.actorId,
    required this.capability,
    this.courtId,
    required this.deviceId,
    required this.expiresAt,
    required this.id,
    required this.issuedAt,
    required this.manifestId,
    required this.manifestRevision,
    required this.matchId,
    required this.recoveryGeneration,
    this.revokedAt,
    required this.writerEpoch,
  }) : super._();
  @override
  OfflineGrantView rebuild(void Function(OfflineGrantViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OfflineGrantViewBuilder toBuilder() =>
      OfflineGrantViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OfflineGrantView &&
        actorId == other.actorId &&
        capability == other.capability &&
        courtId == other.courtId &&
        deviceId == other.deviceId &&
        expiresAt == other.expiresAt &&
        id == other.id &&
        issuedAt == other.issuedAt &&
        manifestId == other.manifestId &&
        manifestRevision == other.manifestRevision &&
        matchId == other.matchId &&
        recoveryGeneration == other.recoveryGeneration &&
        revokedAt == other.revokedAt &&
        writerEpoch == other.writerEpoch;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, actorId.hashCode);
    _$hash = $jc(_$hash, capability.hashCode);
    _$hash = $jc(_$hash, courtId.hashCode);
    _$hash = $jc(_$hash, deviceId.hashCode);
    _$hash = $jc(_$hash, expiresAt.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, issuedAt.hashCode);
    _$hash = $jc(_$hash, manifestId.hashCode);
    _$hash = $jc(_$hash, manifestRevision.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, recoveryGeneration.hashCode);
    _$hash = $jc(_$hash, revokedAt.hashCode);
    _$hash = $jc(_$hash, writerEpoch.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OfflineGrantView')
          ..add('actorId', actorId)
          ..add('capability', capability)
          ..add('courtId', courtId)
          ..add('deviceId', deviceId)
          ..add('expiresAt', expiresAt)
          ..add('id', id)
          ..add('issuedAt', issuedAt)
          ..add('manifestId', manifestId)
          ..add('manifestRevision', manifestRevision)
          ..add('matchId', matchId)
          ..add('recoveryGeneration', recoveryGeneration)
          ..add('revokedAt', revokedAt)
          ..add('writerEpoch', writerEpoch))
        .toString();
  }
}

class OfflineGrantViewBuilder
    implements Builder<OfflineGrantView, OfflineGrantViewBuilder> {
  _$OfflineGrantView? _$v;

  String? _actorId;
  String? get actorId => _$this._actorId;
  set actorId(String? actorId) => _$this._actorId = actorId;

  OfflineGrantViewCapabilityEnum? _capability;
  OfflineGrantViewCapabilityEnum? get capability => _$this._capability;
  set capability(OfflineGrantViewCapabilityEnum? capability) =>
      _$this._capability = capability;

  String? _courtId;
  String? get courtId => _$this._courtId;
  set courtId(String? courtId) => _$this._courtId = courtId;

  String? _deviceId;
  String? get deviceId => _$this._deviceId;
  set deviceId(String? deviceId) => _$this._deviceId = deviceId;

  DateTime? _expiresAt;
  DateTime? get expiresAt => _$this._expiresAt;
  set expiresAt(DateTime? expiresAt) => _$this._expiresAt = expiresAt;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  DateTime? _issuedAt;
  DateTime? get issuedAt => _$this._issuedAt;
  set issuedAt(DateTime? issuedAt) => _$this._issuedAt = issuedAt;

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

  DateTime? _revokedAt;
  DateTime? get revokedAt => _$this._revokedAt;
  set revokedAt(DateTime? revokedAt) => _$this._revokedAt = revokedAt;

  int? _writerEpoch;
  int? get writerEpoch => _$this._writerEpoch;
  set writerEpoch(int? writerEpoch) => _$this._writerEpoch = writerEpoch;

  OfflineGrantViewBuilder() {
    OfflineGrantView._defaults(this);
  }

  OfflineGrantViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _actorId = $v.actorId;
      _capability = $v.capability;
      _courtId = $v.courtId;
      _deviceId = $v.deviceId;
      _expiresAt = $v.expiresAt;
      _id = $v.id;
      _issuedAt = $v.issuedAt;
      _manifestId = $v.manifestId;
      _manifestRevision = $v.manifestRevision;
      _matchId = $v.matchId;
      _recoveryGeneration = $v.recoveryGeneration;
      _revokedAt = $v.revokedAt;
      _writerEpoch = $v.writerEpoch;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OfflineGrantView other) {
    _$v = other as _$OfflineGrantView;
  }

  @override
  void update(void Function(OfflineGrantViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OfflineGrantView build() => _build();

  _$OfflineGrantView _build() {
    final _$result =
        _$v ??
        _$OfflineGrantView._(
          actorId: BuiltValueNullFieldError.checkNotNull(
            actorId,
            r'OfflineGrantView',
            'actorId',
          ),
          capability: BuiltValueNullFieldError.checkNotNull(
            capability,
            r'OfflineGrantView',
            'capability',
          ),
          courtId: courtId,
          deviceId: BuiltValueNullFieldError.checkNotNull(
            deviceId,
            r'OfflineGrantView',
            'deviceId',
          ),
          expiresAt: BuiltValueNullFieldError.checkNotNull(
            expiresAt,
            r'OfflineGrantView',
            'expiresAt',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'OfflineGrantView',
            'id',
          ),
          issuedAt: BuiltValueNullFieldError.checkNotNull(
            issuedAt,
            r'OfflineGrantView',
            'issuedAt',
          ),
          manifestId: BuiltValueNullFieldError.checkNotNull(
            manifestId,
            r'OfflineGrantView',
            'manifestId',
          ),
          manifestRevision: BuiltValueNullFieldError.checkNotNull(
            manifestRevision,
            r'OfflineGrantView',
            'manifestRevision',
          ),
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'OfflineGrantView',
            'matchId',
          ),
          recoveryGeneration: BuiltValueNullFieldError.checkNotNull(
            recoveryGeneration,
            r'OfflineGrantView',
            'recoveryGeneration',
          ),
          revokedAt: revokedAt,
          writerEpoch: BuiltValueNullFieldError.checkNotNull(
            writerEpoch,
            r'OfflineGrantView',
            'writerEpoch',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
