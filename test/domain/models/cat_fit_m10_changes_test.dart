import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/constants/discovery_filter_vocabularies.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_holistic_profile.dart';
import 'package:life_system/domain/models/user_program_habit.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_l10n.dart';

/// Tests for the M3a–M10 `cat_fit_*` Supabase changes (Changes2SupabaseTables.md).

const _commercial = {
  'commercial_pitch': 'Get strong in 12 weeks',
  'goal_achievement_summary': 'Goal reached when squat is 1.5x BW',
  'level_advancement_summary': 'Advance after 90% adherence',
};

Map<String, dynamic> _planJson([Map<String, dynamic> extra = const {}]) => {
      'training_plan_id': 7,
      'plan_name': 'Plan',
      'summary': 'S',
      'difficulty_level': 'master',
      'split_type': 'full_body',
      ...extra,
    };

Map<String, dynamic> _habitJson([Map<String, dynamic> extra = const {}]) => {
      'program_habit_id': 1,
      'holistic_profile_id': 101,
      'fitness_program_id': 1,
      'habit_order': 1,
      'pillar': 'biometric_assessment',
      'habit_title': 'Weigh-in',
      'priority': 'core',
      'frequency_type': 'checkpoint',
      'days_per_week_target': 0,
      'anchor_moment': 'morning',
      'tracking_mode': 'numeric_target',
      'target_unit': 'kg',
      'scaling_basis': 'absolute',
      'implementation_tip': 'Tip',
      'goal_benefit': 'Benefit',
      ...extra,
    };

Map<String, dynamic> _ruleJson([Map<String, dynamic> extra = const {}]) => {
      'progression_rule_id': 1,
      'applies_to_type': 'fitness_program',
      'applies_to_id': 1,
      'scope': 'program',
      'rule_kind': 'goal_milestone',
      'trigger_type': 'adherence_ge_percent',
      'action_type': 'repeat_current_level',
      'rule_text': 'Repeat level',
      ...extra,
    };

Map<String, dynamic> _profileJson([Map<String, dynamic> extra = const {}]) => {
      'holistic_profile_id': 101,
      'fitness_program_id': 1,
      'persona_code': 'any_new_prototype_code',
      'persona_name': 'P',
      'persona_description': 'D',
      'match_priority': 1,
      'caloric_strategy': 'maintenance',
      'caloric_delta_kcal_min': 0,
      'caloric_delta_kcal_max': 0,
      'protein_g_per_kg_min': 1.6,
      'protein_g_per_kg_max': 2.2,
      'carbs_g_per_kg_min': 3.0,
      'carbs_g_per_kg_max': 5.0,
      'fat_g_per_kg_min': 0.7,
      'fat_g_per_kg_max': 1.0,
      'meal_frequency_per_day_min': 3,
      'meal_frequency_per_day_max': 5,
      'hydration_ml_per_kg_min': 35,
      'hydration_ml_per_kg_max': 45,
      'peri_workout_nutrition': 'N',
      'sleep_hours_min': 7.0,
      'sleep_hours_max': 9.0,
      'daily_steps_min': 7000,
      'daily_steps_max': 10000,
      'stress_and_cns_recovery_guidance': 'G',
      'nutrition_summary': 'N',
      'recovery_sleep_guidance': 'R',
      'habit_behavior_guidance': 'H',
      ...extra,
    };

