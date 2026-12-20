// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_exercise.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserExercise _$UserExerciseFromJson(Map<String, dynamic> json) =>
    _UserExercise(
      exerciseId: (json['exercise_id'] as num).toInt(),
      exerciseName: json['exercise_name'] as String,
      nameAliases:
          (readStringList(json, 'name_aliases') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      exerciseType: json['exercise_type'] as String,
      mechanics: json['mechanics'] as String,
      movementPattern: json['movement_pattern'] as String,
      primaryMuscles:
          (readStringList(json, 'primary_muscles') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      secondaryMuscles:
          (readStringList(json, 'secondary_muscles') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      laterality: json['laterality'] as String,
      equipment:
          (readStringList(json, 'equipment') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      environment:
          (readStringList(json, 'environment') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      difficultyLevel: json['difficulty_level'] as String,
      setupInstructions: json['setup_instructions'] as String?,
      executionSteps:
          (readStringList(json, 'execution_steps') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      coachingCues:
          (readStringList(json, 'coaching_cues') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      commonMistakes:
          (readStringList(json, 'common_mistakes') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      regressions:
          (readStringList(json, 'regressions') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      progressions:
          (readStringList(json, 'progressions') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      substitutes:
          (readStringList(json, 'substitutes') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      regressionIds:
          (readIntList(json, 'regression_ids') as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      progressionIds:
          (readIntList(json, 'progression_ids') as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      substituteIds:
          (readIntList(json, 'substitute_ids') as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      metValue: (json['met_value'] as num?)?.toDouble() ?? 1.0,
      bodyweightPercentage:
          (json['bodyweight_percentage'] as num?)?.toDouble() ?? 0.0,
      mediaType: json['media_type'] as String?,
      mediaUrl: json['media_url'] as String?,
      thumbnailUrl: json['thumbnail_url'] as String?,
      trainingModalities:
          (readStringList(json, 'training_modalities') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      impactLevel: json['impact_level'] as String? ?? 'none',
      stressedJoints:
          (readStringList(json, 'stressed_joints') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      isPregnancyOk:
          readBoolDefaultFalse(json, 'is_pregnancy_ok') as bool? ?? false,
      isPostpartumOk:
          readBoolDefaultFalse(json, 'is_postpartum_ok') as bool? ?? false,
      parqTriggers:
          (readStringList(json, 'parq_triggers') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      clinicalContraindications:
          (readStringList(json, 'clinical_contraindications') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
    );

Map<String, dynamic> _$UserExerciseToJson(_UserExercise instance) =>
    <String, dynamic>{
      'exercise_id': instance.exerciseId,
      'exercise_name': instance.exerciseName,
      'name_aliases': instance.nameAliases,
      'exercise_type': instance.exerciseType,
      'mechanics': instance.mechanics,
      'movement_pattern': instance.movementPattern,
      'primary_muscles': instance.primaryMuscles,
      'secondary_muscles': instance.secondaryMuscles,
      'laterality': instance.laterality,
      'equipment': instance.equipment,
      'environment': instance.environment,
      'difficulty_level': instance.difficultyLevel,
      'setup_instructions': instance.setupInstructions,
      'execution_steps': instance.executionSteps,
      'coaching_cues': instance.coachingCues,
      'common_mistakes': instance.commonMistakes,
      'regressions': instance.regressions,
      'progressions': instance.progressions,
      'substitutes': instance.substitutes,
      'regression_ids': instance.regressionIds,
      'progression_ids': instance.progressionIds,
      'substitute_ids': instance.substituteIds,
      'met_value': instance.metValue,
      'bodyweight_percentage': instance.bodyweightPercentage,
      'media_type': instance.mediaType,
      'media_url': instance.mediaUrl,
      'thumbnail_url': instance.thumbnailUrl,
      'training_modalities': instance.trainingModalities,
      'impact_level': instance.impactLevel,
      'stressed_joints': instance.stressedJoints,
      'is_pregnancy_ok': instance.isPregnancyOk,
      'is_postpartum_ok': instance.isPostpartumOk,
      'parq_triggers': instance.parqTriggers,
      'clinical_contraindications': instance.clinicalContraindications,
    };
