// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_progression_rule.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgressionRule _$UserProgressionRuleFromJson(
  Map<String, dynamic> json,
) => _UserProgressionRule(
  progressionRuleId: (json['progression_rule_id'] as num).toInt(),
  appliesToType: json['applies_to_type'] as String,
  appliesToId: (json['applies_to_id'] as num).toInt(),
  scope: json['scope'] as String,
  scopeDetail:
      (readStringList(json, 'scope_detail') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  targetBodyRegion: json['target_body_region'] as String?,
  targetExerciseIds:
      (readIntList(json, 'target_exercise_ids') as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  targetSetTypes:
      (readNullableStringList(json, 'target_set_types') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const ['working'],
  applicationTiming: json['application_timing'] as String? ?? 'next_session',
  ruleKind: json['rule_kind'] as String,
  triggerType: json['trigger_type'] as String,
  completionCriterion:
      json['completion_criterion'] as String? ?? 'all_sets_reach_reps_min',
  triggerValueMin: (json['trigger_value_min'] as num?)?.toDouble(),
  triggerValueMax: (json['trigger_value_max'] as num?)?.toDouble(),
  triggerUnit: json['trigger_unit'] as String?,
  windowSessions: (json['window_sessions'] as num?)?.toInt() ?? 1,
  maxRpe: (json['max_rpe'] as num?)?.toDouble(),
  minAdherencePercent: (json['min_adherence_percent'] as num?)?.toDouble(),
  minRir: (json['min_rir'] as num?)?.toInt(),
  actionType: json['action_type'] as String,
  loadBase: json['load_base'] as String? ?? 'working_weight',
  actionValueMin: (json['action_value_min'] as num?)?.toDouble(),
  actionValueMax: (json['action_value_max'] as num?)?.toDouble(),
  actionUnit: json['action_unit'] as String?,
  roundingIncrement: (json['rounding_increment'] as num?)?.toDouble(),
  setVolumeModifierPercent: (json['set_volume_modifier_percent'] as num?)
      ?.toDouble(),
  targetSwapExerciseId: (json['target_swap_exercise_id'] as num?)?.toInt(),
  macroTransitionProgramId: (json['macro_transition_program_id'] as num?)
      ?.toInt(),
  macroTransitionPlanId: (json['macro_transition_plan_id'] as num?)?.toInt(),
  rulePriority: (json['rule_priority'] as num?)?.toInt() ?? 60,
  ruleOrder: (json['rule_order'] as num?)?.toInt(),
  ruleText: json['rule_text'] as String,
  coachingGuidance: json['coaching_guidance'] as String?,
);

Map<String, dynamic> _$UserProgressionRuleToJson(
  _UserProgressionRule instance,
) => <String, dynamic>{
  'progression_rule_id': instance.progressionRuleId,
  'applies_to_type': instance.appliesToType,
  'applies_to_id': instance.appliesToId,
  'scope': instance.scope,
  'scope_detail': instance.scopeDetail,
  'target_body_region': instance.targetBodyRegion,
  'target_exercise_ids': instance.targetExerciseIds,
  'target_set_types': instance.targetSetTypes,
  'application_timing': instance.applicationTiming,
  'rule_kind': instance.ruleKind,
  'trigger_type': instance.triggerType,
  'completion_criterion': instance.completionCriterion,
  'trigger_value_min': instance.triggerValueMin,
  'trigger_value_max': instance.triggerValueMax,
  'trigger_unit': instance.triggerUnit,
  'window_sessions': instance.windowSessions,
  'max_rpe': instance.maxRpe,
  'min_adherence_percent': instance.minAdherencePercent,
  'min_rir': instance.minRir,
  'action_type': instance.actionType,
  'load_base': instance.loadBase,
  'action_value_min': instance.actionValueMin,
  'action_value_max': instance.actionValueMax,
  'action_unit': instance.actionUnit,
  'rounding_increment': instance.roundingIncrement,
  'set_volume_modifier_percent': instance.setVolumeModifierPercent,
  'target_swap_exercise_id': instance.targetSwapExerciseId,
  'macro_transition_program_id': instance.macroTransitionProgramId,
  'macro_transition_plan_id': instance.macroTransitionPlanId,
  'rule_priority': instance.rulePriority,
  'rule_order': instance.ruleOrder,
  'rule_text': instance.ruleText,
  'coaching_guidance': instance.coachingGuidance,
};
