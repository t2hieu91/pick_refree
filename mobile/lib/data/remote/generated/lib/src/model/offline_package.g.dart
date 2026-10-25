// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'offline_package.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const OfflinePackageContractVersionEnum _$offlinePackageContractVersionEnum_n1 =
    const OfflinePackageContractVersionEnum._('n1');

OfflinePackageContractVersionEnum _$offlinePackageContractVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$offlinePackageContractVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OfflinePackageContractVersionEnum>
_$offlinePackageContractVersionEnumValues =
    BuiltSet<OfflinePackageContractVersionEnum>(
      const <OfflinePackageContractVersionEnum>[
        _$offlinePackageContractVersionEnum_n1,
      ],
    );

const OfflinePackageStateVersionEnum _$offlinePackageStateVersionEnum_n2 =
    const OfflinePackageStateVersionEnum._('n2');

OfflinePackageStateVersionEnum _$offlinePackageStateVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n2':
      return _$offlinePackageStateVersionEnum_n2;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<OfflinePackageStateVersionEnum>
_$offlinePackageStateVersionEnumValues =
    BuiltSet<OfflinePackageStateVersionEnum>(
      const <OfflinePackageStateVersionEnum>[
        _$offlinePackageStateVersionEnum_n2,
      ],
    );

Serializer<OfflinePackageContractVersionEnum>
_$offlinePackageContractVersionEnumSerializer =
    _$OfflinePackageContractVersionEnumSerializer();
Serializer<OfflinePackageStateVersionEnum>
_$offlinePackageStateVersionEnumSerializer =
    _$OfflinePackageStateVersionEnumSerializer();

class _$OfflinePackageContractVersionEnumSerializer
    implements PrimitiveSerializer<OfflinePackageContractVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[OfflinePackageContractVersionEnum];
  @override
  final String wireName = 'OfflinePackageContractVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    OfflinePackageContractVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OfflinePackageContractVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OfflinePackageContractVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OfflinePackageStateVersionEnumSerializer
    implements PrimitiveSerializer<OfflinePackageStateVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n2': '2'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '2': 'n2',
  };

  @override
  final Iterable<Type> types = const <Type>[OfflinePackageStateVersionEnum];
  @override
  final String wireName = 'OfflinePackageStateVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    OfflinePackageStateVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  OfflinePackageStateVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => OfflinePackageStateVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$OfflinePackage extends OfflinePackage {
  @override
  final OfflinePackageContractVersionEnum? contractVersion;
  @override
  final BuiltMap<String, JsonObject?>? fullState;
  @override
  final OfflineGrantView grant;
  @override
  final ExecutionHead head;
  @override
  final BuiltMap<String, JsonObject?> manifest;
  @override
  final bool setupRequired;
  @override
  final String snapshotId;
  @override
  final OfflinePackageStateVersionEnum? stateVersion;

  factory _$OfflinePackage([void Function(OfflinePackageBuilder)? updates]) =>
      (OfflinePackageBuilder()..update(updates))._build();

  _$OfflinePackage._({
    this.contractVersion,
    this.fullState,
    required this.grant,
    required this.head,
    required this.manifest,
    required this.setupRequired,
    required this.snapshotId,
    this.stateVersion,
  }) : super._();
  @override
  OfflinePackage rebuild(void Function(OfflinePackageBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  OfflinePackageBuilder toBuilder() => OfflinePackageBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is OfflinePackage &&
        contractVersion == other.contractVersion &&
        fullState == other.fullState &&
        grant == other.grant &&
        head == other.head &&
        manifest == other.manifest &&
        setupRequired == other.setupRequired &&
        snapshotId == other.snapshotId &&
        stateVersion == other.stateVersion;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, contractVersion.hashCode);
    _$hash = $jc(_$hash, fullState.hashCode);
    _$hash = $jc(_$hash, grant.hashCode);
    _$hash = $jc(_$hash, head.hashCode);
    _$hash = $jc(_$hash, manifest.hashCode);
    _$hash = $jc(_$hash, setupRequired.hashCode);
    _$hash = $jc(_$hash, snapshotId.hashCode);
    _$hash = $jc(_$hash, stateVersion.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'OfflinePackage')
          ..add('contractVersion', contractVersion)
          ..add('fullState', fullState)
          ..add('grant', grant)
          ..add('head', head)
          ..add('manifest', manifest)
          ..add('setupRequired', setupRequired)
          ..add('snapshotId', snapshotId)
          ..add('stateVersion', stateVersion))
        .toString();
  }
}

