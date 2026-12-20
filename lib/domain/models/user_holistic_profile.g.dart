// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_holistic_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserHolisticProfile _$UserHolisticProfileFromJson(
  Map<String, dynamic> json,
) => _UserHolisticProfile(
  holisticProfileId: (json['holistic_profile_id'] as num).toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num).toInt(),
  personaCode: json['persona_code'] as String,
  prototypeId: (json['prototype_id'] as num?)?.toInt(),
  personaName: json['persona_name'] as String,
  personaDescription: json['persona_description'] as String,
  isDefaultFallback:
      readBoolDefaultFalse(json, 'is_default_fallback') as bool? ?? false,
  matchPriority: (json['match_priority'] as num).toInt(),
  targetSex: json['target_sex'] as String? ?? 'any',
  ageMin: (json['age_min'] as num?)?.toInt(),
  ageMax: (json['age_max'] as num?)?.toInt(),
  lifestyleActivityLevel: json['lifestyle_activity_level'] as String? ?? 'any',
  bmiBand: json['bmi_band'] as String? ?? 'any',
  lifeStageTag: json['life_stage_tag'] as String? ?? 'any',
  caloricStrategy: json['caloric_strategy'] as String,
  caloricDeltaKcalMin: (json['caloric_delta_kcal_min'] as num).toInt(),
  caloricDeltaKcalMax: (json['caloric_delta_kcal_max'] as num).toInt(),
  proteinGPerKgMin: (json['protein_g_per_kg_min'] as num).toDouble(),
  proteinGPerKgMax: (json['protein_g_per_kg_max'] as num).toDouble(),
  proteinScalingBasis:
      json['protein_scaling_basis'] as String? ?? 'total_bodyweight',
  carbsGPerKgMin: (json['carbs_g_per_kg_min'] as num).toDouble(),
  carbsGPerKgMax: (json['carbs_g_per_kg_max'] as num).toDouble(),
  fatGPerKgMin: (json['fat_g_per_kg_min'] as num).toDouble(),
  fatGPerKgMax: (json['fat_g_per_kg_max'] as num).toDouble(),
  mealFrequencyPerDayMin: (json['meal_frequency_per_day_min'] as num).toInt(),
  mealFrequencyPerDayMax: (json['meal_frequency_per_day_max'] as num).toInt(),
  hydrationMlPerKgMin: (json['hydration_ml_per_kg_min'] as num).toInt(),
  hydrationMlPerKgMax: (json['hydration_ml_per_kg_max'] as num).toInt(),
  periWorkoutNutrition: json['peri_workout_nutrition'] as String,
  sleepHoursMin: (json['sleep_hours_min'] as num).toDouble(),
  sleepHoursMax: (json['sleep_hours_max'] as num).toDouble(),
  dailyStepsMin: (json['daily_steps_min'] as num).toInt(),
  dailyStepsMax: (json['daily_steps_max'] as num).toInt(),
  restDayModalities:
      (readStringList(json, 'rest_day_modalities') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  stressAndCnsRecoveryGuidance:
      json['stress_and_cns_recovery_guidance'] as String,
  nutritionSummary: json['nutrition_summary'] as String,
  recoverySleepGuidance: json['recovery_sleep_guidance'] as String,
  habitBehaviorGuidance: json['habit_behavior_guidance'] as String,
);

Map<String, dynamic> _$UserHolisticProfileToJson(
  _UserHolisticProfile instance,
) => <String, dynamic>{
  'holistic_profile_id': instance.holisticProfileId,
  'fitness_program_id': instance.fitnessProgramId,
  'persona_code': instance.personaCode,
  'prototype_id': instance.prototypeId,
  'persona_name': instance.personaName,
  'persona_description': instance.personaDescription,
  'is_default_fallback': instance.isDefaultFallback,
  'match_priority': instance.matchPriority,
  'target_sex': instance.targetSex,
  'age_min': instance.ageMin,
  'age_max': instance.ageMax,
  'lifestyle_activity_level': instance.lifestyleActivityLevel,
  'bmi_band': instance.bmiBand,
  'life_stage_tag': instance.lifeStageTag,
  'caloric_strategy': instance.caloricStrategy,
  'caloric_delta_kcal_min': instance.caloricDeltaKcalMin,
  'caloric_delta_kcal_max': instance.caloricDeltaKcalMax,
  'protein_g_per_kg_min': instance.proteinGPerKgMin,
  'protein_g_per_kg_max': instance.proteinGPerKgMax,
  'protein_scaling_basis': instance.proteinScalingBasis,
  'carbs_g_per_kg_min': instance.carbsGPerKgMin,
  'carbs_g_per_kg_max': instance.carbsGPerKgMax,
  'fat_g_per_kg_min': instance.fatGPerKgMin,
  'fat_g_per_kg_max': instance.fatGPerKgMax,
  'meal_frequency_per_day_min': instance.mealFrequencyPerDayMin,
  'meal_frequency_per_day_max': instance.mealFrequencyPerDayMax,
  'hydration_ml_per_kg_min': instance.hydrationMlPerKgMin,
  'hydration_ml_per_kg_max': instance.hydrationMlPerKgMax,
  'peri_workout_nutrition': instance.periWorkoutNutrition,
  'sleep_hours_min': instance.sleepHoursMin,
  'sleep_hours_max': instance.sleepHoursMax,
  'daily_steps_min': instance.dailyStepsMin,
  'daily_steps_max': instance.dailyStepsMax,
  'rest_day_modalities': instance.restDayModalities,
  'stress_and_cns_recovery_guidance': instance.stressAndCnsRecoveryGuidance,
  'nutrition_summary': instance.nutritionSummary,
  'recovery_sleep_guidance': instance.recoverySleepGuidance,
  'habit_behavior_guidance': instance.habitBehaviorGuidance,
};
