import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_program_habit.freezed.dart';
part 'user_program_habit.g.dart';

/// Adoptable daily, training-day, rest-day, or weekly support habit linked to
/// a [UserHolisticProfile] (`cat_fit_program_habits`).
@freezed
abstract class UserProgramHabit with _$UserProgramHabit {
  const factory UserProgramHabit({
    @JsonKey(name: 'program_habit_id') required int programHabitId,
    @JsonKey(name: 'holistic_profile_id') required int holisticProfileId,
    @JsonKey(name: 'fitness_program_id') required int fitnessProgramId,
    @JsonKey(name: 'habit_order') required int habitOrder,
    required String pillar,
    @JsonKey(name: 'habit_title') required String habitTitle,
    required String priority,
    // Migration 012: text `linked_goal` replaced by integer FK `goal_id` -> goals.
    // @JsonKey(name: 'linked_goal') required String linkedGoal,
    @JsonKey(name: 'goal_id') int? goalId,
    @JsonKey(name: 'frequency_type') required String frequencyType,
    @JsonKey(name: 'days_per_week_target') required int daysPerWeekTarget,
    @JsonKey(name: 'anchor_moment') required String anchorMoment,
    @JsonKey(name: 'tracking_mode') required String trackingMode,
    @JsonKey(name: 'target_value_min') double? targetValueMin,
    @JsonKey(name: 'target_value_max') double? targetValueMax,
    @JsonKey(name: 'target_unit') String? targetUnit,
    @JsonKey(name: 'scaling_basis') required String scalingBasis,
    @JsonKey(name: 'implementation_tip') required String implementationTip,
    @JsonKey(name: 'goal_benefit') required String goalBenefit,
    // --- M6/M7 SCHEDULING, CHECKPOINT & ADVANCEMENT FIELDS ---
    @JsonKey(name: 'dimension_id') @Default(2) int dimensionId,
    @JsonKey(name: 'start_day_offset') @Default(0) int startDayOffset,
    @JsonKey(name: 'end_day_offset') int? endDayOffset,
    @JsonKey(name: 'detailed_instructions') String? detailedInstructions,
    @JsonKey(name: 'training_plan_id') int? trainingPlanId,
    @JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList) @Default([]) List<int> checkpointDayOffsets,
    @JsonKey(name: 'directionality') String? directionality,
    @JsonKey(name: 'level_advancement_criterion') String? levelAdvancementCriterion,
    // Audit fields omitted to keep local Hive payloads lean:
    // @JsonKey(name: 'source_url') String? sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserProgramHabit;

  factory UserProgramHabit.fromJson(Map<String, dynamic> json) =>
      _$UserProgramHabitFromJson(json);
}
