// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_goal_link.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserGoalLink _$UserGoalLinkFromJson(Map<String, dynamic> json) =>
    _UserGoalLink(
      goalLinkId: (json['goal_link_id'] as num).toInt(),
      entityType: json['entity_type'] as String,
      entityId: (json['entity_id'] as num).toInt(),
      goalId: (json['goal_id'] as num?)?.toInt(),
      goalPriority: json['goal_priority'] as String,
      goalAsStated: json['goal_as_stated'] as String?,
      evidence: json['evidence'] as String,
    );

Map<String, dynamic> _$UserGoalLinkToJson(_UserGoalLink instance) =>
    <String, dynamic>{
      'goal_link_id': instance.goalLinkId,
      'entity_type': instance.entityType,
      'entity_id': instance.entityId,
      'goal_id': instance.goalId,
      'goal_priority': instance.goalPriority,
      'goal_as_stated': instance.goalAsStated,
      'evidence': instance.evidence,
    };
