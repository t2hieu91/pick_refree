// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'result_impact_context.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$ResultImpactContext extends ResultImpactContext {
  @override
  final BuiltMap<String, JsonObject?> frozenInput;
  @override
  final BuiltMap<String, JsonObject?> fullState;
  @override
  final ExecutionHead preparedHead;

  factory _$ResultImpactContext([
    void Function(ResultImpactContextBuilder)? updates,
  ]) => (ResultImpactContextBuilder()..update(updates))._build();

  _$ResultImpactContext._({
    required this.frozenInput,
    required this.fullState,
    required this.preparedHead,
  }) : super._();
  @override
  ResultImpactContext rebuild(
    void Function(ResultImpactContextBuilder) updates,
  ) => (toBuilder()..update(updates)).build();

  @override
  ResultImpactContextBuilder toBuilder() =>
      ResultImpactContextBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is ResultImpactContext &&
        frozenInput == other.frozenInput &&
        fullState == other.fullState &&
        preparedHead == other.preparedHead;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, frozenInput.hashCode);
    _$hash = $jc(_$hash, fullState.hashCode);
    _$hash = $jc(_$hash, preparedHead.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'ResultImpactContext')
          ..add('frozenInput', frozenInput)
          ..add('fullState', fullState)
          ..add('preparedHead', preparedHead))
        .toString();
  }
}

class ResultImpactContextBuilder
    implements Builder<ResultImpactContext, ResultImpactContextBuilder> {
  _$ResultImpactContext? _$v;

  MapBuilder<String, JsonObject?>? _frozenInput;
  MapBuilder<String, JsonObject?> get frozenInput =>
      _$this._frozenInput ??= MapBuilder<String, JsonObject?>();
  set frozenInput(MapBuilder<String, JsonObject?>? frozenInput) =>
      _$this._frozenInput = frozenInput;

  MapBuilder<String, JsonObject?>? _fullState;
  MapBuilder<String, JsonObject?> get fullState =>
      _$this._fullState ??= MapBuilder<String, JsonObject?>();
  set fullState(MapBuilder<String, JsonObject?>? fullState) =>
      _$this._fullState = fullState;

  ExecutionHeadBuilder? _preparedHead;
  ExecutionHeadBuilder get preparedHead =>
      _$this._preparedHead ??= ExecutionHeadBuilder();
  set preparedHead(ExecutionHeadBuilder? preparedHead) =>
      _$this._preparedHead = preparedHead;

  ResultImpactContextBuilder() {
    ResultImpactContext._defaults(this);
  }

  ResultImpactContextBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _frozenInput = $v.frozenInput.toBuilder();
      _fullState = $v.fullState.toBuilder();
      _preparedHead = $v.preparedHead.toBuilder();
      _$v = null;
    }
    return this;
  }

  @override
  void replace(ResultImpactContext other) {
    _$v = other as _$ResultImpactContext;
  }

  @override
  void update(void Function(ResultImpactContextBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  ResultImpactContext build() => _build();

  _$ResultImpactContext _build() {
    _$ResultImpactContext _$result;
    try {
      _$result =
          _$v ??
          _$ResultImpactContext._(
            frozenInput: frozenInput.build(),
            fullState: fullState.build(),
            preparedHead: preparedHead.build(),
          );
    } catch (_) {
      late String _$failedField;
      try {
        _$failedField = 'frozenInput';
        frozenInput.build();
        _$failedField = 'fullState';
        fullState.build();
        _$failedField = 'preparedHead';
        preparedHead.build();
      } catch (e) {
        throw BuiltValueNestedFieldError(
          r'ResultImpactContext',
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
