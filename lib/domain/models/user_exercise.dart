import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_exercise.freezed.dart';
part 'user_exercise.g.dart';

@freezed
abstract class UserExercise with _$UserExercise {
  const factory UserExercise({
    @JsonKey(name: 'exercise_id') required int exerciseId,
    @JsonKey(name: 'exercise_name') required String exerciseName,
    @JsonKey(name: 'name_aliases', readValue: readStringList) @Default([]) List<String> nameAliases,
    @JsonKey(name: 'exercise_type') required String exerciseType,
    required String mechanics,
    @JsonKey(name: 'movement_pattern') required String movementPattern,
    @JsonKey(name: 'primary_muscles', readValue: readStringList) @Default([]) List<String> primaryMuscles,
    @JsonKey(name: 'secondary_muscles', readValue: readStringList) @Default([]) List<String> secondaryMuscles,
    required String laterality,
    @JsonKey(name: 'equipment', readValue: readStringList) @Default([]) List<String> equipment,
    @JsonKey(name: 'environment', readValue: readStringList) @Default([]) List<String> environment,
    @JsonKey(name: 'difficulty_level') required String difficultyLevel,
    @JsonKey(name: 'setup_instructions') String? setupInstructions,
    @JsonKey(name: 'execution_steps', readValue: readStringList) @Default([]) List<String> executionSteps,
    @JsonKey(name: 'coaching_cues', readValue: readStringList) @Default([]) List<String> coachingCues,
    @JsonKey(name: 'common_mistakes', readValue: readStringList) @Default([]) List<String> commonMistakes,
    @JsonKey(name: 'regressions', readValue: readStringList) @Default([]) List<String> regressions,
    @JsonKey(name: 'progressions', readValue: readStringList) @Default([]) List<String> progressions,
    @JsonKey(name: 'substitutes', readValue: readStringList) @Default([]) List<String> substitutes,
    // --- NEW v6.2 CANONICAL ALTERNATIVE EXERCISE IDS (EX-01) ---
    @JsonKey(name: 'regression_ids', readValue: readIntList) @Default([]) List<int> regressionIds,
    @JsonKey(name: 'progression_ids', readValue: readIntList) @Default([]) List<int> progressionIds,
    @JsonKey(name: 'substitute_ids', readValue: readIntList) @Default([]) List<int> substituteIds,
    @JsonKey(name: 'met_value') @Default(1.0) double metValue,
    @JsonKey(name: 'bodyweight_percentage') @Default(0.0) double bodyweightPercentage,
    @JsonKey(name: 'media_type') String? mediaType,
    @JsonKey(name: 'media_url') String? mediaUrl,
    @JsonKey(name: 'thumbnail_url') String? thumbnailUrl,
    // --- NEW v6.1 DISCOVERY & HEALTH-SCREENING CATALOG ATTRIBUTES ---
    @JsonKey(name: 'training_modalities', readValue: readStringList) @Default([]) List<String> trainingModalities,
    @JsonKey(name: 'impact_level') @Default('none') String impactLevel,
    @JsonKey(name: 'stressed_joints', readValue: readStringList) @Default([]) List<String> stressedJoints,
    @JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse) @Default(false) bool isPregnancyOk,
    @JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse) @Default(false) bool isPostpartumOk,
    @JsonKey(name: 'parq_triggers', readValue: readStringList) @Default([]) List<String> parqTriggers,
    @JsonKey(name: 'clinical_contraindications', readValue: readStringList) @Default([]) List<String> clinicalContraindications,
  }) = _UserExercise;

  factory UserExercise.fromJson(Map<String, dynamic> json) => _$UserExerciseFromJson(json);
}
