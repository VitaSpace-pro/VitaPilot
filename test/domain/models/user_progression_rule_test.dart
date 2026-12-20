import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';

void main() {
  group('UserProgressionRule Model Tests', () {
    test('parses Rule 301 (Upper Body Atomic Load Progression) from Supabase JSON', () {
      final json = {
        'progression_rule_id': 301,
        'applies_to_type': 'fitness_program',
        'applies_to_id': 3,
        'application_timing': 'next_session',
        'target_body_region': 'upper',
        'target_exercise_ids': [2, 5],
        'macro_transition_program_id': null,
        'scope': 'upper_body_lifts',
        'scope_detail': 'Bench Press; Overhead Press',
        'rule_kind': 'progression',
        'trigger_type': 'all_reps_completed',
        'trigger_value_min': null,
        'trigger_value_max': null,
        'action_type': 'add_load',
        'action_value_min': 2.50,
        'action_value_max': 2.50,
        'action_unit': 'kg',
        'rule_order': 1,
        'rule_text': 'Increase bench and press load by 2.5 kg upon hitting all target reps.',
        'coaching_guidance': 'Use fractional microplates if 2.5 kg feels too heavy.',
      };

      final rule = UserProgressionRule.fromJson(json);

      expect(rule.progressionRuleId, equals(301));
      expect(rule.appliesToType, equals('fitness_program'));
      expect(rule.appliesToId, equals(3));
      expect(rule.applicationTiming, equals('next_session'));
      expect(rule.targetBodyRegion, equals('upper'));
      expect(rule.targetExerciseIds, equals([2, 5]));
      expect(rule.macroTransitionProgramId, isNull);
      expect(rule.scope, equals('upper_body_lifts'));
      expect(rule.actionType, equals('add_load'));
      expect(rule.actionValueMin, equals(2.50));
      expect(rule.actionValueMax, equals(2.50));
      expect(rule.actionUnit, equals('kg'));
      expect(rule.ruleOrder, equals(1));
    });

    test('parses Rule 302 (Lower Body Atomic Load Progression) with string array fallback', () {
      final json = {
        'progression_rule_id': 302,
        'applies_to_type': 'fitness_program',
        'applies_to_id': 3,
        'application_timing': 'next_session',
        'target_body_region': 'lower',
        'target_exercise_ids': '{1, 6}',
        'macro_transition_program_id': null,
        'scope': 'lower_body_lifts',
        'scope_detail': 'Squat; Deadlift',
        'rule_kind': 'progression',
        'trigger_type': 'all_reps_completed',
        'action_type': 'add_load',
        'action_value_min': 5.00,
        'action_value_max': 5.00,
        'action_unit': 'kg',
        'rule_order': 2,
        'rule_text': 'Increase squat and deadlift load by 5.0 kg.',
      };

      final rule = UserProgressionRule.fromJson(json);

      expect(rule.progressionRuleId, equals(302));
      expect(rule.targetBodyRegion, equals('lower'));
      expect(rule.targetExerciseIds, equals([1, 6]));
      expect(rule.actionValueMin, equals(5.00));
      expect(rule.actionValueMax, equals(5.00));
    });

    test('parses Rule 306 (Macro Graduation) with macro_transition_program_id', () {
      final json = {
        'progression_rule_id': 306,
        'applies_to_type': 'fitness_program',
        'applies_to_id': 3,
        'application_timing': 'macro_graduation',
        'target_body_region': 'full_body',
        'target_exercise_ids': [],
        'macro_transition_program_id': 4,
        'scope': 'all_exercises',
        'scope_detail': 'Full program completion',
        'rule_kind': 'transition_to_next_plan',
        'trigger_type': 'end_of_cycle',
        'trigger_value_min': 10.0,
        'trigger_value_max': 10.0,
        'action_type': 'transition_plan',
        'rule_order': 6,
        'rule_text': 'Upon completion of week 10, transition to Advanced program.',
      };

      final rule = UserProgressionRule.fromJson(json);

      expect(rule.progressionRuleId, equals(306));
      expect(rule.applicationTiming, equals('macro_graduation'));
      expect(rule.macroTransitionProgramId, equals(4));
      expect(rule.targetExerciseIds, isEmpty);
      expect(rule.triggerType, equals('end_of_cycle'));
      expect(rule.triggerValueMin, equals(10.0));
    });

    test('serializes back to JSON preserving snake_case column names', () {
      const rule = UserProgressionRule(
        progressionRuleId: 301,
        appliesToType: 'fitness_program',
        appliesToId: 3,
        applicationTiming: 'next_session',
        targetBodyRegion: 'upper',
        targetExerciseIds: [2, 5],
        macroTransitionProgramId: null,
        scope: 'upper_body_lifts',
        ruleKind: 'progression',
        triggerType: 'all_reps_completed',
        actionType: 'add_load',
        actionValueMin: 2.50,
        actionValueMax: 2.50,
        actionUnit: 'kg',
        ruleOrder: 1,
        ruleText: 'Add 2.5 kg',
      );

      final json = rule.toJson();

      expect(json['progression_rule_id'], equals(301));
      expect(json['application_timing'], equals('next_session'));
      expect(json['target_body_region'], equals('upper'));
      expect(json['target_exercise_ids'], equals([2, 5]));
      expect(json['macro_transition_program_id'], isNull);
      expect(json['action_value_min'], equals(2.50));
    });

    test('should parse all v6.2 Target, Condition, Action, and Priority fields from Supabase JSON', () {
      final json = {
        'progression_rule_id': 401,
        'applies_to_type': 'training_plan',
        'applies_to_id': 12,
        'scope': 'named_exercise',
        'scope_detail': ['Barbell Back Squat'],
        'target_body_region': 'lower',
        'target_exercise_ids': [1],
        'target_set_types': '{"working","amrap"}',
        'application_timing': 'next_session',
        'rule_kind': 'deload',
        'trigger_type': 'failed_consecutive_sessions',
        'completion_criterion': 'all_sets_reach_reps_min',
        'trigger_value_min': 2.0,
        'trigger_value_max': 2.0,
        'trigger_unit': 'sessions',
        'window_sessions': 2,
        'max_rpe': 8.5,
        'min_rir': 2,
        'action_type': 'reduce_load_percent',
        'load_base': 'training_max',
        'action_value_min': 10.0,
        'action_value_max': 15.0,
        'action_unit': '%',
        'rounding_increment': 2.5,
        'set_volume_modifier_percent': -40.0,
        'target_swap_exercise_id': 14,
        'macro_transition_program_id': null,
        'rule_priority': 15,
        'rule_order': 1,
        'rule_text': 'Deload 10-15% and cut set volume by 40% after 2 failed sessions.',
        'coaching_guidance': 'Prioritize technique during deload week.',
      };

      final rule = UserProgressionRule.fromJson(json);

      expect(rule.targetSetTypes, equals(['working', 'amrap']));
      expect(rule.completionCriterion, equals('all_sets_reach_reps_min'));
      expect(rule.triggerUnit, equals('sessions'));
      expect(rule.windowSessions, equals(2));
      expect(rule.maxRpe, equals(8.5));
      expect(rule.minRir, equals(2));
      expect(rule.loadBase, equals('training_max'));
      expect(rule.roundingIncrement, equals(2.5));
      expect(rule.setVolumeModifierPercent, equals(-40.0));
      expect(rule.targetSwapExerciseId, equals(14));
      expect(rule.rulePriority, equals(15));

      final roundTrip = rule.toJson();
      expect(roundTrip['target_set_types'], equals(['working', 'amrap']));
      expect(roundTrip['completion_criterion'], equals('all_sets_reach_reps_min'));
      expect(roundTrip['trigger_unit'], equals('sessions'));
      expect(roundTrip['window_sessions'], equals(2));
      expect(roundTrip['max_rpe'], equals(8.5));
      expect(roundTrip['min_rir'], equals(2));
      expect(roundTrip['load_base'], equals('training_max'));
      expect(roundTrip['rounding_increment'], equals(2.5));
      expect(roundTrip['set_volume_modifier_percent'], equals(-40.0));
      expect(roundTrip['target_swap_exercise_id'], equals(14));
      expect(roundTrip['rule_priority'], equals(15));
    });

    test('should apply v6.2 defaults when legacy JSON omits new columns', () {
      final legacyJson = {
        'progression_rule_id': 402,
        'applies_to_type': 'training_plan',
        'applies_to_id': 1,
        'scope': 'all_exercises',
        'rule_kind': 'progression',
        'trigger_type': 'all_reps_completed',
        'action_type': 'add_load',
        'rule_text': 'Add load',
      };

      final rule = UserProgressionRule.fromJson(legacyJson);

      expect(rule.targetSetTypes, equals(['working']));
      expect(rule.completionCriterion, equals('all_sets_reach_reps_min'));
      expect(rule.windowSessions, equals(1));
      expect(rule.loadBase, equals('working_weight'));
      expect(rule.rulePriority, equals(60));
      expect(rule.triggerUnit, isNull);
      expect(rule.maxRpe, isNull);
      expect(rule.minRir, isNull);
      expect(rule.roundingIncrement, isNull);
      expect(rule.setVolumeModifierPercent, isNull);
      expect(rule.targetSwapExerciseId, isNull);
    });
  });
}
