import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_holistic_profile.freezed.dart';
part 'user_holistic_profile.g.dart';

/// Persona-specific holistic nutrition, hydration, sleep, NEAT step, and
/// active-recovery blueprint for a Fitness Program (`cat_fit_holistic_profiles`).
@freezed
abstract class UserHolisticProfile with _$UserHolisticProfile {
  const factory UserHolisticProfile({
    @JsonKey(name: 'holistic_profile_id') required int holisticProfileId,
    @JsonKey(name: 'fitness_program_id') required int fitnessProgramId,
    // Open String: any Fitness prototype code from `user_prototypes` is valid.
    @JsonKey(name: 'persona_code') required String personaCode,
    // FK -> user_prototypes(prototype_id); preferred matching key going forward.
    @JsonKey(name: 'prototype_id') int? prototypeId,
    @JsonKey(name: 'persona_name') required String personaName,
    @JsonKey(name: 'persona_description') required String personaDescription,
    @JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse)
    @Default(false)
    bool isDefaultFallback,
    @JsonKey(name: 'match_priority') required int matchPriority,
    @JsonKey(name: 'target_sex') @Default('any') String targetSex,
    @JsonKey(name: 'age_min') int? ageMin,
    @JsonKey(name: 'age_max') int? ageMax,
    @JsonKey(name: 'lifestyle_activity_level')
    @Default('any')
    String lifestyleActivityLevel,
    @JsonKey(name: 'bmi_band') @Default('any') String bmiBand,
    @JsonKey(name: 'life_stage_tag') @Default('any') String lifeStageTag,
    @JsonKey(name: 'caloric_strategy') required String caloricStrategy,
    @JsonKey(name: 'caloric_delta_kcal_min') required int caloricDeltaKcalMin,
    @JsonKey(name: 'caloric_delta_kcal_max') required int caloricDeltaKcalMax,
    @JsonKey(name: 'protein_g_per_kg_min') required double proteinGPerKgMin,
    @JsonKey(name: 'protein_g_per_kg_max') required double proteinGPerKgMax,
    @JsonKey(name: 'protein_scaling_basis')
    @Default('total_bodyweight')
    String proteinScalingBasis,
    @JsonKey(name: 'carbs_g_per_kg_min') required double carbsGPerKgMin,
    @JsonKey(name: 'carbs_g_per_kg_max') required double carbsGPerKgMax,
    @JsonKey(name: 'fat_g_per_kg_min') required double fatGPerKgMin,
    @JsonKey(name: 'fat_g_per_kg_max') required double fatGPerKgMax,
    @JsonKey(name: 'meal_frequency_per_day_min')
    required int mealFrequencyPerDayMin,
    @JsonKey(name: 'meal_frequency_per_day_max')
    required int mealFrequencyPerDayMax,
    @JsonKey(name: 'hydration_ml_per_kg_min')
    required int hydrationMlPerKgMin,
    @JsonKey(name: 'hydration_ml_per_kg_max')
    required int hydrationMlPerKgMax,
    @JsonKey(name: 'peri_workout_nutrition')
    required String periWorkoutNutrition,
    @JsonKey(name: 'sleep_hours_min') required double sleepHoursMin,
    @JsonKey(name: 'sleep_hours_max') required double sleepHoursMax,
    @JsonKey(name: 'daily_steps_min') required int dailyStepsMin,
    @JsonKey(name: 'daily_steps_max') required int dailyStepsMax,
    @JsonKey(name: 'rest_day_modalities', readValue: readStringList)
    @Default([])
    List<String> restDayModalities,
    @JsonKey(name: 'stress_and_cns_recovery_guidance')
    required String stressAndCnsRecoveryGuidance,
    @JsonKey(name: 'nutrition_summary') required String nutritionSummary,
    @JsonKey(name: 'recovery_sleep_guidance')
    required String recoverySleepGuidance,
    @JsonKey(name: 'habit_behavior_guidance')
    required String habitBehaviorGuidance,
    // Audit fields omitted to keep local Hive payloads lean:
    // @JsonKey(name: 'source_url') String? sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserHolisticProfile;

  factory UserHolisticProfile.fromJson(Map<String, dynamic> json) =>
      _$UserHolisticProfileFromJson(json);
}