class OfflinePackageBuilder
    implements Builder<OfflinePackage, OfflinePackageBuilder> {
  _$OfflinePackage? _$v;

  OfflinePackageContractVersionEnum? _contractVersion;
  OfflinePackageContractVersionEnum? get contractVersion =>
      _$this._contractVersion;
  set contractVersion(OfflinePackageContractVersionEnum? contractVersion) =>
      _$this._contractVersion = contractVersion;

  MapBuilder<String, JsonObject?>? _fullState;
  MapBuilder<String, JsonObject?> get fullState =>
      _$this._fullState ??= MapBuilder<String, JsonObject?>();
  set fullState(MapBuilder<String, JsonObject?>? fullState) =>
      _$this._fullState = fullState;

  OfflineGrantViewBuilder? _grant;
  OfflineGrantViewBuilder get grant =>
      _$this._grant ??= OfflineGrantViewBuilder();
  set grant(OfflineGrantViewBuilder? grant) => _$this._grant = grant;

  ExecutionHeadBuilder? _head;
  ExecutionHeadBuilder get head => _$this._head ??= ExecutionHeadBuilder();
  set head(ExecutionHeadBuilder? head) => _$this._head = head;

  MapBuilder<String, JsonObject?>? _manifest;
  MapBuilder<String, JsonObject?> get manifest =>
      _$this._manifest ??= MapBuilder<String, JsonObject?>();
  set manifest(MapBuilder<String, JsonObject?>? manifest) =>
      _$this._manifest = manifest;

  bool? _setupRequired;
  bool? get setupRequired => _$this._setupRequired;
  set setupRequired(bool? setupRequired) =>
      _$this._setupRequired = setupRequired;

  String? _snapshotId;
  String? get snapshotId => _$this._snapshotId;
  set snapshotId(String? snapshotId) => _$this._snapshotId = snapshotId;

  OfflinePackageStateVersionEnum? _stateVersion;
  OfflinePackageStateVersionEnum? get stateVersion => _$this._stateVersion;
  set stateVersion(OfflinePackageStateVersionEnum? stateVersion) =>
      _$this._stateVersion = stateVersion;

  OfflinePackageBuilder() {
    OfflinePackage._defaults(this);
  }

  OfflinePackageBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _contractVersion = $v.contractVersion;
      _fullState = $v.fullState?.toBuilder();
      _grant = $v.grant.toBuilder();
      _head = $v.head.toBuilder();
      _manifest = $v.manifest.toBuilder();
      _setupRequired = $v.setupRequired;
      _snapshotId = $v.snapshotId;
      _stateVersion = $v.stateVersion;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(OfflinePackage other) {
    _$v = other as _$OfflinePackage;
  }

  @override
  void update(void Function(OfflinePackageBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  OfflinePackage build() => _build();

  _$OfflinePackage _build() {
    _$OfflinePackage _$result;
    try {
      _$result =
          _$v ??
          _$OfflinePackage._(
            contractVersion: contractVersion,
            fullState: _fullState?.build(),
            grant: grant.build(),
            head: head.build(),
            manifest: manifest.build(),
            setupRequired: BuiltValueNullFieldError.checkNotNull(
              setupRequired,
              r'OfflinePackage',
              'setupRequired',
            ),
            snapshotId: BuiltValueNullFieldError.checkNotNull(
              snapshotId,
              r'OfflinePackage',
              'snapshotId',
            ),
            stateVersion: stateVersion,
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'fullState';
        _fullState?.build();
        _$failedField = 'grant';
        grant.build();
        _$failedField = 'head';
        head.build();
        _$failedField = 'manifest';
        manifest.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'OfflinePackage',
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
