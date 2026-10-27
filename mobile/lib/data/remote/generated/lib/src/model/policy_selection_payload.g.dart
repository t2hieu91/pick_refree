// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'policy_selection_payload.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PolicySelectionPayload extends PolicySelectionPayload {
  @override
  final BuiltList<String> inputIds;
  @override
  final String policyId;

  factory _$PolicySelectionPayload([
    void Function(PolicySelectionPayloadBuilder)? updates,
  ]) => (PolicySelectionPayloadBuilder()..update(updates))._build();

  _$PolicySelectionPayload._({required this.inputIds, required this.policyId})
    : super._();
  @override
  PolicySelectionPayload rebuild(
    void Function(PolicySelectionPayloadBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  PolicySelectionPayloadBuilder toBuilder() =>
      PolicySelectionPayloadBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PolicySelectionPayload &&
        inputIds == other.inputIds &&
        policyId == other.policyId;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, inputIds.hashCode);
    _$hash = $jc(_$hash, policyId.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PolicySelectionPayload')
          ..add('inputIds', inputIds)
          ..add('policyId', policyId))
        .toString();
  }
}

class PolicySelectionPayloadBuilder
    implements Builder<PolicySelectionPayload, PolicySelectionPayloadBuilder> {
  _$PolicySelectionPayload? _$v;

  ListBuilder<String>? _inputIds;
  ListBuilder<String> get inputIds =>
      _$this._inputIds ??= ListBuilder<String>();
  set inputIds(ListBuilder<String>? inputIds) => _$this._inputIds = inputIds;

  String? _policyId;
  String? get policyId => _$this._policyId;
  set policyId(String? policyId) => _$this._policyId = policyId;

  PolicySelectionPayloadBuilder() {
    PolicySelectionPayload._defaults(this);
  }

  PolicySelectionPayloadBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _inputIds = $v.inputIds.toBuilder();
      _policyId = $v.policyId;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PolicySelectionPayload other) {
    _$v = other as _$PolicySelectionPayload;
  }

  @override
  void update(void Function(PolicySelectionPayloadBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PolicySelectionPayload build() => _build();

  _$PolicySelectionPayload _build() {
    _$PolicySelectionPayload _$result;
    try {
      _$result =
          _$v ??
          _$PolicySelectionPayload._(
            inputIds: inputIds.build(),
            policyId: BuiltValueNullFieldError.checkNotNull(
              policyId,
              r'PolicySelectionPayload',
              'policyId',
            ),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'inputIds';
        inputIds.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'PolicySelectionPayload',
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
