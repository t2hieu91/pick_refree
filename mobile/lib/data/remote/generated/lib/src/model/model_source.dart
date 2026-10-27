//
// AUTO-GENERATED FILE, DO NOT MODIFY!
//

// ignore_for_file: unused_element
import 'package:pickle_referee_api/src/model/policy_selection_source.dart';
import 'package:pickle_referee_api/src/model/policy_selection_payload.dart';
import 'package:built_collection/built_collection.dart';
import 'package:pickle_referee_api/src/model/bracket_source_dependency.dart';
import 'package:pickle_referee_api/src/model/bye_source.dart';
import 'package:pickle_referee_api/src/model/direct_team_source.dart';
import 'package:pickle_referee_api/src/model/loser_source.dart';
import 'package:pickle_referee_api/src/model/winner_source.dart';
import 'package:pickle_referee_api/src/model/group_rank_source.dart';
import 'package:built_value/built_value.dart';
import 'package:built_value/serializer.dart';
import 'package:one_of/one_of.dart';

part 'model_source.g.dart';

/// ModelSource
///
/// Properties:
/// * [payload] 
/// * [policyVersion] 
/// * [sourceDependencies] 
/// * [type] 
@BuiltValue()
abstract class ModelSource implements Built<ModelSource, ModelSourceBuilder> {
  /// One Of [ByeSource], [DirectTeamSource], [GroupRankSource], [LoserSource], [PolicySelectionSource], [WinnerSource]
  OneOf get oneOf;

  static const String discriminatorFieldName = r'type';

  static const Map<String, Type> discriminatorMapping = {
    r'BYE': ByeSource,
    r'DIRECT_TEAM': DirectTeamSource,
    r'GROUP_RANK': GroupRankSource,
    r'LOSER_OF_MATCH': LoserSource,
    r'POLICY_SELECTION': PolicySelectionSource,
    r'WINNER_OF_MATCH': WinnerSource,
  };

  ModelSource._();

  factory ModelSource([void updates(ModelSourceBuilder b)]) = _$ModelSource;

  @BuiltValueHook(initializeBuilder: true)
  static void _defaults(ModelSourceBuilder b) => b;

  @BuiltValueSerializer(custom: true)
  static Serializer<ModelSource> get serializer => _$ModelSourceSerializer();
}

extension ModelSourceDiscriminatorExt on ModelSource {
    String? get discriminatorValue {
        if (this is ByeSource) {
            return r'BYE';
        }
        if (this is DirectTeamSource) {
            return r'DIRECT_TEAM';
        }
        if (this is GroupRankSource) {
            return r'GROUP_RANK';
        }
        if (this is LoserSource) {
            return r'LOSER_OF_MATCH';
        }
        if (this is PolicySelectionSource) {
            return r'POLICY_SELECTION';
        }
        if (this is WinnerSource) {
            return r'WINNER_OF_MATCH';
        }
        return null;
    }
}
extension ModelSourceBuilderDiscriminatorExt on ModelSourceBuilder {
    String? get discriminatorValue {
        if (this is ByeSourceBuilder) {
            return r'BYE';
        }
        if (this is DirectTeamSourceBuilder) {
            return r'DIRECT_TEAM';
        }
        if (this is GroupRankSourceBuilder) {
            return r'GROUP_RANK';
        }
        if (this is LoserSourceBuilder) {
            return r'LOSER_OF_MATCH';
        }
        if (this is PolicySelectionSourceBuilder) {
            return r'POLICY_SELECTION';
        }
        if (this is WinnerSourceBuilder) {
            return r'WINNER_OF_MATCH';
        }
        return null;
    }
}

class _$ModelSourceSerializer implements PrimitiveSerializer<ModelSource> {
  @override
  final Iterable<Type> types = const [ModelSource, _$ModelSource];

  @override
  final String wireName = r'ModelSource';

  Iterable<Object?> _serializeProperties(
    Serializers serializers,
    ModelSource object, {
    FullType specifiedType = FullType.unspecified,
  }) sync* {
  }

