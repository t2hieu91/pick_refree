// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'local_database.dart';

// ignore_for_file: type=lint
class LocalIdentity extends Table
    with TableInfo<LocalIdentity, LocalIdentityData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LocalIdentity(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _singletonMeta = const VerificationMeta(
    'singleton',
  );
  late final GeneratedColumn<int> singleton = GeneratedColumn<int>(
    'singleton',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (singleton = 1)',
  );
  static const VerificationMeta _actorIdMeta = const VerificationMeta(
    'actorId',
  );
  late final GeneratedColumn<String> actorId = GeneratedColumn<String>(
    'actor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(actor_id) = 36 AND actor_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND actor_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(actor_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(device_id) = 36 AND device_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND device_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(device_id, \'-\', \'\')) = 32)',
  );
  @override
  List<GeneratedColumn> get $columns => [singleton, actorId, deviceId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_identity';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalIdentityData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('singleton')) {
      context.handle(
        _singletonMeta,
        singleton.isAcceptableOrUnknown(data['singleton']!, _singletonMeta),
      );
    }
    if (data.containsKey('actor_id')) {
      context.handle(
        _actorIdMeta,
        actorId.isAcceptableOrUnknown(data['actor_id']!, _actorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_actorIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {singleton};
  @override
  LocalIdentityData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalIdentityData(
      singleton: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}singleton'],
      )!,
      actorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
    );
  }

  @override
  LocalIdentity createAlias(String alias) {
    return LocalIdentity(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LocalIdentityData extends DataClass
    implements Insertable<LocalIdentityData> {
  final int singleton;
  final String actorId;
  final String deviceId;
  const LocalIdentityData({
    required this.singleton,
    required this.actorId,
    required this.deviceId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['singleton'] = Variable<int>(singleton);
    map['actor_id'] = Variable<String>(actorId);
    map['device_id'] = Variable<String>(deviceId);
    return map;
  }

  LocalIdentityCompanion toCompanion(bool nullToAbsent) {
    return LocalIdentityCompanion(
      singleton: Value(singleton),
      actorId: Value(actorId),
      deviceId: Value(deviceId),
    );
  }

  factory LocalIdentityData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalIdentityData(
      singleton: serializer.fromJson<int>(json['singleton']),
      actorId: serializer.fromJson<String>(json['actor_id']),
      deviceId: serializer.fromJson<String>(json['device_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'singleton': serializer.toJson<int>(singleton),
      'actor_id': serializer.toJson<String>(actorId),
      'device_id': serializer.toJson<String>(deviceId),
    };
  }

  LocalIdentityData copyWith({
    int? singleton,
    String? actorId,
    String? deviceId,
  }) => LocalIdentityData(
    singleton: singleton ?? this.singleton,
    actorId: actorId ?? this.actorId,
    deviceId: deviceId ?? this.deviceId,
  );
  LocalIdentityData copyWithCompanion(LocalIdentityCompanion data) {
    return LocalIdentityData(
      singleton: data.singleton.present ? data.singleton.value : this.singleton,
      actorId: data.actorId.present ? data.actorId.value : this.actorId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalIdentityData(')
          ..write('singleton: $singleton, ')
          ..write('actorId: $actorId, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(singleton, actorId, deviceId);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalIdentityData &&
          other.singleton == this.singleton &&
          other.actorId == this.actorId &&
          other.deviceId == this.deviceId);
}

class LocalIdentityCompanion extends UpdateCompanion<LocalIdentityData> {
  final Value<int> singleton;
  final Value<String> actorId;
  final Value<String> deviceId;
  const LocalIdentityCompanion({
    this.singleton = const Value.absent(),
    this.actorId = const Value.absent(),
    this.deviceId = const Value.absent(),
  });
  LocalIdentityCompanion.insert({
    this.singleton = const Value.absent(),
    required String actorId,
    required String deviceId,
  }) : actorId = Value(actorId),
       deviceId = Value(deviceId);
  static Insertable<LocalIdentityData> custom({
    Expression<int>? singleton,
    Expression<String>? actorId,
    Expression<String>? deviceId,
  }) {
    return RawValuesInsertable({
      if (singleton != null) 'singleton': singleton,
      if (actorId != null) 'actor_id': actorId,
      if (deviceId != null) 'device_id': deviceId,
    });
  }

  LocalIdentityCompanion copyWith({
    Value<int>? singleton,
    Value<String>? actorId,
    Value<String>? deviceId,
  }) {
    return LocalIdentityCompanion(
      singleton: singleton ?? this.singleton,
      actorId: actorId ?? this.actorId,
      deviceId: deviceId ?? this.deviceId,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (singleton.present) {
      map['singleton'] = Variable<int>(singleton.value);
    }
    if (actorId.present) {
      map['actor_id'] = Variable<String>(actorId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalIdentityCompanion(')
          ..write('singleton: $singleton, ')
          ..write('actorId: $actorId, ')
          ..write('deviceId: $deviceId')
          ..write(')'))
        .toString();
  }
}

class MatchCache extends Table with TableInfo<MatchCache, MatchCacheData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  MatchCache(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _cacheRevisionMeta = const VerificationMeta(
    'cacheRevision',
  );
  late final GeneratedColumn<int> cacheRevision = GeneratedColumn<int>(
    'cache_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(cache_revision) = \'integer\' AND cache_revision BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _tournamentIdMeta = const VerificationMeta(
    'tournamentId',
  );
  late final GeneratedColumn<String> tournamentId = GeneratedColumn<String>(
    'tournament_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(tournament_id) = 36 AND tournament_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND tournament_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(tournament_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _divisionIdMeta = const VerificationMeta(
    'divisionId',
  );
  late final GeneratedColumn<String> divisionId = GeneratedColumn<String>(
    'division_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(division_id) = 36 AND division_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND division_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(division_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _documentMeta = const VerificationMeta(
    'document',
  );
  late final GeneratedColumn<String> document = GeneratedColumn<String>(
    'document',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(document) AND json_type(document) = \'object\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    matchId,
    cacheRevision,
    tournamentId,
    divisionId,
    document,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'match_cache';
  @override
  VerificationContext validateIntegrity(
    Insertable<MatchCacheData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('cache_revision')) {
      context.handle(
        _cacheRevisionMeta,
        cacheRevision.isAcceptableOrUnknown(
          data['cache_revision']!,
          _cacheRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_cacheRevisionMeta);
    }
    if (data.containsKey('tournament_id')) {
      context.handle(
        _tournamentIdMeta,
        tournamentId.isAcceptableOrUnknown(
          data['tournament_id']!,
          _tournamentIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_tournamentIdMeta);
    }
    if (data.containsKey('division_id')) {
      context.handle(
        _divisionIdMeta,
        divisionId.isAcceptableOrUnknown(data['division_id']!, _divisionIdMeta),
      );
    } else if (isInserting) {
      context.missing(_divisionIdMeta);
    }
    if (data.containsKey('document')) {
      context.handle(
        _documentMeta,
        document.isAcceptableOrUnknown(data['document']!, _documentMeta),
      );
    } else if (isInserting) {
      context.missing(_documentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {matchId, cacheRevision};
  @override
  MatchCacheData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return MatchCacheData(
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      cacheRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}cache_revision'],
      )!,
      tournamentId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}tournament_id'],
      )!,
      divisionId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}division_id'],
      )!,
      document: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document'],
      )!,
    );
  }

  @override
  MatchCache createAlias(String alias) {
    return MatchCache(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(match_id, cache_revision)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class MatchCacheData extends DataClass implements Insertable<MatchCacheData> {
  final String matchId;
  final int cacheRevision;
  final String tournamentId;
  final String divisionId;
  final String document;
  const MatchCacheData({
    required this.matchId,
    required this.cacheRevision,
    required this.tournamentId,
    required this.divisionId,
    required this.document,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['match_id'] = Variable<String>(matchId);
    map['cache_revision'] = Variable<int>(cacheRevision);
    map['tournament_id'] = Variable<String>(tournamentId);
    map['division_id'] = Variable<String>(divisionId);
    map['document'] = Variable<String>(document);
    return map;
  }

  MatchCacheCompanion toCompanion(bool nullToAbsent) {
    return MatchCacheCompanion(
      matchId: Value(matchId),
      cacheRevision: Value(cacheRevision),
      tournamentId: Value(tournamentId),
      divisionId: Value(divisionId),
      document: Value(document),
    );
  }

  factory MatchCacheData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return MatchCacheData(
      matchId: serializer.fromJson<String>(json['match_id']),
      cacheRevision: serializer.fromJson<int>(json['cache_revision']),
      tournamentId: serializer.fromJson<String>(json['tournament_id']),
      divisionId: serializer.fromJson<String>(json['division_id']),
      document: serializer.fromJson<String>(json['document']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'match_id': serializer.toJson<String>(matchId),
      'cache_revision': serializer.toJson<int>(cacheRevision),
      'tournament_id': serializer.toJson<String>(tournamentId),
      'division_id': serializer.toJson<String>(divisionId),
      'document': serializer.toJson<String>(document),
    };
  }

  MatchCacheData copyWith({
    String? matchId,
    int? cacheRevision,
    String? tournamentId,
    String? divisionId,
    String? document,
  }) => MatchCacheData(
    matchId: matchId ?? this.matchId,
    cacheRevision: cacheRevision ?? this.cacheRevision,
    tournamentId: tournamentId ?? this.tournamentId,
    divisionId: divisionId ?? this.divisionId,
    document: document ?? this.document,
  );
  MatchCacheData copyWithCompanion(MatchCacheCompanion data) {
    return MatchCacheData(
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      cacheRevision: data.cacheRevision.present
          ? data.cacheRevision.value
          : this.cacheRevision,
      tournamentId: data.tournamentId.present
          ? data.tournamentId.value
          : this.tournamentId,
      divisionId: data.divisionId.present
          ? data.divisionId.value
          : this.divisionId,
      document: data.document.present ? data.document.value : this.document,
    );
  }

  @override
  String toString() {
    return (StringBuffer('MatchCacheData(')
          ..write('matchId: $matchId, ')
          ..write('cacheRevision: $cacheRevision, ')
          ..write('tournamentId: $tournamentId, ')
          ..write('divisionId: $divisionId, ')
          ..write('document: $document')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(matchId, cacheRevision, tournamentId, divisionId, document);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is MatchCacheData &&
          other.matchId == this.matchId &&
          other.cacheRevision == this.cacheRevision &&
          other.tournamentId == this.tournamentId &&
          other.divisionId == this.divisionId &&
          other.document == this.document);
}

class MatchCacheCompanion extends UpdateCompanion<MatchCacheData> {
  final Value<String> matchId;
  final Value<int> cacheRevision;
  final Value<String> tournamentId;
  final Value<String> divisionId;
  final Value<String> document;
  final Value<int> rowid;
  const MatchCacheCompanion({
    this.matchId = const Value.absent(),
    this.cacheRevision = const Value.absent(),
    this.tournamentId = const Value.absent(),
    this.divisionId = const Value.absent(),
    this.document = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  MatchCacheCompanion.insert({
    required String matchId,
    required int cacheRevision,
    required String tournamentId,
    required String divisionId,
    required String document,
    this.rowid = const Value.absent(),
  }) : matchId = Value(matchId),
       cacheRevision = Value(cacheRevision),
       tournamentId = Value(tournamentId),
       divisionId = Value(divisionId),
       document = Value(document);
  static Insertable<MatchCacheData> custom({
    Expression<String>? matchId,
    Expression<int>? cacheRevision,
    Expression<String>? tournamentId,
    Expression<String>? divisionId,
    Expression<String>? document,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (matchId != null) 'match_id': matchId,
      if (cacheRevision != null) 'cache_revision': cacheRevision,
      if (tournamentId != null) 'tournament_id': tournamentId,
      if (divisionId != null) 'division_id': divisionId,
      if (document != null) 'document': document,
      if (rowid != null) 'rowid': rowid,
    });
  }

  MatchCacheCompanion copyWith({
    Value<String>? matchId,
    Value<int>? cacheRevision,
    Value<String>? tournamentId,
    Value<String>? divisionId,
    Value<String>? document,
    Value<int>? rowid,
  }) {
    return MatchCacheCompanion(
      matchId: matchId ?? this.matchId,
      cacheRevision: cacheRevision ?? this.cacheRevision,
      tournamentId: tournamentId ?? this.tournamentId,
      divisionId: divisionId ?? this.divisionId,
      document: document ?? this.document,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (cacheRevision.present) {
      map['cache_revision'] = Variable<int>(cacheRevision.value);
    }
    if (tournamentId.present) {
      map['tournament_id'] = Variable<String>(tournamentId.value);
    }
    if (divisionId.present) {
      map['division_id'] = Variable<String>(divisionId.value);
    }
    if (document.present) {
      map['document'] = Variable<String>(document.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('MatchCacheCompanion(')
          ..write('matchId: $matchId, ')
          ..write('cacheRevision: $cacheRevision, ')
          ..write('tournamentId: $tournamentId, ')
          ..write('divisionId: $divisionId, ')
          ..write('document: $document, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LocalMatches extends Table with TableInfo<LocalMatches, LocalMatche> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LocalMatches(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) PRIMARY KEY',
  );
  @override
  List<GeneratedColumn> get $columns => [matchId];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_matches';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalMatche> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {matchId};
  @override
  LocalMatche map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalMatche(
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
    );
  }

  @override
  LocalMatches createAlias(String alias) {
    return LocalMatches(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LocalMatche extends DataClass implements Insertable<LocalMatche> {
  final String matchId;
  const LocalMatche({required this.matchId});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['match_id'] = Variable<String>(matchId);
    return map;
  }

  LocalMatchesCompanion toCompanion(bool nullToAbsent) {
    return LocalMatchesCompanion(matchId: Value(matchId));
  }

  factory LocalMatche.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalMatche(matchId: serializer.fromJson<String>(json['match_id']));
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{'match_id': serializer.toJson<String>(matchId)};
  }

  LocalMatche copyWith({String? matchId}) =>
      LocalMatche(matchId: matchId ?? this.matchId);
  LocalMatche copyWithCompanion(LocalMatchesCompanion data) {
    return LocalMatche(
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalMatche(')
          ..write('matchId: $matchId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => matchId.hashCode;
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalMatche && other.matchId == this.matchId);
}

class LocalMatchesCompanion extends UpdateCompanion<LocalMatche> {
  final Value<String> matchId;
  final Value<int> rowid;
  const LocalMatchesCompanion({
    this.matchId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalMatchesCompanion.insert({
    required String matchId,
    this.rowid = const Value.absent(),
  }) : matchId = Value(matchId);
  static Insertable<LocalMatche> custom({
    Expression<String>? matchId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (matchId != null) 'match_id': matchId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalMatchesCompanion copyWith({Value<String>? matchId, Value<int>? rowid}) {
    return LocalMatchesCompanion(
      matchId: matchId ?? this.matchId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalMatchesCompanion(')
          ..write('matchId: $matchId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class StateSnapshots extends Table
    with TableInfo<StateSnapshots, StateSnapshot> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  StateSnapshots(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _snapshotIdMeta = const VerificationMeta(
    'snapshotId',
  );
  late final GeneratedColumn<String> snapshotId = GeneratedColumn<String>(
    'snapshot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(snapshot_id) = 36 AND snapshot_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND snapshot_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(snapshot_id, \'-\', \'\')) = 32) PRIMARY KEY',
  );
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) REFERENCES local_matches(match_id)',
  );
  static const VerificationMeta _recoveryGenerationMeta =
      const VerificationMeta('recoveryGeneration');
  late final GeneratedColumn<String> recoveryGeneration =
      GeneratedColumn<String>(
        'recovery_generation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(recovery_generation) = 36 AND recovery_generation GLOB \'????????-????-4???-[89ab]???-????????????\' AND recovery_generation NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(recovery_generation, \'-\', \'\')) = 32)',
      );
  static const VerificationMeta _writerEpochMeta = const VerificationMeta(
    'writerEpoch',
  );
  late final GeneratedColumn<int> writerEpoch = GeneratedColumn<int>(
    'writer_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(writer_epoch) = \'integer\' AND writer_epoch BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _eventSeqMeta = const VerificationMeta(
    'eventSeq',
  );
  late final GeneratedColumn<int> eventSeq = GeneratedColumn<int>(
    'event_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(event_seq) = \'integer\' AND event_seq BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _matchRevisionMeta = const VerificationMeta(
    'matchRevision',
  );
  late final GeneratedColumn<int> matchRevision = GeneratedColumn<int>(
    'match_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(match_revision) = \'integer\' AND match_revision BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _manifestIdMeta = const VerificationMeta(
    'manifestId',
  );
  late final GeneratedColumn<String> manifestId = GeneratedColumn<String>(
    'manifest_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(manifest_id) = 36 AND manifest_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND manifest_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(manifest_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _manifestRevisionMeta = const VerificationMeta(
    'manifestRevision',
  );
  late final GeneratedColumn<int> manifestRevision = GeneratedColumn<int>(
    'manifest_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(manifest_revision) = \'integer\' AND manifest_revision BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _grantIdMeta = const VerificationMeta(
    'grantId',
  );
  late final GeneratedColumn<String> grantId = GeneratedColumn<String>(
    'grant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(grant_id) = 36 AND grant_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND grant_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(grant_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _rulesetVersionMeta = const VerificationMeta(
    'rulesetVersion',
  );
  late final GeneratedColumn<String> rulesetVersion = GeneratedColumn<String>(
    'ruleset_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(ruleset_version) > 0)',
  );
  static const VerificationMeta _engineSpecVersionMeta = const VerificationMeta(
    'engineSpecVersion',
  );
  late final GeneratedColumn<String> engineSpecVersion =
      GeneratedColumn<String>(
        'engine_spec_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(engine_spec_version) > 0)',
      );
  static const VerificationMeta _originMeta = const VerificationMeta('origin');
  late final GeneratedColumn<String> origin = GeneratedColumn<String>(
    'origin',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (origin IN (\'LOCAL\', \'ACCEPTED\'))',
  );
  static const VerificationMeta _stateJsonMeta = const VerificationMeta(
    'stateJson',
  );
  late final GeneratedColumn<String> stateJson = GeneratedColumn<String>(
    'state_json',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(state_json) AND json_type(state_json) = \'object\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    snapshotId,
    matchId,
    recoveryGeneration,
    writerEpoch,
    eventSeq,
    matchRevision,
    manifestId,
    manifestRevision,
    grantId,
    rulesetVersion,
    engineSpecVersion,
    origin,
    stateJson,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'state_snapshots';
  @override
  VerificationContext validateIntegrity(
    Insertable<StateSnapshot> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('snapshot_id')) {
      context.handle(
        _snapshotIdMeta,
        snapshotId.isAcceptableOrUnknown(data['snapshot_id']!, _snapshotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotIdMeta);
    }
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('recovery_generation')) {
      context.handle(
        _recoveryGenerationMeta,
        recoveryGeneration.isAcceptableOrUnknown(
          data['recovery_generation']!,
          _recoveryGenerationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recoveryGenerationMeta);
    }
    if (data.containsKey('writer_epoch')) {
      context.handle(
        _writerEpochMeta,
        writerEpoch.isAcceptableOrUnknown(
          data['writer_epoch']!,
          _writerEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_writerEpochMeta);
    }
    if (data.containsKey('event_seq')) {
      context.handle(
        _eventSeqMeta,
        eventSeq.isAcceptableOrUnknown(data['event_seq']!, _eventSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_eventSeqMeta);
    }
    if (data.containsKey('match_revision')) {
      context.handle(
        _matchRevisionMeta,
        matchRevision.isAcceptableOrUnknown(
          data['match_revision']!,
          _matchRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_matchRevisionMeta);
    }
    if (data.containsKey('manifest_id')) {
      context.handle(
        _manifestIdMeta,
        manifestId.isAcceptableOrUnknown(data['manifest_id']!, _manifestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_manifestIdMeta);
    }
    if (data.containsKey('manifest_revision')) {
      context.handle(
        _manifestRevisionMeta,
        manifestRevision.isAcceptableOrUnknown(
          data['manifest_revision']!,
          _manifestRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manifestRevisionMeta);
    }
    if (data.containsKey('grant_id')) {
      context.handle(
        _grantIdMeta,
        grantId.isAcceptableOrUnknown(data['grant_id']!, _grantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_grantIdMeta);
    }
    if (data.containsKey('ruleset_version')) {
      context.handle(
        _rulesetVersionMeta,
        rulesetVersion.isAcceptableOrUnknown(
          data['ruleset_version']!,
          _rulesetVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rulesetVersionMeta);
    }
    if (data.containsKey('engine_spec_version')) {
      context.handle(
        _engineSpecVersionMeta,
        engineSpecVersion.isAcceptableOrUnknown(
          data['engine_spec_version']!,
          _engineSpecVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_engineSpecVersionMeta);
    }
    if (data.containsKey('origin')) {
      context.handle(
        _originMeta,
        origin.isAcceptableOrUnknown(data['origin']!, _originMeta),
      );
    } else if (isInserting) {
      context.missing(_originMeta);
    }
    if (data.containsKey('state_json')) {
      context.handle(
        _stateJsonMeta,
        stateJson.isAcceptableOrUnknown(data['state_json']!, _stateJsonMeta),
      );
    } else if (isInserting) {
      context.missing(_stateJsonMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {snapshotId};
  @override
  StateSnapshot map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return StateSnapshot(
      snapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_id'],
      )!,
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      recoveryGeneration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_generation'],
      )!,
      writerEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}writer_epoch'],
      )!,
      eventSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_seq'],
      )!,
      matchRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}match_revision'],
      )!,
      manifestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manifest_id'],
      )!,
      manifestRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manifest_revision'],
      )!,
      grantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grant_id'],
      )!,
      rulesetVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruleset_version'],
      )!,
      engineSpecVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine_spec_version'],
      )!,
      origin: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}origin'],
      )!,
      stateJson: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}state_json'],
      )!,
    );
  }

  @override
  StateSnapshots createAlias(String alias) {
    return StateSnapshots(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK(json_extract(state_json, \'\$.state_version\') IS \'2\')',
    'CHECK(json_type(state_json, \'\$.execution\') IS \'object\')',
    'CHECK(coalesce(json_type(state_json, \'\$.timer\'), \'\') IN (\'null\', \'object\'))',
    'CHECK(json_type(state_json, \'\$.end_change\') IS \'object\')',
    'CHECK(coalesce(json_type(state_json, \'\$.winner_team_id\'), \'\') IN (\'null\', \'text\'))',
    'CHECK(json_type(state_json, \'\$.positions\') IS \'object\')',
    'CHECK(coalesce(json_type(state_json, \'\$.score_call\'), \'\') IN (\'null\', \'text\'))',
    'CHECK(json_type(state_json, \'\$.profile_id\') IS \'text\')',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class StateSnapshot extends DataClass implements Insertable<StateSnapshot> {
  final String snapshotId;
  final String matchId;
  final String recoveryGeneration;
  final int writerEpoch;
  final int eventSeq;
  final int matchRevision;
  final String manifestId;
  final int manifestRevision;
  final String grantId;
  final String rulesetVersion;
  final String engineSpecVersion;
  final String origin;
  final String stateJson;
  const StateSnapshot({
    required this.snapshotId,
    required this.matchId,
    required this.recoveryGeneration,
    required this.writerEpoch,
    required this.eventSeq,
    required this.matchRevision,
    required this.manifestId,
    required this.manifestRevision,
    required this.grantId,
    required this.rulesetVersion,
    required this.engineSpecVersion,
    required this.origin,
    required this.stateJson,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['snapshot_id'] = Variable<String>(snapshotId);
    map['match_id'] = Variable<String>(matchId);
    map['recovery_generation'] = Variable<String>(recoveryGeneration);
    map['writer_epoch'] = Variable<int>(writerEpoch);
    map['event_seq'] = Variable<int>(eventSeq);
    map['match_revision'] = Variable<int>(matchRevision);
    map['manifest_id'] = Variable<String>(manifestId);
    map['manifest_revision'] = Variable<int>(manifestRevision);
    map['grant_id'] = Variable<String>(grantId);
    map['ruleset_version'] = Variable<String>(rulesetVersion);
    map['engine_spec_version'] = Variable<String>(engineSpecVersion);
    map['origin'] = Variable<String>(origin);
    map['state_json'] = Variable<String>(stateJson);
    return map;
  }

  StateSnapshotsCompanion toCompanion(bool nullToAbsent) {
    return StateSnapshotsCompanion(
      snapshotId: Value(snapshotId),
      matchId: Value(matchId),
      recoveryGeneration: Value(recoveryGeneration),
      writerEpoch: Value(writerEpoch),
      eventSeq: Value(eventSeq),
      matchRevision: Value(matchRevision),
      manifestId: Value(manifestId),
      manifestRevision: Value(manifestRevision),
      grantId: Value(grantId),
      rulesetVersion: Value(rulesetVersion),
      engineSpecVersion: Value(engineSpecVersion),
      origin: Value(origin),
      stateJson: Value(stateJson),
    );
  }

  factory StateSnapshot.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return StateSnapshot(
      snapshotId: serializer.fromJson<String>(json['snapshot_id']),
      matchId: serializer.fromJson<String>(json['match_id']),
      recoveryGeneration: serializer.fromJson<String>(
        json['recovery_generation'],
      ),
      writerEpoch: serializer.fromJson<int>(json['writer_epoch']),
      eventSeq: serializer.fromJson<int>(json['event_seq']),
      matchRevision: serializer.fromJson<int>(json['match_revision']),
      manifestId: serializer.fromJson<String>(json['manifest_id']),
      manifestRevision: serializer.fromJson<int>(json['manifest_revision']),
      grantId: serializer.fromJson<String>(json['grant_id']),
      rulesetVersion: serializer.fromJson<String>(json['ruleset_version']),
      engineSpecVersion: serializer.fromJson<String>(
        json['engine_spec_version'],
      ),
      origin: serializer.fromJson<String>(json['origin']),
      stateJson: serializer.fromJson<String>(json['state_json']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'snapshot_id': serializer.toJson<String>(snapshotId),
      'match_id': serializer.toJson<String>(matchId),
      'recovery_generation': serializer.toJson<String>(recoveryGeneration),
      'writer_epoch': serializer.toJson<int>(writerEpoch),
      'event_seq': serializer.toJson<int>(eventSeq),
      'match_revision': serializer.toJson<int>(matchRevision),
      'manifest_id': serializer.toJson<String>(manifestId),
      'manifest_revision': serializer.toJson<int>(manifestRevision),
      'grant_id': serializer.toJson<String>(grantId),
      'ruleset_version': serializer.toJson<String>(rulesetVersion),
      'engine_spec_version': serializer.toJson<String>(engineSpecVersion),
      'origin': serializer.toJson<String>(origin),
      'state_json': serializer.toJson<String>(stateJson),
    };
  }

  StateSnapshot copyWith({
    String? snapshotId,
    String? matchId,
    String? recoveryGeneration,
    int? writerEpoch,
    int? eventSeq,
    int? matchRevision,
    String? manifestId,
    int? manifestRevision,
    String? grantId,
    String? rulesetVersion,
    String? engineSpecVersion,
    String? origin,
    String? stateJson,
  }) => StateSnapshot(
    snapshotId: snapshotId ?? this.snapshotId,
    matchId: matchId ?? this.matchId,
    recoveryGeneration: recoveryGeneration ?? this.recoveryGeneration,
    writerEpoch: writerEpoch ?? this.writerEpoch,
    eventSeq: eventSeq ?? this.eventSeq,
    matchRevision: matchRevision ?? this.matchRevision,
    manifestId: manifestId ?? this.manifestId,
    manifestRevision: manifestRevision ?? this.manifestRevision,
    grantId: grantId ?? this.grantId,
    rulesetVersion: rulesetVersion ?? this.rulesetVersion,
    engineSpecVersion: engineSpecVersion ?? this.engineSpecVersion,
    origin: origin ?? this.origin,
    stateJson: stateJson ?? this.stateJson,
  );
  StateSnapshot copyWithCompanion(StateSnapshotsCompanion data) {
    return StateSnapshot(
      snapshotId: data.snapshotId.present
          ? data.snapshotId.value
          : this.snapshotId,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      recoveryGeneration: data.recoveryGeneration.present
          ? data.recoveryGeneration.value
          : this.recoveryGeneration,
      writerEpoch: data.writerEpoch.present
          ? data.writerEpoch.value
          : this.writerEpoch,
      eventSeq: data.eventSeq.present ? data.eventSeq.value : this.eventSeq,
      matchRevision: data.matchRevision.present
          ? data.matchRevision.value
          : this.matchRevision,
      manifestId: data.manifestId.present
          ? data.manifestId.value
          : this.manifestId,
      manifestRevision: data.manifestRevision.present
          ? data.manifestRevision.value
          : this.manifestRevision,
      grantId: data.grantId.present ? data.grantId.value : this.grantId,
      rulesetVersion: data.rulesetVersion.present
          ? data.rulesetVersion.value
          : this.rulesetVersion,
      engineSpecVersion: data.engineSpecVersion.present
          ? data.engineSpecVersion.value
          : this.engineSpecVersion,
      origin: data.origin.present ? data.origin.value : this.origin,
      stateJson: data.stateJson.present ? data.stateJson.value : this.stateJson,
    );
  }

  @override
  String toString() {
    return (StringBuffer('StateSnapshot(')
          ..write('snapshotId: $snapshotId, ')
          ..write('matchId: $matchId, ')
          ..write('recoveryGeneration: $recoveryGeneration, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('matchRevision: $matchRevision, ')
          ..write('manifestId: $manifestId, ')
          ..write('manifestRevision: $manifestRevision, ')
          ..write('grantId: $grantId, ')
          ..write('rulesetVersion: $rulesetVersion, ')
          ..write('engineSpecVersion: $engineSpecVersion, ')
          ..write('origin: $origin, ')
          ..write('stateJson: $stateJson')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    snapshotId,
    matchId,
    recoveryGeneration,
    writerEpoch,
    eventSeq,
    matchRevision,
    manifestId,
    manifestRevision,
    grantId,
    rulesetVersion,
    engineSpecVersion,
    origin,
    stateJson,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is StateSnapshot &&
          other.snapshotId == this.snapshotId &&
          other.matchId == this.matchId &&
          other.recoveryGeneration == this.recoveryGeneration &&
          other.writerEpoch == this.writerEpoch &&
          other.eventSeq == this.eventSeq &&
          other.matchRevision == this.matchRevision &&
          other.manifestId == this.manifestId &&
          other.manifestRevision == this.manifestRevision &&
          other.grantId == this.grantId &&
          other.rulesetVersion == this.rulesetVersion &&
          other.engineSpecVersion == this.engineSpecVersion &&
          other.origin == this.origin &&
          other.stateJson == this.stateJson);
}

class StateSnapshotsCompanion extends UpdateCompanion<StateSnapshot> {
  final Value<String> snapshotId;
  final Value<String> matchId;
  final Value<String> recoveryGeneration;
  final Value<int> writerEpoch;
  final Value<int> eventSeq;
  final Value<int> matchRevision;
  final Value<String> manifestId;
  final Value<int> manifestRevision;
  final Value<String> grantId;
  final Value<String> rulesetVersion;
  final Value<String> engineSpecVersion;
  final Value<String> origin;
  final Value<String> stateJson;
  final Value<int> rowid;
  const StateSnapshotsCompanion({
    this.snapshotId = const Value.absent(),
    this.matchId = const Value.absent(),
    this.recoveryGeneration = const Value.absent(),
    this.writerEpoch = const Value.absent(),
    this.eventSeq = const Value.absent(),
    this.matchRevision = const Value.absent(),
    this.manifestId = const Value.absent(),
    this.manifestRevision = const Value.absent(),
    this.grantId = const Value.absent(),
    this.rulesetVersion = const Value.absent(),
    this.engineSpecVersion = const Value.absent(),
    this.origin = const Value.absent(),
    this.stateJson = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  StateSnapshotsCompanion.insert({
    required String snapshotId,
    required String matchId,
    required String recoveryGeneration,
    required int writerEpoch,
    required int eventSeq,
    required int matchRevision,
    required String manifestId,
    required int manifestRevision,
    required String grantId,
    required String rulesetVersion,
    required String engineSpecVersion,
    required String origin,
    required String stateJson,
    this.rowid = const Value.absent(),
  }) : snapshotId = Value(snapshotId),
       matchId = Value(matchId),
       recoveryGeneration = Value(recoveryGeneration),
       writerEpoch = Value(writerEpoch),
       eventSeq = Value(eventSeq),
       matchRevision = Value(matchRevision),
       manifestId = Value(manifestId),
       manifestRevision = Value(manifestRevision),
       grantId = Value(grantId),
       rulesetVersion = Value(rulesetVersion),
       engineSpecVersion = Value(engineSpecVersion),
       origin = Value(origin),
       stateJson = Value(stateJson);
  static Insertable<StateSnapshot> custom({
    Expression<String>? snapshotId,
    Expression<String>? matchId,
    Expression<String>? recoveryGeneration,
    Expression<int>? writerEpoch,
    Expression<int>? eventSeq,
    Expression<int>? matchRevision,
    Expression<String>? manifestId,
    Expression<int>? manifestRevision,
    Expression<String>? grantId,
    Expression<String>? rulesetVersion,
    Expression<String>? engineSpecVersion,
    Expression<String>? origin,
    Expression<String>? stateJson,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (snapshotId != null) 'snapshot_id': snapshotId,
      if (matchId != null) 'match_id': matchId,
      if (recoveryGeneration != null) 'recovery_generation': recoveryGeneration,
      if (writerEpoch != null) 'writer_epoch': writerEpoch,
      if (eventSeq != null) 'event_seq': eventSeq,
      if (matchRevision != null) 'match_revision': matchRevision,
      if (manifestId != null) 'manifest_id': manifestId,
      if (manifestRevision != null) 'manifest_revision': manifestRevision,
      if (grantId != null) 'grant_id': grantId,
      if (rulesetVersion != null) 'ruleset_version': rulesetVersion,
      if (engineSpecVersion != null) 'engine_spec_version': engineSpecVersion,
      if (origin != null) 'origin': origin,
      if (stateJson != null) 'state_json': stateJson,
      if (rowid != null) 'rowid': rowid,
    });
  }

  StateSnapshotsCompanion copyWith({
    Value<String>? snapshotId,
    Value<String>? matchId,
    Value<String>? recoveryGeneration,
    Value<int>? writerEpoch,
    Value<int>? eventSeq,
    Value<int>? matchRevision,
    Value<String>? manifestId,
    Value<int>? manifestRevision,
    Value<String>? grantId,
    Value<String>? rulesetVersion,
    Value<String>? engineSpecVersion,
    Value<String>? origin,
    Value<String>? stateJson,
    Value<int>? rowid,
  }) {
    return StateSnapshotsCompanion(
      snapshotId: snapshotId ?? this.snapshotId,
      matchId: matchId ?? this.matchId,
      recoveryGeneration: recoveryGeneration ?? this.recoveryGeneration,
      writerEpoch: writerEpoch ?? this.writerEpoch,
      eventSeq: eventSeq ?? this.eventSeq,
      matchRevision: matchRevision ?? this.matchRevision,
      manifestId: manifestId ?? this.manifestId,
      manifestRevision: manifestRevision ?? this.manifestRevision,
      grantId: grantId ?? this.grantId,
      rulesetVersion: rulesetVersion ?? this.rulesetVersion,
      engineSpecVersion: engineSpecVersion ?? this.engineSpecVersion,
      origin: origin ?? this.origin,
      stateJson: stateJson ?? this.stateJson,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (snapshotId.present) {
      map['snapshot_id'] = Variable<String>(snapshotId.value);
    }
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (recoveryGeneration.present) {
      map['recovery_generation'] = Variable<String>(recoveryGeneration.value);
    }
    if (writerEpoch.present) {
      map['writer_epoch'] = Variable<int>(writerEpoch.value);
    }
    if (eventSeq.present) {
      map['event_seq'] = Variable<int>(eventSeq.value);
    }
    if (matchRevision.present) {
      map['match_revision'] = Variable<int>(matchRevision.value);
    }
    if (manifestId.present) {
      map['manifest_id'] = Variable<String>(manifestId.value);
    }
    if (manifestRevision.present) {
      map['manifest_revision'] = Variable<int>(manifestRevision.value);
    }
    if (grantId.present) {
      map['grant_id'] = Variable<String>(grantId.value);
    }
    if (rulesetVersion.present) {
      map['ruleset_version'] = Variable<String>(rulesetVersion.value);
    }
    if (engineSpecVersion.present) {
      map['engine_spec_version'] = Variable<String>(engineSpecVersion.value);
    }
    if (origin.present) {
      map['origin'] = Variable<String>(origin.value);
    }
    if (stateJson.present) {
      map['state_json'] = Variable<String>(stateJson.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('StateSnapshotsCompanion(')
          ..write('snapshotId: $snapshotId, ')
          ..write('matchId: $matchId, ')
          ..write('recoveryGeneration: $recoveryGeneration, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('matchRevision: $matchRevision, ')
          ..write('manifestId: $manifestId, ')
          ..write('manifestRevision: $manifestRevision, ')
          ..write('grantId: $grantId, ')
          ..write('rulesetVersion: $rulesetVersion, ')
          ..write('engineSpecVersion: $engineSpecVersion, ')
          ..write('origin: $origin, ')
          ..write('stateJson: $stateJson, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class AcceptedAnchors extends Table
    with TableInfo<AcceptedAnchors, AcceptedAnchor> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AcceptedAnchors(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _snapshotIdMeta = const VerificationMeta(
    'snapshotId',
  );
  late final GeneratedColumn<String> snapshotId = GeneratedColumn<String>(
    'snapshot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES state_snapshots(snapshot_id)',
  );
  static const VerificationMeta _anchorIdMeta = const VerificationMeta(
    'anchorId',
  );
  late final GeneratedColumn<String> anchorId = GeneratedColumn<String>(
    'anchor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(anchor_id) = 36 AND anchor_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND anchor_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(anchor_id, \'-\', \'\')) = 32) PRIMARY KEY',
  );
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) REFERENCES local_matches(match_id)',
  );
  static const VerificationMeta _recoveryGenerationMeta =
      const VerificationMeta('recoveryGeneration');
  late final GeneratedColumn<String> recoveryGeneration =
      GeneratedColumn<String>(
        'recovery_generation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(recovery_generation) = 36 AND recovery_generation GLOB \'????????-????-4???-[89ab]???-????????????\' AND recovery_generation NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(recovery_generation, \'-\', \'\')) = 32)',
      );
  static const VerificationMeta _writerEpochMeta = const VerificationMeta(
    'writerEpoch',
  );
  late final GeneratedColumn<int> writerEpoch = GeneratedColumn<int>(
    'writer_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(writer_epoch) = \'integer\' AND writer_epoch BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _eventSeqMeta = const VerificationMeta(
    'eventSeq',
  );
  late final GeneratedColumn<int> eventSeq = GeneratedColumn<int>(
    'event_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(event_seq) = \'integer\' AND event_seq BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _matchRevisionMeta = const VerificationMeta(
    'matchRevision',
  );
  late final GeneratedColumn<int> matchRevision = GeneratedColumn<int>(
    'match_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(match_revision) = \'integer\' AND match_revision BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _manifestIdMeta = const VerificationMeta(
    'manifestId',
  );
  late final GeneratedColumn<String> manifestId = GeneratedColumn<String>(
    'manifest_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(manifest_id) = 36 AND manifest_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND manifest_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(manifest_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _manifestRevisionMeta = const VerificationMeta(
    'manifestRevision',
  );
  late final GeneratedColumn<int> manifestRevision = GeneratedColumn<int>(
    'manifest_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(manifest_revision) = \'integer\' AND manifest_revision BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _grantIdMeta = const VerificationMeta(
    'grantId',
  );
  late final GeneratedColumn<String> grantId = GeneratedColumn<String>(
    'grant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(grant_id) = 36 AND grant_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND grant_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(grant_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _rulesetVersionMeta = const VerificationMeta(
    'rulesetVersion',
  );
  late final GeneratedColumn<String> rulesetVersion = GeneratedColumn<String>(
    'ruleset_version',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(ruleset_version) > 0)',
  );
  static const VerificationMeta _engineSpecVersionMeta = const VerificationMeta(
    'engineSpecVersion',
  );
  late final GeneratedColumn<String> engineSpecVersion =
      GeneratedColumn<String>(
        'engine_spec_version',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(engine_spec_version) > 0)',
      );
  static const VerificationMeta _documentMeta = const VerificationMeta(
    'document',
  );
  late final GeneratedColumn<String> document = GeneratedColumn<String>(
    'document',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(document) AND json_type(document) = \'object\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    snapshotId,
    anchorId,
    matchId,
    recoveryGeneration,
    writerEpoch,
    eventSeq,
    matchRevision,
    manifestId,
    manifestRevision,
    grantId,
    rulesetVersion,
    engineSpecVersion,
    document,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accepted_anchors';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcceptedAnchor> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('snapshot_id')) {
      context.handle(
        _snapshotIdMeta,
        snapshotId.isAcceptableOrUnknown(data['snapshot_id']!, _snapshotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotIdMeta);
    }
    if (data.containsKey('anchor_id')) {
      context.handle(
        _anchorIdMeta,
        anchorId.isAcceptableOrUnknown(data['anchor_id']!, _anchorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_anchorIdMeta);
    }
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('recovery_generation')) {
      context.handle(
        _recoveryGenerationMeta,
        recoveryGeneration.isAcceptableOrUnknown(
          data['recovery_generation']!,
          _recoveryGenerationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recoveryGenerationMeta);
    }
    if (data.containsKey('writer_epoch')) {
      context.handle(
        _writerEpochMeta,
        writerEpoch.isAcceptableOrUnknown(
          data['writer_epoch']!,
          _writerEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_writerEpochMeta);
    }
    if (data.containsKey('event_seq')) {
      context.handle(
        _eventSeqMeta,
        eventSeq.isAcceptableOrUnknown(data['event_seq']!, _eventSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_eventSeqMeta);
    }
    if (data.containsKey('match_revision')) {
      context.handle(
        _matchRevisionMeta,
        matchRevision.isAcceptableOrUnknown(
          data['match_revision']!,
          _matchRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_matchRevisionMeta);
    }
    if (data.containsKey('manifest_id')) {
      context.handle(
        _manifestIdMeta,
        manifestId.isAcceptableOrUnknown(data['manifest_id']!, _manifestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_manifestIdMeta);
    }
    if (data.containsKey('manifest_revision')) {
      context.handle(
        _manifestRevisionMeta,
        manifestRevision.isAcceptableOrUnknown(
          data['manifest_revision']!,
          _manifestRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manifestRevisionMeta);
    }
    if (data.containsKey('grant_id')) {
      context.handle(
        _grantIdMeta,
        grantId.isAcceptableOrUnknown(data['grant_id']!, _grantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_grantIdMeta);
    }
    if (data.containsKey('ruleset_version')) {
      context.handle(
        _rulesetVersionMeta,
        rulesetVersion.isAcceptableOrUnknown(
          data['ruleset_version']!,
          _rulesetVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_rulesetVersionMeta);
    }
    if (data.containsKey('engine_spec_version')) {
      context.handle(
        _engineSpecVersionMeta,
        engineSpecVersion.isAcceptableOrUnknown(
          data['engine_spec_version']!,
          _engineSpecVersionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_engineSpecVersionMeta);
    }
    if (data.containsKey('document')) {
      context.handle(
        _documentMeta,
        document.isAcceptableOrUnknown(data['document']!, _documentMeta),
      );
    } else if (isInserting) {
      context.missing(_documentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {anchorId};
  @override
  AcceptedAnchor map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcceptedAnchor(
      snapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_id'],
      )!,
      anchorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anchor_id'],
      )!,
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      recoveryGeneration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_generation'],
      )!,
      writerEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}writer_epoch'],
      )!,
      eventSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_seq'],
      )!,
      matchRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}match_revision'],
      )!,
      manifestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manifest_id'],
      )!,
      manifestRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manifest_revision'],
      )!,
      grantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grant_id'],
      )!,
      rulesetVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}ruleset_version'],
      )!,
      engineSpecVersion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}engine_spec_version'],
      )!,
      document: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document'],
      )!,
    );
  }

  @override
  AcceptedAnchors createAlias(String alias) {
    return AcceptedAnchors(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class AcceptedAnchor extends DataClass implements Insertable<AcceptedAnchor> {
  final String snapshotId;
  final String anchorId;
  final String matchId;
  final String recoveryGeneration;
  final int writerEpoch;
  final int eventSeq;
  final int matchRevision;
  final String manifestId;
  final int manifestRevision;
  final String grantId;
  final String rulesetVersion;
  final String engineSpecVersion;
  final String document;
  const AcceptedAnchor({
    required this.snapshotId,
    required this.anchorId,
    required this.matchId,
    required this.recoveryGeneration,
    required this.writerEpoch,
    required this.eventSeq,
    required this.matchRevision,
    required this.manifestId,
    required this.manifestRevision,
    required this.grantId,
    required this.rulesetVersion,
    required this.engineSpecVersion,
    required this.document,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['snapshot_id'] = Variable<String>(snapshotId);
    map['anchor_id'] = Variable<String>(anchorId);
    map['match_id'] = Variable<String>(matchId);
    map['recovery_generation'] = Variable<String>(recoveryGeneration);
    map['writer_epoch'] = Variable<int>(writerEpoch);
    map['event_seq'] = Variable<int>(eventSeq);
    map['match_revision'] = Variable<int>(matchRevision);
    map['manifest_id'] = Variable<String>(manifestId);
    map['manifest_revision'] = Variable<int>(manifestRevision);
    map['grant_id'] = Variable<String>(grantId);
    map['ruleset_version'] = Variable<String>(rulesetVersion);
    map['engine_spec_version'] = Variable<String>(engineSpecVersion);
    map['document'] = Variable<String>(document);
    return map;
  }

  AcceptedAnchorsCompanion toCompanion(bool nullToAbsent) {
    return AcceptedAnchorsCompanion(
      snapshotId: Value(snapshotId),
      anchorId: Value(anchorId),
      matchId: Value(matchId),
      recoveryGeneration: Value(recoveryGeneration),
      writerEpoch: Value(writerEpoch),
      eventSeq: Value(eventSeq),
      matchRevision: Value(matchRevision),
      manifestId: Value(manifestId),
      manifestRevision: Value(manifestRevision),
      grantId: Value(grantId),
      rulesetVersion: Value(rulesetVersion),
      engineSpecVersion: Value(engineSpecVersion),
      document: Value(document),
    );
  }

  factory AcceptedAnchor.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcceptedAnchor(
      snapshotId: serializer.fromJson<String>(json['snapshot_id']),
      anchorId: serializer.fromJson<String>(json['anchor_id']),
      matchId: serializer.fromJson<String>(json['match_id']),
      recoveryGeneration: serializer.fromJson<String>(
        json['recovery_generation'],
      ),
      writerEpoch: serializer.fromJson<int>(json['writer_epoch']),
      eventSeq: serializer.fromJson<int>(json['event_seq']),
      matchRevision: serializer.fromJson<int>(json['match_revision']),
      manifestId: serializer.fromJson<String>(json['manifest_id']),
      manifestRevision: serializer.fromJson<int>(json['manifest_revision']),
      grantId: serializer.fromJson<String>(json['grant_id']),
      rulesetVersion: serializer.fromJson<String>(json['ruleset_version']),
      engineSpecVersion: serializer.fromJson<String>(
        json['engine_spec_version'],
      ),
      document: serializer.fromJson<String>(json['document']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'snapshot_id': serializer.toJson<String>(snapshotId),
      'anchor_id': serializer.toJson<String>(anchorId),
      'match_id': serializer.toJson<String>(matchId),
      'recovery_generation': serializer.toJson<String>(recoveryGeneration),
      'writer_epoch': serializer.toJson<int>(writerEpoch),
      'event_seq': serializer.toJson<int>(eventSeq),
      'match_revision': serializer.toJson<int>(matchRevision),
      'manifest_id': serializer.toJson<String>(manifestId),
      'manifest_revision': serializer.toJson<int>(manifestRevision),
      'grant_id': serializer.toJson<String>(grantId),
      'ruleset_version': serializer.toJson<String>(rulesetVersion),
      'engine_spec_version': serializer.toJson<String>(engineSpecVersion),
      'document': serializer.toJson<String>(document),
    };
  }

  AcceptedAnchor copyWith({
    String? snapshotId,
    String? anchorId,
    String? matchId,
    String? recoveryGeneration,
    int? writerEpoch,
    int? eventSeq,
    int? matchRevision,
    String? manifestId,
    int? manifestRevision,
    String? grantId,
    String? rulesetVersion,
    String? engineSpecVersion,
    String? document,
  }) => AcceptedAnchor(
    snapshotId: snapshotId ?? this.snapshotId,
    anchorId: anchorId ?? this.anchorId,
    matchId: matchId ?? this.matchId,
    recoveryGeneration: recoveryGeneration ?? this.recoveryGeneration,
    writerEpoch: writerEpoch ?? this.writerEpoch,
    eventSeq: eventSeq ?? this.eventSeq,
    matchRevision: matchRevision ?? this.matchRevision,
    manifestId: manifestId ?? this.manifestId,
    manifestRevision: manifestRevision ?? this.manifestRevision,
    grantId: grantId ?? this.grantId,
    rulesetVersion: rulesetVersion ?? this.rulesetVersion,
    engineSpecVersion: engineSpecVersion ?? this.engineSpecVersion,
    document: document ?? this.document,
  );
  AcceptedAnchor copyWithCompanion(AcceptedAnchorsCompanion data) {
    return AcceptedAnchor(
      snapshotId: data.snapshotId.present
          ? data.snapshotId.value
          : this.snapshotId,
      anchorId: data.anchorId.present ? data.anchorId.value : this.anchorId,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      recoveryGeneration: data.recoveryGeneration.present
          ? data.recoveryGeneration.value
          : this.recoveryGeneration,
      writerEpoch: data.writerEpoch.present
          ? data.writerEpoch.value
          : this.writerEpoch,
      eventSeq: data.eventSeq.present ? data.eventSeq.value : this.eventSeq,
      matchRevision: data.matchRevision.present
          ? data.matchRevision.value
          : this.matchRevision,
      manifestId: data.manifestId.present
          ? data.manifestId.value
          : this.manifestId,
      manifestRevision: data.manifestRevision.present
          ? data.manifestRevision.value
          : this.manifestRevision,
      grantId: data.grantId.present ? data.grantId.value : this.grantId,
      rulesetVersion: data.rulesetVersion.present
          ? data.rulesetVersion.value
          : this.rulesetVersion,
      engineSpecVersion: data.engineSpecVersion.present
          ? data.engineSpecVersion.value
          : this.engineSpecVersion,
      document: data.document.present ? data.document.value : this.document,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcceptedAnchor(')
          ..write('snapshotId: $snapshotId, ')
          ..write('anchorId: $anchorId, ')
          ..write('matchId: $matchId, ')
          ..write('recoveryGeneration: $recoveryGeneration, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('matchRevision: $matchRevision, ')
          ..write('manifestId: $manifestId, ')
          ..write('manifestRevision: $manifestRevision, ')
          ..write('grantId: $grantId, ')
          ..write('rulesetVersion: $rulesetVersion, ')
          ..write('engineSpecVersion: $engineSpecVersion, ')
          ..write('document: $document')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    snapshotId,
    anchorId,
    matchId,
    recoveryGeneration,
    writerEpoch,
    eventSeq,
    matchRevision,
    manifestId,
    manifestRevision,
    grantId,
    rulesetVersion,
    engineSpecVersion,
    document,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcceptedAnchor &&
          other.snapshotId == this.snapshotId &&
          other.anchorId == this.anchorId &&
          other.matchId == this.matchId &&
          other.recoveryGeneration == this.recoveryGeneration &&
          other.writerEpoch == this.writerEpoch &&
          other.eventSeq == this.eventSeq &&
          other.matchRevision == this.matchRevision &&
          other.manifestId == this.manifestId &&
          other.manifestRevision == this.manifestRevision &&
          other.grantId == this.grantId &&
          other.rulesetVersion == this.rulesetVersion &&
          other.engineSpecVersion == this.engineSpecVersion &&
          other.document == this.document);
}

class AcceptedAnchorsCompanion extends UpdateCompanion<AcceptedAnchor> {
  final Value<String> snapshotId;
  final Value<String> anchorId;
  final Value<String> matchId;
  final Value<String> recoveryGeneration;
  final Value<int> writerEpoch;
  final Value<int> eventSeq;
  final Value<int> matchRevision;
  final Value<String> manifestId;
  final Value<int> manifestRevision;
  final Value<String> grantId;
  final Value<String> rulesetVersion;
  final Value<String> engineSpecVersion;
  final Value<String> document;
  final Value<int> rowid;
  const AcceptedAnchorsCompanion({
    this.snapshotId = const Value.absent(),
    this.anchorId = const Value.absent(),
    this.matchId = const Value.absent(),
    this.recoveryGeneration = const Value.absent(),
    this.writerEpoch = const Value.absent(),
    this.eventSeq = const Value.absent(),
    this.matchRevision = const Value.absent(),
    this.manifestId = const Value.absent(),
    this.manifestRevision = const Value.absent(),
    this.grantId = const Value.absent(),
    this.rulesetVersion = const Value.absent(),
    this.engineSpecVersion = const Value.absent(),
    this.document = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcceptedAnchorsCompanion.insert({
    required String snapshotId,
    required String anchorId,
    required String matchId,
    required String recoveryGeneration,
    required int writerEpoch,
    required int eventSeq,
    required int matchRevision,
    required String manifestId,
    required int manifestRevision,
    required String grantId,
    required String rulesetVersion,
    required String engineSpecVersion,
    required String document,
    this.rowid = const Value.absent(),
  }) : snapshotId = Value(snapshotId),
       anchorId = Value(anchorId),
       matchId = Value(matchId),
       recoveryGeneration = Value(recoveryGeneration),
       writerEpoch = Value(writerEpoch),
       eventSeq = Value(eventSeq),
       matchRevision = Value(matchRevision),
       manifestId = Value(manifestId),
       manifestRevision = Value(manifestRevision),
       grantId = Value(grantId),
       rulesetVersion = Value(rulesetVersion),
       engineSpecVersion = Value(engineSpecVersion),
       document = Value(document);
  static Insertable<AcceptedAnchor> custom({
    Expression<String>? snapshotId,
    Expression<String>? anchorId,
    Expression<String>? matchId,
    Expression<String>? recoveryGeneration,
    Expression<int>? writerEpoch,
    Expression<int>? eventSeq,
    Expression<int>? matchRevision,
    Expression<String>? manifestId,
    Expression<int>? manifestRevision,
    Expression<String>? grantId,
    Expression<String>? rulesetVersion,
    Expression<String>? engineSpecVersion,
    Expression<String>? document,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (snapshotId != null) 'snapshot_id': snapshotId,
      if (anchorId != null) 'anchor_id': anchorId,
      if (matchId != null) 'match_id': matchId,
      if (recoveryGeneration != null) 'recovery_generation': recoveryGeneration,
      if (writerEpoch != null) 'writer_epoch': writerEpoch,
      if (eventSeq != null) 'event_seq': eventSeq,
      if (matchRevision != null) 'match_revision': matchRevision,
      if (manifestId != null) 'manifest_id': manifestId,
      if (manifestRevision != null) 'manifest_revision': manifestRevision,
      if (grantId != null) 'grant_id': grantId,
      if (rulesetVersion != null) 'ruleset_version': rulesetVersion,
      if (engineSpecVersion != null) 'engine_spec_version': engineSpecVersion,
      if (document != null) 'document': document,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcceptedAnchorsCompanion copyWith({
    Value<String>? snapshotId,
    Value<String>? anchorId,
    Value<String>? matchId,
    Value<String>? recoveryGeneration,
    Value<int>? writerEpoch,
    Value<int>? eventSeq,
    Value<int>? matchRevision,
    Value<String>? manifestId,
    Value<int>? manifestRevision,
    Value<String>? grantId,
    Value<String>? rulesetVersion,
    Value<String>? engineSpecVersion,
    Value<String>? document,
    Value<int>? rowid,
  }) {
    return AcceptedAnchorsCompanion(
      snapshotId: snapshotId ?? this.snapshotId,
      anchorId: anchorId ?? this.anchorId,
      matchId: matchId ?? this.matchId,
      recoveryGeneration: recoveryGeneration ?? this.recoveryGeneration,
      writerEpoch: writerEpoch ?? this.writerEpoch,
      eventSeq: eventSeq ?? this.eventSeq,
      matchRevision: matchRevision ?? this.matchRevision,
      manifestId: manifestId ?? this.manifestId,
      manifestRevision: manifestRevision ?? this.manifestRevision,
      grantId: grantId ?? this.grantId,
      rulesetVersion: rulesetVersion ?? this.rulesetVersion,
      engineSpecVersion: engineSpecVersion ?? this.engineSpecVersion,
      document: document ?? this.document,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (snapshotId.present) {
      map['snapshot_id'] = Variable<String>(snapshotId.value);
    }
    if (anchorId.present) {
      map['anchor_id'] = Variable<String>(anchorId.value);
    }
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (recoveryGeneration.present) {
      map['recovery_generation'] = Variable<String>(recoveryGeneration.value);
    }
    if (writerEpoch.present) {
      map['writer_epoch'] = Variable<int>(writerEpoch.value);
    }
    if (eventSeq.present) {
      map['event_seq'] = Variable<int>(eventSeq.value);
    }
    if (matchRevision.present) {
      map['match_revision'] = Variable<int>(matchRevision.value);
    }
    if (manifestId.present) {
      map['manifest_id'] = Variable<String>(manifestId.value);
    }
    if (manifestRevision.present) {
      map['manifest_revision'] = Variable<int>(manifestRevision.value);
    }
    if (grantId.present) {
      map['grant_id'] = Variable<String>(grantId.value);
    }
    if (rulesetVersion.present) {
      map['ruleset_version'] = Variable<String>(rulesetVersion.value);
    }
    if (engineSpecVersion.present) {
      map['engine_spec_version'] = Variable<String>(engineSpecVersion.value);
    }
    if (document.present) {
      map['document'] = Variable<String>(document.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcceptedAnchorsCompanion(')
          ..write('snapshotId: $snapshotId, ')
          ..write('anchorId: $anchorId, ')
          ..write('matchId: $matchId, ')
          ..write('recoveryGeneration: $recoveryGeneration, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('matchRevision: $matchRevision, ')
          ..write('manifestId: $manifestId, ')
          ..write('manifestRevision: $manifestRevision, ')
          ..write('grantId: $grantId, ')
          ..write('rulesetVersion: $rulesetVersion, ')
          ..write('engineSpecVersion: $engineSpecVersion, ')
          ..write('document: $document, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class CandidateLog extends Table
    with TableInfo<CandidateLog, CandidateLogData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CandidateLog(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(event_id) = 36 AND event_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND event_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(event_id, \'-\', \'\')) = 32) PRIMARY KEY',
  );
  static const VerificationMeta _recoveryGenerationAtCreationMeta =
      const VerificationMeta('recoveryGenerationAtCreation');
  late final GeneratedColumn<String> recoveryGenerationAtCreation =
      GeneratedColumn<String>(
        'recovery_generation_at_creation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(recovery_generation_at_creation) = 36 AND recovery_generation_at_creation GLOB \'????????-????-4???-[89ab]???-????????????\' AND recovery_generation_at_creation NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(recovery_generation_at_creation, \'-\', \'\')) = 32)',
      );
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) REFERENCES local_matches(match_id)',
  );
  static const VerificationMeta _manifestIdMeta = const VerificationMeta(
    'manifestId',
  );
  late final GeneratedColumn<String> manifestId = GeneratedColumn<String>(
    'manifest_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(manifest_id) = 36 AND manifest_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND manifest_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(manifest_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _grantIdMeta = const VerificationMeta(
    'grantId',
  );
  late final GeneratedColumn<String> grantId = GeneratedColumn<String>(
    'grant_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(grant_id) = 36 AND grant_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND grant_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(grant_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _deviceIdMeta = const VerificationMeta(
    'deviceId',
  );
  late final GeneratedColumn<String> deviceId = GeneratedColumn<String>(
    'device_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(device_id) = 36 AND device_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND device_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(device_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _actorIdMeta = const VerificationMeta(
    'actorId',
  );
  late final GeneratedColumn<String> actorId = GeneratedColumn<String>(
    'actor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(actor_id) = 36 AND actor_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND actor_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(actor_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _manifestRevisionMeta = const VerificationMeta(
    'manifestRevision',
  );
  late final GeneratedColumn<int> manifestRevision = GeneratedColumn<int>(
    'manifest_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(manifest_revision) = \'integer\' AND manifest_revision BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _eventSeqMeta = const VerificationMeta(
    'eventSeq',
  );
  late final GeneratedColumn<int> eventSeq = GeneratedColumn<int>(
    'event_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(event_seq) = \'integer\' AND event_seq BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _writerEpochMeta = const VerificationMeta(
    'writerEpoch',
  );
  late final GeneratedColumn<int> writerEpoch = GeneratedColumn<int>(
    'writer_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(writer_epoch) = \'integer\' AND writer_epoch BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _baseMatchRevisionAtCreationMeta =
      const VerificationMeta('baseMatchRevisionAtCreation');
  late final GeneratedColumn<int> baseMatchRevisionAtCreation =
      GeneratedColumn<int>(
        'base_match_revision_at_creation',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (typeof(base_match_revision_at_creation) = \'integer\' AND base_match_revision_at_creation BETWEEN 0 AND 9007199254740991)',
      );
  static const VerificationMeta _anchorEventSeqAtCreationMeta =
      const VerificationMeta('anchorEventSeqAtCreation');
  late final GeneratedColumn<int> anchorEventSeqAtCreation =
      GeneratedColumn<int>(
        'anchor_event_seq_at_creation',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (typeof(anchor_event_seq_at_creation) = \'integer\' AND anchor_event_seq_at_creation BETWEEN 0 AND 9007199254740991)',
      );
  static const VerificationMeta _fingerprintMeta = const VerificationMeta(
    'fingerprint',
  );
  late final GeneratedColumn<String> fingerprint = GeneratedColumn<String>(
    'fingerprint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(fingerprint) = 64 AND fingerprint NOT GLOB \'*[^0-9a-f]*\')',
  );
  static const VerificationMeta _documentMeta = const VerificationMeta(
    'document',
  );
  late final GeneratedColumn<String> document = GeneratedColumn<String>(
    'document',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(document) AND json_type(document) = \'object\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    recoveryGenerationAtCreation,
    matchId,
    manifestId,
    grantId,
    deviceId,
    actorId,
    manifestRevision,
    eventSeq,
    writerEpoch,
    baseMatchRevisionAtCreation,
    anchorEventSeqAtCreation,
    fingerprint,
    document,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'candidate_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<CandidateLogData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('recovery_generation_at_creation')) {
      context.handle(
        _recoveryGenerationAtCreationMeta,
        recoveryGenerationAtCreation.isAcceptableOrUnknown(
          data['recovery_generation_at_creation']!,
          _recoveryGenerationAtCreationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recoveryGenerationAtCreationMeta);
    }
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('manifest_id')) {
      context.handle(
        _manifestIdMeta,
        manifestId.isAcceptableOrUnknown(data['manifest_id']!, _manifestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_manifestIdMeta);
    }
    if (data.containsKey('grant_id')) {
      context.handle(
        _grantIdMeta,
        grantId.isAcceptableOrUnknown(data['grant_id']!, _grantIdMeta),
      );
    } else if (isInserting) {
      context.missing(_grantIdMeta);
    }
    if (data.containsKey('device_id')) {
      context.handle(
        _deviceIdMeta,
        deviceId.isAcceptableOrUnknown(data['device_id']!, _deviceIdMeta),
      );
    } else if (isInserting) {
      context.missing(_deviceIdMeta);
    }
    if (data.containsKey('actor_id')) {
      context.handle(
        _actorIdMeta,
        actorId.isAcceptableOrUnknown(data['actor_id']!, _actorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_actorIdMeta);
    }
    if (data.containsKey('manifest_revision')) {
      context.handle(
        _manifestRevisionMeta,
        manifestRevision.isAcceptableOrUnknown(
          data['manifest_revision']!,
          _manifestRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_manifestRevisionMeta);
    }
    if (data.containsKey('event_seq')) {
      context.handle(
        _eventSeqMeta,
        eventSeq.isAcceptableOrUnknown(data['event_seq']!, _eventSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_eventSeqMeta);
    }
    if (data.containsKey('writer_epoch')) {
      context.handle(
        _writerEpochMeta,
        writerEpoch.isAcceptableOrUnknown(
          data['writer_epoch']!,
          _writerEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_writerEpochMeta);
    }
    if (data.containsKey('base_match_revision_at_creation')) {
      context.handle(
        _baseMatchRevisionAtCreationMeta,
        baseMatchRevisionAtCreation.isAcceptableOrUnknown(
          data['base_match_revision_at_creation']!,
          _baseMatchRevisionAtCreationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_baseMatchRevisionAtCreationMeta);
    }
    if (data.containsKey('anchor_event_seq_at_creation')) {
      context.handle(
        _anchorEventSeqAtCreationMeta,
        anchorEventSeqAtCreation.isAcceptableOrUnknown(
          data['anchor_event_seq_at_creation']!,
          _anchorEventSeqAtCreationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_anchorEventSeqAtCreationMeta);
    }
    if (data.containsKey('fingerprint')) {
      context.handle(
        _fingerprintMeta,
        fingerprint.isAcceptableOrUnknown(
          data['fingerprint']!,
          _fingerprintMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fingerprintMeta);
    }
    if (data.containsKey('document')) {
      context.handle(
        _documentMeta,
        document.isAcceptableOrUnknown(data['document']!, _documentMeta),
      );
    } else if (isInserting) {
      context.missing(_documentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  CandidateLogData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CandidateLogData(
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      recoveryGenerationAtCreation: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_generation_at_creation'],
      )!,
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      manifestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}manifest_id'],
      )!,
      grantId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}grant_id'],
      )!,
      deviceId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}device_id'],
      )!,
      actorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}actor_id'],
      )!,
      manifestRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}manifest_revision'],
      )!,
      eventSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_seq'],
      )!,
      writerEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}writer_epoch'],
      )!,
      baseMatchRevisionAtCreation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}base_match_revision_at_creation'],
      )!,
      anchorEventSeqAtCreation: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}anchor_event_seq_at_creation'],
      )!,
      fingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fingerprint'],
      )!,
      document: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document'],
      )!,
    );
  }

  @override
  CandidateLog createAlias(String alias) {
    return CandidateLog(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK(json_type(document, \'\$.event_id\') = \'text\' AND json_extract(document, \'\$.event_id\') IS event_id)',
    'CHECK(json_type(document, \'\$.recovery_generation_at_creation\') = \'text\' AND json_extract(document, \'\$.recovery_generation_at_creation\') IS recovery_generation_at_creation)',
    'CHECK(json_type(document, \'\$.match_id\') = \'text\' AND json_extract(document, \'\$.match_id\') IS match_id)',
    'CHECK(json_type(document, \'\$.manifest_id\') = \'text\' AND json_extract(document, \'\$.manifest_id\') IS manifest_id)',
    'CHECK(json_type(document, \'\$.grant_id\') = \'text\' AND json_extract(document, \'\$.grant_id\') IS grant_id)',
    'CHECK(json_type(document, \'\$.device_id\') = \'text\' AND json_extract(document, \'\$.device_id\') IS device_id)',
    'CHECK(json_type(document, \'\$.actor_id\') = \'text\' AND json_extract(document, \'\$.actor_id\') IS actor_id)',
    'CHECK(json_type(document, \'\$.manifest_revision\') = \'integer\' AND json_extract(document, \'\$.manifest_revision\') IS manifest_revision)',
    'CHECK(json_type(document, \'\$.event_seq\') = \'integer\' AND json_extract(document, \'\$.event_seq\') IS event_seq)',
    'CHECK(json_type(document, \'\$.writer_epoch\') = \'integer\' AND json_extract(document, \'\$.writer_epoch\') IS writer_epoch)',
    'CHECK(json_type(document, \'\$.base_match_revision_at_creation\') = \'integer\' AND json_extract(document, \'\$.base_match_revision_at_creation\') IS base_match_revision_at_creation)',
    'CHECK(json_type(document, \'\$.anchor_event_seq_at_creation\') = \'integer\' AND json_extract(document, \'\$.anchor_event_seq_at_creation\') IS anchor_event_seq_at_creation)',
    'CHECK(json_extract(document, \'\$.payload_version\') IS \'1\')',
    'CHECK(json_type(document, \'\$.payload\') IS \'object\')',
    'CHECK(json_type(document, \'\$.event_type\') IS \'text\')',
    'CHECK(json_type(document, \'\$.client_created_at\') IS \'text\')',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class CandidateLogData extends DataClass
    implements Insertable<CandidateLogData> {
  final String eventId;
  final String recoveryGenerationAtCreation;
  final String matchId;
  final String manifestId;
  final String grantId;
  final String deviceId;
  final String actorId;
  final int manifestRevision;
  final int eventSeq;
  final int writerEpoch;
  final int baseMatchRevisionAtCreation;
  final int anchorEventSeqAtCreation;
  final String fingerprint;
  final String document;
  const CandidateLogData({
    required this.eventId,
    required this.recoveryGenerationAtCreation,
    required this.matchId,
    required this.manifestId,
    required this.grantId,
    required this.deviceId,
    required this.actorId,
    required this.manifestRevision,
    required this.eventSeq,
    required this.writerEpoch,
    required this.baseMatchRevisionAtCreation,
    required this.anchorEventSeqAtCreation,
    required this.fingerprint,
    required this.document,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['recovery_generation_at_creation'] = Variable<String>(
      recoveryGenerationAtCreation,
    );
    map['match_id'] = Variable<String>(matchId);
    map['manifest_id'] = Variable<String>(manifestId);
    map['grant_id'] = Variable<String>(grantId);
    map['device_id'] = Variable<String>(deviceId);
    map['actor_id'] = Variable<String>(actorId);
    map['manifest_revision'] = Variable<int>(manifestRevision);
    map['event_seq'] = Variable<int>(eventSeq);
    map['writer_epoch'] = Variable<int>(writerEpoch);
    map['base_match_revision_at_creation'] = Variable<int>(
      baseMatchRevisionAtCreation,
    );
    map['anchor_event_seq_at_creation'] = Variable<int>(
      anchorEventSeqAtCreation,
    );
    map['fingerprint'] = Variable<String>(fingerprint);
    map['document'] = Variable<String>(document);
    return map;
  }

  CandidateLogCompanion toCompanion(bool nullToAbsent) {
    return CandidateLogCompanion(
      eventId: Value(eventId),
      recoveryGenerationAtCreation: Value(recoveryGenerationAtCreation),
      matchId: Value(matchId),
      manifestId: Value(manifestId),
      grantId: Value(grantId),
      deviceId: Value(deviceId),
      actorId: Value(actorId),
      manifestRevision: Value(manifestRevision),
      eventSeq: Value(eventSeq),
      writerEpoch: Value(writerEpoch),
      baseMatchRevisionAtCreation: Value(baseMatchRevisionAtCreation),
      anchorEventSeqAtCreation: Value(anchorEventSeqAtCreation),
      fingerprint: Value(fingerprint),
      document: Value(document),
    );
  }

  factory CandidateLogData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CandidateLogData(
      eventId: serializer.fromJson<String>(json['event_id']),
      recoveryGenerationAtCreation: serializer.fromJson<String>(
        json['recovery_generation_at_creation'],
      ),
      matchId: serializer.fromJson<String>(json['match_id']),
      manifestId: serializer.fromJson<String>(json['manifest_id']),
      grantId: serializer.fromJson<String>(json['grant_id']),
      deviceId: serializer.fromJson<String>(json['device_id']),
      actorId: serializer.fromJson<String>(json['actor_id']),
      manifestRevision: serializer.fromJson<int>(json['manifest_revision']),
      eventSeq: serializer.fromJson<int>(json['event_seq']),
      writerEpoch: serializer.fromJson<int>(json['writer_epoch']),
      baseMatchRevisionAtCreation: serializer.fromJson<int>(
        json['base_match_revision_at_creation'],
      ),
      anchorEventSeqAtCreation: serializer.fromJson<int>(
        json['anchor_event_seq_at_creation'],
      ),
      fingerprint: serializer.fromJson<String>(json['fingerprint']),
      document: serializer.fromJson<String>(json['document']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'event_id': serializer.toJson<String>(eventId),
      'recovery_generation_at_creation': serializer.toJson<String>(
        recoveryGenerationAtCreation,
      ),
      'match_id': serializer.toJson<String>(matchId),
      'manifest_id': serializer.toJson<String>(manifestId),
      'grant_id': serializer.toJson<String>(grantId),
      'device_id': serializer.toJson<String>(deviceId),
      'actor_id': serializer.toJson<String>(actorId),
      'manifest_revision': serializer.toJson<int>(manifestRevision),
      'event_seq': serializer.toJson<int>(eventSeq),
      'writer_epoch': serializer.toJson<int>(writerEpoch),
      'base_match_revision_at_creation': serializer.toJson<int>(
        baseMatchRevisionAtCreation,
      ),
      'anchor_event_seq_at_creation': serializer.toJson<int>(
        anchorEventSeqAtCreation,
      ),
      'fingerprint': serializer.toJson<String>(fingerprint),
      'document': serializer.toJson<String>(document),
    };
  }

  CandidateLogData copyWith({
    String? eventId,
    String? recoveryGenerationAtCreation,
    String? matchId,
    String? manifestId,
    String? grantId,
    String? deviceId,
    String? actorId,
    int? manifestRevision,
    int? eventSeq,
    int? writerEpoch,
    int? baseMatchRevisionAtCreation,
    int? anchorEventSeqAtCreation,
    String? fingerprint,
    String? document,
  }) => CandidateLogData(
    eventId: eventId ?? this.eventId,
    recoveryGenerationAtCreation:
        recoveryGenerationAtCreation ?? this.recoveryGenerationAtCreation,
    matchId: matchId ?? this.matchId,
    manifestId: manifestId ?? this.manifestId,
    grantId: grantId ?? this.grantId,
    deviceId: deviceId ?? this.deviceId,
    actorId: actorId ?? this.actorId,
    manifestRevision: manifestRevision ?? this.manifestRevision,
    eventSeq: eventSeq ?? this.eventSeq,
    writerEpoch: writerEpoch ?? this.writerEpoch,
    baseMatchRevisionAtCreation:
        baseMatchRevisionAtCreation ?? this.baseMatchRevisionAtCreation,
    anchorEventSeqAtCreation:
        anchorEventSeqAtCreation ?? this.anchorEventSeqAtCreation,
    fingerprint: fingerprint ?? this.fingerprint,
    document: document ?? this.document,
  );
  CandidateLogData copyWithCompanion(CandidateLogCompanion data) {
    return CandidateLogData(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      recoveryGenerationAtCreation: data.recoveryGenerationAtCreation.present
          ? data.recoveryGenerationAtCreation.value
          : this.recoveryGenerationAtCreation,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      manifestId: data.manifestId.present
          ? data.manifestId.value
          : this.manifestId,
      grantId: data.grantId.present ? data.grantId.value : this.grantId,
      deviceId: data.deviceId.present ? data.deviceId.value : this.deviceId,
      actorId: data.actorId.present ? data.actorId.value : this.actorId,
      manifestRevision: data.manifestRevision.present
          ? data.manifestRevision.value
          : this.manifestRevision,
      eventSeq: data.eventSeq.present ? data.eventSeq.value : this.eventSeq,
      writerEpoch: data.writerEpoch.present
          ? data.writerEpoch.value
          : this.writerEpoch,
      baseMatchRevisionAtCreation: data.baseMatchRevisionAtCreation.present
          ? data.baseMatchRevisionAtCreation.value
          : this.baseMatchRevisionAtCreation,
      anchorEventSeqAtCreation: data.anchorEventSeqAtCreation.present
          ? data.anchorEventSeqAtCreation.value
          : this.anchorEventSeqAtCreation,
      fingerprint: data.fingerprint.present
          ? data.fingerprint.value
          : this.fingerprint,
      document: data.document.present ? data.document.value : this.document,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CandidateLogData(')
          ..write('eventId: $eventId, ')
          ..write(
            'recoveryGenerationAtCreation: $recoveryGenerationAtCreation, ',
          )
          ..write('matchId: $matchId, ')
          ..write('manifestId: $manifestId, ')
          ..write('grantId: $grantId, ')
          ..write('deviceId: $deviceId, ')
          ..write('actorId: $actorId, ')
          ..write('manifestRevision: $manifestRevision, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('baseMatchRevisionAtCreation: $baseMatchRevisionAtCreation, ')
          ..write('anchorEventSeqAtCreation: $anchorEventSeqAtCreation, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('document: $document')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    recoveryGenerationAtCreation,
    matchId,
    manifestId,
    grantId,
    deviceId,
    actorId,
    manifestRevision,
    eventSeq,
    writerEpoch,
    baseMatchRevisionAtCreation,
    anchorEventSeqAtCreation,
    fingerprint,
    document,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CandidateLogData &&
          other.eventId == this.eventId &&
          other.recoveryGenerationAtCreation ==
              this.recoveryGenerationAtCreation &&
          other.matchId == this.matchId &&
          other.manifestId == this.manifestId &&
          other.grantId == this.grantId &&
          other.deviceId == this.deviceId &&
          other.actorId == this.actorId &&
          other.manifestRevision == this.manifestRevision &&
          other.eventSeq == this.eventSeq &&
          other.writerEpoch == this.writerEpoch &&
          other.baseMatchRevisionAtCreation ==
              this.baseMatchRevisionAtCreation &&
          other.anchorEventSeqAtCreation == this.anchorEventSeqAtCreation &&
          other.fingerprint == this.fingerprint &&
          other.document == this.document);
}

class CandidateLogCompanion extends UpdateCompanion<CandidateLogData> {
  final Value<String> eventId;
  final Value<String> recoveryGenerationAtCreation;
  final Value<String> matchId;
  final Value<String> manifestId;
  final Value<String> grantId;
  final Value<String> deviceId;
  final Value<String> actorId;
  final Value<int> manifestRevision;
  final Value<int> eventSeq;
  final Value<int> writerEpoch;
  final Value<int> baseMatchRevisionAtCreation;
  final Value<int> anchorEventSeqAtCreation;
  final Value<String> fingerprint;
  final Value<String> document;
  final Value<int> rowid;
  const CandidateLogCompanion({
    this.eventId = const Value.absent(),
    this.recoveryGenerationAtCreation = const Value.absent(),
    this.matchId = const Value.absent(),
    this.manifestId = const Value.absent(),
    this.grantId = const Value.absent(),
    this.deviceId = const Value.absent(),
    this.actorId = const Value.absent(),
    this.manifestRevision = const Value.absent(),
    this.eventSeq = const Value.absent(),
    this.writerEpoch = const Value.absent(),
    this.baseMatchRevisionAtCreation = const Value.absent(),
    this.anchorEventSeqAtCreation = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.document = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CandidateLogCompanion.insert({
    required String eventId,
    required String recoveryGenerationAtCreation,
    required String matchId,
    required String manifestId,
    required String grantId,
    required String deviceId,
    required String actorId,
    required int manifestRevision,
    required int eventSeq,
    required int writerEpoch,
    required int baseMatchRevisionAtCreation,
    required int anchorEventSeqAtCreation,
    required String fingerprint,
    required String document,
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       recoveryGenerationAtCreation = Value(recoveryGenerationAtCreation),
       matchId = Value(matchId),
       manifestId = Value(manifestId),
       grantId = Value(grantId),
       deviceId = Value(deviceId),
       actorId = Value(actorId),
       manifestRevision = Value(manifestRevision),
       eventSeq = Value(eventSeq),
       writerEpoch = Value(writerEpoch),
       baseMatchRevisionAtCreation = Value(baseMatchRevisionAtCreation),
       anchorEventSeqAtCreation = Value(anchorEventSeqAtCreation),
       fingerprint = Value(fingerprint),
       document = Value(document);
  static Insertable<CandidateLogData> custom({
    Expression<String>? eventId,
    Expression<String>? recoveryGenerationAtCreation,
    Expression<String>? matchId,
    Expression<String>? manifestId,
    Expression<String>? grantId,
    Expression<String>? deviceId,
    Expression<String>? actorId,
    Expression<int>? manifestRevision,
    Expression<int>? eventSeq,
    Expression<int>? writerEpoch,
    Expression<int>? baseMatchRevisionAtCreation,
    Expression<int>? anchorEventSeqAtCreation,
    Expression<String>? fingerprint,
    Expression<String>? document,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (recoveryGenerationAtCreation != null)
        'recovery_generation_at_creation': recoveryGenerationAtCreation,
      if (matchId != null) 'match_id': matchId,
      if (manifestId != null) 'manifest_id': manifestId,
      if (grantId != null) 'grant_id': grantId,
      if (deviceId != null) 'device_id': deviceId,
      if (actorId != null) 'actor_id': actorId,
      if (manifestRevision != null) 'manifest_revision': manifestRevision,
      if (eventSeq != null) 'event_seq': eventSeq,
      if (writerEpoch != null) 'writer_epoch': writerEpoch,
      if (baseMatchRevisionAtCreation != null)
        'base_match_revision_at_creation': baseMatchRevisionAtCreation,
      if (anchorEventSeqAtCreation != null)
        'anchor_event_seq_at_creation': anchorEventSeqAtCreation,
      if (fingerprint != null) 'fingerprint': fingerprint,
      if (document != null) 'document': document,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CandidateLogCompanion copyWith({
    Value<String>? eventId,
    Value<String>? recoveryGenerationAtCreation,
    Value<String>? matchId,
    Value<String>? manifestId,
    Value<String>? grantId,
    Value<String>? deviceId,
    Value<String>? actorId,
    Value<int>? manifestRevision,
    Value<int>? eventSeq,
    Value<int>? writerEpoch,
    Value<int>? baseMatchRevisionAtCreation,
    Value<int>? anchorEventSeqAtCreation,
    Value<String>? fingerprint,
    Value<String>? document,
    Value<int>? rowid,
  }) {
    return CandidateLogCompanion(
      eventId: eventId ?? this.eventId,
      recoveryGenerationAtCreation:
          recoveryGenerationAtCreation ?? this.recoveryGenerationAtCreation,
      matchId: matchId ?? this.matchId,
      manifestId: manifestId ?? this.manifestId,
      grantId: grantId ?? this.grantId,
      deviceId: deviceId ?? this.deviceId,
      actorId: actorId ?? this.actorId,
      manifestRevision: manifestRevision ?? this.manifestRevision,
      eventSeq: eventSeq ?? this.eventSeq,
      writerEpoch: writerEpoch ?? this.writerEpoch,
      baseMatchRevisionAtCreation:
          baseMatchRevisionAtCreation ?? this.baseMatchRevisionAtCreation,
      anchorEventSeqAtCreation:
          anchorEventSeqAtCreation ?? this.anchorEventSeqAtCreation,
      fingerprint: fingerprint ?? this.fingerprint,
      document: document ?? this.document,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (recoveryGenerationAtCreation.present) {
      map['recovery_generation_at_creation'] = Variable<String>(
        recoveryGenerationAtCreation.value,
      );
    }
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (manifestId.present) {
      map['manifest_id'] = Variable<String>(manifestId.value);
    }
    if (grantId.present) {
      map['grant_id'] = Variable<String>(grantId.value);
    }
    if (deviceId.present) {
      map['device_id'] = Variable<String>(deviceId.value);
    }
    if (actorId.present) {
      map['actor_id'] = Variable<String>(actorId.value);
    }
    if (manifestRevision.present) {
      map['manifest_revision'] = Variable<int>(manifestRevision.value);
    }
    if (eventSeq.present) {
      map['event_seq'] = Variable<int>(eventSeq.value);
    }
    if (writerEpoch.present) {
      map['writer_epoch'] = Variable<int>(writerEpoch.value);
    }
    if (baseMatchRevisionAtCreation.present) {
      map['base_match_revision_at_creation'] = Variable<int>(
        baseMatchRevisionAtCreation.value,
      );
    }
    if (anchorEventSeqAtCreation.present) {
      map['anchor_event_seq_at_creation'] = Variable<int>(
        anchorEventSeqAtCreation.value,
      );
    }
    if (fingerprint.present) {
      map['fingerprint'] = Variable<String>(fingerprint.value);
    }
    if (document.present) {
      map['document'] = Variable<String>(document.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CandidateLogCompanion(')
          ..write('eventId: $eventId, ')
          ..write(
            'recoveryGenerationAtCreation: $recoveryGenerationAtCreation, ',
          )
          ..write('matchId: $matchId, ')
          ..write('manifestId: $manifestId, ')
          ..write('grantId: $grantId, ')
          ..write('deviceId: $deviceId, ')
          ..write('actorId: $actorId, ')
          ..write('manifestRevision: $manifestRevision, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('baseMatchRevisionAtCreation: $baseMatchRevisionAtCreation, ')
          ..write('anchorEventSeqAtCreation: $anchorEventSeqAtCreation, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('document: $document, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class AcceptedReceipts extends Table
    with TableInfo<AcceptedReceipts, AcceptedReceipt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  AcceptedReceipts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(event_id) = 36 AND event_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND event_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(event_id, \'-\', \'\')) = 32)',
  );
  static const VerificationMeta _acceptedRecoveryGenerationMeta =
      const VerificationMeta('acceptedRecoveryGeneration');
  late final GeneratedColumn<String> acceptedRecoveryGeneration =
      GeneratedColumn<String>(
        'accepted_recovery_generation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(accepted_recovery_generation) = 36 AND accepted_recovery_generation GLOB \'????????-????-4???-[89ab]???-????????????\' AND accepted_recovery_generation NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(accepted_recovery_generation, \'-\', \'\')) = 32)',
      );
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) REFERENCES local_matches(match_id)',
  );
  static const VerificationMeta _eventSeqMeta = const VerificationMeta(
    'eventSeq',
  );
  late final GeneratedColumn<int> eventSeq = GeneratedColumn<int>(
    'event_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(event_seq) = \'integer\' AND event_seq BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _writerEpochAtAcceptanceMeta =
      const VerificationMeta('writerEpochAtAcceptance');
  late final GeneratedColumn<int> writerEpochAtAcceptance =
      GeneratedColumn<int>(
        'writer_epoch_at_acceptance',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (typeof(writer_epoch_at_acceptance) = \'integer\' AND writer_epoch_at_acceptance BETWEEN 1 AND 9007199254740991)',
      );
  static const VerificationMeta _acceptedMatchRevisionMeta =
      const VerificationMeta('acceptedMatchRevision');
  late final GeneratedColumn<int> acceptedMatchRevision = GeneratedColumn<int>(
    'accepted_match_revision',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(accepted_match_revision) = \'integer\' AND accepted_match_revision BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _fingerprintMeta = const VerificationMeta(
    'fingerprint',
  );
  late final GeneratedColumn<String> fingerprint = GeneratedColumn<String>(
    'fingerprint',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(fingerprint) = 64 AND fingerprint NOT GLOB \'*[^0-9a-f]*\')',
  );
  static const VerificationMeta _documentMeta = const VerificationMeta(
    'document',
  );
  late final GeneratedColumn<String> document = GeneratedColumn<String>(
    'document',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(document) AND json_type(document) = \'object\')',
  );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    acceptedRecoveryGeneration,
    matchId,
    eventSeq,
    writerEpochAtAcceptance,
    acceptedMatchRevision,
    fingerprint,
    document,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'accepted_receipts';
  @override
  VerificationContext validateIntegrity(
    Insertable<AcceptedReceipt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('accepted_recovery_generation')) {
      context.handle(
        _acceptedRecoveryGenerationMeta,
        acceptedRecoveryGeneration.isAcceptableOrUnknown(
          data['accepted_recovery_generation']!,
          _acceptedRecoveryGenerationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acceptedRecoveryGenerationMeta);
    }
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('event_seq')) {
      context.handle(
        _eventSeqMeta,
        eventSeq.isAcceptableOrUnknown(data['event_seq']!, _eventSeqMeta),
      );
    } else if (isInserting) {
      context.missing(_eventSeqMeta);
    }
    if (data.containsKey('writer_epoch_at_acceptance')) {
      context.handle(
        _writerEpochAtAcceptanceMeta,
        writerEpochAtAcceptance.isAcceptableOrUnknown(
          data['writer_epoch_at_acceptance']!,
          _writerEpochAtAcceptanceMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_writerEpochAtAcceptanceMeta);
    }
    if (data.containsKey('accepted_match_revision')) {
      context.handle(
        _acceptedMatchRevisionMeta,
        acceptedMatchRevision.isAcceptableOrUnknown(
          data['accepted_match_revision']!,
          _acceptedMatchRevisionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_acceptedMatchRevisionMeta);
    }
    if (data.containsKey('fingerprint')) {
      context.handle(
        _fingerprintMeta,
        fingerprint.isAcceptableOrUnknown(
          data['fingerprint']!,
          _fingerprintMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fingerprintMeta);
    }
    if (data.containsKey('document')) {
      context.handle(
        _documentMeta,
        document.isAcceptableOrUnknown(data['document']!, _documentMeta),
      );
    } else if (isInserting) {
      context.missing(_documentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {acceptedRecoveryGeneration, eventId};
  @override
  AcceptedReceipt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return AcceptedReceipt(
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      acceptedRecoveryGeneration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accepted_recovery_generation'],
      )!,
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      eventSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}event_seq'],
      )!,
      writerEpochAtAcceptance: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}writer_epoch_at_acceptance'],
      )!,
      acceptedMatchRevision: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}accepted_match_revision'],
      )!,
      fingerprint: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}fingerprint'],
      )!,
      document: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document'],
      )!,
    );
  }

  @override
  AcceptedReceipts createAlias(String alias) {
    return AcceptedReceipts(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY(accepted_recovery_generation, event_id)',
    'CHECK(json_type(document, \'\$.event_id\') IS \'text\' AND json_extract(document, \'\$.event_id\') IS event_id)',
    'CHECK(json_type(document, \'\$.accepted_recovery_generation\') IS \'text\' AND json_extract(document, \'\$.accepted_recovery_generation\') IS accepted_recovery_generation)',
    'CHECK(json_type(document, \'\$.match_id\') IS \'text\' AND json_extract(document, \'\$.match_id\') IS match_id)',
    'CHECK(json_type(document, \'\$.fingerprint\') IS \'text\' AND json_extract(document, \'\$.fingerprint\') IS fingerprint)',
    'CHECK(json_type(document, \'\$.event_seq\') IS \'integer\' AND json_extract(document, \'\$.event_seq\') IS event_seq)',
    'CHECK(json_type(document, \'\$.writer_epoch_at_acceptance\') IS \'integer\' AND json_extract(document, \'\$.writer_epoch_at_acceptance\') IS writer_epoch_at_acceptance)',
    'CHECK(json_type(document, \'\$.accepted_match_revision\') IS \'integer\' AND json_extract(document, \'\$.accepted_match_revision\') IS accepted_match_revision)',
    'CHECK(json_type(document, \'\$.accepted_at\') IS \'text\')',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class AcceptedReceipt extends DataClass implements Insertable<AcceptedReceipt> {
  final String eventId;
  final String acceptedRecoveryGeneration;
  final String matchId;
  final int eventSeq;
  final int writerEpochAtAcceptance;
  final int acceptedMatchRevision;
  final String fingerprint;
  final String document;
  const AcceptedReceipt({
    required this.eventId,
    required this.acceptedRecoveryGeneration,
    required this.matchId,
    required this.eventSeq,
    required this.writerEpochAtAcceptance,
    required this.acceptedMatchRevision,
    required this.fingerprint,
    required this.document,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['accepted_recovery_generation'] = Variable<String>(
      acceptedRecoveryGeneration,
    );
    map['match_id'] = Variable<String>(matchId);
    map['event_seq'] = Variable<int>(eventSeq);
    map['writer_epoch_at_acceptance'] = Variable<int>(writerEpochAtAcceptance);
    map['accepted_match_revision'] = Variable<int>(acceptedMatchRevision);
    map['fingerprint'] = Variable<String>(fingerprint);
    map['document'] = Variable<String>(document);
    return map;
  }

  AcceptedReceiptsCompanion toCompanion(bool nullToAbsent) {
    return AcceptedReceiptsCompanion(
      eventId: Value(eventId),
      acceptedRecoveryGeneration: Value(acceptedRecoveryGeneration),
      matchId: Value(matchId),
      eventSeq: Value(eventSeq),
      writerEpochAtAcceptance: Value(writerEpochAtAcceptance),
      acceptedMatchRevision: Value(acceptedMatchRevision),
      fingerprint: Value(fingerprint),
      document: Value(document),
    );
  }

  factory AcceptedReceipt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return AcceptedReceipt(
      eventId: serializer.fromJson<String>(json['event_id']),
      acceptedRecoveryGeneration: serializer.fromJson<String>(
        json['accepted_recovery_generation'],
      ),
      matchId: serializer.fromJson<String>(json['match_id']),
      eventSeq: serializer.fromJson<int>(json['event_seq']),
      writerEpochAtAcceptance: serializer.fromJson<int>(
        json['writer_epoch_at_acceptance'],
      ),
      acceptedMatchRevision: serializer.fromJson<int>(
        json['accepted_match_revision'],
      ),
      fingerprint: serializer.fromJson<String>(json['fingerprint']),
      document: serializer.fromJson<String>(json['document']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'event_id': serializer.toJson<String>(eventId),
      'accepted_recovery_generation': serializer.toJson<String>(
        acceptedRecoveryGeneration,
      ),
      'match_id': serializer.toJson<String>(matchId),
      'event_seq': serializer.toJson<int>(eventSeq),
      'writer_epoch_at_acceptance': serializer.toJson<int>(
        writerEpochAtAcceptance,
      ),
      'accepted_match_revision': serializer.toJson<int>(acceptedMatchRevision),
      'fingerprint': serializer.toJson<String>(fingerprint),
      'document': serializer.toJson<String>(document),
    };
  }

  AcceptedReceipt copyWith({
    String? eventId,
    String? acceptedRecoveryGeneration,
    String? matchId,
    int? eventSeq,
    int? writerEpochAtAcceptance,
    int? acceptedMatchRevision,
    String? fingerprint,
    String? document,
  }) => AcceptedReceipt(
    eventId: eventId ?? this.eventId,
    acceptedRecoveryGeneration:
        acceptedRecoveryGeneration ?? this.acceptedRecoveryGeneration,
    matchId: matchId ?? this.matchId,
    eventSeq: eventSeq ?? this.eventSeq,
    writerEpochAtAcceptance:
        writerEpochAtAcceptance ?? this.writerEpochAtAcceptance,
    acceptedMatchRevision: acceptedMatchRevision ?? this.acceptedMatchRevision,
    fingerprint: fingerprint ?? this.fingerprint,
    document: document ?? this.document,
  );
  AcceptedReceipt copyWithCompanion(AcceptedReceiptsCompanion data) {
    return AcceptedReceipt(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      acceptedRecoveryGeneration: data.acceptedRecoveryGeneration.present
          ? data.acceptedRecoveryGeneration.value
          : this.acceptedRecoveryGeneration,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      eventSeq: data.eventSeq.present ? data.eventSeq.value : this.eventSeq,
      writerEpochAtAcceptance: data.writerEpochAtAcceptance.present
          ? data.writerEpochAtAcceptance.value
          : this.writerEpochAtAcceptance,
      acceptedMatchRevision: data.acceptedMatchRevision.present
          ? data.acceptedMatchRevision.value
          : this.acceptedMatchRevision,
      fingerprint: data.fingerprint.present
          ? data.fingerprint.value
          : this.fingerprint,
      document: data.document.present ? data.document.value : this.document,
    );
  }

  @override
  String toString() {
    return (StringBuffer('AcceptedReceipt(')
          ..write('eventId: $eventId, ')
          ..write('acceptedRecoveryGeneration: $acceptedRecoveryGeneration, ')
          ..write('matchId: $matchId, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('writerEpochAtAcceptance: $writerEpochAtAcceptance, ')
          ..write('acceptedMatchRevision: $acceptedMatchRevision, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('document: $document')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    acceptedRecoveryGeneration,
    matchId,
    eventSeq,
    writerEpochAtAcceptance,
    acceptedMatchRevision,
    fingerprint,
    document,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is AcceptedReceipt &&
          other.eventId == this.eventId &&
          other.acceptedRecoveryGeneration == this.acceptedRecoveryGeneration &&
          other.matchId == this.matchId &&
          other.eventSeq == this.eventSeq &&
          other.writerEpochAtAcceptance == this.writerEpochAtAcceptance &&
          other.acceptedMatchRevision == this.acceptedMatchRevision &&
          other.fingerprint == this.fingerprint &&
          other.document == this.document);
}

class AcceptedReceiptsCompanion extends UpdateCompanion<AcceptedReceipt> {
  final Value<String> eventId;
  final Value<String> acceptedRecoveryGeneration;
  final Value<String> matchId;
  final Value<int> eventSeq;
  final Value<int> writerEpochAtAcceptance;
  final Value<int> acceptedMatchRevision;
  final Value<String> fingerprint;
  final Value<String> document;
  final Value<int> rowid;
  const AcceptedReceiptsCompanion({
    this.eventId = const Value.absent(),
    this.acceptedRecoveryGeneration = const Value.absent(),
    this.matchId = const Value.absent(),
    this.eventSeq = const Value.absent(),
    this.writerEpochAtAcceptance = const Value.absent(),
    this.acceptedMatchRevision = const Value.absent(),
    this.fingerprint = const Value.absent(),
    this.document = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  AcceptedReceiptsCompanion.insert({
    required String eventId,
    required String acceptedRecoveryGeneration,
    required String matchId,
    required int eventSeq,
    required int writerEpochAtAcceptance,
    required int acceptedMatchRevision,
    required String fingerprint,
    required String document,
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       acceptedRecoveryGeneration = Value(acceptedRecoveryGeneration),
       matchId = Value(matchId),
       eventSeq = Value(eventSeq),
       writerEpochAtAcceptance = Value(writerEpochAtAcceptance),
       acceptedMatchRevision = Value(acceptedMatchRevision),
       fingerprint = Value(fingerprint),
       document = Value(document);
  static Insertable<AcceptedReceipt> custom({
    Expression<String>? eventId,
    Expression<String>? acceptedRecoveryGeneration,
    Expression<String>? matchId,
    Expression<int>? eventSeq,
    Expression<int>? writerEpochAtAcceptance,
    Expression<int>? acceptedMatchRevision,
    Expression<String>? fingerprint,
    Expression<String>? document,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (acceptedRecoveryGeneration != null)
        'accepted_recovery_generation': acceptedRecoveryGeneration,
      if (matchId != null) 'match_id': matchId,
      if (eventSeq != null) 'event_seq': eventSeq,
      if (writerEpochAtAcceptance != null)
        'writer_epoch_at_acceptance': writerEpochAtAcceptance,
      if (acceptedMatchRevision != null)
        'accepted_match_revision': acceptedMatchRevision,
      if (fingerprint != null) 'fingerprint': fingerprint,
      if (document != null) 'document': document,
      if (rowid != null) 'rowid': rowid,
    });
  }

  AcceptedReceiptsCompanion copyWith({
    Value<String>? eventId,
    Value<String>? acceptedRecoveryGeneration,
    Value<String>? matchId,
    Value<int>? eventSeq,
    Value<int>? writerEpochAtAcceptance,
    Value<int>? acceptedMatchRevision,
    Value<String>? fingerprint,
    Value<String>? document,
    Value<int>? rowid,
  }) {
    return AcceptedReceiptsCompanion(
      eventId: eventId ?? this.eventId,
      acceptedRecoveryGeneration:
          acceptedRecoveryGeneration ?? this.acceptedRecoveryGeneration,
      matchId: matchId ?? this.matchId,
      eventSeq: eventSeq ?? this.eventSeq,
      writerEpochAtAcceptance:
          writerEpochAtAcceptance ?? this.writerEpochAtAcceptance,
      acceptedMatchRevision:
          acceptedMatchRevision ?? this.acceptedMatchRevision,
      fingerprint: fingerprint ?? this.fingerprint,
      document: document ?? this.document,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (acceptedRecoveryGeneration.present) {
      map['accepted_recovery_generation'] = Variable<String>(
        acceptedRecoveryGeneration.value,
      );
    }
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (eventSeq.present) {
      map['event_seq'] = Variable<int>(eventSeq.value);
    }
    if (writerEpochAtAcceptance.present) {
      map['writer_epoch_at_acceptance'] = Variable<int>(
        writerEpochAtAcceptance.value,
      );
    }
    if (acceptedMatchRevision.present) {
      map['accepted_match_revision'] = Variable<int>(
        acceptedMatchRevision.value,
      );
    }
    if (fingerprint.present) {
      map['fingerprint'] = Variable<String>(fingerprint.value);
    }
    if (document.present) {
      map['document'] = Variable<String>(document.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('AcceptedReceiptsCompanion(')
          ..write('eventId: $eventId, ')
          ..write('acceptedRecoveryGeneration: $acceptedRecoveryGeneration, ')
          ..write('matchId: $matchId, ')
          ..write('eventSeq: $eventSeq, ')
          ..write('writerEpochAtAcceptance: $writerEpochAtAcceptance, ')
          ..write('acceptedMatchRevision: $acceptedMatchRevision, ')
          ..write('fingerprint: $fingerprint, ')
          ..write('document: $document, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Outbox extends Table with TableInfo<Outbox, OutboxData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Outbox(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _eventIdMeta = const VerificationMeta(
    'eventId',
  );
  late final GeneratedColumn<String> eventId = GeneratedColumn<String>(
    'event_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(event_id) = 36 AND event_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND event_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(event_id, \'-\', \'\')) = 32) PRIMARY KEY REFERENCES candidate_log(event_id)',
  );
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'NOT NULL DEFAULT \'PENDING\' CHECK (status IN (\'PENDING\', \'SENDING\', \'ACKED\', \'CONFLICT\'))',
    defaultValue: const CustomExpression('\'PENDING\''),
  );
  static const VerificationMeta _attemptCountMeta = const VerificationMeta(
    'attemptCount',
  );
  late final GeneratedColumn<int> attemptCount = GeneratedColumn<int>(
    'attempt_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(attempt_count) = \'integer\' AND attempt_count BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _nextAttemptAtMeta = const VerificationMeta(
    'nextAttemptAt',
  );
  late final GeneratedColumn<String> nextAttemptAt = GeneratedColumn<String>(
    'next_attempt_at',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: '',
  );
  static const VerificationMeta _lastErrorCodeMeta = const VerificationMeta(
    'lastErrorCode',
  );
  late final GeneratedColumn<String> lastErrorCode = GeneratedColumn<String>(
    'last_error_code',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    $customConstraints: 'CHECK (last_error_code IS NULL OR(length(last_error_code) BETWEEN 1 AND 80 AND last_error_code NOT GLOB \'*[^A-Z0-9_]*\'))',
  );
  static const VerificationMeta _acceptedRecoveryGenerationMeta =
      const VerificationMeta('acceptedRecoveryGeneration');
  late final GeneratedColumn<String> acceptedRecoveryGeneration =
      GeneratedColumn<String>(
        'accepted_recovery_generation',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
        $customConstraints: '',
      );
  @override
  List<GeneratedColumn> get $columns => [
    eventId,
    status,
    attemptCount,
    nextAttemptAt,
    lastErrorCode,
    acceptedRecoveryGeneration,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'outbox';
  @override
  VerificationContext validateIntegrity(
    Insertable<OutboxData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('event_id')) {
      context.handle(
        _eventIdMeta,
        eventId.isAcceptableOrUnknown(data['event_id']!, _eventIdMeta),
      );
    } else if (isInserting) {
      context.missing(_eventIdMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    }
    if (data.containsKey('attempt_count')) {
      context.handle(
        _attemptCountMeta,
        attemptCount.isAcceptableOrUnknown(
          data['attempt_count']!,
          _attemptCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_attemptCountMeta);
    }
    if (data.containsKey('next_attempt_at')) {
      context.handle(
        _nextAttemptAtMeta,
        nextAttemptAt.isAcceptableOrUnknown(
          data['next_attempt_at']!,
          _nextAttemptAtMeta,
        ),
      );
    }
    if (data.containsKey('last_error_code')) {
      context.handle(
        _lastErrorCodeMeta,
        lastErrorCode.isAcceptableOrUnknown(
          data['last_error_code']!,
          _lastErrorCodeMeta,
        ),
      );
    }
    if (data.containsKey('accepted_recovery_generation')) {
      context.handle(
        _acceptedRecoveryGenerationMeta,
        acceptedRecoveryGeneration.isAcceptableOrUnknown(
          data['accepted_recovery_generation']!,
          _acceptedRecoveryGenerationMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {eventId};
  @override
  OutboxData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return OutboxData(
      eventId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}event_id'],
      )!,
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      attemptCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempt_count'],
      )!,
      nextAttemptAt: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}next_attempt_at'],
      ),
      lastErrorCode: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error_code'],
      ),
      acceptedRecoveryGeneration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}accepted_recovery_generation'],
      ),
    );
  }

  @override
  Outbox createAlias(String alias) {
    return Outbox(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'CHECK(status != \'ACKED\' OR accepted_recovery_generation IS NOT NULL)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class OutboxData extends DataClass implements Insertable<OutboxData> {
  final String eventId;
  final String status;
  final int attemptCount;
  final String? nextAttemptAt;
  final String? lastErrorCode;
  final String? acceptedRecoveryGeneration;
  const OutboxData({
    required this.eventId,
    required this.status,
    required this.attemptCount,
    this.nextAttemptAt,
    this.lastErrorCode,
    this.acceptedRecoveryGeneration,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['event_id'] = Variable<String>(eventId);
    map['status'] = Variable<String>(status);
    map['attempt_count'] = Variable<int>(attemptCount);
    if (!nullToAbsent || nextAttemptAt != null) {
      map['next_attempt_at'] = Variable<String>(nextAttemptAt);
    }
    if (!nullToAbsent || lastErrorCode != null) {
      map['last_error_code'] = Variable<String>(lastErrorCode);
    }
    if (!nullToAbsent || acceptedRecoveryGeneration != null) {
      map['accepted_recovery_generation'] = Variable<String>(
        acceptedRecoveryGeneration,
      );
    }
    return map;
  }

  OutboxCompanion toCompanion(bool nullToAbsent) {
    return OutboxCompanion(
      eventId: Value(eventId),
      status: Value(status),
      attemptCount: Value(attemptCount),
      nextAttemptAt: nextAttemptAt == null && nullToAbsent
          ? const Value.absent()
          : Value(nextAttemptAt),
      lastErrorCode: lastErrorCode == null && nullToAbsent
          ? const Value.absent()
          : Value(lastErrorCode),
      acceptedRecoveryGeneration:
          acceptedRecoveryGeneration == null && nullToAbsent
          ? const Value.absent()
          : Value(acceptedRecoveryGeneration),
    );
  }

  factory OutboxData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return OutboxData(
      eventId: serializer.fromJson<String>(json['event_id']),
      status: serializer.fromJson<String>(json['status']),
      attemptCount: serializer.fromJson<int>(json['attempt_count']),
      nextAttemptAt: serializer.fromJson<String?>(json['next_attempt_at']),
      lastErrorCode: serializer.fromJson<String?>(json['last_error_code']),
      acceptedRecoveryGeneration: serializer.fromJson<String?>(
        json['accepted_recovery_generation'],
      ),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'event_id': serializer.toJson<String>(eventId),
      'status': serializer.toJson<String>(status),
      'attempt_count': serializer.toJson<int>(attemptCount),
      'next_attempt_at': serializer.toJson<String?>(nextAttemptAt),
      'last_error_code': serializer.toJson<String?>(lastErrorCode),
      'accepted_recovery_generation': serializer.toJson<String?>(
        acceptedRecoveryGeneration,
      ),
    };
  }

  OutboxData copyWith({
    String? eventId,
    String? status,
    int? attemptCount,
    Value<String?> nextAttemptAt = const Value.absent(),
    Value<String?> lastErrorCode = const Value.absent(),
    Value<String?> acceptedRecoveryGeneration = const Value.absent(),
  }) => OutboxData(
    eventId: eventId ?? this.eventId,
    status: status ?? this.status,
    attemptCount: attemptCount ?? this.attemptCount,
    nextAttemptAt: nextAttemptAt.present
        ? nextAttemptAt.value
        : this.nextAttemptAt,
    lastErrorCode: lastErrorCode.present
        ? lastErrorCode.value
        : this.lastErrorCode,
    acceptedRecoveryGeneration: acceptedRecoveryGeneration.present
        ? acceptedRecoveryGeneration.value
        : this.acceptedRecoveryGeneration,
  );
  OutboxData copyWithCompanion(OutboxCompanion data) {
    return OutboxData(
      eventId: data.eventId.present ? data.eventId.value : this.eventId,
      status: data.status.present ? data.status.value : this.status,
      attemptCount: data.attemptCount.present
          ? data.attemptCount.value
          : this.attemptCount,
      nextAttemptAt: data.nextAttemptAt.present
          ? data.nextAttemptAt.value
          : this.nextAttemptAt,
      lastErrorCode: data.lastErrorCode.present
          ? data.lastErrorCode.value
          : this.lastErrorCode,
      acceptedRecoveryGeneration: data.acceptedRecoveryGeneration.present
          ? data.acceptedRecoveryGeneration.value
          : this.acceptedRecoveryGeneration,
    );
  }

  @override
  String toString() {
    return (StringBuffer('OutboxData(')
          ..write('eventId: $eventId, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastErrorCode: $lastErrorCode, ')
          ..write('acceptedRecoveryGeneration: $acceptedRecoveryGeneration')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    eventId,
    status,
    attemptCount,
    nextAttemptAt,
    lastErrorCode,
    acceptedRecoveryGeneration,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is OutboxData &&
          other.eventId == this.eventId &&
          other.status == this.status &&
          other.attemptCount == this.attemptCount &&
          other.nextAttemptAt == this.nextAttemptAt &&
          other.lastErrorCode == this.lastErrorCode &&
          other.acceptedRecoveryGeneration == this.acceptedRecoveryGeneration);
}

class OutboxCompanion extends UpdateCompanion<OutboxData> {
  final Value<String> eventId;
  final Value<String> status;
  final Value<int> attemptCount;
  final Value<String?> nextAttemptAt;
  final Value<String?> lastErrorCode;
  final Value<String?> acceptedRecoveryGeneration;
  final Value<int> rowid;
  const OutboxCompanion({
    this.eventId = const Value.absent(),
    this.status = const Value.absent(),
    this.attemptCount = const Value.absent(),
    this.nextAttemptAt = const Value.absent(),
    this.lastErrorCode = const Value.absent(),
    this.acceptedRecoveryGeneration = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  OutboxCompanion.insert({
    required String eventId,
    this.status = const Value.absent(),
    required int attemptCount,
    this.nextAttemptAt = const Value.absent(),
    this.lastErrorCode = const Value.absent(),
    this.acceptedRecoveryGeneration = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : eventId = Value(eventId),
       attemptCount = Value(attemptCount);
  static Insertable<OutboxData> custom({
    Expression<String>? eventId,
    Expression<String>? status,
    Expression<int>? attemptCount,
    Expression<String>? nextAttemptAt,
    Expression<String>? lastErrorCode,
    Expression<String>? acceptedRecoveryGeneration,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (eventId != null) 'event_id': eventId,
      if (status != null) 'status': status,
      if (attemptCount != null) 'attempt_count': attemptCount,
      if (nextAttemptAt != null) 'next_attempt_at': nextAttemptAt,
      if (lastErrorCode != null) 'last_error_code': lastErrorCode,
      if (acceptedRecoveryGeneration != null)
        'accepted_recovery_generation': acceptedRecoveryGeneration,
      if (rowid != null) 'rowid': rowid,
    });
  }

  OutboxCompanion copyWith({
    Value<String>? eventId,
    Value<String>? status,
    Value<int>? attemptCount,
    Value<String?>? nextAttemptAt,
    Value<String?>? lastErrorCode,
    Value<String?>? acceptedRecoveryGeneration,
    Value<int>? rowid,
  }) {
    return OutboxCompanion(
      eventId: eventId ?? this.eventId,
      status: status ?? this.status,
      attemptCount: attemptCount ?? this.attemptCount,
      nextAttemptAt: nextAttemptAt ?? this.nextAttemptAt,
      lastErrorCode: lastErrorCode ?? this.lastErrorCode,
      acceptedRecoveryGeneration:
          acceptedRecoveryGeneration ?? this.acceptedRecoveryGeneration,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (eventId.present) {
      map['event_id'] = Variable<String>(eventId.value);
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (attemptCount.present) {
      map['attempt_count'] = Variable<int>(attemptCount.value);
    }
    if (nextAttemptAt.present) {
      map['next_attempt_at'] = Variable<String>(nextAttemptAt.value);
    }
    if (lastErrorCode.present) {
      map['last_error_code'] = Variable<String>(lastErrorCode.value);
    }
    if (acceptedRecoveryGeneration.present) {
      map['accepted_recovery_generation'] = Variable<String>(
        acceptedRecoveryGeneration.value,
      );
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('OutboxCompanion(')
          ..write('eventId: $eventId, ')
          ..write('status: $status, ')
          ..write('attemptCount: $attemptCount, ')
          ..write('nextAttemptAt: $nextAttemptAt, ')
          ..write('lastErrorCode: $lastErrorCode, ')
          ..write('acceptedRecoveryGeneration: $acceptedRecoveryGeneration, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LocalHeads extends Table with TableInfo<LocalHeads, LocalHead> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LocalHeads(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) PRIMARY KEY REFERENCES local_matches(match_id)',
  );
  static const VerificationMeta _recoveryGenerationMeta =
      const VerificationMeta('recoveryGeneration');
  late final GeneratedColumn<String> recoveryGeneration =
      GeneratedColumn<String>(
        'recovery_generation',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        $customConstraints: 'NOT NULL CHECK (length(recovery_generation) = 36 AND recovery_generation GLOB \'????????-????-4???-[89ab]???-????????????\' AND recovery_generation NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(recovery_generation, \'-\', \'\')) = 32)',
      );
  static const VerificationMeta _writerEpochMeta = const VerificationMeta(
    'writerEpoch',
  );
  late final GeneratedColumn<int> writerEpoch = GeneratedColumn<int>(
    'writer_epoch',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(writer_epoch) = \'integer\' AND writer_epoch BETWEEN 1 AND 9007199254740991)',
  );
  static const VerificationMeta _lastCandidateSeqMeta = const VerificationMeta(
    'lastCandidateSeq',
  );
  late final GeneratedColumn<int> lastCandidateSeq = GeneratedColumn<int>(
    'last_candidate_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (typeof(last_candidate_seq) = \'integer\' AND last_candidate_seq BETWEEN 0 AND 9007199254740991)',
  );
  static const VerificationMeta _snapshotIdMeta = const VerificationMeta(
    'snapshotId',
  );
  late final GeneratedColumn<String> snapshotId = GeneratedColumn<String>(
    'snapshot_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(snapshot_id) = 36 AND snapshot_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND snapshot_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(snapshot_id, \'-\', \'\')) = 32) REFERENCES state_snapshots(snapshot_id)',
  );
  static const VerificationMeta _anchorIdMeta = const VerificationMeta(
    'anchorId',
  );
  late final GeneratedColumn<String> anchorId = GeneratedColumn<String>(
    'anchor_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(anchor_id) = 36 AND anchor_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND anchor_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(anchor_id, \'-\', \'\')) = 32) REFERENCES accepted_anchors(anchor_id)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    matchId,
    recoveryGeneration,
    writerEpoch,
    lastCandidateSeq,
    snapshotId,
    anchorId,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_heads';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalHead> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('recovery_generation')) {
      context.handle(
        _recoveryGenerationMeta,
        recoveryGeneration.isAcceptableOrUnknown(
          data['recovery_generation']!,
          _recoveryGenerationMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_recoveryGenerationMeta);
    }
    if (data.containsKey('writer_epoch')) {
      context.handle(
        _writerEpochMeta,
        writerEpoch.isAcceptableOrUnknown(
          data['writer_epoch']!,
          _writerEpochMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_writerEpochMeta);
    }
    if (data.containsKey('last_candidate_seq')) {
      context.handle(
        _lastCandidateSeqMeta,
        lastCandidateSeq.isAcceptableOrUnknown(
          data['last_candidate_seq']!,
          _lastCandidateSeqMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_lastCandidateSeqMeta);
    }
    if (data.containsKey('snapshot_id')) {
      context.handle(
        _snapshotIdMeta,
        snapshotId.isAcceptableOrUnknown(data['snapshot_id']!, _snapshotIdMeta),
      );
    } else if (isInserting) {
      context.missing(_snapshotIdMeta);
    }
    if (data.containsKey('anchor_id')) {
      context.handle(
        _anchorIdMeta,
        anchorId.isAcceptableOrUnknown(data['anchor_id']!, _anchorIdMeta),
      );
    } else if (isInserting) {
      context.missing(_anchorIdMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {matchId};
  @override
  LocalHead map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalHead(
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      recoveryGeneration: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}recovery_generation'],
      )!,
      writerEpoch: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}writer_epoch'],
      )!,
      lastCandidateSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}last_candidate_seq'],
      )!,
      snapshotId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}snapshot_id'],
      )!,
      anchorId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}anchor_id'],
      )!,
    );
  }

  @override
  LocalHeads createAlias(String alias) {
    return LocalHeads(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LocalHead extends DataClass implements Insertable<LocalHead> {
  final String matchId;
  final String recoveryGeneration;
  final int writerEpoch;
  final int lastCandidateSeq;
  final String snapshotId;
  final String anchorId;
  const LocalHead({
    required this.matchId,
    required this.recoveryGeneration,
    required this.writerEpoch,
    required this.lastCandidateSeq,
    required this.snapshotId,
    required this.anchorId,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['match_id'] = Variable<String>(matchId);
    map['recovery_generation'] = Variable<String>(recoveryGeneration);
    map['writer_epoch'] = Variable<int>(writerEpoch);
    map['last_candidate_seq'] = Variable<int>(lastCandidateSeq);
    map['snapshot_id'] = Variable<String>(snapshotId);
    map['anchor_id'] = Variable<String>(anchorId);
    return map;
  }

  LocalHeadsCompanion toCompanion(bool nullToAbsent) {
    return LocalHeadsCompanion(
      matchId: Value(matchId),
      recoveryGeneration: Value(recoveryGeneration),
      writerEpoch: Value(writerEpoch),
      lastCandidateSeq: Value(lastCandidateSeq),
      snapshotId: Value(snapshotId),
      anchorId: Value(anchorId),
    );
  }

  factory LocalHead.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalHead(
      matchId: serializer.fromJson<String>(json['match_id']),
      recoveryGeneration: serializer.fromJson<String>(
        json['recovery_generation'],
      ),
      writerEpoch: serializer.fromJson<int>(json['writer_epoch']),
      lastCandidateSeq: serializer.fromJson<int>(json['last_candidate_seq']),
      snapshotId: serializer.fromJson<String>(json['snapshot_id']),
      anchorId: serializer.fromJson<String>(json['anchor_id']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'match_id': serializer.toJson<String>(matchId),
      'recovery_generation': serializer.toJson<String>(recoveryGeneration),
      'writer_epoch': serializer.toJson<int>(writerEpoch),
      'last_candidate_seq': serializer.toJson<int>(lastCandidateSeq),
      'snapshot_id': serializer.toJson<String>(snapshotId),
      'anchor_id': serializer.toJson<String>(anchorId),
    };
  }

  LocalHead copyWith({
    String? matchId,
    String? recoveryGeneration,
    int? writerEpoch,
    int? lastCandidateSeq,
    String? snapshotId,
    String? anchorId,
  }) => LocalHead(
    matchId: matchId ?? this.matchId,
    recoveryGeneration: recoveryGeneration ?? this.recoveryGeneration,
    writerEpoch: writerEpoch ?? this.writerEpoch,
    lastCandidateSeq: lastCandidateSeq ?? this.lastCandidateSeq,
    snapshotId: snapshotId ?? this.snapshotId,
    anchorId: anchorId ?? this.anchorId,
  );
  LocalHead copyWithCompanion(LocalHeadsCompanion data) {
    return LocalHead(
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      recoveryGeneration: data.recoveryGeneration.present
          ? data.recoveryGeneration.value
          : this.recoveryGeneration,
      writerEpoch: data.writerEpoch.present
          ? data.writerEpoch.value
          : this.writerEpoch,
      lastCandidateSeq: data.lastCandidateSeq.present
          ? data.lastCandidateSeq.value
          : this.lastCandidateSeq,
      snapshotId: data.snapshotId.present
          ? data.snapshotId.value
          : this.snapshotId,
      anchorId: data.anchorId.present ? data.anchorId.value : this.anchorId,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalHead(')
          ..write('matchId: $matchId, ')
          ..write('recoveryGeneration: $recoveryGeneration, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('lastCandidateSeq: $lastCandidateSeq, ')
          ..write('snapshotId: $snapshotId, ')
          ..write('anchorId: $anchorId')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    matchId,
    recoveryGeneration,
    writerEpoch,
    lastCandidateSeq,
    snapshotId,
    anchorId,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalHead &&
          other.matchId == this.matchId &&
          other.recoveryGeneration == this.recoveryGeneration &&
          other.writerEpoch == this.writerEpoch &&
          other.lastCandidateSeq == this.lastCandidateSeq &&
          other.snapshotId == this.snapshotId &&
          other.anchorId == this.anchorId);
}

class LocalHeadsCompanion extends UpdateCompanion<LocalHead> {
  final Value<String> matchId;
  final Value<String> recoveryGeneration;
  final Value<int> writerEpoch;
  final Value<int> lastCandidateSeq;
  final Value<String> snapshotId;
  final Value<String> anchorId;
  final Value<int> rowid;
  const LocalHeadsCompanion({
    this.matchId = const Value.absent(),
    this.recoveryGeneration = const Value.absent(),
    this.writerEpoch = const Value.absent(),
    this.lastCandidateSeq = const Value.absent(),
    this.snapshotId = const Value.absent(),
    this.anchorId = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalHeadsCompanion.insert({
    required String matchId,
    required String recoveryGeneration,
    required int writerEpoch,
    required int lastCandidateSeq,
    required String snapshotId,
    required String anchorId,
    this.rowid = const Value.absent(),
  }) : matchId = Value(matchId),
       recoveryGeneration = Value(recoveryGeneration),
       writerEpoch = Value(writerEpoch),
       lastCandidateSeq = Value(lastCandidateSeq),
       snapshotId = Value(snapshotId),
       anchorId = Value(anchorId);
  static Insertable<LocalHead> custom({
    Expression<String>? matchId,
    Expression<String>? recoveryGeneration,
    Expression<int>? writerEpoch,
    Expression<int>? lastCandidateSeq,
    Expression<String>? snapshotId,
    Expression<String>? anchorId,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (matchId != null) 'match_id': matchId,
      if (recoveryGeneration != null) 'recovery_generation': recoveryGeneration,
      if (writerEpoch != null) 'writer_epoch': writerEpoch,
      if (lastCandidateSeq != null) 'last_candidate_seq': lastCandidateSeq,
      if (snapshotId != null) 'snapshot_id': snapshotId,
      if (anchorId != null) 'anchor_id': anchorId,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalHeadsCompanion copyWith({
    Value<String>? matchId,
    Value<String>? recoveryGeneration,
    Value<int>? writerEpoch,
    Value<int>? lastCandidateSeq,
    Value<String>? snapshotId,
    Value<String>? anchorId,
    Value<int>? rowid,
  }) {
    return LocalHeadsCompanion(
      matchId: matchId ?? this.matchId,
      recoveryGeneration: recoveryGeneration ?? this.recoveryGeneration,
      writerEpoch: writerEpoch ?? this.writerEpoch,
      lastCandidateSeq: lastCandidateSeq ?? this.lastCandidateSeq,
      snapshotId: snapshotId ?? this.snapshotId,
      anchorId: anchorId ?? this.anchorId,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (recoveryGeneration.present) {
      map['recovery_generation'] = Variable<String>(recoveryGeneration.value);
    }
    if (writerEpoch.present) {
      map['writer_epoch'] = Variable<int>(writerEpoch.value);
    }
    if (lastCandidateSeq.present) {
      map['last_candidate_seq'] = Variable<int>(lastCandidateSeq.value);
    }
    if (snapshotId.present) {
      map['snapshot_id'] = Variable<String>(snapshotId.value);
    }
    if (anchorId.present) {
      map['anchor_id'] = Variable<String>(anchorId.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalHeadsCompanion(')
          ..write('matchId: $matchId, ')
          ..write('recoveryGeneration: $recoveryGeneration, ')
          ..write('writerEpoch: $writerEpoch, ')
          ..write('lastCandidateSeq: $lastCandidateSeq, ')
          ..write('snapshotId: $snapshotId, ')
          ..write('anchorId: $anchorId, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class UploadAttempts extends Table
    with TableInfo<UploadAttempts, UploadAttempt> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  UploadAttempts(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _requestIdMeta = const VerificationMeta(
    'requestId',
  );
  late final GeneratedColumn<String> requestId = GeneratedColumn<String>(
    'request_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(request_id) = 36 AND request_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND request_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(request_id, \'-\', \'\')) = 32) PRIMARY KEY',
  );
  static const VerificationMeta _matchIdMeta = const VerificationMeta(
    'matchId',
  );
  late final GeneratedColumn<String> matchId = GeneratedColumn<String>(
    'match_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(match_id) = 36 AND match_id GLOB \'????????-????-4???-[89ab]???-????????????\' AND match_id NOT GLOB \'*[^0-9a-f-]*\' AND length("replace"(match_id, \'-\', \'\')) = 32) REFERENCES local_matches(match_id)',
  );
  static const VerificationMeta _documentMeta = const VerificationMeta(
    'document',
  );
  late final GeneratedColumn<String> document = GeneratedColumn<String>(
    'document',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (json_valid(document) AND json_type(document) = \'object\')',
  );
  @override
  List<GeneratedColumn> get $columns => [requestId, matchId, document];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'upload_attempts';
  @override
  VerificationContext validateIntegrity(
    Insertable<UploadAttempt> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('request_id')) {
      context.handle(
        _requestIdMeta,
        requestId.isAcceptableOrUnknown(data['request_id']!, _requestIdMeta),
      );
    } else if (isInserting) {
      context.missing(_requestIdMeta);
    }
    if (data.containsKey('match_id')) {
      context.handle(
        _matchIdMeta,
        matchId.isAcceptableOrUnknown(data['match_id']!, _matchIdMeta),
      );
    } else if (isInserting) {
      context.missing(_matchIdMeta);
    }
    if (data.containsKey('document')) {
      context.handle(
        _documentMeta,
        document.isAcceptableOrUnknown(data['document']!, _documentMeta),
      );
    } else if (isInserting) {
      context.missing(_documentMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {requestId};
  @override
  UploadAttempt map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UploadAttempt(
      requestId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}request_id'],
      )!,
      matchId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}match_id'],
      )!,
      document: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}document'],
      )!,
    );
  }

  @override
  UploadAttempts createAlias(String alias) {
    return UploadAttempts(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class UploadAttempt extends DataClass implements Insertable<UploadAttempt> {
  final String requestId;
  final String matchId;
  final String document;
  const UploadAttempt({
    required this.requestId,
    required this.matchId,
    required this.document,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['request_id'] = Variable<String>(requestId);
    map['match_id'] = Variable<String>(matchId);
    map['document'] = Variable<String>(document);
    return map;
  }

  UploadAttemptsCompanion toCompanion(bool nullToAbsent) {
    return UploadAttemptsCompanion(
      requestId: Value(requestId),
      matchId: Value(matchId),
      document: Value(document),
    );
  }

  factory UploadAttempt.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UploadAttempt(
      requestId: serializer.fromJson<String>(json['request_id']),
      matchId: serializer.fromJson<String>(json['match_id']),
      document: serializer.fromJson<String>(json['document']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'request_id': serializer.toJson<String>(requestId),
      'match_id': serializer.toJson<String>(matchId),
      'document': serializer.toJson<String>(document),
    };
  }

  UploadAttempt copyWith({
    String? requestId,
    String? matchId,
    String? document,
  }) => UploadAttempt(
    requestId: requestId ?? this.requestId,
    matchId: matchId ?? this.matchId,
    document: document ?? this.document,
  );
  UploadAttempt copyWithCompanion(UploadAttemptsCompanion data) {
    return UploadAttempt(
      requestId: data.requestId.present ? data.requestId.value : this.requestId,
      matchId: data.matchId.present ? data.matchId.value : this.matchId,
      document: data.document.present ? data.document.value : this.document,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UploadAttempt(')
          ..write('requestId: $requestId, ')
          ..write('matchId: $matchId, ')
          ..write('document: $document')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(requestId, matchId, document);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UploadAttempt &&
          other.requestId == this.requestId &&
          other.matchId == this.matchId &&
          other.document == this.document);
}

class UploadAttemptsCompanion extends UpdateCompanion<UploadAttempt> {
  final Value<String> requestId;
  final Value<String> matchId;
  final Value<String> document;
  final Value<int> rowid;
  const UploadAttemptsCompanion({
    this.requestId = const Value.absent(),
    this.matchId = const Value.absent(),
    this.document = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  UploadAttemptsCompanion.insert({
    required String requestId,
    required String matchId,
    required String document,
    this.rowid = const Value.absent(),
  }) : requestId = Value(requestId),
       matchId = Value(matchId),
       document = Value(document);
  static Insertable<UploadAttempt> custom({
    Expression<String>? requestId,
    Expression<String>? matchId,
    Expression<String>? document,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (requestId != null) 'request_id': requestId,
      if (matchId != null) 'match_id': matchId,
      if (document != null) 'document': document,
      if (rowid != null) 'rowid': rowid,
    });
  }

  UploadAttemptsCompanion copyWith({
    Value<String>? requestId,
    Value<String>? matchId,
    Value<String>? document,
    Value<int>? rowid,
  }) {
    return UploadAttemptsCompanion(
      requestId: requestId ?? this.requestId,
      matchId: matchId ?? this.matchId,
      document: document ?? this.document,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (requestId.present) {
      map['request_id'] = Variable<String>(requestId.value);
    }
    if (matchId.present) {
      map['match_id'] = Variable<String>(matchId.value);
    }
    if (document.present) {
      map['document'] = Variable<String>(document.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UploadAttemptsCompanion(')
          ..write('requestId: $requestId, ')
          ..write('matchId: $matchId, ')
          ..write('document: $document, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$LocalDatabase extends GeneratedDatabase {
  _$LocalDatabase(QueryExecutor e) : super(e);
  $LocalDatabaseManager get managers => $LocalDatabaseManager(this);
  late final LocalIdentity localIdentity = LocalIdentity(this);
  late final MatchCache matchCache = MatchCache(this);
  late final LocalMatches localMatches = LocalMatches(this);
  late final StateSnapshots stateSnapshots = StateSnapshots(this);
  late final AcceptedAnchors acceptedAnchors = AcceptedAnchors(this);
  late final CandidateLog candidateLog = CandidateLog(this);
  late final Index candidateBranch = Index(
    'candidate_branch',
    'CREATE INDEX candidate_branch ON candidate_log (match_id, recovery_generation_at_creation, writer_epoch, event_seq)',
  );
  late final AcceptedReceipts acceptedReceipts = AcceptedReceipts(this);
  late final Outbox outbox = Outbox(this);
  late final LocalHeads localHeads = LocalHeads(this);
  late final UploadAttempts uploadAttempts = UploadAttempts(this);
  late final Trigger localIdentityNoUpdate = Trigger(
    'CREATE TRIGGER local_identity_no_update BEFORE UPDATE ON local_identity BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'local_identity_no_update',
  );
  late final Trigger localIdentityNoDelete = Trigger(
    'CREATE TRIGGER local_identity_no_delete BEFORE DELETE ON local_identity BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'local_identity_no_delete',
  );
  late final Trigger localMatchesNoUpdate = Trigger(
    'CREATE TRIGGER local_matches_no_update BEFORE UPDATE ON local_matches BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'local_matches_no_update',
  );
  late final Trigger localMatchesNoDelete = Trigger(
    'CREATE TRIGGER local_matches_no_delete BEFORE DELETE ON local_matches BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'local_matches_no_delete',
  );
  late final Trigger matchCacheNoUpdate = Trigger(
    'CREATE TRIGGER match_cache_no_update BEFORE UPDATE ON match_cache BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'match_cache_no_update',
  );
  late final Trigger matchCacheNoDelete = Trigger(
    'CREATE TRIGGER match_cache_no_delete BEFORE DELETE ON match_cache BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'match_cache_no_delete',
  );
  late final Trigger acceptedAnchorsNoUpdate = Trigger(
    'CREATE TRIGGER accepted_anchors_no_update BEFORE UPDATE ON accepted_anchors BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'accepted_anchors_no_update',
  );
  late final Trigger acceptedAnchorsNoDelete = Trigger(
    'CREATE TRIGGER accepted_anchors_no_delete BEFORE DELETE ON accepted_anchors BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'accepted_anchors_no_delete',
  );
  late final Trigger candidateLogNoUpdate = Trigger(
    'CREATE TRIGGER candidate_log_no_update BEFORE UPDATE ON candidate_log BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'candidate_log_no_update',
  );
  late final Trigger candidateLogNoDelete = Trigger(
    'CREATE TRIGGER candidate_log_no_delete BEFORE DELETE ON candidate_log BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'candidate_log_no_delete',
  );
  late final Trigger stateSnapshotsNoUpdate = Trigger(
    'CREATE TRIGGER state_snapshots_no_update BEFORE UPDATE ON state_snapshots BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'state_snapshots_no_update',
  );
  late final Trigger stateSnapshotsNoDelete = Trigger(
    'CREATE TRIGGER state_snapshots_no_delete BEFORE DELETE ON state_snapshots BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'state_snapshots_no_delete',
  );
  late final Trigger acceptedReceiptsNoUpdate = Trigger(
    'CREATE TRIGGER accepted_receipts_no_update BEFORE UPDATE ON accepted_receipts BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'accepted_receipts_no_update',
  );
  late final Trigger acceptedReceiptsNoDelete = Trigger(
    'CREATE TRIGGER accepted_receipts_no_delete BEFORE DELETE ON accepted_receipts BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'accepted_receipts_no_delete',
  );
  late final Trigger uploadAttemptsNoUpdate = Trigger(
    'CREATE TRIGGER upload_attempts_no_update BEFORE UPDATE ON upload_attempts BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'upload_attempts_no_update',
  );
  late final Trigger uploadAttemptsNoDelete = Trigger(
    'CREATE TRIGGER upload_attempts_no_delete BEFORE DELETE ON upload_attempts BEGIN SELECT RAISE (ABORT, \'immutable local evidence\');END',
    'upload_attempts_no_delete',
  );
  late final Trigger matchCacheNoSecrets = Trigger(
    'CREATE TRIGGER match_cache_no_secrets BEFORE INSERT ON match_cache WHEN EXISTS (SELECT 1 FROM json_tree(NEW.document)WHERE lower("replace"("replace"("key", \'_\', \'\'), \'-\', \'\')) IN (\'password\', \'accesstoken\', \'refreshtoken\', \'secret\', \'grantsecret\', \'authorization\', \'cookie\', \'csrftoken\', \'bearertoken\', \'token\', \'credential\', \'privatekey\')) BEGIN SELECT RAISE (ABORT, \'credentials belong in secure storage\');END',
    'match_cache_no_secrets',
  );
  late final Trigger acceptedAnchorsNoSecrets = Trigger(
    'CREATE TRIGGER accepted_anchors_no_secrets BEFORE INSERT ON accepted_anchors WHEN EXISTS (SELECT 1 FROM json_tree(NEW.document)WHERE lower("replace"("replace"("key", \'_\', \'\'), \'-\', \'\')) IN (\'password\', \'accesstoken\', \'refreshtoken\', \'secret\', \'grantsecret\', \'authorization\', \'cookie\', \'csrftoken\', \'bearertoken\', \'token\', \'credential\', \'privatekey\')) BEGIN SELECT RAISE (ABORT, \'credentials belong in secure storage\');END',
    'accepted_anchors_no_secrets',
  );
  late final Trigger candidateLogNoSecrets = Trigger(
    'CREATE TRIGGER candidate_log_no_secrets BEFORE INSERT ON candidate_log WHEN EXISTS (SELECT 1 FROM json_tree(NEW.document)WHERE lower("replace"("replace"("key", \'_\', \'\'), \'-\', \'\')) IN (\'password\', \'accesstoken\', \'refreshtoken\', \'secret\', \'grantsecret\', \'authorization\', \'cookie\', \'csrftoken\', \'bearertoken\', \'token\', \'credential\', \'privatekey\')) BEGIN SELECT RAISE (ABORT, \'credentials belong in secure storage\');END',
    'candidate_log_no_secrets',
  );
  late final Trigger stateSnapshotsNoSecrets = Trigger(
    'CREATE TRIGGER state_snapshots_no_secrets BEFORE INSERT ON state_snapshots WHEN EXISTS (SELECT 1 FROM json_tree(NEW.state_json)WHERE lower("replace"("replace"("key", \'_\', \'\'), \'-\', \'\')) IN (\'password\', \'accesstoken\', \'refreshtoken\', \'secret\', \'grantsecret\', \'authorization\', \'cookie\', \'csrftoken\', \'bearertoken\', \'token\', \'credential\', \'privatekey\')) BEGIN SELECT RAISE (ABORT, \'credentials belong in secure storage\');END',
    'state_snapshots_no_secrets',
  );
  late final Trigger acceptedReceiptsNoSecrets = Trigger(
    'CREATE TRIGGER accepted_receipts_no_secrets BEFORE INSERT ON accepted_receipts WHEN EXISTS (SELECT 1 FROM json_tree(NEW.document)WHERE lower("replace"("replace"("key", \'_\', \'\'), \'-\', \'\')) IN (\'password\', \'accesstoken\', \'refreshtoken\', \'secret\', \'grantsecret\', \'authorization\', \'cookie\', \'csrftoken\', \'bearertoken\', \'token\', \'credential\', \'privatekey\')) BEGIN SELECT RAISE (ABORT, \'credentials belong in secure storage\');END',
    'accepted_receipts_no_secrets',
  );
  late final Trigger uploadAttemptsNoSecrets = Trigger(
    'CREATE TRIGGER upload_attempts_no_secrets BEFORE INSERT ON upload_attempts WHEN EXISTS (SELECT 1 FROM json_tree(NEW.document)WHERE lower("replace"("replace"("key", \'_\', \'\'), \'-\', \'\')) IN (\'password\', \'accesstoken\', \'refreshtoken\', \'secret\', \'grantsecret\', \'authorization\', \'cookie\', \'csrftoken\', \'bearertoken\', \'token\', \'credential\', \'privatekey\')) BEGIN SELECT RAISE (ABORT, \'credentials belong in secure storage\');END',
    'upload_attempts_no_secrets',
  );
  late final Trigger candidateScope = Trigger(
    'CREATE TRIGGER candidate_scope BEFORE INSERT ON candidate_log WHEN NOT EXISTS (SELECT 1 FROM local_identity WHERE actor_id = NEW.actor_id AND device_id = NEW.device_id) BEGIN SELECT RAISE (ABORT, \'candidate namespace mismatch\');END',
    'candidate_scope',
  );
  late final Trigger headBinding = Trigger(
    'CREATE TRIGGER head_binding BEFORE INSERT ON local_heads WHEN NOT EXISTS (SELECT 1 FROM state_snapshots AS s WHERE s.snapshot_id = NEW.snapshot_id AND s.match_id = NEW.match_id AND s.recovery_generation = NEW.recovery_generation AND s.writer_epoch = NEW.writer_epoch AND s.event_seq = NEW.last_candidate_seq) OR NOT EXISTS (SELECT 1 FROM accepted_anchors AS a WHERE a.anchor_id = NEW.anchor_id AND a.match_id = NEW.match_id AND a.recovery_generation = NEW.recovery_generation AND a.writer_epoch = NEW.writer_epoch) BEGIN SELECT RAISE (ABORT, \'head source mismatch\');END',
    'head_binding',
  );
  late final Trigger headUpdateBinding = Trigger(
    'CREATE TRIGGER head_update_binding BEFORE UPDATE ON local_heads WHEN NOT EXISTS (SELECT 1 FROM state_snapshots AS s WHERE s.snapshot_id = NEW.snapshot_id AND s.match_id = NEW.match_id AND s.recovery_generation = NEW.recovery_generation AND s.writer_epoch = NEW.writer_epoch AND s.event_seq = NEW.last_candidate_seq) OR NOT EXISTS (SELECT 1 FROM accepted_anchors AS a WHERE a.anchor_id = NEW.anchor_id AND a.match_id = NEW.match_id AND a.recovery_generation = NEW.recovery_generation AND a.writer_epoch = NEW.writer_epoch) BEGIN SELECT RAISE (ABORT, \'head source mismatch\');END',
    'head_update_binding',
  );
  late final Trigger outboxAckInsert = Trigger(
    'CREATE TRIGGER outbox_ack_insert BEFORE INSERT ON outbox WHEN NEW.status = \'ACKED\' AND NOT EXISTS (SELECT 1 FROM accepted_receipts AS r JOIN candidate_log AS c ON c.event_id = r.event_id WHERE r.event_id = NEW.event_id AND r.accepted_recovery_generation = NEW.accepted_recovery_generation AND r.match_id = c.match_id AND r.event_seq = c.event_seq AND r.fingerprint = c.fingerprint AND r.accepted_recovery_generation = c.recovery_generation_at_creation) BEGIN SELECT RAISE (ABORT, \'ACK requires matching receipt\');END',
    'outbox_ack_insert',
  );
  late final Trigger outboxAckUpdate = Trigger(
    'CREATE TRIGGER outbox_ack_update BEFORE UPDATE ON outbox WHEN NEW.event_id != OLD.event_id OR(NEW.status = \'ACKED\' AND NOT EXISTS (SELECT 1 FROM accepted_receipts AS r JOIN candidate_log AS c ON c.event_id = r.event_id WHERE r.event_id = NEW.event_id AND r.accepted_recovery_generation = NEW.accepted_recovery_generation AND r.match_id = c.match_id AND r.event_seq = c.event_seq AND r.fingerprint = c.fingerprint AND r.accepted_recovery_generation = c.recovery_generation_at_creation))BEGIN SELECT RAISE (ABORT, \'outbox identity or receipt mismatch\');END',
    'outbox_ack_update',
  );
  late final Trigger outboxNoDelete = Trigger(
    'CREATE TRIGGER outbox_no_delete BEFORE DELETE ON outbox BEGIN SELECT RAISE (ABORT, \'retain queue evidence\');END',
    'outbox_no_delete',
  );
  late final Trigger localHeadsNoDelete = Trigger(
    'CREATE TRIGGER local_heads_no_delete BEFORE DELETE ON local_heads BEGIN SELECT RAISE (ABORT, \'retain local head\');END',
    'local_heads_no_delete',
  );
  late final Trigger anchorSnapshotBinding = Trigger(
    'CREATE TRIGGER anchor_snapshot_binding BEFORE INSERT ON accepted_anchors WHEN NOT EXISTS (SELECT 1 FROM state_snapshots AS s WHERE s.snapshot_id = NEW.snapshot_id AND s.origin = \'ACCEPTED\' AND s.match_id = NEW.match_id AND s.recovery_generation = NEW.recovery_generation AND s.writer_epoch = NEW.writer_epoch AND s.event_seq = NEW.event_seq AND s.match_revision = NEW.match_revision AND s.manifest_id = NEW.manifest_id AND s.manifest_revision = NEW.manifest_revision AND s.grant_id = NEW.grant_id AND s.ruleset_version = NEW.ruleset_version AND s.engine_spec_version = NEW.engine_spec_version) BEGIN SELECT RAISE (ABORT, \'anchor snapshot source mismatch\');END',
    'anchor_snapshot_binding',
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    localIdentity,
    matchCache,
    localMatches,
    stateSnapshots,
    acceptedAnchors,
    candidateLog,
    candidateBranch,
    acceptedReceipts,
    outbox,
    localHeads,
    uploadAttempts,
    localIdentityNoUpdate,
    localIdentityNoDelete,
    localMatchesNoUpdate,
    localMatchesNoDelete,
    matchCacheNoUpdate,
    matchCacheNoDelete,
    acceptedAnchorsNoUpdate,
    acceptedAnchorsNoDelete,
    candidateLogNoUpdate,
    candidateLogNoDelete,
    stateSnapshotsNoUpdate,
    stateSnapshotsNoDelete,
    acceptedReceiptsNoUpdate,
    acceptedReceiptsNoDelete,
    uploadAttemptsNoUpdate,
    uploadAttemptsNoDelete,
    matchCacheNoSecrets,
    acceptedAnchorsNoSecrets,
    candidateLogNoSecrets,
    stateSnapshotsNoSecrets,
    acceptedReceiptsNoSecrets,
    uploadAttemptsNoSecrets,
    candidateScope,
    headBinding,
    headUpdateBinding,
    outboxAckInsert,
    outboxAckUpdate,
    outboxNoDelete,
    localHeadsNoDelete,
    anchorSnapshotBinding,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_identity',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_identity',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_matches',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_matches',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'match_cache',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'match_cache',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_anchors',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_anchors',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'candidate_log',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'candidate_log',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'state_snapshots',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'state_snapshots',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_receipts',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_receipts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'upload_attempts',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'upload_attempts',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'match_cache',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_anchors',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'candidate_log',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'state_snapshots',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_receipts',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'upload_attempts',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'candidate_log',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_heads',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_heads',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'outbox',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'outbox',
        limitUpdateKind: UpdateKind.update,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'outbox',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'local_heads',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'accepted_anchors',
        limitUpdateKind: UpdateKind.insert,
      ),
      result: [],
    ),
  ]);
  @override
  DriftDatabaseOptions get options =>
      const DriftDatabaseOptions(storeDateTimeAsText: true);
}

typedef $LocalIdentityCreateCompanionBuilder = LocalIdentityCompanion Function({
  Value<int> singleton,
  required String actorId,
  required String deviceId,
});
typedef $LocalIdentityUpdateCompanionBuilder = LocalIdentityCompanion Function({
  Value<int> singleton,
  Value<String> actorId,
  Value<String> deviceId,
});

class $LocalIdentityFilterComposer
    extends Composer<_$LocalDatabase, LocalIdentity> {
  $LocalIdentityFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get singleton => $composableBuilder(
    column: $table.singleton,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorId => $composableBuilder(
    column: $table.actorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );
}

class $LocalIdentityOrderingComposer
    extends Composer<_$LocalDatabase, LocalIdentity> {
  $LocalIdentityOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get singleton => $composableBuilder(
    column: $table.singleton,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorId => $composableBuilder(
    column: $table.actorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $LocalIdentityAnnotationComposer
    extends Composer<_$LocalDatabase, LocalIdentity> {
  $LocalIdentityAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get singleton =>
      $composableBuilder(column: $table.singleton, builder: (column) => column);

  GeneratedColumn<String> get actorId =>
      $composableBuilder(column: $table.actorId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);
}

class $LocalIdentityTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          LocalIdentity,
          LocalIdentityData,
          $LocalIdentityFilterComposer,
          $LocalIdentityOrderingComposer,
          $LocalIdentityAnnotationComposer,
          $LocalIdentityCreateCompanionBuilder,
          $LocalIdentityUpdateCompanionBuilder,
          (
            LocalIdentityData,
            BaseReferences<_$LocalDatabase, LocalIdentity, LocalIdentityData>,
          ),
          LocalIdentityData,
          PrefetchHooks Function()
        > {
  $LocalIdentityTableManager(_$LocalDatabase db, LocalIdentity table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LocalIdentityFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LocalIdentityOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LocalIdentityAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> singleton = const Value.absent(),
                Value<String> actorId = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
              }) => LocalIdentityCompanion(
                singleton: singleton,
                actorId: actorId,
                deviceId: deviceId,
              ),
          createCompanionCallback:
              ({
                Value<int> singleton = const Value.absent(),
                required String actorId,
                required String deviceId,
              }) => LocalIdentityCompanion.insert(
                singleton: singleton,
                actorId: actorId,
                deviceId: deviceId,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<LocalIdentity, LocalIdentityData>(table),
                  BaseReferences<
                    _$LocalDatabase,
                    LocalIdentity,
                    LocalIdentityData
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $LocalIdentityProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      LocalIdentity,
      LocalIdentityData,
      $LocalIdentityFilterComposer,
      $LocalIdentityOrderingComposer,
      $LocalIdentityAnnotationComposer,
      $LocalIdentityCreateCompanionBuilder,
      $LocalIdentityUpdateCompanionBuilder,
      (
        LocalIdentityData,
        BaseReferences<_$LocalDatabase, LocalIdentity, LocalIdentityData>,
      ),
      LocalIdentityData,
      PrefetchHooks Function()
    >;
typedef $MatchCacheCreateCompanionBuilder = MatchCacheCompanion Function({
  required String matchId,
  required int cacheRevision,
  required String tournamentId,
  required String divisionId,
  required String document,
  Value<int> rowid,
});
typedef $MatchCacheUpdateCompanionBuilder = MatchCacheCompanion Function({
  Value<String> matchId,
  Value<int> cacheRevision,
  Value<String> tournamentId,
  Value<String> divisionId,
  Value<String> document,
  Value<int> rowid,
});

class $MatchCacheFilterComposer extends Composer<_$LocalDatabase, MatchCache> {
  $MatchCacheFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get matchId => $composableBuilder(
    column: $table.matchId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get cacheRevision => $composableBuilder(
    column: $table.cacheRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get tournamentId => $composableBuilder(
    column: $table.tournamentId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get divisionId => $composableBuilder(
    column: $table.divisionId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnFilters(column),
  );
}

class $MatchCacheOrderingComposer
    extends Composer<_$LocalDatabase, MatchCache> {
  $MatchCacheOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get matchId => $composableBuilder(
    column: $table.matchId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get cacheRevision => $composableBuilder(
    column: $table.cacheRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get tournamentId => $composableBuilder(
    column: $table.tournamentId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get divisionId => $composableBuilder(
    column: $table.divisionId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnOrderings(column),
  );
}

class $MatchCacheAnnotationComposer
    extends Composer<_$LocalDatabase, MatchCache> {
  $MatchCacheAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get matchId =>
      $composableBuilder(column: $table.matchId, builder: (column) => column);

  GeneratedColumn<int> get cacheRevision => $composableBuilder(
    column: $table.cacheRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get tournamentId => $composableBuilder(
    column: $table.tournamentId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get divisionId => $composableBuilder(
    column: $table.divisionId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get document =>
      $composableBuilder(column: $table.document, builder: (column) => column);
}

class $MatchCacheTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          MatchCache,
          MatchCacheData,
          $MatchCacheFilterComposer,
          $MatchCacheOrderingComposer,
          $MatchCacheAnnotationComposer,
          $MatchCacheCreateCompanionBuilder,
          $MatchCacheUpdateCompanionBuilder,
          (
            MatchCacheData,
            BaseReferences<_$LocalDatabase, MatchCache, MatchCacheData>,
          ),
          MatchCacheData,
          PrefetchHooks Function()
        > {
  $MatchCacheTableManager(_$LocalDatabase db, MatchCache table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $MatchCacheFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $MatchCacheOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $MatchCacheAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> matchId = const Value.absent(),
                Value<int> cacheRevision = const Value.absent(),
                Value<String> tournamentId = const Value.absent(),
                Value<String> divisionId = const Value.absent(),
                Value<String> document = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => MatchCacheCompanion(
                matchId: matchId,
                cacheRevision: cacheRevision,
                tournamentId: tournamentId,
                divisionId: divisionId,
                document: document,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String matchId,
                required int cacheRevision,
                required String tournamentId,
                required String divisionId,
                required String document,
                Value<int> rowid = const Value.absent(),
              }) => MatchCacheCompanion.insert(
                matchId: matchId,
                cacheRevision: cacheRevision,
                tournamentId: tournamentId,
                divisionId: divisionId,
                document: document,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<MatchCache, MatchCacheData>(table),
                  BaseReferences<_$LocalDatabase, MatchCache, MatchCacheData>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $MatchCacheProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      MatchCache,
      MatchCacheData,
      $MatchCacheFilterComposer,
      $MatchCacheOrderingComposer,
      $MatchCacheAnnotationComposer,
      $MatchCacheCreateCompanionBuilder,
      $MatchCacheUpdateCompanionBuilder,
      (
        MatchCacheData,
        BaseReferences<_$LocalDatabase, MatchCache, MatchCacheData>,
      ),
      MatchCacheData,
      PrefetchHooks Function()
    >;
typedef $LocalMatchesCreateCompanionBuilder = LocalMatchesCompanion Function({
  required String matchId,
  Value<int> rowid,
});
typedef $LocalMatchesUpdateCompanionBuilder = LocalMatchesCompanion Function({
  Value<String> matchId,
  Value<int> rowid,
});

final class $LocalMatchesReferences
    extends BaseReferences<_$LocalDatabase, LocalMatches, LocalMatche> {
  $LocalMatchesReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<StateSnapshots, List<StateSnapshot>>
  _stateSnapshotsRefsTable(_$LocalDatabase db) => MultiTypedResultKey.fromTable(
    db.stateSnapshots,
    aliasName: 'local_matches__match_id__state_snapshots__match_id',
  );

  $StateSnapshotsProcessedTableManager get stateSnapshotsRefs {
    final manager = $StateSnapshotsTableManager($_db, $_db.stateSnapshots)
        .filter(
          (f) => f.matchId.matchId.sqlEquals($_itemColumn<String>('match_id')!),
        );

    final cache = $_typedResult.readTableOrNull(_stateSnapshotsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<AcceptedAnchors, List<AcceptedAnchor>>
  _acceptedAnchorsRefsTable(_$LocalDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.acceptedAnchors,
        aliasName: 'local_matches__match_id__accepted_anchors__match_id',
      );

  $AcceptedAnchorsProcessedTableManager get acceptedAnchorsRefs {
    final manager = $AcceptedAnchorsTableManager($_db, $_db.acceptedAnchors)
        .filter(
          (f) => f.matchId.matchId.sqlEquals($_itemColumn<String>('match_id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _acceptedAnchorsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<CandidateLog, List<CandidateLogData>>
  _candidateLogRefsTable(_$LocalDatabase db) => MultiTypedResultKey.fromTable(
    db.candidateLog,
    aliasName: 'local_matches__match_id__candidate_log__match_id',
  );

  $CandidateLogProcessedTableManager get candidateLogRefs {
    final manager = $CandidateLogTableManager($_db, $_db.candidateLog).filter(
      (f) => f.matchId.matchId.sqlEquals($_itemColumn<String>('match_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_candidateLogRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<AcceptedReceipts, List<AcceptedReceipt>>
  _acceptedReceiptsRefsTable(_$LocalDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.acceptedReceipts,
        aliasName: 'local_matches__match_id__accepted_receipts__match_id',
      );

  $AcceptedReceiptsProcessedTableManager get acceptedReceiptsRefs {
    final manager = $AcceptedReceiptsTableManager($_db, $_db.acceptedReceipts)
        .filter(
          (f) => f.matchId.matchId.sqlEquals($_itemColumn<String>('match_id')!),
        );

    final cache = $_typedResult.readTableOrNull(
      _acceptedReceiptsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<LocalHeads, List<LocalHead>> _localHeadsRefsTable(
    _$LocalDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.localHeads,
    aliasName: 'local_matches__match_id__local_heads__match_id',
  );

  $LocalHeadsProcessedTableManager get localHeadsRefs {
    final manager = $LocalHeadsTableManager($_db, $_db.localHeads).filter(
      (f) => f.matchId.matchId.sqlEquals($_itemColumn<String>('match_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_localHeadsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<UploadAttempts, List<UploadAttempt>>
  _uploadAttemptsRefsTable(_$LocalDatabase db) => MultiTypedResultKey.fromTable(
    db.uploadAttempts,
    aliasName: 'local_matches__match_id__upload_attempts__match_id',
  );

  $UploadAttemptsProcessedTableManager get uploadAttemptsRefs {
    final manager = $UploadAttemptsTableManager($_db, $_db.uploadAttempts)
        .filter(
          (f) => f.matchId.matchId.sqlEquals($_itemColumn<String>('match_id')!),
        );

    final cache = $_typedResult.readTableOrNull(_uploadAttemptsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $LocalMatchesFilterComposer
    extends Composer<_$LocalDatabase, LocalMatches> {
  $LocalMatchesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get matchId => $composableBuilder(
    column: $table.matchId,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> stateSnapshotsRefs(
    Expression<bool> Function($StateSnapshotsFilterComposer f) f,
  ) {
    final $StateSnapshotsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsFilterComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> acceptedAnchorsRefs(
    Expression<bool> Function($AcceptedAnchorsFilterComposer f) f,
  ) {
    final $AcceptedAnchorsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsFilterComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> candidateLogRefs(
    Expression<bool> Function($CandidateLogFilterComposer f) f,
  ) {
    final $CandidateLogFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.candidateLog,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CandidateLogFilterComposer(
            $db: $db,
            $table: $db.candidateLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> acceptedReceiptsRefs(
    Expression<bool> Function($AcceptedReceiptsFilterComposer f) f,
  ) {
    final $AcceptedReceiptsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.acceptedReceipts,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedReceiptsFilterComposer(
            $db: $db,
            $table: $db.acceptedReceipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> localHeadsRefs(
    Expression<bool> Function($LocalHeadsFilterComposer f) f,
  ) {
    final $LocalHeadsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localHeads,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalHeadsFilterComposer(
            $db: $db,
            $table: $db.localHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> uploadAttemptsRefs(
    Expression<bool> Function($UploadAttemptsFilterComposer f) f,
  ) {
    final $UploadAttemptsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.uploadAttempts,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $UploadAttemptsFilterComposer(
            $db: $db,
            $table: $db.uploadAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $LocalMatchesOrderingComposer
    extends Composer<_$LocalDatabase, LocalMatches> {
  $LocalMatchesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get matchId => $composableBuilder(
    column: $table.matchId,
    builder: (column) => ColumnOrderings(column),
  );
}

class $LocalMatchesAnnotationComposer
    extends Composer<_$LocalDatabase, LocalMatches> {
  $LocalMatchesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get matchId =>
      $composableBuilder(column: $table.matchId, builder: (column) => column);

  Expression<T> stateSnapshotsRefs<T extends Object>(
    Expression<T> Function($StateSnapshotsAnnotationComposer a) f,
  ) {
    final $StateSnapshotsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsAnnotationComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> acceptedAnchorsRefs<T extends Object>(
    Expression<T> Function($AcceptedAnchorsAnnotationComposer a) f,
  ) {
    final $AcceptedAnchorsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsAnnotationComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> candidateLogRefs<T extends Object>(
    Expression<T> Function($CandidateLogAnnotationComposer a) f,
  ) {
    final $CandidateLogAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.candidateLog,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CandidateLogAnnotationComposer(
            $db: $db,
            $table: $db.candidateLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> acceptedReceiptsRefs<T extends Object>(
    Expression<T> Function($AcceptedReceiptsAnnotationComposer a) f,
  ) {
    final $AcceptedReceiptsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.acceptedReceipts,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedReceiptsAnnotationComposer(
            $db: $db,
            $table: $db.acceptedReceipts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> localHeadsRefs<T extends Object>(
    Expression<T> Function($LocalHeadsAnnotationComposer a) f,
  ) {
    final $LocalHeadsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localHeads,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalHeadsAnnotationComposer(
            $db: $db,
            $table: $db.localHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> uploadAttemptsRefs<T extends Object>(
    Expression<T> Function($UploadAttemptsAnnotationComposer a) f,
  ) {
    final $UploadAttemptsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.uploadAttempts,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $UploadAttemptsAnnotationComposer(
            $db: $db,
            $table: $db.uploadAttempts,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $LocalMatchesTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          LocalMatches,
          LocalMatche,
          $LocalMatchesFilterComposer,
          $LocalMatchesOrderingComposer,
          $LocalMatchesAnnotationComposer,
          $LocalMatchesCreateCompanionBuilder,
          $LocalMatchesUpdateCompanionBuilder,
          (LocalMatche, $LocalMatchesReferences),
          LocalMatche,
          PrefetchHooks Function({
            bool stateSnapshotsRefs,
            bool acceptedAnchorsRefs,
            bool candidateLogRefs,
            bool acceptedReceiptsRefs,
            bool localHeadsRefs,
            bool uploadAttemptsRefs,
          })
        > {
  $LocalMatchesTableManager(_$LocalDatabase db, LocalMatches table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LocalMatchesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LocalMatchesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LocalMatchesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> matchId = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => LocalMatchesCompanion(matchId: matchId, rowid: rowid),
          createCompanionCallback: ({
            required String matchId,
            Value<int> rowid = const Value.absent(),
          }) => LocalMatchesCompanion.insert(matchId: matchId, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<LocalMatches, LocalMatche>(table),
                  $LocalMatchesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                stateSnapshotsRefs = false,
                acceptedAnchorsRefs = false,
                candidateLogRefs = false,
                acceptedReceiptsRefs = false,
                localHeadsRefs = false,
                uploadAttemptsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (stateSnapshotsRefs) db.stateSnapshots,
                    if (acceptedAnchorsRefs) db.acceptedAnchors,
                    if (candidateLogRefs) db.candidateLog,
                    if (acceptedReceiptsRefs) db.acceptedReceipts,
                    if (localHeadsRefs) db.localHeads,
                    if (uploadAttemptsRefs) db.uploadAttempts,
                  ],
                  addJoins: null,
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (stateSnapshotsRefs)
                        await $_getPrefetchedDataByColumns<
                          LocalMatche,
                          LocalMatches,
                          StateSnapshot,
                          StateSnapshots
                        >(
                          currentTable: table,
                          referencedTable: $LocalMatchesReferences
                              ._stateSnapshotsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LocalMatchesReferences(
                                db,
                                table,
                                p0,
                              ).stateSnapshotsRefs,
                          currentColumn: 'match_id',
                          referencedColumn: 'match_id',
                          typedResults: items,
                        ),
                      if (acceptedAnchorsRefs)
                        await $_getPrefetchedDataByColumns<
                          LocalMatche,
                          LocalMatches,
                          AcceptedAnchor,
                          AcceptedAnchors
                        >(
                          currentTable: table,
                          referencedTable: $LocalMatchesReferences
                              ._acceptedAnchorsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LocalMatchesReferences(
                                db,
                                table,
                                p0,
                              ).acceptedAnchorsRefs,
                          currentColumn: 'match_id',
                          referencedColumn: 'match_id',
                          typedResults: items,
                        ),
                      if (candidateLogRefs)
                        await $_getPrefetchedDataByColumns<
                          LocalMatche,
                          LocalMatches,
                          CandidateLogData,
                          CandidateLog
                        >(
                          currentTable: table,
                          referencedTable: $LocalMatchesReferences
                              ._candidateLogRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LocalMatchesReferences(
                                db,
                                table,
                                p0,
                              ).candidateLogRefs,
                          currentColumn: 'match_id',
                          referencedColumn: 'match_id',
                          typedResults: items,
                        ),
                      if (acceptedReceiptsRefs)
                        await $_getPrefetchedDataByColumns<
                          LocalMatche,
                          LocalMatches,
                          AcceptedReceipt,
                          AcceptedReceipts
                        >(
                          currentTable: table,
                          referencedTable: $LocalMatchesReferences
                              ._acceptedReceiptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LocalMatchesReferences(
                                db,
                                table,
                                p0,
                              ).acceptedReceiptsRefs,
                          currentColumn: 'match_id',
                          referencedColumn: 'match_id',
                          typedResults: items,
                        ),
                      if (localHeadsRefs)
                        await $_getPrefetchedDataByColumns<
                          LocalMatche,
                          LocalMatches,
                          LocalHead,
                          LocalHeads
                        >(
                          currentTable: table,
                          referencedTable: $LocalMatchesReferences
                              ._localHeadsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LocalMatchesReferences(
                                db,
                                table,
                                p0,
                              ).localHeadsRefs,
                          currentColumn: 'match_id',
                          referencedColumn: 'match_id',
                          typedResults: items,
                        ),
                      if (uploadAttemptsRefs)
                        await $_getPrefetchedDataByColumns<
                          LocalMatche,
                          LocalMatches,
                          UploadAttempt,
                          UploadAttempts
                        >(
                          currentTable: table,
                          referencedTable: $LocalMatchesReferences
                              ._uploadAttemptsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LocalMatchesReferences(
                                db,
                                table,
                                p0,
                              ).uploadAttemptsRefs,
                          currentColumn: 'match_id',
                          referencedColumn: 'match_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $LocalMatchesProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      LocalMatches,
      LocalMatche,
      $LocalMatchesFilterComposer,
      $LocalMatchesOrderingComposer,
      $LocalMatchesAnnotationComposer,
      $LocalMatchesCreateCompanionBuilder,
      $LocalMatchesUpdateCompanionBuilder,
      (LocalMatche, $LocalMatchesReferences),
      LocalMatche,
      PrefetchHooks Function({
        bool stateSnapshotsRefs,
        bool acceptedAnchorsRefs,
        bool candidateLogRefs,
        bool acceptedReceiptsRefs,
        bool localHeadsRefs,
        bool uploadAttemptsRefs,
      })
    >;
typedef $StateSnapshotsCreateCompanionBuilder =
    StateSnapshotsCompanion Function({
      required String snapshotId,
      required String matchId,
      required String recoveryGeneration,
      required int writerEpoch,
      required int eventSeq,
      required int matchRevision,
      required String manifestId,
      required int manifestRevision,
      required String grantId,
      required String rulesetVersion,
      required String engineSpecVersion,
      required String origin,
      required String stateJson,
      Value<int> rowid,
    });
typedef $StateSnapshotsUpdateCompanionBuilder =
    StateSnapshotsCompanion Function({
      Value<String> snapshotId,
      Value<String> matchId,
      Value<String> recoveryGeneration,
      Value<int> writerEpoch,
      Value<int> eventSeq,
      Value<int> matchRevision,
      Value<String> manifestId,
      Value<int> manifestRevision,
      Value<String> grantId,
      Value<String> rulesetVersion,
      Value<String> engineSpecVersion,
      Value<String> origin,
      Value<String> stateJson,
      Value<int> rowid,
    });

final class $StateSnapshotsReferences
    extends BaseReferences<_$LocalDatabase, StateSnapshots, StateSnapshot> {
  $StateSnapshotsReferences(super.$_db, super.$_table, super.$_typedResult);

  static LocalMatches _matchIdTable(_$LocalDatabase db) => db.localMatches
      .createAlias('state_snapshots__match_id__local_matches__match_id');

  $LocalMatchesProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $LocalMatchesTableManager(
      $_db,
      $_db.localMatches,
    ).filter((f) => f.matchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<AcceptedAnchors, List<AcceptedAnchor>>
  _acceptedAnchorsRefsTable(_$LocalDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.acceptedAnchors,
        aliasName:
            'state_snapshots__snapshot_id__accepted_anchors__snapshot_id',
      );

  $AcceptedAnchorsProcessedTableManager get acceptedAnchorsRefs {
    final manager = $AcceptedAnchorsTableManager($_db, $_db.acceptedAnchors)
        .filter(
          (f) => f.snapshotId.snapshotId.sqlEquals(
            $_itemColumn<String>('snapshot_id')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _acceptedAnchorsRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<LocalHeads, List<LocalHead>> _localHeadsRefsTable(
    _$LocalDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.localHeads,
    aliasName: 'state_snapshots__snapshot_id__local_heads__snapshot_id',
  );

  $LocalHeadsProcessedTableManager get localHeadsRefs {
    final manager = $LocalHeadsTableManager($_db, $_db.localHeads).filter(
      (f) => f.snapshotId.snapshotId.sqlEquals(
        $_itemColumn<String>('snapshot_id')!,
      ),
    );

    final cache = $_typedResult.readTableOrNull(_localHeadsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $StateSnapshotsFilterComposer
    extends Composer<_$LocalDatabase, StateSnapshots> {
  $StateSnapshotsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get snapshotId => $composableBuilder(
    column: $table.snapshotId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get matchRevision => $composableBuilder(
    column: $table.matchRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grantId => $composableBuilder(
    column: $table.grantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rulesetVersion => $composableBuilder(
    column: $table.rulesetVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get engineSpecVersion => $composableBuilder(
    column: $table.engineSpecVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get stateJson => $composableBuilder(
    column: $table.stateJson,
    builder: (column) => ColumnFilters(column),
  );

  $LocalMatchesFilterComposer get matchId {
    final $LocalMatchesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesFilterComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> acceptedAnchorsRefs(
    Expression<bool> Function($AcceptedAnchorsFilterComposer f) f,
  ) {
    final $AcceptedAnchorsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsFilterComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> localHeadsRefs(
    Expression<bool> Function($LocalHeadsFilterComposer f) f,
  ) {
    final $LocalHeadsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.localHeads,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalHeadsFilterComposer(
            $db: $db,
            $table: $db.localHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $StateSnapshotsOrderingComposer
    extends Composer<_$LocalDatabase, StateSnapshots> {
  $StateSnapshotsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get snapshotId => $composableBuilder(
    column: $table.snapshotId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get matchRevision => $composableBuilder(
    column: $table.matchRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grantId => $composableBuilder(
    column: $table.grantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rulesetVersion => $composableBuilder(
    column: $table.rulesetVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get engineSpecVersion => $composableBuilder(
    column: $table.engineSpecVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get origin => $composableBuilder(
    column: $table.origin,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get stateJson => $composableBuilder(
    column: $table.stateJson,
    builder: (column) => ColumnOrderings(column),
  );

  $LocalMatchesOrderingComposer get matchId {
    final $LocalMatchesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesOrderingComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $StateSnapshotsAnnotationComposer
    extends Composer<_$LocalDatabase, StateSnapshots> {
  $StateSnapshotsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get snapshotId => $composableBuilder(
    column: $table.snapshotId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eventSeq =>
      $composableBuilder(column: $table.eventSeq, builder: (column) => column);

  GeneratedColumn<int> get matchRevision => $composableBuilder(
    column: $table.matchRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grantId =>
      $composableBuilder(column: $table.grantId, builder: (column) => column);

  GeneratedColumn<String> get rulesetVersion => $composableBuilder(
    column: $table.rulesetVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get engineSpecVersion => $composableBuilder(
    column: $table.engineSpecVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get origin =>
      $composableBuilder(column: $table.origin, builder: (column) => column);

  GeneratedColumn<String> get stateJson =>
      $composableBuilder(column: $table.stateJson, builder: (column) => column);

  $LocalMatchesAnnotationComposer get matchId {
    final $LocalMatchesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesAnnotationComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> acceptedAnchorsRefs<T extends Object>(
    Expression<T> Function($AcceptedAnchorsAnnotationComposer a) f,
  ) {
    final $AcceptedAnchorsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsAnnotationComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> localHeadsRefs<T extends Object>(
    Expression<T> Function($LocalHeadsAnnotationComposer a) f,
  ) {
    final $LocalHeadsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.localHeads,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalHeadsAnnotationComposer(
            $db: $db,
            $table: $db.localHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $StateSnapshotsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          StateSnapshots,
          StateSnapshot,
          $StateSnapshotsFilterComposer,
          $StateSnapshotsOrderingComposer,
          $StateSnapshotsAnnotationComposer,
          $StateSnapshotsCreateCompanionBuilder,
          $StateSnapshotsUpdateCompanionBuilder,
          (StateSnapshot, $StateSnapshotsReferences),
          StateSnapshot,
          PrefetchHooks Function({
            bool matchId,
            bool acceptedAnchorsRefs,
            bool localHeadsRefs,
          })
        > {
  $StateSnapshotsTableManager(_$LocalDatabase db, StateSnapshots table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $StateSnapshotsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $StateSnapshotsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $StateSnapshotsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> snapshotId = const Value.absent(),
                Value<String> matchId = const Value.absent(),
                Value<String> recoveryGeneration = const Value.absent(),
                Value<int> writerEpoch = const Value.absent(),
                Value<int> eventSeq = const Value.absent(),
                Value<int> matchRevision = const Value.absent(),
                Value<String> manifestId = const Value.absent(),
                Value<int> manifestRevision = const Value.absent(),
                Value<String> grantId = const Value.absent(),
                Value<String> rulesetVersion = const Value.absent(),
                Value<String> engineSpecVersion = const Value.absent(),
                Value<String> origin = const Value.absent(),
                Value<String> stateJson = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => StateSnapshotsCompanion(
                snapshotId: snapshotId,
                matchId: matchId,
                recoveryGeneration: recoveryGeneration,
                writerEpoch: writerEpoch,
                eventSeq: eventSeq,
                matchRevision: matchRevision,
                manifestId: manifestId,
                manifestRevision: manifestRevision,
                grantId: grantId,
                rulesetVersion: rulesetVersion,
                engineSpecVersion: engineSpecVersion,
                origin: origin,
                stateJson: stateJson,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String snapshotId,
                required String matchId,
                required String recoveryGeneration,
                required int writerEpoch,
                required int eventSeq,
                required int matchRevision,
                required String manifestId,
                required int manifestRevision,
                required String grantId,
                required String rulesetVersion,
                required String engineSpecVersion,
                required String origin,
                required String stateJson,
                Value<int> rowid = const Value.absent(),
              }) => StateSnapshotsCompanion.insert(
                snapshotId: snapshotId,
                matchId: matchId,
                recoveryGeneration: recoveryGeneration,
                writerEpoch: writerEpoch,
                eventSeq: eventSeq,
                matchRevision: matchRevision,
                manifestId: manifestId,
                manifestRevision: manifestRevision,
                grantId: grantId,
                rulesetVersion: rulesetVersion,
                engineSpecVersion: engineSpecVersion,
                origin: origin,
                stateJson: stateJson,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<StateSnapshots, StateSnapshot>(table),
                  $StateSnapshotsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                matchId = false,
                acceptedAnchorsRefs = false,
                localHeadsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (acceptedAnchorsRefs) db.acceptedAnchors,
                    if (localHeadsRefs) db.localHeads,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (matchId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.matchId,
                            referencedTable: $StateSnapshotsReferences
                                ._matchIdTable(db),
                            referencedColumn: $StateSnapshotsReferences
                                ._matchIdTable(db)
                                .matchId,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (acceptedAnchorsRefs)
                        await $_getPrefetchedDataByColumns<
                          StateSnapshot,
                          StateSnapshots,
                          AcceptedAnchor,
                          AcceptedAnchors
                        >(
                          currentTable: table,
                          referencedTable: $StateSnapshotsReferences
                              ._acceptedAnchorsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $StateSnapshotsReferences(
                                db,
                                table,
                                p0,
                              ).acceptedAnchorsRefs,
                          currentColumn: 'snapshot_id',
                          referencedColumn: 'snapshot_id',
                          typedResults: items,
                        ),
                      if (localHeadsRefs)
                        await $_getPrefetchedDataByColumns<
                          StateSnapshot,
                          StateSnapshots,
                          LocalHead,
                          LocalHeads
                        >(
                          currentTable: table,
                          referencedTable: $StateSnapshotsReferences
                              ._localHeadsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $StateSnapshotsReferences(
                                db,
                                table,
                                p0,
                              ).localHeadsRefs,
                          currentColumn: 'snapshot_id',
                          referencedColumn: 'snapshot_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $StateSnapshotsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      StateSnapshots,
      StateSnapshot,
      $StateSnapshotsFilterComposer,
      $StateSnapshotsOrderingComposer,
      $StateSnapshotsAnnotationComposer,
      $StateSnapshotsCreateCompanionBuilder,
      $StateSnapshotsUpdateCompanionBuilder,
      (StateSnapshot, $StateSnapshotsReferences),
      StateSnapshot,
      PrefetchHooks Function({
        bool matchId,
        bool acceptedAnchorsRefs,
        bool localHeadsRefs,
      })
    >;
typedef $AcceptedAnchorsCreateCompanionBuilder =
    AcceptedAnchorsCompanion Function({
      required String snapshotId,
      required String anchorId,
      required String matchId,
      required String recoveryGeneration,
      required int writerEpoch,
      required int eventSeq,
      required int matchRevision,
      required String manifestId,
      required int manifestRevision,
      required String grantId,
      required String rulesetVersion,
      required String engineSpecVersion,
      required String document,
      Value<int> rowid,
    });
typedef $AcceptedAnchorsUpdateCompanionBuilder =
    AcceptedAnchorsCompanion Function({
      Value<String> snapshotId,
      Value<String> anchorId,
      Value<String> matchId,
      Value<String> recoveryGeneration,
      Value<int> writerEpoch,
      Value<int> eventSeq,
      Value<int> matchRevision,
      Value<String> manifestId,
      Value<int> manifestRevision,
      Value<String> grantId,
      Value<String> rulesetVersion,
      Value<String> engineSpecVersion,
      Value<String> document,
      Value<int> rowid,
    });

final class $AcceptedAnchorsReferences
    extends BaseReferences<_$LocalDatabase, AcceptedAnchors, AcceptedAnchor> {
  $AcceptedAnchorsReferences(super.$_db, super.$_table, super.$_typedResult);

  static StateSnapshots _snapshotIdTable(_$LocalDatabase db) =>
      db.stateSnapshots.createAlias(
        'accepted_anchors__snapshot_id__state_snapshots__snapshot_id',
      );

  $StateSnapshotsProcessedTableManager get snapshotId {
    final $_column = $_itemColumn<String>('snapshot_id')!;

    final manager = $StateSnapshotsTableManager(
      $_db,
      $_db.stateSnapshots,
    ).filter((f) => f.snapshotId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_snapshotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static LocalMatches _matchIdTable(_$LocalDatabase db) => db.localMatches
      .createAlias('accepted_anchors__match_id__local_matches__match_id');

  $LocalMatchesProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $LocalMatchesTableManager(
      $_db,
      $_db.localMatches,
    ).filter((f) => f.matchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<LocalHeads, List<LocalHead>> _localHeadsRefsTable(
    _$LocalDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.localHeads,
    aliasName: 'accepted_anchors__anchor_id__local_heads__anchor_id',
  );

  $LocalHeadsProcessedTableManager get localHeadsRefs {
    final manager = $LocalHeadsTableManager($_db, $_db.localHeads).filter(
      (f) => f.anchorId.anchorId.sqlEquals($_itemColumn<String>('anchor_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_localHeadsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $AcceptedAnchorsFilterComposer
    extends Composer<_$LocalDatabase, AcceptedAnchors> {
  $AcceptedAnchorsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get anchorId => $composableBuilder(
    column: $table.anchorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get matchRevision => $composableBuilder(
    column: $table.matchRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grantId => $composableBuilder(
    column: $table.grantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rulesetVersion => $composableBuilder(
    column: $table.rulesetVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get engineSpecVersion => $composableBuilder(
    column: $table.engineSpecVersion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnFilters(column),
  );

  $StateSnapshotsFilterComposer get snapshotId {
    final $StateSnapshotsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsFilterComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $LocalMatchesFilterComposer get matchId {
    final $LocalMatchesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesFilterComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> localHeadsRefs(
    Expression<bool> Function($LocalHeadsFilterComposer f) f,
  ) {
    final $LocalHeadsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anchorId,
      referencedTable: $db.localHeads,
      getReferencedColumn: (t) => t.anchorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalHeadsFilterComposer(
            $db: $db,
            $table: $db.localHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $AcceptedAnchorsOrderingComposer
    extends Composer<_$LocalDatabase, AcceptedAnchors> {
  $AcceptedAnchorsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get anchorId => $composableBuilder(
    column: $table.anchorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get matchRevision => $composableBuilder(
    column: $table.matchRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grantId => $composableBuilder(
    column: $table.grantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rulesetVersion => $composableBuilder(
    column: $table.rulesetVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get engineSpecVersion => $composableBuilder(
    column: $table.engineSpecVersion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnOrderings(column),
  );

  $StateSnapshotsOrderingComposer get snapshotId {
    final $StateSnapshotsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsOrderingComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $LocalMatchesOrderingComposer get matchId {
    final $LocalMatchesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesOrderingComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AcceptedAnchorsAnnotationComposer
    extends Composer<_$LocalDatabase, AcceptedAnchors> {
  $AcceptedAnchorsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get anchorId =>
      $composableBuilder(column: $table.anchorId, builder: (column) => column);

  GeneratedColumn<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eventSeq =>
      $composableBuilder(column: $table.eventSeq, builder: (column) => column);

  GeneratedColumn<int> get matchRevision => $composableBuilder(
    column: $table.matchRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => column,
  );

  GeneratedColumn<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grantId =>
      $composableBuilder(column: $table.grantId, builder: (column) => column);

  GeneratedColumn<String> get rulesetVersion => $composableBuilder(
    column: $table.rulesetVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get engineSpecVersion => $composableBuilder(
    column: $table.engineSpecVersion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get document =>
      $composableBuilder(column: $table.document, builder: (column) => column);

  $StateSnapshotsAnnotationComposer get snapshotId {
    final $StateSnapshotsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsAnnotationComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $LocalMatchesAnnotationComposer get matchId {
    final $LocalMatchesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesAnnotationComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> localHeadsRefs<T extends Object>(
    Expression<T> Function($LocalHeadsAnnotationComposer a) f,
  ) {
    final $LocalHeadsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anchorId,
      referencedTable: $db.localHeads,
      getReferencedColumn: (t) => t.anchorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalHeadsAnnotationComposer(
            $db: $db,
            $table: $db.localHeads,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $AcceptedAnchorsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          AcceptedAnchors,
          AcceptedAnchor,
          $AcceptedAnchorsFilterComposer,
          $AcceptedAnchorsOrderingComposer,
          $AcceptedAnchorsAnnotationComposer,
          $AcceptedAnchorsCreateCompanionBuilder,
          $AcceptedAnchorsUpdateCompanionBuilder,
          (AcceptedAnchor, $AcceptedAnchorsReferences),
          AcceptedAnchor,
          PrefetchHooks Function({
            bool snapshotId,
            bool matchId,
            bool localHeadsRefs,
          })
        > {
  $AcceptedAnchorsTableManager(_$LocalDatabase db, AcceptedAnchors table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AcceptedAnchorsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AcceptedAnchorsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AcceptedAnchorsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> snapshotId = const Value.absent(),
                Value<String> anchorId = const Value.absent(),
                Value<String> matchId = const Value.absent(),
                Value<String> recoveryGeneration = const Value.absent(),
                Value<int> writerEpoch = const Value.absent(),
                Value<int> eventSeq = const Value.absent(),
                Value<int> matchRevision = const Value.absent(),
                Value<String> manifestId = const Value.absent(),
                Value<int> manifestRevision = const Value.absent(),
                Value<String> grantId = const Value.absent(),
                Value<String> rulesetVersion = const Value.absent(),
                Value<String> engineSpecVersion = const Value.absent(),
                Value<String> document = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcceptedAnchorsCompanion(
                snapshotId: snapshotId,
                anchorId: anchorId,
                matchId: matchId,
                recoveryGeneration: recoveryGeneration,
                writerEpoch: writerEpoch,
                eventSeq: eventSeq,
                matchRevision: matchRevision,
                manifestId: manifestId,
                manifestRevision: manifestRevision,
                grantId: grantId,
                rulesetVersion: rulesetVersion,
                engineSpecVersion: engineSpecVersion,
                document: document,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String snapshotId,
                required String anchorId,
                required String matchId,
                required String recoveryGeneration,
                required int writerEpoch,
                required int eventSeq,
                required int matchRevision,
                required String manifestId,
                required int manifestRevision,
                required String grantId,
                required String rulesetVersion,
                required String engineSpecVersion,
                required String document,
                Value<int> rowid = const Value.absent(),
              }) => AcceptedAnchorsCompanion.insert(
                snapshotId: snapshotId,
                anchorId: anchorId,
                matchId: matchId,
                recoveryGeneration: recoveryGeneration,
                writerEpoch: writerEpoch,
                eventSeq: eventSeq,
                matchRevision: matchRevision,
                manifestId: manifestId,
                manifestRevision: manifestRevision,
                grantId: grantId,
                rulesetVersion: rulesetVersion,
                engineSpecVersion: engineSpecVersion,
                document: document,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<AcceptedAnchors, AcceptedAnchor>(table),
                  $AcceptedAnchorsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({snapshotId = false, matchId = false, localHeadsRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [if (localHeadsRefs) db.localHeads],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (snapshotId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.snapshotId,
                            referencedTable: $AcceptedAnchorsReferences
                                ._snapshotIdTable(db),
                            referencedColumn: $AcceptedAnchorsReferences
                                ._snapshotIdTable(db)
                                .snapshotId,
                          ) as T;
                        }
                        if (matchId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.matchId,
                            referencedTable: $AcceptedAnchorsReferences
                                ._matchIdTable(db),
                            referencedColumn: $AcceptedAnchorsReferences
                                ._matchIdTable(db)
                                .matchId,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (localHeadsRefs)
                        await $_getPrefetchedDataByColumns<
                          AcceptedAnchor,
                          AcceptedAnchors,
                          LocalHead,
                          LocalHeads
                        >(
                          currentTable: table,
                          referencedTable: $AcceptedAnchorsReferences
                              ._localHeadsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $AcceptedAnchorsReferences(
                                db,
                                table,
                                p0,
                              ).localHeadsRefs,
                          currentColumn: 'anchor_id',
                          referencedColumn: 'anchor_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $AcceptedAnchorsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      AcceptedAnchors,
      AcceptedAnchor,
      $AcceptedAnchorsFilterComposer,
      $AcceptedAnchorsOrderingComposer,
      $AcceptedAnchorsAnnotationComposer,
      $AcceptedAnchorsCreateCompanionBuilder,
      $AcceptedAnchorsUpdateCompanionBuilder,
      (AcceptedAnchor, $AcceptedAnchorsReferences),
      AcceptedAnchor,
      PrefetchHooks Function({
        bool snapshotId,
        bool matchId,
        bool localHeadsRefs,
      })
    >;
typedef $CandidateLogCreateCompanionBuilder = CandidateLogCompanion Function({
  required String eventId,
  required String recoveryGenerationAtCreation,
  required String matchId,
  required String manifestId,
  required String grantId,
  required String deviceId,
  required String actorId,
  required int manifestRevision,
  required int eventSeq,
  required int writerEpoch,
  required int baseMatchRevisionAtCreation,
  required int anchorEventSeqAtCreation,
  required String fingerprint,
  required String document,
  Value<int> rowid,
});
typedef $CandidateLogUpdateCompanionBuilder = CandidateLogCompanion Function({
  Value<String> eventId,
  Value<String> recoveryGenerationAtCreation,
  Value<String> matchId,
  Value<String> manifestId,
  Value<String> grantId,
  Value<String> deviceId,
  Value<String> actorId,
  Value<int> manifestRevision,
  Value<int> eventSeq,
  Value<int> writerEpoch,
  Value<int> baseMatchRevisionAtCreation,
  Value<int> anchorEventSeqAtCreation,
  Value<String> fingerprint,
  Value<String> document,
  Value<int> rowid,
});

final class $CandidateLogReferences
    extends BaseReferences<_$LocalDatabase, CandidateLog, CandidateLogData> {
  $CandidateLogReferences(super.$_db, super.$_table, super.$_typedResult);

  static LocalMatches _matchIdTable(_$LocalDatabase db) => db.localMatches
      .createAlias('candidate_log__match_id__local_matches__match_id');

  $LocalMatchesProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $LocalMatchesTableManager(
      $_db,
      $_db.localMatches,
    ).filter((f) => f.matchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<Outbox, List<OutboxData>> _outboxRefsTable(
    _$LocalDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.outbox,
    aliasName: 'candidate_log__event_id__outbox__event_id',
  );

  $OutboxProcessedTableManager get outboxRefs {
    final manager = $OutboxTableManager($_db, $_db.outbox).filter(
      (f) => f.eventId.eventId.sqlEquals($_itemColumn<String>('event_id')!),
    );

    final cache = $_typedResult.readTableOrNull(_outboxRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $CandidateLogFilterComposer
    extends Composer<_$LocalDatabase, CandidateLog> {
  $CandidateLogFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get recoveryGenerationAtCreation => $composableBuilder(
    column: $table.recoveryGenerationAtCreation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get grantId => $composableBuilder(
    column: $table.grantId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get actorId => $composableBuilder(
    column: $table.actorId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get baseMatchRevisionAtCreation => $composableBuilder(
    column: $table.baseMatchRevisionAtCreation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get anchorEventSeqAtCreation => $composableBuilder(
    column: $table.anchorEventSeqAtCreation,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnFilters(column),
  );

  $LocalMatchesFilterComposer get matchId {
    final $LocalMatchesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesFilterComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> outboxRefs(
    Expression<bool> Function($OutboxFilterComposer f) f,
  ) {
    final $OutboxFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.outbox,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OutboxFilterComposer(
            $db: $db,
            $table: $db.outbox,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $CandidateLogOrderingComposer
    extends Composer<_$LocalDatabase, CandidateLog> {
  $CandidateLogOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get recoveryGenerationAtCreation =>
      $composableBuilder(
        column: $table.recoveryGenerationAtCreation,
        builder: (column) => ColumnOrderings(column),
      );

  ColumnOrderings<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get grantId => $composableBuilder(
    column: $table.grantId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get deviceId => $composableBuilder(
    column: $table.deviceId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get actorId => $composableBuilder(
    column: $table.actorId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get baseMatchRevisionAtCreation => $composableBuilder(
    column: $table.baseMatchRevisionAtCreation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get anchorEventSeqAtCreation => $composableBuilder(
    column: $table.anchorEventSeqAtCreation,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnOrderings(column),
  );

  $LocalMatchesOrderingComposer get matchId {
    final $LocalMatchesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesOrderingComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $CandidateLogAnnotationComposer
    extends Composer<_$LocalDatabase, CandidateLog> {
  $CandidateLogAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get recoveryGenerationAtCreation =>
      $composableBuilder(
        column: $table.recoveryGenerationAtCreation,
        builder: (column) => column,
      );

  GeneratedColumn<String> get manifestId => $composableBuilder(
    column: $table.manifestId,
    builder: (column) => column,
  );

  GeneratedColumn<String> get grantId =>
      $composableBuilder(column: $table.grantId, builder: (column) => column);

  GeneratedColumn<String> get deviceId =>
      $composableBuilder(column: $table.deviceId, builder: (column) => column);

  GeneratedColumn<String> get actorId =>
      $composableBuilder(column: $table.actorId, builder: (column) => column);

  GeneratedColumn<int> get manifestRevision => $composableBuilder(
    column: $table.manifestRevision,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eventSeq =>
      $composableBuilder(column: $table.eventSeq, builder: (column) => column);

  GeneratedColumn<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get baseMatchRevisionAtCreation => $composableBuilder(
    column: $table.baseMatchRevisionAtCreation,
    builder: (column) => column,
  );

  GeneratedColumn<int> get anchorEventSeqAtCreation => $composableBuilder(
    column: $table.anchorEventSeqAtCreation,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get document =>
      $composableBuilder(column: $table.document, builder: (column) => column);

  $LocalMatchesAnnotationComposer get matchId {
    final $LocalMatchesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesAnnotationComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> outboxRefs<T extends Object>(
    Expression<T> Function($OutboxAnnotationComposer a) f,
  ) {
    final $OutboxAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.outbox,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $OutboxAnnotationComposer(
            $db: $db,
            $table: $db.outbox,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $CandidateLogTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          CandidateLog,
          CandidateLogData,
          $CandidateLogFilterComposer,
          $CandidateLogOrderingComposer,
          $CandidateLogAnnotationComposer,
          $CandidateLogCreateCompanionBuilder,
          $CandidateLogUpdateCompanionBuilder,
          (CandidateLogData, $CandidateLogReferences),
          CandidateLogData,
          PrefetchHooks Function({bool matchId, bool outboxRefs})
        > {
  $CandidateLogTableManager(_$LocalDatabase db, CandidateLog table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CandidateLogFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CandidateLogOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CandidateLogAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> eventId = const Value.absent(),
                Value<String> recoveryGenerationAtCreation =
                    const Value.absent(),
                Value<String> matchId = const Value.absent(),
                Value<String> manifestId = const Value.absent(),
                Value<String> grantId = const Value.absent(),
                Value<String> deviceId = const Value.absent(),
                Value<String> actorId = const Value.absent(),
                Value<int> manifestRevision = const Value.absent(),
                Value<int> eventSeq = const Value.absent(),
                Value<int> writerEpoch = const Value.absent(),
                Value<int> baseMatchRevisionAtCreation = const Value.absent(),
                Value<int> anchorEventSeqAtCreation = const Value.absent(),
                Value<String> fingerprint = const Value.absent(),
                Value<String> document = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CandidateLogCompanion(
                eventId: eventId,
                recoveryGenerationAtCreation: recoveryGenerationAtCreation,
                matchId: matchId,
                manifestId: manifestId,
                grantId: grantId,
                deviceId: deviceId,
                actorId: actorId,
                manifestRevision: manifestRevision,
                eventSeq: eventSeq,
                writerEpoch: writerEpoch,
                baseMatchRevisionAtCreation: baseMatchRevisionAtCreation,
                anchorEventSeqAtCreation: anchorEventSeqAtCreation,
                fingerprint: fingerprint,
                document: document,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                required String recoveryGenerationAtCreation,
                required String matchId,
                required String manifestId,
                required String grantId,
                required String deviceId,
                required String actorId,
                required int manifestRevision,
                required int eventSeq,
                required int writerEpoch,
                required int baseMatchRevisionAtCreation,
                required int anchorEventSeqAtCreation,
                required String fingerprint,
                required String document,
                Value<int> rowid = const Value.absent(),
              }) => CandidateLogCompanion.insert(
                eventId: eventId,
                recoveryGenerationAtCreation: recoveryGenerationAtCreation,
                matchId: matchId,
                manifestId: manifestId,
                grantId: grantId,
                deviceId: deviceId,
                actorId: actorId,
                manifestRevision: manifestRevision,
                eventSeq: eventSeq,
                writerEpoch: writerEpoch,
                baseMatchRevisionAtCreation: baseMatchRevisionAtCreation,
                anchorEventSeqAtCreation: anchorEventSeqAtCreation,
                fingerprint: fingerprint,
                document: document,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<CandidateLog, CandidateLogData>(table),
                  $CandidateLogReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({matchId = false, outboxRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (outboxRefs) db.outbox],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (matchId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.matchId,
                        referencedTable: $CandidateLogReferences._matchIdTable(
                          db,
                        ),
                        referencedColumn: $CandidateLogReferences
                            ._matchIdTable(db)
                            .matchId,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (outboxRefs)
                    await $_getPrefetchedDataByColumns<
                      CandidateLogData,
                      CandidateLog,
                      OutboxData,
                      Outbox
                    >(
                      currentTable: table,
                      referencedTable: $CandidateLogReferences._outboxRefsTable(
                        db,
                      ),
                      managerFromTypedResult: (p0) =>
                          $CandidateLogReferences(db, table, p0).outboxRefs,
                      currentColumn: 'event_id',
                      referencedColumn: 'event_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $CandidateLogProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      CandidateLog,
      CandidateLogData,
      $CandidateLogFilterComposer,
      $CandidateLogOrderingComposer,
      $CandidateLogAnnotationComposer,
      $CandidateLogCreateCompanionBuilder,
      $CandidateLogUpdateCompanionBuilder,
      (CandidateLogData, $CandidateLogReferences),
      CandidateLogData,
      PrefetchHooks Function({bool matchId, bool outboxRefs})
    >;
typedef $AcceptedReceiptsCreateCompanionBuilder =
    AcceptedReceiptsCompanion Function({
      required String eventId,
      required String acceptedRecoveryGeneration,
      required String matchId,
      required int eventSeq,
      required int writerEpochAtAcceptance,
      required int acceptedMatchRevision,
      required String fingerprint,
      required String document,
      Value<int> rowid,
    });
typedef $AcceptedReceiptsUpdateCompanionBuilder =
    AcceptedReceiptsCompanion Function({
      Value<String> eventId,
      Value<String> acceptedRecoveryGeneration,
      Value<String> matchId,
      Value<int> eventSeq,
      Value<int> writerEpochAtAcceptance,
      Value<int> acceptedMatchRevision,
      Value<String> fingerprint,
      Value<String> document,
      Value<int> rowid,
    });

final class $AcceptedReceiptsReferences
    extends BaseReferences<_$LocalDatabase, AcceptedReceipts, AcceptedReceipt> {
  $AcceptedReceiptsReferences(super.$_db, super.$_table, super.$_typedResult);

  static LocalMatches _matchIdTable(_$LocalDatabase db) => db.localMatches
      .createAlias('accepted_receipts__match_id__local_matches__match_id');

  $LocalMatchesProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $LocalMatchesTableManager(
      $_db,
      $_db.localMatches,
    ).filter((f) => f.matchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $AcceptedReceiptsFilterComposer
    extends Composer<_$LocalDatabase, AcceptedReceipts> {
  $AcceptedReceiptsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acceptedRecoveryGeneration => $composableBuilder(
    column: $table.acceptedRecoveryGeneration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get writerEpochAtAcceptance => $composableBuilder(
    column: $table.writerEpochAtAcceptance,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get acceptedMatchRevision => $composableBuilder(
    column: $table.acceptedMatchRevision,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnFilters(column),
  );

  $LocalMatchesFilterComposer get matchId {
    final $LocalMatchesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesFilterComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AcceptedReceiptsOrderingComposer
    extends Composer<_$LocalDatabase, AcceptedReceipts> {
  $AcceptedReceiptsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get eventId => $composableBuilder(
    column: $table.eventId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acceptedRecoveryGeneration => $composableBuilder(
    column: $table.acceptedRecoveryGeneration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get eventSeq => $composableBuilder(
    column: $table.eventSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get writerEpochAtAcceptance => $composableBuilder(
    column: $table.writerEpochAtAcceptance,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get acceptedMatchRevision => $composableBuilder(
    column: $table.acceptedMatchRevision,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnOrderings(column),
  );

  $LocalMatchesOrderingComposer get matchId {
    final $LocalMatchesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesOrderingComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AcceptedReceiptsAnnotationComposer
    extends Composer<_$LocalDatabase, AcceptedReceipts> {
  $AcceptedReceiptsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get eventId =>
      $composableBuilder(column: $table.eventId, builder: (column) => column);

  GeneratedColumn<String> get acceptedRecoveryGeneration => $composableBuilder(
    column: $table.acceptedRecoveryGeneration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get eventSeq =>
      $composableBuilder(column: $table.eventSeq, builder: (column) => column);

  GeneratedColumn<int> get writerEpochAtAcceptance => $composableBuilder(
    column: $table.writerEpochAtAcceptance,
    builder: (column) => column,
  );

  GeneratedColumn<int> get acceptedMatchRevision => $composableBuilder(
    column: $table.acceptedMatchRevision,
    builder: (column) => column,
  );

  GeneratedColumn<String> get fingerprint => $composableBuilder(
    column: $table.fingerprint,
    builder: (column) => column,
  );

  GeneratedColumn<String> get document =>
      $composableBuilder(column: $table.document, builder: (column) => column);

  $LocalMatchesAnnotationComposer get matchId {
    final $LocalMatchesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesAnnotationComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $AcceptedReceiptsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          AcceptedReceipts,
          AcceptedReceipt,
          $AcceptedReceiptsFilterComposer,
          $AcceptedReceiptsOrderingComposer,
          $AcceptedReceiptsAnnotationComposer,
          $AcceptedReceiptsCreateCompanionBuilder,
          $AcceptedReceiptsUpdateCompanionBuilder,
          (AcceptedReceipt, $AcceptedReceiptsReferences),
          AcceptedReceipt,
          PrefetchHooks Function({bool matchId})
        > {
  $AcceptedReceiptsTableManager(_$LocalDatabase db, AcceptedReceipts table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $AcceptedReceiptsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $AcceptedReceiptsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $AcceptedReceiptsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> eventId = const Value.absent(),
                Value<String> acceptedRecoveryGeneration = const Value.absent(),
                Value<String> matchId = const Value.absent(),
                Value<int> eventSeq = const Value.absent(),
                Value<int> writerEpochAtAcceptance = const Value.absent(),
                Value<int> acceptedMatchRevision = const Value.absent(),
                Value<String> fingerprint = const Value.absent(),
                Value<String> document = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => AcceptedReceiptsCompanion(
                eventId: eventId,
                acceptedRecoveryGeneration: acceptedRecoveryGeneration,
                matchId: matchId,
                eventSeq: eventSeq,
                writerEpochAtAcceptance: writerEpochAtAcceptance,
                acceptedMatchRevision: acceptedMatchRevision,
                fingerprint: fingerprint,
                document: document,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                required String acceptedRecoveryGeneration,
                required String matchId,
                required int eventSeq,
                required int writerEpochAtAcceptance,
                required int acceptedMatchRevision,
                required String fingerprint,
                required String document,
                Value<int> rowid = const Value.absent(),
              }) => AcceptedReceiptsCompanion.insert(
                eventId: eventId,
                acceptedRecoveryGeneration: acceptedRecoveryGeneration,
                matchId: matchId,
                eventSeq: eventSeq,
                writerEpochAtAcceptance: writerEpochAtAcceptance,
                acceptedMatchRevision: acceptedMatchRevision,
                fingerprint: fingerprint,
                document: document,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<AcceptedReceipts, AcceptedReceipt>(table),
                  $AcceptedReceiptsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({matchId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (matchId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.matchId,
                        referencedTable: $AcceptedReceiptsReferences
                            ._matchIdTable(db),
                        referencedColumn: $AcceptedReceiptsReferences
                            ._matchIdTable(db)
                            .matchId,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $AcceptedReceiptsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      AcceptedReceipts,
      AcceptedReceipt,
      $AcceptedReceiptsFilterComposer,
      $AcceptedReceiptsOrderingComposer,
      $AcceptedReceiptsAnnotationComposer,
      $AcceptedReceiptsCreateCompanionBuilder,
      $AcceptedReceiptsUpdateCompanionBuilder,
      (AcceptedReceipt, $AcceptedReceiptsReferences),
      AcceptedReceipt,
      PrefetchHooks Function({bool matchId})
    >;
typedef $OutboxCreateCompanionBuilder = OutboxCompanion Function({
  required String eventId,
  Value<String> status,
  required int attemptCount,
  Value<String?> nextAttemptAt,
  Value<String?> lastErrorCode,
  Value<String?> acceptedRecoveryGeneration,
  Value<int> rowid,
});
typedef $OutboxUpdateCompanionBuilder = OutboxCompanion Function({
  Value<String> eventId,
  Value<String> status,
  Value<int> attemptCount,
  Value<String?> nextAttemptAt,
  Value<String?> lastErrorCode,
  Value<String?> acceptedRecoveryGeneration,
  Value<int> rowid,
});

final class $OutboxReferences
    extends BaseReferences<_$LocalDatabase, Outbox, OutboxData> {
  $OutboxReferences(super.$_db, super.$_table, super.$_typedResult);

  static CandidateLog _eventIdTable(_$LocalDatabase db) =>
      db.candidateLog.createAlias('outbox__event_id__candidate_log__event_id');

  $CandidateLogProcessedTableManager get eventId {
    final $_column = $_itemColumn<String>('event_id')!;

    final manager = $CandidateLogTableManager(
      $_db,
      $_db.candidateLog,
    ).filter((f) => f.eventId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_eventIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $OutboxFilterComposer extends Composer<_$LocalDatabase, Outbox> {
  $OutboxFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastErrorCode => $composableBuilder(
    column: $table.lastErrorCode,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get acceptedRecoveryGeneration => $composableBuilder(
    column: $table.acceptedRecoveryGeneration,
    builder: (column) => ColumnFilters(column),
  );

  $CandidateLogFilterComposer get eventId {
    final $CandidateLogFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.candidateLog,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CandidateLogFilterComposer(
            $db: $db,
            $table: $db.candidateLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $OutboxOrderingComposer extends Composer<_$LocalDatabase, Outbox> {
  $OutboxOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastErrorCode => $composableBuilder(
    column: $table.lastErrorCode,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get acceptedRecoveryGeneration => $composableBuilder(
    column: $table.acceptedRecoveryGeneration,
    builder: (column) => ColumnOrderings(column),
  );

  $CandidateLogOrderingComposer get eventId {
    final $CandidateLogOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.candidateLog,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CandidateLogOrderingComposer(
            $db: $db,
            $table: $db.candidateLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $OutboxAnnotationComposer extends Composer<_$LocalDatabase, Outbox> {
  $OutboxAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<int> get attemptCount => $composableBuilder(
    column: $table.attemptCount,
    builder: (column) => column,
  );

  GeneratedColumn<String> get nextAttemptAt => $composableBuilder(
    column: $table.nextAttemptAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get lastErrorCode => $composableBuilder(
    column: $table.lastErrorCode,
    builder: (column) => column,
  );

  GeneratedColumn<String> get acceptedRecoveryGeneration => $composableBuilder(
    column: $table.acceptedRecoveryGeneration,
    builder: (column) => column,
  );

  $CandidateLogAnnotationComposer get eventId {
    final $CandidateLogAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.eventId,
      referencedTable: $db.candidateLog,
      getReferencedColumn: (t) => t.eventId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CandidateLogAnnotationComposer(
            $db: $db,
            $table: $db.candidateLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $OutboxTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          Outbox,
          OutboxData,
          $OutboxFilterComposer,
          $OutboxOrderingComposer,
          $OutboxAnnotationComposer,
          $OutboxCreateCompanionBuilder,
          $OutboxUpdateCompanionBuilder,
          (OutboxData, $OutboxReferences),
          OutboxData,
          PrefetchHooks Function({bool eventId})
        > {
  $OutboxTableManager(_$LocalDatabase db, Outbox table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $OutboxFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $OutboxOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $OutboxAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> eventId = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<int> attemptCount = const Value.absent(),
                Value<String?> nextAttemptAt = const Value.absent(),
                Value<String?> lastErrorCode = const Value.absent(),
                Value<String?> acceptedRecoveryGeneration =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxCompanion(
                eventId: eventId,
                status: status,
                attemptCount: attemptCount,
                nextAttemptAt: nextAttemptAt,
                lastErrorCode: lastErrorCode,
                acceptedRecoveryGeneration: acceptedRecoveryGeneration,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String eventId,
                Value<String> status = const Value.absent(),
                required int attemptCount,
                Value<String?> nextAttemptAt = const Value.absent(),
                Value<String?> lastErrorCode = const Value.absent(),
                Value<String?> acceptedRecoveryGeneration =
                    const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => OutboxCompanion.insert(
                eventId: eventId,
                status: status,
                attemptCount: attemptCount,
                nextAttemptAt: nextAttemptAt,
                lastErrorCode: lastErrorCode,
                acceptedRecoveryGeneration: acceptedRecoveryGeneration,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Outbox, OutboxData>(table),
                  $OutboxReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({eventId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (eventId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.eventId,
                        referencedTable: $OutboxReferences._eventIdTable(db),
                        referencedColumn: $OutboxReferences
                            ._eventIdTable(db)
                            .eventId,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $OutboxProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      Outbox,
      OutboxData,
      $OutboxFilterComposer,
      $OutboxOrderingComposer,
      $OutboxAnnotationComposer,
      $OutboxCreateCompanionBuilder,
      $OutboxUpdateCompanionBuilder,
      (OutboxData, $OutboxReferences),
      OutboxData,
      PrefetchHooks Function({bool eventId})
    >;
typedef $LocalHeadsCreateCompanionBuilder = LocalHeadsCompanion Function({
  required String matchId,
  required String recoveryGeneration,
  required int writerEpoch,
  required int lastCandidateSeq,
  required String snapshotId,
  required String anchorId,
  Value<int> rowid,
});
typedef $LocalHeadsUpdateCompanionBuilder = LocalHeadsCompanion Function({
  Value<String> matchId,
  Value<String> recoveryGeneration,
  Value<int> writerEpoch,
  Value<int> lastCandidateSeq,
  Value<String> snapshotId,
  Value<String> anchorId,
  Value<int> rowid,
});

final class $LocalHeadsReferences
    extends BaseReferences<_$LocalDatabase, LocalHeads, LocalHead> {
  $LocalHeadsReferences(super.$_db, super.$_table, super.$_typedResult);

  static LocalMatches _matchIdTable(_$LocalDatabase db) => db.localMatches
      .createAlias('local_heads__match_id__local_matches__match_id');

  $LocalMatchesProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $LocalMatchesTableManager(
      $_db,
      $_db.localMatches,
    ).filter((f) => f.matchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static StateSnapshots _snapshotIdTable(_$LocalDatabase db) => db
      .stateSnapshots
      .createAlias('local_heads__snapshot_id__state_snapshots__snapshot_id');

  $StateSnapshotsProcessedTableManager get snapshotId {
    final $_column = $_itemColumn<String>('snapshot_id')!;

    final manager = $StateSnapshotsTableManager(
      $_db,
      $_db.stateSnapshots,
    ).filter((f) => f.snapshotId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_snapshotIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static AcceptedAnchors _anchorIdTable(_$LocalDatabase db) => db
      .acceptedAnchors
      .createAlias('local_heads__anchor_id__accepted_anchors__anchor_id');

  $AcceptedAnchorsProcessedTableManager get anchorId {
    final $_column = $_itemColumn<String>('anchor_id')!;

    final manager = $AcceptedAnchorsTableManager(
      $_db,
      $_db.acceptedAnchors,
    ).filter((f) => f.anchorId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_anchorIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $LocalHeadsFilterComposer extends Composer<_$LocalDatabase, LocalHeads> {
  $LocalHeadsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lastCandidateSeq => $composableBuilder(
    column: $table.lastCandidateSeq,
    builder: (column) => ColumnFilters(column),
  );

  $LocalMatchesFilterComposer get matchId {
    final $LocalMatchesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesFilterComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $StateSnapshotsFilterComposer get snapshotId {
    final $StateSnapshotsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsFilterComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AcceptedAnchorsFilterComposer get anchorId {
    final $AcceptedAnchorsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anchorId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.anchorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsFilterComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LocalHeadsOrderingComposer
    extends Composer<_$LocalDatabase, LocalHeads> {
  $LocalHeadsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lastCandidateSeq => $composableBuilder(
    column: $table.lastCandidateSeq,
    builder: (column) => ColumnOrderings(column),
  );

  $LocalMatchesOrderingComposer get matchId {
    final $LocalMatchesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesOrderingComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $StateSnapshotsOrderingComposer get snapshotId {
    final $StateSnapshotsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsOrderingComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AcceptedAnchorsOrderingComposer get anchorId {
    final $AcceptedAnchorsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anchorId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.anchorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsOrderingComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LocalHeadsAnnotationComposer
    extends Composer<_$LocalDatabase, LocalHeads> {
  $LocalHeadsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get recoveryGeneration => $composableBuilder(
    column: $table.recoveryGeneration,
    builder: (column) => column,
  );

  GeneratedColumn<int> get writerEpoch => $composableBuilder(
    column: $table.writerEpoch,
    builder: (column) => column,
  );

  GeneratedColumn<int> get lastCandidateSeq => $composableBuilder(
    column: $table.lastCandidateSeq,
    builder: (column) => column,
  );

  $LocalMatchesAnnotationComposer get matchId {
    final $LocalMatchesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesAnnotationComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $StateSnapshotsAnnotationComposer get snapshotId {
    final $StateSnapshotsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.snapshotId,
      referencedTable: $db.stateSnapshots,
      getReferencedColumn: (t) => t.snapshotId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $StateSnapshotsAnnotationComposer(
            $db: $db,
            $table: $db.stateSnapshots,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $AcceptedAnchorsAnnotationComposer get anchorId {
    final $AcceptedAnchorsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.anchorId,
      referencedTable: $db.acceptedAnchors,
      getReferencedColumn: (t) => t.anchorId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $AcceptedAnchorsAnnotationComposer(
            $db: $db,
            $table: $db.acceptedAnchors,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LocalHeadsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          LocalHeads,
          LocalHead,
          $LocalHeadsFilterComposer,
          $LocalHeadsOrderingComposer,
          $LocalHeadsAnnotationComposer,
          $LocalHeadsCreateCompanionBuilder,
          $LocalHeadsUpdateCompanionBuilder,
          (LocalHead, $LocalHeadsReferences),
          LocalHead,
          PrefetchHooks Function({bool matchId, bool snapshotId, bool anchorId})
        > {
  $LocalHeadsTableManager(_$LocalDatabase db, LocalHeads table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LocalHeadsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LocalHeadsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LocalHeadsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> matchId = const Value.absent(),
                Value<String> recoveryGeneration = const Value.absent(),
                Value<int> writerEpoch = const Value.absent(),
                Value<int> lastCandidateSeq = const Value.absent(),
                Value<String> snapshotId = const Value.absent(),
                Value<String> anchorId = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalHeadsCompanion(
                matchId: matchId,
                recoveryGeneration: recoveryGeneration,
                writerEpoch: writerEpoch,
                lastCandidateSeq: lastCandidateSeq,
                snapshotId: snapshotId,
                anchorId: anchorId,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String matchId,
                required String recoveryGeneration,
                required int writerEpoch,
                required int lastCandidateSeq,
                required String snapshotId,
                required String anchorId,
                Value<int> rowid = const Value.absent(),
              }) => LocalHeadsCompanion.insert(
                matchId: matchId,
                recoveryGeneration: recoveryGeneration,
                writerEpoch: writerEpoch,
                lastCandidateSeq: lastCandidateSeq,
                snapshotId: snapshotId,
                anchorId: anchorId,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<LocalHeads, LocalHead>(table),
                  $LocalHeadsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({matchId = false, snapshotId = false, anchorId = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (matchId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.matchId,
                            referencedTable: $LocalHeadsReferences
                                ._matchIdTable(db),
                            referencedColumn: $LocalHeadsReferences
                                ._matchIdTable(db)
                                .matchId,
                          ) as T;
                        }
                        if (snapshotId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.snapshotId,
                            referencedTable: $LocalHeadsReferences
                                ._snapshotIdTable(db),
                            referencedColumn: $LocalHeadsReferences
                                ._snapshotIdTable(db)
                                .snapshotId,
                          ) as T;
                        }
                        if (anchorId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.anchorId,
                            referencedTable: $LocalHeadsReferences
                                ._anchorIdTable(db),
                            referencedColumn: $LocalHeadsReferences
                                ._anchorIdTable(db)
                                .anchorId,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [];
                  },
                );
              },
        ),
      );
}

typedef $LocalHeadsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      LocalHeads,
      LocalHead,
      $LocalHeadsFilterComposer,
      $LocalHeadsOrderingComposer,
      $LocalHeadsAnnotationComposer,
      $LocalHeadsCreateCompanionBuilder,
      $LocalHeadsUpdateCompanionBuilder,
      (LocalHead, $LocalHeadsReferences),
      LocalHead,
      PrefetchHooks Function({bool matchId, bool snapshotId, bool anchorId})
    >;
typedef $UploadAttemptsCreateCompanionBuilder =
    UploadAttemptsCompanion Function({
      required String requestId,
      required String matchId,
      required String document,
      Value<int> rowid,
    });
typedef $UploadAttemptsUpdateCompanionBuilder =
    UploadAttemptsCompanion Function({
      Value<String> requestId,
      Value<String> matchId,
      Value<String> document,
      Value<int> rowid,
    });

final class $UploadAttemptsReferences
    extends BaseReferences<_$LocalDatabase, UploadAttempts, UploadAttempt> {
  $UploadAttemptsReferences(super.$_db, super.$_table, super.$_typedResult);

  static LocalMatches _matchIdTable(_$LocalDatabase db) => db.localMatches
      .createAlias('upload_attempts__match_id__local_matches__match_id');

  $LocalMatchesProcessedTableManager get matchId {
    final $_column = $_itemColumn<String>('match_id')!;

    final manager = $LocalMatchesTableManager(
      $_db,
      $_db.localMatches,
    ).filter((f) => f.matchId.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_matchIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $UploadAttemptsFilterComposer
    extends Composer<_$LocalDatabase, UploadAttempts> {
  $UploadAttemptsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnFilters(column),
  );

  $LocalMatchesFilterComposer get matchId {
    final $LocalMatchesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesFilterComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $UploadAttemptsOrderingComposer
    extends Composer<_$LocalDatabase, UploadAttempts> {
  $UploadAttemptsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get requestId => $composableBuilder(
    column: $table.requestId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get document => $composableBuilder(
    column: $table.document,
    builder: (column) => ColumnOrderings(column),
  );

  $LocalMatchesOrderingComposer get matchId {
    final $LocalMatchesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesOrderingComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $UploadAttemptsAnnotationComposer
    extends Composer<_$LocalDatabase, UploadAttempts> {
  $UploadAttemptsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get requestId =>
      $composableBuilder(column: $table.requestId, builder: (column) => column);

  GeneratedColumn<String> get document =>
      $composableBuilder(column: $table.document, builder: (column) => column);

  $LocalMatchesAnnotationComposer get matchId {
    final $LocalMatchesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.matchId,
      referencedTable: $db.localMatches,
      getReferencedColumn: (t) => t.matchId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LocalMatchesAnnotationComposer(
            $db: $db,
            $table: $db.localMatches,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $UploadAttemptsTableManager
    extends
        RootTableManager<
          _$LocalDatabase,
          UploadAttempts,
          UploadAttempt,
          $UploadAttemptsFilterComposer,
          $UploadAttemptsOrderingComposer,
          $UploadAttemptsAnnotationComposer,
          $UploadAttemptsCreateCompanionBuilder,
          $UploadAttemptsUpdateCompanionBuilder,
          (UploadAttempt, $UploadAttemptsReferences),
          UploadAttempt,
          PrefetchHooks Function({bool matchId})
        > {
  $UploadAttemptsTableManager(_$LocalDatabase db, UploadAttempts table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $UploadAttemptsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $UploadAttemptsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $UploadAttemptsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> requestId = const Value.absent(),
                Value<String> matchId = const Value.absent(),
                Value<String> document = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => UploadAttemptsCompanion(
                requestId: requestId,
                matchId: matchId,
                document: document,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String requestId,
                required String matchId,
                required String document,
                Value<int> rowid = const Value.absent(),
              }) => UploadAttemptsCompanion.insert(
                requestId: requestId,
                matchId: matchId,
                document: document,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<UploadAttempts, UploadAttempt>(table),
                  $UploadAttemptsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({matchId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (matchId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.matchId,
                        referencedTable: $UploadAttemptsReferences
                            ._matchIdTable(db),
                        referencedColumn: $UploadAttemptsReferences
                            ._matchIdTable(db)
                            .matchId,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $UploadAttemptsProcessedTableManager =
    ProcessedTableManager<
      _$LocalDatabase,
      UploadAttempts,
      UploadAttempt,
      $UploadAttemptsFilterComposer,
      $UploadAttemptsOrderingComposer,
      $UploadAttemptsAnnotationComposer,
      $UploadAttemptsCreateCompanionBuilder,
      $UploadAttemptsUpdateCompanionBuilder,
      (UploadAttempt, $UploadAttemptsReferences),
      UploadAttempt,
      PrefetchHooks Function({bool matchId})
    >;

class $LocalDatabaseManager {
  final _$LocalDatabase _db;
  $LocalDatabaseManager(this._db);
  $LocalIdentityTableManager get localIdentity =>
      $LocalIdentityTableManager(_db, _db.localIdentity);
  $MatchCacheTableManager get matchCache =>
      $MatchCacheTableManager(_db, _db.matchCache);
  $LocalMatchesTableManager get localMatches =>
      $LocalMatchesTableManager(_db, _db.localMatches);
  $StateSnapshotsTableManager get stateSnapshots =>
      $StateSnapshotsTableManager(_db, _db.stateSnapshots);
  $AcceptedAnchorsTableManager get acceptedAnchors =>
      $AcceptedAnchorsTableManager(_db, _db.acceptedAnchors);
  $CandidateLogTableManager get candidateLog =>
      $CandidateLogTableManager(_db, _db.candidateLog);
  $AcceptedReceiptsTableManager get acceptedReceipts =>
      $AcceptedReceiptsTableManager(_db, _db.acceptedReceipts);
  $OutboxTableManager get outbox => $OutboxTableManager(_db, _db.outbox);
  $LocalHeadsTableManager get localHeads =>
      $LocalHeadsTableManager(_db, _db.localHeads);
  $UploadAttemptsTableManager get uploadAttempts =>
      $UploadAttemptsTableManager(_db, _db.uploadAttempts);
}
