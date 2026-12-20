import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_workout_exercise.freezed.dart';
part 'user_workout_exercise.g.dart';

Object? _readGroupType(Map json, String key) {
  final val = json[key];
  if (val == null || (val is String && val.trim().isEmpty)) {
    return 'straight_set';
  }
  return val;
}

@freezed
abstract class UserWorkoutExercise with _$UserWorkoutExercise {
  const UserWorkoutExercise._();

  const factory UserWorkoutExercise({
    @JsonKey(name: 'workout_exercise_id') required int workoutExerciseId,
    @JsonKey(name: 'workout_id') required int workoutId,
    @JsonKey(name: 'exercise_id') int? exerciseId,
    required String block,
    @JsonKey(name: 'exercise_order') required int exerciseOrder,
    @JsonKey(name: 'group_label') String? groupLabel,
    @JsonKey(name: 'group_type', readValue: _readGroupType) @Default('straight_set') String groupType,
    String? tier,
    @JsonKey(name: 'choice_slot_name') String? choiceSlotName,
    @JsonKey(name: 'choice_options', readValue: readStringList) @Default([]) List<String> choiceOptions,
    @JsonKey(name: 'choice_option_ids', readValue: readIntList) @Default([]) List<int> choiceOptionIds,
    @JsonKey(name: 'choice_rule') String? choiceRule,
    @JsonKey(name: 'rest_after_exercise_seconds') int? restAfterExerciseSeconds,
    @JsonKey(name: 'frequency_note') String? frequencyNote,
    @JsonKey(name: 'is_optional') @Default(false) bool isOptional,
    @JsonKey(name: 'alternatives_stated') String? alternativesStated,
    @JsonKey(name: 'source_notation') required String sourceNotation,
    @JsonKey(name: 'met_value_override') double? metValueOverride,
    @JsonKey(name: 'estimated_time_seconds') int? estimatedTimeSeconds,
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserWorkoutExercise;

  factory UserWorkoutExercise.fromJson(Map<String, dynamic> json) => _$UserWorkoutExerciseFromJson(json);

  /// Group letter prefix helper (e.g. 'A1', 'A2' -> 'A')
  String get groupLetter {
    if (groupLabel == null || groupLabel!.trim().isEmpty) return '';
    final match = RegExp(r'^[A-Za-z]+').firstMatch(groupLabel!.trim());
    return match != null ? match.group(0)! : groupLabel![0];
  }
}
