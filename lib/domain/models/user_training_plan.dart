import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_training_plan.freezed.dart';
part 'user_training_plan.g.dart';

@freezed
abstract class UserTrainingPlan with _$UserTrainingPlan {
  const factory UserTrainingPlan({
    @JsonKey(name: 'training_plan_id') required int trainingPlanId,
    @JsonKey(name: 'plan_name') required String planName,
    required String summary,
    @JsonKey(name: 'author_or_coach') String? authorOrCoach,
    @JsonKey(name: 'difficulty_level') required String difficultyLevel,
    @JsonKey(name: 'target_sex') @Default('any') String targetSex,
    @JsonKey(name: 'age_min') int? ageMin,
    @JsonKey(name: 'age_max') int? ageMax,
    @JsonKey(name: 'special_populations', readValue: readStringList) @Default([]) List<String> specialPopulations,
    @JsonKey(name: 'training_focus', readValue: readStringList) @Default([]) List<String> trainingFocus,
    @JsonKey(name: 'split_type') required String splitType,
    @JsonKey(name: 'strength_days_per_week_min') int? strengthDaysPerWeekMin,
    @JsonKey(name: 'strength_days_per_week_max') int? strengthDaysPerWeekMax,
    @JsonKey(name: 'cardio_days_per_week_min') int? cardioDaysPerWeekMin,
    @JsonKey(name: 'cardio_days_per_week_max') int? cardioDaysPerWeekMax,
    @JsonKey(name: 'session_duration_min_minutes') int? sessionDurationMinMinutes,
    @JsonKey(name: 'session_duration_max_minutes') int? sessionDurationMaxMinutes,
    @JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,
    @JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,
    @JsonKey(name: 'cycle_length_weeks') int? cycleLengthWeeks,
    @JsonKey(name: 'schedule_pattern') String? schedulePattern,
    @JsonKey(name: 'recommended_weekdays', readValue: readStringList) @Default([]) List<String> recommendedWeekdays,
    @JsonKey(name: 'rest_days_rule') String? restDaysRule,
    @JsonKey(name: 'equipment_required', readValue: readStringList) @Default([]) List<String> equipmentRequired,
    @JsonKey(name: 'equipment_optional', readValue: readStringList) @Default([]) List<String> equipmentOptional,
    @JsonKey(name: 'environment', readValue: readStringList) @Default([]) List<String> environment,
    @JsonKey(name: 'intensity_method') String? intensityMethod,
    @JsonKey(name: 'periodization_model') String? periodizationModel,
    @JsonKey(name: 'starting_load_method') String? startingLoadMethod,
    @JsonKey(name: 'warm_up_protocol') String? warmUpProtocol,
    @JsonKey(name: 'cool_down_protocol') String? coolDownProtocol,
    @JsonKey(name: 'next_plan_recommended') String? nextPlanRecommended,
    @JsonKey(name: 'external_resources', readValue: readDynamicList) @Default([]) List<dynamic> externalResources,
    // --- NEW MULTI-PRODUCT & COMMERCIAL FIELDS (v6) ---
    @JsonKey(name: 'goals', readValue: readStringList) @Default([]) List<String> goals,
    @JsonKey(name: 'is_standalone_sale') @Default(true) bool isStandaloneSale,
    @JsonKey(name: 'price') @Default(0.00) double price,
    @JsonKey(name: 'status') @Default('available') String status,
    @JsonKey(name: 'category_id') int? categoryId,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
    @JsonKey(name: 'media_url') String? mediaUrl,
    // --- NEW v6.1 DISCOVERY & HEALTH-SCREENING FIELDS ---
    @JsonKey(name: 'primary_goals', readValue: readStringList) @Default([]) List<String> primaryGoals,
    @JsonKey(name: 'training_modalities', readValue: readStringList) @Default([]) List<String> trainingModalities,
    @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) @Default([]) List<String> excludedInjuriesAndPain,
    @JsonKey(name: 'parq_contraindications', readValue: readStringList) @Default([]) List<String> parqContraindications,
    @JsonKey(name: 'clinical_contraindications', readValue: readStringList) @Default([]) List<String> clinicalContraindications,
    @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) @Default(false) bool isPregnancySafe,
    @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) @Default(false) bool isPostpartumSafe,
    @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) @Default(false) bool isLowImpact,
    @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) @Default(false) bool healthScreeningVerified,
    @JsonKey(name: 'match_score', includeIfNull: false) int? matchScore,
    // --- M3/M4 COMMERCIAL & ADVANCEMENT FIELDS ---
    @JsonKey(name: 'commercial_pitch') @Default('') String commercialPitch,
    @JsonKey(name: 'goal_achievement_summary') String? goalAchievementSummary,
    @JsonKey(name: 'level_advancement_summary') String? levelAdvancementSummary,
    // Audit and external metadata fields (commented out to keep payload clean)
    // @JsonKey(name: 'external_resources') String? externalResources,
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserTrainingPlan;

  factory UserTrainingPlan.fromJson(Map<String, dynamic> json) => _$UserTrainingPlanFromJson(json);
}

typedef TrainingPlan = UserTrainingPlan;

