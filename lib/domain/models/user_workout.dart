import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/activity.dart';
import 'package:life_system/domain/models/tag.dart';
import 'package:life_system/domain/models/supabase_tags_converter.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_workout.freezed.dart';
part 'user_workout.g.dart';

Object? _readWorkoutId(Map json, String key) =>
    json['workout_id'] ?? json['id'];

Object? _readWorkoutName(Map json, String key) =>
    json['workout_name'] ?? json['name'];

@freezed
abstract class UserWorkout with _$UserWorkout {
  const UserWorkout._();

  const factory UserWorkout({
    @JsonKey(name: 'workout_id', readValue: _readWorkoutId) int? workoutId,
    @JsonKey(name: 'training_plan_id') int? trainingPlanId,
    @JsonKey(name: 'workout_name', readValue: _readWorkoutName) String? workoutName,
    @JsonKey(name: 'day_label') String? dayLabel,
    @JsonKey(name: 'order_in_cycle') int? orderInCycle,
    @JsonKey(name: 'day_offset_in_cycle') int? dayOffsetInCycle,
    @JsonKey(name: 'week_number') int? weekNumber,
    String? summary,
    @JsonKey(name: 'workout_type') @Default('strength') String workoutType,
    @JsonKey(name: 'duration_min_minutes') int? durationMinMinutes,
    @JsonKey(name: 'duration_max_minutes') int? durationMaxMinutes,
    @JsonKey(name: 'estimated_duration_minutes') int? estimatedDurationMinutes,
    @JsonKey(name: 'intensity_target') String? intensityTarget,
    @JsonKey(name: 'environment', readValue: readStringList) @Default([]) List<String> environment,
    @JsonKey(name: 'equipment_required', readValue: readStringList) @Default([]) List<String> equipmentRequired,
    @JsonKey(name: 'is_optional') @Default(false) bool isOptional,
    @JsonKey(name: 'calories_burned_stated_min') double? caloriesBurnedStatedMin,
    @JsonKey(name: 'calories_burned_stated_max') double? caloriesBurnedStatedMax,
    @JsonKey(name: 'calories_stated_reference') String? caloriesStatedReference,
    @JsonKey(name: 'calories_burned_estimate_min') double? caloriesBurnedEstimateMin,
    @JsonKey(name: 'calories_burned_estimate_max') double? caloriesBurnedEstimateMax,
    // --- NEW MULTI-PRODUCT & FREEMIUM SAMPLE FIELDS (v6) ---
    @JsonKey(name: 'difficulty_level') @Default('beginner') String difficultyLevel,
    @JsonKey(name: 'goals', readValue: readStringList) @Default([]) List<String> goals,
    @JsonKey(name: 'is_free_sample') @Default(false) bool isFreeSample,
    @JsonKey(name: 'status') @Default('available') String status,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
    @JsonKey(name: 'media_url') String? mediaUrl,
    @JsonKey(name: 'price') @Default(0.00) double price,
    // --- NEW v6.1 DISCOVERY & HEALTH-SCREENING FIELDS ---
    @JsonKey(name: 'equipment_optional', readValue: readStringList) @Default([]) List<String> equipmentOptional,
    @JsonKey(name: 'target_sex') @Default('any') String targetSex,
    @JsonKey(name: 'age_min') int? ageMin,
    @JsonKey(name: 'age_max') int? ageMax,
    @JsonKey(name: 'special_populations', readValue: readStringList) @Default([]) List<String> specialPopulations,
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
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,

    // Legacy fields for backward compatibility
    int? fitnessProgramId,
    int? offsetDays,
    @Default([]) List<Activity> activities,
    @Default([]) List<int> tagIds,
    @SupabaseTagsConverter() List<Tag>? tags,
  }) = _UserWorkout;

  factory UserWorkout.fromJson(Map<String, dynamic> json) =>
      _$UserWorkoutFromJson(json);

  int get id => workoutId ?? 0;
  String get name => workoutName ?? '';

  DateTime? executionDate(DateTime? programStartDate) {
    final offset = dayOffsetInCycle ?? offsetDays;
    if (programStartDate == null || offset == null) return null;
    return programStartDate.add(Duration(days: offset));
  }
}

typedef Workout = UserWorkout;

