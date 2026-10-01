// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'workout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Workout _$WorkoutFromJson(Map<String, dynamic> json) => _Workout(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  workoutPlanId: (json['workout_plan_id'] as num?)?.toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
  offsetDays: (json['offset_days'] as num?)?.toInt(),
  exercises:
      (json['exercises'] as List<dynamic>?)
          ?.map((e) => ExercisePrescription.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  activities:
      (json['activities'] as List<dynamic>?)
          ?.map((e) => Activity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  tagIds:
      (json['tag_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  tags: const SupabaseTagsConverter().fromJson(json['tags'] as List?),
);

Map<String, dynamic> _$WorkoutToJson(_Workout instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'workout_plan_id': instance.workoutPlanId,
  'fitness_program_id': instance.fitnessProgramId,
  'offset_days': instance.offsetDays,
  'exercises': instance.exercises.map((e) => e.toJson()).toList(),
  'activities': instance.activities.map((e) => e.toJson()).toList(),
  'tag_ids': instance.tagIds,
  'tags': const SupabaseTagsConverter().toJson(instance.tags),
};