void main() {
  group('CatalogFitnessProgram', () {
    test('should parse new commercial and advancement fields', () {
      final p = CatalogFitnessProgram.fromJson({'fitness_program_id': 1, ..._commercial});
      expect(p.commercialPitch, 'Get strong in 12 weeks');
      expect(p.goalAchievementSummary, 'Goal reached when squat is 1.5x BW');
      expect(p.levelAdvancementSummary, 'Advance after 90% adherence');
    });

    test('should default commercialPitch to empty and summaries to null when missing', () {
      final p = CatalogFitnessProgram.fromJson({'fitness_program_id': 1});
      expect(p.commercialPitch, '');
      expect(p.goalAchievementSummary, isNull);
      expect(p.levelAdvancementSummary, isNull);
    });
  });

  group('UserFitnessProgram', () {
    test('should keep new fields through fromRaw and toJson/fromJson (offline round-trip)', () {
      final p = UserFitnessProgram.fromRaw({'fitness_program_id': 3, 'difficulty_level': 'top_masters', ..._commercial});
      final restored = UserFitnessProgram.fromJson(p.toJson());
      expect(restored.commercialPitch, 'Get strong in 12 weeks');
      expect(restored.levelAdvancementSummary, 'Advance after 90% adherence');
      expect(restored.level, 'top_masters');
    });
  });

  group('UserTrainingPlan', () {
    test('should parse new fields and accept master difficulty', () {
      final plan = UserTrainingPlan.fromJson(_planJson(_commercial));
      expect(plan.difficultyLevel, 'master');
      expect(plan.commercialPitch, 'Get strong in 12 weeks');
      expect(plan.goalAchievementSummary, isNotNull);
    });

    test('should default new fields when missing', () {
      final plan = UserTrainingPlan.fromJson(_planJson());
      expect(plan.commercialPitch, '');
      expect(plan.levelAdvancementSummary, isNull);
    });
  });

  group('UserHolisticProfile', () {
    test('should parse prototypeId and accept any open persona_code', () {
      final profile = UserHolisticProfile.fromJson(_profileJson({'prototype_id': 22}));
      expect(profile.prototypeId, 22);
      expect(profile.personaCode, 'any_new_prototype_code');
    });
  });

  group('UserProgramHabit', () {
    test('should parse new scheduling and checkpoint fields', () {
      final h = UserProgramHabit.fromJson(_habitJson({
        'dimension_id': 2,
        'start_day_offset': 3,
        'end_day_offset': 84,
        'detailed_instructions': 'Fasted, after bathroom',
        'training_plan_id': 7,
        'checkpoint_day_offsets': [0, 28, 56],
        'directionality': 'lower_is_better',
        'level_advancement_criterion': 'Lose 2 kg',
      }));
      expect(h.startDayOffset, 3);
      expect(h.endDayOffset, 84);
      expect(h.trainingPlanId, 7);
      expect(h.checkpointDayOffsets, [0, 28, 56]); // day 0 (baseline) must be kept
      expect(h.directionality, 'lower_is_better');
      expect(h.levelAdvancementCriterion, 'Lose 2 kg');
    });

    test('should parse checkpoint_day_offsets from a Postgres array string', () {
      final h = UserProgramHabit.fromJson(_habitJson({'checkpoint_day_offsets': '{14,28}'}));
      expect(h.checkpointDayOffsets, [14, 28]);
    });

    test('should apply defaults when new fields are missing', () {
      final h = UserProgramHabit.fromJson(_habitJson());
      expect(h.dimensionId, 2);
      expect(h.startDayOffset, 0);
      expect(h.checkpointDayOffsets, isEmpty);
      expect(h.trainingPlanId, isNull);
    });
  });

  group('UserProgressionRule', () {
    test('should parse macroTransitionPlanId and minAdherencePercent', () {
      final r = UserProgressionRule.fromJson(_ruleJson({'macro_transition_plan_id': 9, 'min_adherence_percent': 85}));
      expect(r.macroTransitionPlanId, 9);
      expect(r.minAdherencePercent, 85.0);
      expect(r.ruleKind, 'goal_milestone');
    });
  });

  group('DiscoveryFilterVocabularies', () {
    test('difficultyLevels should include master but not top_masters', () {
      expect(DiscoveryFilterVocabularies.difficultyLevels, contains('master'));
      expect(DiscoveryFilterVocabularies.difficultyLevels, isNot(contains('top_masters')));
    });
  });

  group('DiscoveryFilterL10n', () {
    test('levelLabel should localize master and top_masters', () {
      final es = lookupAppLocalizations(const Locale('es'));
      expect(DiscoveryFilterL10n.levelLabel(es, 'master'), 'Maestro');
      expect(DiscoveryFilterL10n.levelLabel(es, 'top_masters'), 'Grandes maestros');
    });
  });
}
