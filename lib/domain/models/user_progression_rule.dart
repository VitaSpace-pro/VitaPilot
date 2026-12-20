import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_progression_rule.freezed.dart';
part 'user_progression_rule.g.dart';

@freezed
abstract class UserProgressionRule with _$UserProgressionRule {
  const factory UserProgressionRule({
    @JsonKey(name: 'progression_rule_id') required int progressionRuleId,

    // 1. TARGET BLOCK ("To whom & which sets?")
    @JsonKey(name: 'applies_to_type') required String appliesToType,
    @JsonKey(name: 'applies_to_id') required int appliesToId,
    required String scope,
    @JsonKey(name: 'scope_detail', readValue: readStringList) @Default([]) List<String> scopeDetail,
    @JsonKey(name: 'target_body_region') String? targetBodyRegion,
    @JsonKey(name: 'target_exercise_ids', readValue: readIntList) @Default([]) List<int> targetExerciseIds,
    @JsonKey(name: 'target_set_types', readValue: readNullableStringList) @Default(['working']) List<String> targetSetTypes,

    // 2. CONDITION BLOCK ("When & under what performance criteria?")
    @JsonKey(name: 'application_timing') @Default('next_session') String applicationTiming,
    @JsonKey(name: 'rule_kind') required String ruleKind,
    @JsonKey(name: 'trigger_type') required String triggerType,
    @JsonKey(name: 'completion_criterion') @Default('all_sets_reach_reps_min') String completionCriterion,
    @JsonKey(name: 'trigger_value_min') double? triggerValueMin,
    @JsonKey(name: 'trigger_value_max') double? triggerValueMax,
    @JsonKey(name: 'trigger_unit') String? triggerUnit,
    @JsonKey(name: 'window_sessions') @Default(1) int windowSessions,
    @JsonKey(name: 'max_rpe') double? maxRpe,
    @JsonKey(name: 'min_adherence_percent') double? minAdherencePercent,
    @JsonKey(name: 'min_rir') int? minRir,

    // 3. ACTION BLOCK ("What exact mathematical or structural adjustment?")
    @JsonKey(name: 'action_type') required String actionType,
    @JsonKey(name: 'load_base') @Default('working_weight') String loadBase,
    @JsonKey(name: 'action_value_min') double? actionValueMin,
    @JsonKey(name: 'action_value_max') double? actionValueMax,
    @JsonKey(name: 'action_unit') String? actionUnit,
    @JsonKey(name: 'rounding_increment') double? roundingIncrement,
    @JsonKey(name: 'set_volume_modifier_percent') double? setVolumeModifierPercent,
    @JsonKey(name: 'target_swap_exercise_id') int? targetSwapExerciseId,
    @JsonKey(name: 'macro_transition_program_id') int? macroTransitionProgramId,
    @JsonKey(name: 'macro_transition_plan_id') int? macroTransitionPlanId,

    // 4. PRECEDENCE & COACHING BLOCK ("First-Match-Wins per exercise")
    @JsonKey(name: 'rule_priority') @Default(60) int rulePriority,
    @JsonKey(name: 'rule_order') int? ruleOrder,
    @JsonKey(name: 'rule_text') required String ruleText,
    @JsonKey(name: 'coaching_guidance') String? coachingGuidance,
  }) = _UserProgressionRule;

  factory UserProgressionRule.fromJson(Map<String, dynamic> json) => _$UserProgressionRuleFromJson(json);
}
