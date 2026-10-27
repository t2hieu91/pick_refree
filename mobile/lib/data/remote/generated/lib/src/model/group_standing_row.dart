//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';

part 'group_standing_row.g.dart';

/// GroupStandingRow
///
/// Properties:
/// * [confirmedMatches] 
/// * [losses] 
/// * [pointsAgainst] 
/// * [pointsFor] 
/// * [rank] 
/// * [rankRangeEnd] 
/// * [rankRangeStart] 
/// * [teamId] 
/// * [tieGroupId] 
/// * [wins] 
@BuiltValue()
abstract class GroupStandingRow implements Built<GroupStandingRow, GroupStandingRowBuilder> {
  @BuiltValueField(wireName: r'confirmed_matches')
  int get confirmedMatches;

  @BuiltValueField(wireName: r'losses')
  int get losses;

  @BuiltValueField(wireName: r'points_against')
  int get pointsAgainst;

  @BuiltValueField(wireName: r'points_for')
  int get pointsFor;

  @BuiltValueField(wireName: r'rank')
  int? get rank;

  @BuiltValueField(wireName: r'rank_range_end')
  int? get rankRangeEnd;

  @BuiltValueField(wireName: r'rank_range_start')
  int? get rankRangeStart;

  @BuiltValueField(wireName: r'team_id')
  String get teamId;

  @BuiltValueField(wireName: r'tie_group_id')
  String? get tieGroupId;

  @BuiltValueField(wireName: r'wins')
  int get wins;

  GroupStandingRow._();

  factory GroupStandingRow([void updates(GroupStandingRowBuilder b)]) = _$GroupStandingRow;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(GroupStandingRowBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<GroupStandingRow> get serializer => _$GroupStandingRowSerializer();
}

class _$GroupStandingRowSerializer implements PrimitiveSerializer<GroupStandingRow> {
  @override
  final Iterable<Type> types = const [GroupStandingRow, _$GroupStandingRow];

  @override
  final String wireName = r'GroupStandingRow';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    GroupStandingRow object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
    yield r'confirmed_matches';
    yield serializers.serialize(
      object.confirmedMatches,
      specifiedType: const FullType(int),
    );
    yield r'losses';
    yield serializers.serialize(
      object.losses,
      specifiedType: const FullType(int),
    );
    yield r'points_against';
    yield serializers.serialize(
      object.pointsAgainst,
      specifiedType: const FullType(int),
    );
    yield r'points_for';
    yield serializers.serialize(
      object.pointsFor,
      specifiedType: const FullType(int),
    );
    if (object.rank != null) {
      yield r'rank';
      yield serializers.serialize(
        object.rank,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.rankRangeEnd != null) {
      yield r'rank_range_end';
      yield serializers.serialize(
        object.rankRangeEnd,
        specifiedType: const FullType.nullable(int),
      );
    }
    if (object.rankRangeStart != null) {
      yield r'rank_range_start';
      yield serializers.serialize(
        object.rankRangeStart,
        specifiedType: const FullType.nullable(int),
      );
    }
    yield r'team_id';
    yield serializers.serialize(
      object.teamId,
      specifiedType: const FullType(String),
    );
    if (object.tieGroupId != null) {
      yield r'tie_group_id';
      yield serializers.serialize(
        object.tieGroupId,
        specifiedType: const FullType.nullable(String),
      );
    }
    yield r'wins';
    yield serializers.serialize(
      object.wins,
      specifiedType: const FullType(int),
    );
  }

  @override
  Object serialize(
    Serializers serializers,
    GroupStandingRow object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    return _serializeProperties(serializers, object, specifiedType: specifiedType).toList();
  }

  void _deserializeProperties(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
    required List<Object?> serializedList,
    required GroupStandingRowBuilder result,
    required List<Object?> unhandled,
  }) {
    for (var i = 0; i < serializedList.length; i += 2) {
      final key = serializedList[i] as String;
      final value = serializedList[i + 1];
      switch (key) {
        case r'confirmed_matches':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.confirmedMatches = valueDes;
          break;
        case r'losses':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.losses = valueDes;
          break;
        case r'points_against':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pointsAgainst = valueDes;
          break;
        case r'points_for':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.pointsFor = valueDes;
          break;
        case r'rank':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rank = valueDes;
          break;
        case r'rank_range_end':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rankRangeEnd = valueDes;
          break;
        case r'rank_range_start':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(int),
          ) as int?;
          if (valueDes == null) continue;
          result.rankRangeStart = valueDes;
          break;
        case r'team_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(String),
          ) as String;
          result.teamId = valueDes;
          break;
        case r'tie_group_id':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType.nullable(String),
          ) as String?;
          if (valueDes == null) continue;
          result.tieGroupId = valueDes;
          break;
        case r'wins':
          final valueDes = serializers.deserialize(
            value,
            specifiedType: const FullType(int),
          ) as int;
          result.wins = valueDes;
          break;
        default:
          unhandled.add(key);
          unhandled.add(value);
          break;
      }
    }
  }

  @override
  GroupStandingRow deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = GroupStandingRowBuilder();
    final serializedList = (serialized as Iterable<Object?>).toList();
    final unhandled = <Object?>[];
    _deserializeProperties(
      serializers,
      serialized,
      specifiedType: specifiedType,
      serializedList: serializedList,
      unhandled: unhandled,
      result: result,
    );
    return result.build();
  }
}












