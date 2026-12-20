import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_fitness_program.freezed.dart';
part 'user_fitness_program.g.dart';

int _readInt(dynamic value) {
  if (value is int) return value;
  if (value is String) return int.tryParse(value) ?? 0;
  return 0;
}

Object? _readId(Map json, String key) =>
    json['id'] ?? json['fitness_program_id'];

Object? _readFitnessProgramId(Map json, String key) =>
    json['fitness_program_id'] ?? json['id'];

Object? _readTitle(Map json, String key) =>
    json['title'] ?? json['program_name'] ?? json['name'];

Object? _readDifficultyLevel(Map json, String key) =>
    json['difficulty_level'] ?? json['level'];

@freezed
abstract class UserFitnessProgram with _$UserFitnessProgram {
  const UserFitnessProgram._();

  const factory UserFitnessProgram({
    @JsonKey(name: 'id', readValue: _readId, fromJson: _readInt) required int id,
    @JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt) required int fitnessProgramId,
    @Default('fitness') String dimension,
    @JsonKey(name: 'dimension_id', fromJson: _readInt) @Default(2) int dimensionId,
    @JsonKey(name: 'item_type') @Default('catalog_fitness_programs') String itemType,
    @JsonKey(name: 'title', readValue: _readTitle) @Default('') String title,
    @JsonKey(name: 'program_name', readValue: _readTitle) String? programName,
    @JsonKey(name: 'execution_status') @Default('Draft') String executionStatus,
    @JsonKey(name: 'acquisition_type') @Default('purchased') String acquisitionType,
    @JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson) DateTime? startDate,
    @JsonKey(name: 'final_date') DateTime? finalDate,

    // Program Content fields (from catalog_fitness_programs)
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

    // --- M3/M4 COMMERCIAL & ADVANCEMENT FIELDS ---
    @JsonKey(name: 'commercial_pitch') @Default('') String commercialPitch,
    @JsonKey(name: 'goal_achievement_summary') String? goalAchievementSummary,
    @JsonKey(name: 'level_advancement_summary') String? levelAdvancementSummary,
  }) = _UserFitnessProgram;

  factory UserFitnessProgram.fromJson(Map<String, dynamic> json) =>
      _$UserFitnessProgramFromJson(json);

  factory UserFitnessProgram.fromRaw(
    Map<String, dynamic> rawMap, {
    String acquisitionType = 'purchased',
    String executionStatus = 'Draft',
    DateTime? startDate,
  }) {
    final copy = Map<String, dynamic>.from(rawMap);
    final rawId = copy['fitness_program_id'] ?? copy['id'];
    final idInt = rawId is int ? rawId : (int.tryParse(rawId?.toString() ?? '0') ?? 0);

    copy['id'] = idInt;
    copy['fitness_program_id'] = idInt;
    copy['dimension'] = copy['dimension'] ?? 'fitness';
    copy['dimension_id'] = copy['dimension_id'] ?? 2;
    copy['item_type'] = copy['item_type'] ?? 'catalog_fitness_programs';
    copy['title'] = copy['title'] ?? copy['program_name'] ?? copy['name'] ?? '';
    copy['execution_status'] = executionStatus;
    copy['acquisition_type'] = acquisitionType;
    if (copy['start_date'] == null) {
      copy['start_date'] = formatDateYmd(startDate ?? DateTime.now());
    } else {
      copy['start_date'] = normalizeDateYmd(copy['start_date']);
    }

    return UserFitnessProgram.fromJson(copy);
  }

  String get name => title.isNotEmpty ? title : (programName ?? '');
  String get level => difficultyLevel ?? 'beginner';

  Map<String, dynamic> toSummaryJson() => {
    'id': id,
    'fitness_program_id': fitnessProgramId,
    'dimension': dimension,
    'dimension_id': dimensionId,
    'item_type': itemType,
    'title': title.isNotEmpty ? title : (programName ?? ''),
    'execution_status': executionStatus,
    'acquisition_type': acquisitionType,
    if (startDate != null) 'start_date': formatDateYmd(startDate!),
    if (finalDate != null) 'final_date': finalDate!.toIso8601String(),
  };
}
