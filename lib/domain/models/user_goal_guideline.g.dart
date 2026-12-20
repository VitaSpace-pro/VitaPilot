// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_goal_guideline.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserGoalGuideline _$UserGoalGuidelineFromJson(Map<String, dynamic> json) =>
    _UserGoalGuideline(
      guidelineId: (json['guideline_id'] as num).toInt(),
      goal: json['goal'] as String,
      difficultyLevel: json['difficulty_level'] as String,
      category: json['category'] as String,
      parameter: json['parameter'] as String,
      valueMin: (json['value_min'] as num?)?.toDouble(),
      valueMax: (json['value_max'] as num?)?.toDouble(),
      unit: json['unit'] as String?,
      condition: json['condition'] as String?,
      guidelineText: json['guideline_text'] as String,
    );

Map<String, dynamic> _$UserGoalGuidelineToJson(_UserGoalGuideline instance) =>
    <String, dynamic>{
      'guideline_id': instance.guidelineId,
      'goal': instance.goal,
      'difficulty_level': instance.difficultyLevel,
      'category': instance.category,
      'parameter': instance.parameter,
      'value_min': instance.valueMin,
      'value_max': instance.valueMax,
      'unit': instance.unit,
      'condition': instance.condition,
      'guideline_text': instance.guidelineText,
    };
