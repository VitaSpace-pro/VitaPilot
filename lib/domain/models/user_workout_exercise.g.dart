// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_workout_exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserWorkoutExercise _$UserWorkoutExerciseFromJson(Map<String, dynamic> json) =>
    _UserWorkoutExercise(
      workoutExerciseId: (json['workout_exercise_id'] as num).toInt(),
      workoutId: (json['workout_id'] as num).toInt(),
      exerciseId: (json['exercise_id'] as num?)?.toInt(),
      block: json['block'] as String,
      exerciseOrder: (json['exercise_order'] as num).toInt(),
      groupLabel: json['group_label'] as String?,
      groupType:
          _readGroupType(json, 'group_type') as String? ?? 'straight_set',
      tier: json['tier'] as String?,
      choiceSlotName: json['choice_slot_name'] as String?,
      choiceOptions:
          (readStringList(json, 'choice_options') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      choiceOptionIds:
          (readIntList(json, 'choice_option_ids') as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      choiceRule: json['choice_rule'] as String?,
      restAfterExerciseSeconds: (json['rest_after_exercise_seconds'] as num?)
          ?.toInt(),
      frequencyNote: json['frequency_note'] as String?,
      isOptional: json['is_optional'] as bool? ?? false,
      alternativesStated: json['alternatives_stated'] as String?,
      sourceNotation: json['source_notation'] as String,
      metValueOverride: (json['met_value_override'] as num?)?.toDouble(),
      estimatedTimeSeconds: (json['estimated_time_seconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserWorkoutExerciseToJson(
  _UserWorkoutExercise instance,
) => <String, dynamic>{
  'workout_exercise_id': instance.workoutExerciseId,
  'workout_id': instance.workoutId,
  'exercise_id': instance.exerciseId,
  'block': instance.block,
  'exercise_order': instance.exerciseOrder,
  'group_label': instance.groupLabel,
  'group_type': instance.groupType,
  'tier': instance.tier,
  'choice_slot_name': instance.choiceSlotName,
  'choice_options': instance.choiceOptions,
  'choice_option_ids': instance.choiceOptionIds,
  'choice_rule': instance.choiceRule,
  'rest_after_exercise_seconds': instance.restAfterExerciseSeconds,
  'frequency_note': instance.frequencyNote,
  'is_optional': instance.isOptional,
  'alternatives_stated': instance.alternativesStated,
  'source_notation': instance.sourceNotation,
  'met_value_override': instance.metValueOverride,
  'estimated_time_seconds': instance.estimatedTimeSeconds,
};
