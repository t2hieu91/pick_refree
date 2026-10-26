// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'presence_view.dart';

// **************************************************************************
// BuiltValueGenerator
// **************************************************************************

class _$PresenceView extends PresenceView {
  @override
  final DateTime lastSeenAt;
  @override
  final String matchId;
  @override
  final int presenceRevision;

  factory _$PresenceView([void Function(PresenceViewBuilder)? updates]) =>
      (PresenceViewBuilder()..update(updates))._build();

  _$PresenceView._({
    required this.lastSeenAt,
    required this.matchId,
    required this.presenceRevision,
  }) : super._();
  @override
  PresenceView rebuild(void Function(PresenceViewBuilder) updates) =>
      (toBuilder()..update(updates)).build();

  @override
  PresenceViewBuilder toBuilder() => PresenceViewBuilder()..replace(this);

  @override
  bool operator ==(Object other) {
    if (identical(other, this)) return true;
    return other is PresenceView &&
        lastSeenAt == other.lastSeenAt &&
        matchId == other.matchId &&
        presenceRevision == other.presenceRevision;
  }

  @override
  int get hashCode {
    var _$hash = 0;
    _$hash = $jc(_$hash, lastSeenAt.hashCode);
    _$hash = $jc(_$hash, matchId.hashCode);
    _$hash = $jc(_$hash, presenceRevision.hashCode);
    _$hash = $jf(_$hash);
    return _$hash;
  }

  @override
  String toString() {
    return (newBuiltValueToStringHelper(r'PresenceView')
          ..add('lastSeenAt', lastSeenAt)
          ..add('matchId', matchId)
          ..add('presenceRevision', presenceRevision))
        .toString();
  }
}

class PresenceViewBuilder
    implements Builder<PresenceView, PresenceViewBuilder> {
  _$PresenceView? _$v;

  DateTime? _lastSeenAt;
  DateTime? get lastSeenAt => _$this._lastSeenAt;
  set lastSeenAt(DateTime? lastSeenAt) => _$this._lastSeenAt = lastSeenAt;

  String? _matchId;
  String? get matchId => _$this._matchId;
  set matchId(String? matchId) => _$this._matchId = matchId;

  int? _presenceRevision;
  int? get presenceRevision => _$this._presenceRevision;
  set presenceRevision(int? presenceRevision) =>
      _$this._presenceRevision = presenceRevision;

  PresenceViewBuilder() {
    PresenceView._defaults(this);
  }

  PresenceViewBuilder get _$this {
    final $v = _$v;
    if ($v != null) {
      _lastSeenAt = $v.lastSeenAt;
      _matchId = $v.matchId;
      _presenceRevision = $v.presenceRevision;
      _$v = null;
    }
    return this;
  }

  @override
  void replace(PresenceView other) {
    _$v = other as _$PresenceView;
  }

  @override
  void update(void Function(PresenceViewBuilder)? updates) {
    if (updates != null) updates(this);
  }

  @override
  PresenceView build() => _build();

  _$PresenceView _build() {
    final _$result =
        _$v ??
        _$PresenceView._(
          lastSeenAt: BuiltValueNullFieldError.checkNotNull(
            lastSeenAt,
            r'PresenceView',
            'lastSeenAt',
          ),
          matchId: BuiltValueNullFieldError.checkNotNull(
            matchId,
            r'PresenceView',
            'matchId',
          ),
          presenceRevision: BuiltValueNullFieldError.checkNotNull(
            presenceRevision,
            r'PresenceView',
            'presenceRevision',
          ),
        );
    replace(_$result);
    return _$result;
  }
}

// ignore_for_file: deprecated_member_use_from_same_package,type=lint
