// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_goal.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserGoal _$UserGoalFromJson(Map<String, dynamic> json) => _UserGoal(
  goalId: (json['goal_id'] as num).toInt(),
  goalName: json['goal_name'] as String,
  category: json['category'] as String?,
  description: json['description'] as String?,
  iconKey: json['icon_key'] as String?,
);

Map<String, dynamic> _$UserGoalToJson(_UserGoal instance) => <String, dynamic>{
  'goal_id': instance.goalId,
  'goal_name': instance.goalName,
  'category': instance.category,
  'description': instance.description,
  'icon_key': instance.iconKey,
};