  @override
  Object serialize(
    Serializers serializers,
    ModelSource object, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final oneOf = object.oneOf;
    return serializers.serialize(oneOf.value, specifiedType: FullType(oneOf.valueType))!;
  }

  @override
  ModelSource deserialize(
    Serializers serializers,
    Object serialized, {
    FullType specifiedType = FullType.unspecified,
  }) {
    final result = ModelSourceBuilder();
    Object? oneOfDataSrc;
    final serializedList = (serialized as Iterable<Object?>).toList();
    final discIndex = serializedList.indexOf(ModelSource.discriminatorFieldName) + 1;
    final discValue = serializers.deserialize(serializedList[discIndex], specifiedType: FullType(String)) as String;
    oneOfDataSrc = serialized;
    final oneOfTypes = [ByeSource, DirectTeamSource, GroupRankSource, LoserSource, PolicySelectionSource, WinnerSource, ];
    Object oneOfResult;
    Type oneOfType;
    switch (discValue) {
      case r'BYE':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(ByeSource),
        ) as ByeSource;
        oneOfType = ByeSource;
        break;
      case r'DIRECT_TEAM':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(DirectTeamSource),
        ) as DirectTeamSource;
        oneOfType = DirectTeamSource;
        break;
      case r'GROUP_RANK':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(GroupRankSource),
        ) as GroupRankSource;
        oneOfType = GroupRankSource;
        break;
      case r'LOSER_OF_MATCH':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(LoserSource),
        ) as LoserSource;
        oneOfType = LoserSource;
        break;
      case r'POLICY_SELECTION':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(PolicySelectionSource),
        ) as PolicySelectionSource;
        oneOfType = PolicySelectionSource;
        break;
      case r'WINNER_OF_MATCH':
        oneOfResult = serializers.deserialize(
          oneOfDataSrc,
          specifiedType: FullType(WinnerSource),
        ) as WinnerSource;
        oneOfType = WinnerSource;
        break;
      default:
        throw UnsupportedError("Couldn't deserialize oneOf for the discriminator value: ${discValue}");
    }
    result.oneOf = OneOfDynamic(typeIndex: oneOfTypes.indexOf(oneOfType), types: oneOfTypes, value: oneOfResult);
    return result.build();
  }
}






class ModelSourceTypeEnum extends EnumClass {

  @BuiltValueEnumConst(wireName: r'DIRECT_TEAM')
  static const ModelSourceTypeEnum DIRECT_TEAM = _$modelSourceTypeEnum_DIRECT_TEAM;
  @BuiltValueEnumConst(wireName: r'GROUP_RANK')
  static const ModelSourceTypeEnum GROUP_RANK = _$modelSourceTypeEnum_GROUP_RANK;
  @BuiltValueEnumConst(wireName: r'WINNER_OF_MATCH')
  static const ModelSourceTypeEnum WINNER_OF_MATCH = _$modelSourceTypeEnum_WINNER_OF_MATCH;
  @BuiltValueEnumConst(wireName: r'LOSER_OF_MATCH')
  static const ModelSourceTypeEnum LOSER_OF_MATCH = _$modelSourceTypeEnum_LOSER_OF_MATCH;
  @BuiltValueEnumConst(wireName: r'BYE')
  static const ModelSourceTypeEnum BYE = _$modelSourceTypeEnum_BYE;
  @BuiltValueEnumConst(wireName: r'POLICY_SELECTION')
  static const ModelSourceTypeEnum POLICY_SELECTION = _$modelSourceTypeEnum_POLICY_SELECTION;

  static Serializer<ModelSourceTypeEnum> get serializer => _$modelSourceTypeEnumSerializer;

  const ModelSourceTypeEnum._(String name): super(name);

  static BuiltSet<ModelSourceTypeEnum> get values => _$modelSourceTypeEnumValues;
  static ModelSourceTypeEnum valueOf(String name) => _$modelSourceTypeEnumValueOf(name);
}

