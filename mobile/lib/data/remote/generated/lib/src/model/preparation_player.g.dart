// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'preparation_player.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PreparationPlayer extends PreparationPlayer {
  @override
  final String displayName;
  @override
  final String id;
  @override
  final String? shortName;

  factory _$PreparationPlayer([
    void Function(PreparationPlayerBuilder)? updates,
  ]) => (PreparationPlayerBuilder()..update(updates))._build();

  _$PreparationPlayer._({
    required this.displayName,
    required this.id,
    this.shortName,
  }) : super._();
  @override
  PreparationPlayer rebuild(void Function(PreparationPlayerBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PreparationPlayerBuilder toBuilder() =>
      PreparationPlayerBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PreparationPlayer &&
        displayName == other.displayName &&
        id == other.id &&
        shortName == other.shortName;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, displayName.hashCode);
    _$hash = $jc(_$hash, id.hashCode);
    _$hash = $jc(_$hash, shortName.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PreparationPlayer')
          ..add('displayName', displayName)
          ..add('id', id)
          ..add('shortName', shortName))
        .toString();
  }
}

class PreparationPlayerBuilder
    implements Builder<PreparationPlayer, PreparationPlayerBuilder> {
  _$PreparationPlayer? _$v;

  String? _displayName;
  String? get displayName => _$this._displayName;
  set displayName(String? displayName) => _$this._displayName = displayName;

  String? _id;
  String? get id => _$this._id;
  set id(String? id) => _$this._id = id;

  String? _shortName;
  String? get shortName => _$this._shortName;
  set shortName(String? shortName) => _$this._shortName = shortName;

  PreparationPlayerBuilder() {
    PreparationPlayer._defaults(this);
  }

  PreparationPlayerBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _displayName = $v.displayName;
      _id = $v.id;
      _shortName = $v.shortName;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PreparationPlayer other) {
    _$v = other as _$PreparationPlayer;
  }

  @override
  void update(void Function(PreparationPlayerBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PreparationPlayer build() => _build();

  _$PreparationPlayer _build() {
    final _$result =
        _$v ??
        _$PreparationPlayer._(
          displayName: BuiltValueNullFieldError.checkNotNull(
            displayName,
            r'PreparationPlayer',
            'displayName',
          ),
          id: BuiltValueNullFieldError.checkNotNull(
            id,
            r'PreparationPlayer',
            'id',
          ),
          shortName: shortName,
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
