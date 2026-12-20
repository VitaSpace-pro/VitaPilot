import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';
import 'package:life_system/domain/models/catalog_status.dart';
import 'package:life_system/domain/models/execution_status.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/activity.dart';
import 'package:life_system/domain/models/user_tracking_module.dart';
import 'package:life_system/domain/models/habit.dart';

part 'catalog_fitness_program.freezed.dart';
part 'catalog_fitness_program.g.dart';

Object? _readFitnessProgramId(Map json, String key) =>
    json['fitness_program_id'] ?? json['id'];

Object? _readProgramName(Map json, String key) =>
    json['program_name'] ?? json['name'];

Object? _readDifficultyLevel(Map json, String key) =>
    json['difficulty_level'] ?? json['level'];

@freezed
abstract class CatalogFitnessProgram with _$CatalogFitnessProgram {
  const CatalogFitnessProgram._();

  const factory CatalogFitnessProgram({
    @JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId) int? fitnessProgramId,
    @JsonKey(name: 'program_name', readValue: _readProgramName) String? programName,
    String? summary,
    @JsonKey(name: 'author_or_organization') String? authorOrOrganization,
    @JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel) String? difficultyLevel,
    @JsonKey(name: 'target_sex') @Default('any') String targetSex,
    @JsonKey(name: 'age_min') int? ageMin,
    @JsonKey(name: 'age_max') int? ageMax,
    @JsonKey(name: 'special_populations', readValue: readStringList) @Default([]) List<String> specialPopulations,
    @JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,
    @JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,
    @JsonKey(name: 'days_per_week_min') int? daysPerWeekMin,
    @JsonKey(name: 'days_per_week_max') int? daysPerWeekMax,
    @JsonKey(name: 'phases_summary') String? phasesSummary,
    // Moved to cat_fit_holistic_profiles (UserHolisticProfile):
    // nutrition_summary, recovery_sleep_guidance, habit_behavior_guidance
    @JsonKey(name: 'baseline_assessment') String? baselineAssessment,
    @JsonKey(name: 'progress_metrics') String? progressMetrics,
    @JsonKey(name: 'expected_outcomes') String? expectedOutcomes,
    @JsonKey(name: 'category_id') int? categoryId,
    @JsonKey(name: 'status') dynamic rawStatus,
    @Default(0.0) double price,
    @JsonKey(name: 'media_url') String? mediaUrl,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
    @JsonKey(name: 'external_resources', readValue: readDynamicList) @Default([]) List<dynamic> externalResources,

    // --- NEW v6.1 DISCOVERY & HEALTH-SCREENING FIELDS ---
    @JsonKey(name: 'primary_goals', readValue: readStringList) @Default([]) List<String> primaryGoals,
    @JsonKey(name: 'training_modalities', readValue: readStringList) @Default([]) List<String> trainingModalities,
    @JsonKey(name: 'environment', readValue: readStringList) @Default([]) List<String> environment,
    @JsonKey(name: 'equipment_required', readValue: readStringList) @Default([]) List<String> equipmentRequired,
    @JsonKey(name: 'equipment_optional', readValue: readStringList) @Default([]) List<String> equipmentOptional,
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

  }) = _CatalogFitnessProgram;

  factory CatalogFitnessProgram.fromJson(Map<String, dynamic> json) => _$CatalogFitnessProgramFromJson(json);

  int get id => fitnessProgramId ?? 0;
  String get name => programName ?? '';
  String get level => difficultyLevel ?? 'beginner';
  String get mainGoal => summary ?? '';

  // Safe fallback getters for UI views (not serialized in toJson)
  ExecutionStatus? get executionStatus => null;
  DateTime? get startDate => null;
  DateTime? get finalDate => null;
  List<String> get intermediateGoals => const [];
  List<UserWorkout> get workouts => const [];
  List<Activity> get activities => const [];
  List<Habit> get habits => const [];
  List<UserTrackingModule> get trackingModules => const [];

  CatalogStatus get catalogStatus {
    if (rawStatus is CatalogStatus) return rawStatus as CatalogStatus;
    if (rawStatus is String) {
      switch (rawStatus) {
        case 'draft':
          return CatalogStatus.draft;
        case 'archived':
        case 'retired':
          return CatalogStatus.archived;
        default:
          return CatalogStatus.available;
      }
    }
    return CatalogStatus.available;
  }

  bool get isFree => price == 0.0;
}
