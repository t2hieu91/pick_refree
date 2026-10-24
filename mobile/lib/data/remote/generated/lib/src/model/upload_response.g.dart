// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload_response.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

const UploadResponseContractVersionEnum _$uploadResponseContractVersionEnum_n1 =
    const UploadResponseContractVersionEnum._('n1');

UploadResponseContractVersionEnum _$uploadResponseContractVersionEnumValueOf(
  String name,
) {
  switch (name) {
    case 'n1':
      return _$uploadResponseContractVersionEnum_n1;
    default:
      throw ArgumentError(name);
  }
}

final BuiltSet<UploadResponseContractVersionEnum>
_$uploadResponseContractVersionEnumValues =
    BuiltSet<UploadResponseContractVersionEnum>(
      const <UploadResponseContractVersionEnum>[
        _$uploadResponseContractVersionEnum_n1,
      ],
    );

Serializer<UploadResponseContractVersionEnum>
_$uploadResponseContractVersionEnumSerializer =
    _$UploadResponseContractVersionEnumSerializer();

class _$UploadResponseContractVersionEnumSerializer
    implements PrimitiveSerializer<UploadResponseContractVersionEnum> {
  static const Map<String, Object> _toWire = const <String, Object>{'n1': '1'};
  static const Map<Object, String> _fromWire = const <Object, String>{
    '1': 'n1',
  };

  @override
  final Iterable<Type> types = const <Type>[UploadResponseContractVersionEnum];
  @override
  final String wireName = 'UploadResponseContractVersionEnum';

  @override
  Object serialize(
    Serializers serializers,
    UploadResponseContractVersionEnum object, {
    FullType specifiedType = FullType.unspecified,
  }) => _toWire[object.name] ?? object.name;

  @override
  UploadResponseContractVersionEnum deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) => UploadResponseContractVersionEnum.valueOf(
    _fromWire[serialized] ?? (serialized is String ? serialized : ''),
  );
}

class _$UploadResponse extends UploadResponse {
  @override
  final BuiltList<AcceptedReceipt> acceptedReceipts;
  @override
  final UploadResponseContractVersionEnum contractVersion;
  @override
  final ExecutionHead? currentHead;
  @override
  final ApiError? error;
  @override
  final ProcessingStatus processingStatus;

  factory _$UploadResponse([void Function(UploadResponseBuilder)? updates]) =>
      (UploadResponseBuilder()..update(updates))._build();

  _$UploadResponse._({
    required this.acceptedReceipts,
    required this.contractVersion,
    this.currentHead,
    this.error,
    required this.processingStatus,
  }) : super._();
  @override
  UploadResponse rebuild(void Function(UploadResponseBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  UploadResponseBuilder toBuilder() => UploadResponseBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is UploadResponse &&
        acceptedReceipts == other.acceptedReceipts &&
        contractVersion == other.contractVersion &&
        currentHead == other.currentHead &&
        error == other.error &&
        processingStatus == other.processingStatus;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, acceptedReceipts.hashCode);
    _$hash = $jc(_$hash, contractVersion.hashCode);
    _$hash = $jc(_$hash, currentHead.hashCode);
    _$hash = $jc(_$hash, error.hashCode);
    _$hash = $jc(_$hash, processingStatus.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'UploadResponse')
          ..add('acceptedReceipts', acceptedReceipts)
          ..add('contractVersion', contractVersion)
          ..add('currentHead', currentHead)
          ..add('error', error)
          ..add('processingStatus', processingStatus))
        .toString();
  }
}

class UploadResponseBuilder
    implements Builder<UploadResponse, UploadResponseBuilder> {
  _$UploadResponse? _$v;

  ListBuilder<AcceptedReceipt>? _acceptedReceipts;
  ListBuilder<AcceptedReceipt> get acceptedReceipts =>
      _$this._acceptedReceipts ??= ListBuilder<AcceptedReceipt>();
  set acceptedReceipts(ListBuilder<AcceptedReceipt>? acceptedReceipts) =>
      _$this._acceptedReceipts = acceptedReceipts;

  UploadResponseContractVersionEnum? _contractVersion;
  UploadResponseContractVersionEnum? get contractVersion =>
      _$this._contractVersion;
  set contractVersion(UploadResponseContractVersionEnum? contractVersion) =>
      _$this._contractVersion = contractVersion;

  ExecutionHeadBuilder? _currentHead;
  ExecutionHeadBuilder get currentHead =>
      _$this._currentHead ??= ExecutionHeadBuilder();
  set currentHead(ExecutionHeadBuilder? currentHead) =>
      _$this._currentHead = currentHead;

  ApiErrorBuilder? _error;
  ApiErrorBuilder get error => _$this._error ??= ApiErrorBuilder();
  set error(ApiErrorBuilder? error) => _$this._error = error;

  ProcessingStatus? _processingStatus;
  ProcessingStatus? get processingStatus => _$this._processingStatus;
  set processingStatus(ProcessingStatus? processingStatus) =>
      _$this._processingStatus = processingStatus;

  UploadResponseBuilder() {
    UploadResponse._defaults(this);
  }

  UploadResponseBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _acceptedReceipts = $v.acceptedReceipts.toBuilder();
      _contractVersion = $v.contractVersion;
      _currentHead = $v.currentHead?.toBuilder();
      _error = $v.error?.toBuilder();
      _processingStatus = $v.processingStatus;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(UploadResponse other) {
    _$v = other as _$UploadResponse;
  }

  @override
  void update(void Function(UploadResponseBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  UploadResponse build() => _build();

  _$UploadResponse _build() {
    _$UploadResponse _$result;
    try {
      _$result =
          _$v ??
          _$UploadResponse._(
            acceptedReceipts: acceptedReceipts.build(),
            contractVersion: BuiltValueNullFieldError.checkNotNull(
              contractVersion,
              r'UploadResponse',
              'contractVersion',
            ),
            currentHead: _currentHead?.build(),
            error: _error?.build(),
            processingStatus: BuiltValueNullFieldError.checkNotNull(
              processingStatus,
              r'UploadResponse',
              'processingStatus',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'acceptedReceipts';
        acceptedReceipts.build();

        _$failedField = 'currentHead';
        _currentHead?.build();
        _$failedField = 'error';
        _error?.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'UploadResponse',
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
