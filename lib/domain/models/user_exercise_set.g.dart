// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_exercise_set.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserExerciseSet _$UserExerciseSetFromJson(Map<String, dynamic> json) =>
    _UserExerciseSet(
      exerciseSetId: (json['exercise_set_id'] as num).toInt(),
      workoutExerciseId: (json['workout_exercise_id'] as num).toInt(),
      weekNumber: (json['week_number'] as num?)?.toInt(),
      stage: (json['stage'] as num?)?.toInt(),
      setOrder: (json['set_order'] as num).toInt(),
      setMode: json['set_mode'] as String?,
      setType: json['set_type'] as String,
      repsMin: (json['reps_min'] as num?)?.toInt(),
      repsMax: (json['reps_max'] as num?)?.toInt(),
      isAmrap: json['is_amrap'] as bool? ?? false,
      amrapRepCap: (json['amrap_rep_cap'] as num?)?.toInt(),
      intensityType: json['intensity_type'] as String?,
      intensityValue: (json['intensity_value'] as num?)?.toDouble(),
      loadValue: (json['load_value'] as num?)?.toDouble(),
      loadUnit: json['load_unit'] as String?,
      durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
      distanceValue: (json['distance_value'] as num?)?.toDouble(),
      distanceUnit: json['distance_unit'] as String?,
      cadence: json['cadence'] as String?,
      restSeconds: (json['rest_seconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$UserExerciseSetToJson(_UserExerciseSet instance) =>
    <String, dynamic>{
      'exercise_set_id': instance.exerciseSetId,
      'workout_exercise_id': instance.workoutExerciseId,
      'week_number': instance.weekNumber,
      'stage': instance.stage,
      'set_order': instance.setOrder,
      'set_mode': instance.setMode,
      'set_type': instance.setType,
      'reps_min': instance.repsMin,
      'reps_max': instance.repsMax,
      'is_amrap': instance.isAmrap,
      'amrap_rep_cap': instance.amrapRepCap,
      'intensity_type': instance.intensityType,
      'intensity_value': instance.intensityValue,
      'load_value': instance.loadValue,
      'load_unit': instance.loadUnit,
      'duration_seconds': instance.durationSeconds,
      'distance_value': instance.distanceValue,
      'distance_unit': instance.distanceUnit,
      'cadence': instance.cadence,
      'rest_seconds': instance.restSeconds,
    };
