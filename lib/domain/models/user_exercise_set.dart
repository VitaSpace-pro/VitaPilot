import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_exercise_set.freezed.dart';
part 'user_exercise_set.g.dart';

@freezed
abstract class UserExerciseSet with _$UserExerciseSet {
  const UserExerciseSet._();

  const factory UserExerciseSet({
    @JsonKey(name: 'exercise_set_id') required int exerciseSetId,
    @JsonKey(name: 'workout_exercise_id') required int workoutExerciseId,
    @JsonKey(name: 'week_number') int? weekNumber,
    int? stage,
    @JsonKey(name: 'set_order') required int setOrder,
    @JsonKey(name: 'set_mode') String? setMode,
    @JsonKey(name: 'set_type') required String setType,
    @JsonKey(name: 'reps_min') int? repsMin,
    @JsonKey(name: 'reps_max') int? repsMax,
    @JsonKey(name: 'is_amrap') @Default(false) bool isAmrap,
    @JsonKey(name: 'amrap_rep_cap') int? amrapRepCap,
    @JsonKey(name: 'intensity_type') String? intensityType,
    @JsonKey(name: 'intensity_value') double? intensityValue,
    @JsonKey(name: 'load_value') double? loadValue,
    @JsonKey(name: 'load_unit') String? loadUnit,
    @JsonKey(name: 'duration_seconds') int? durationSeconds,
    @JsonKey(name: 'distance_value') double? distanceValue,
    @JsonKey(name: 'distance_unit') String? distanceUnit,
    String? cadence,
    @JsonKey(name: 'rest_seconds') int? restSeconds,
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'set_count') @Default(1) int setCount, // REMOVED in Contract v5
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserExerciseSet;

  factory UserExerciseSet.fromJson(Map<String, dynamic> json) => _$UserExerciseSetFromJson(json);

  /// Backwards compatibility getter: in Contract v5, each row represents exactly one set instance.
  @Deprecated('set_count removed in Contract v5; each row is a single set')
  int get setCount => 1;
}
