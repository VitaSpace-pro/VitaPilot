import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/user_goal.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';
import 'package:life_system/domain/models/user_goal_guideline.dart';
import 'package:life_system/domain/models/user_goal_link.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/catalog_status.dart';

void main() {
  group('Fitness v3 Domain Models Serialization & Deserialization', () {
    test('Goal model fromJson and toJson', () {
      final json = {
        'goal_id': 1,
        'goal_name': 'Increasing strength',
        'category': 'Performance',
        'description': 'Maximizing force production',
        'icon_key': 'fitness_center',
        'source_url': 'https://example.com/goals',
        'extraction_date': '2026-11-13T00:00:00.000',
      };

      final goal = UserGoal.fromJson(json);
      expect(goal.goalId, 1);
      expect(goal.goalName, 'Increasing strength');
      expect(goal.category, 'Performance');
      expect(goal.iconKey, 'fitness_center');

      final serialized = goal.toJson();
      expect(serialized['goal_id'], 1);
      expect(serialized['goal_name'], 'Increasing strength');
    });

    test('Exercise model fromJson and toJson', () {
      final json = {
        'exercise_id': 1,
        'exercise_name': 'Barbell Back Squat',
        'name_aliases': ['Squat', 'Back Squat'],
        'exercise_type': 'resistance',
        'mechanics': 'compound',
        'movement_pattern': 'squat',
        'primary_muscles': ['quadriceps', 'gluteus_maximus'],
        'secondary_muscles': ['hamstrings', 'erector_spinae'],
        'laterality': 'bilateral',
        'equipment': ['barbell', 'squat_rack'],
        'environment': ['gym'],
        'difficulty_level': 'intermediate',
        'setup_instructions': 'Place bar across upper traps',
        'execution_steps': [
          {'step': 1, 'instruction': 'Descend until thighs are parallel'},
          {'step': 2, 'instruction': 'Drive through midfoot to stand'}
        ],
        'coaching_cues': ['Knees out', 'Chest proud'],
        'common_mistakes': ['Knee valgus', 'Rounding back'],
        'regressions': ['Goblet Squat'],
        'progressions': ['Pause Squat'],
        'substitutes': ['Leg Press'],
        'met_value': 6.0,
        'bodyweight_percentage': 0.0,
        'media_type': 'video',
        'media_url': 'https://example.com/squat.mp4',
        'thumbnail_url': 'https://example.com/squat_thumb.jpg',
      };

      final exercise = UserExercise.fromJson(json);
      expect(exercise.exerciseId, 1);
      expect(exercise.exerciseName, 'Barbell Back Squat');
      expect(exercise.mechanics, 'compound');
      expect(exercise.primaryMuscles, contains('quadriceps'));
      expect(exercise.executionSteps.length, 2);
      expect(exercise.metValue, 6.0);

      final serialized = exercise.toJson();
      expect(serialized['exercise_id'], 1);
      expect(serialized['primary_muscles'], contains('quadriceps'));
    });

    test('FitnessProgram model fromJson with v3 columns and legacy compatibility', () {
      final json = {
        'fitness_program_id': 101,
        'program_name': 'Starting Strength Novice Program',
        'summary': 'Linear progression barbell routine',
        'author_or_organization': 'Mark Rippetoe',
        'difficulty_level': 'beginner',
        'target_sex': 'any',
        'age_min': 16,
        'age_max': 65,
        'special_populations': ['beginners'],
        'duration_weeks_min': 12,
        'duration_weeks_max': 24,
        'days_per_week_min': 3,
        'days_per_week_max': 3,
        'phases_summary': 'Phase 1: Basic movements',
        'category_id': 2,
        'status': 'available',
        'price': 29.99,
        'media_url': 'https://example.com/ss.mp4',
        'thumbnail_url': 'https://example.com/ss_thumb.jpg',
      };

      final program = CatalogFitnessProgram.fromJson(json);
      expect(program.fitnessProgramId, 101);
      expect(program.id, 101); // legacy getter
      expect(program.name, 'Starting Strength Novice Program'); // legacy getter
      expect(program.level, 'beginner'); // legacy getter
      expect(program.catalogStatus, CatalogStatus.available); // legacy getter
      expect(program.price, 29.99);
      expect(program.isFree, isFalse);
      expect(program.durationWeeksMin, 12);
      expect(program.daysPerWeekMin, 3);

      final serialized = program.toJson();
      expect(serialized.containsKey('id'), isFalse);
      expect(serialized.containsKey('name'), isFalse);
      expect(serialized.containsKey('level'), isFalse);
      expect(serialized['fitness_program_id'], 101);
      expect(serialized['program_name'], 'Starting Strength Novice Program');
      expect(serialized['difficulty_level'], 'beginner');
      expect(serialized.containsKey('nutrition_summary'), isFalse);
      expect(serialized.containsKey('recovery_sleep_guidance'), isFalse);
      expect(serialized.containsKey('habit_behavior_guidance'), isFalse);
    });

    test('TrainingPlan model fromJson and toJson', () {
      final json = {
        'training_plan_id': 1,
        'plan_name': 'Novice Mesocycle Phase A',
        'summary': 'Alternating 3-day split',
        'author_or_coach': 'Coach Strength',
        'difficulty_level': 'beginner',
        'target_sex': 'any',
        'split_type': 'Full Body A/B',
        'training_focus': ['strength', 'hypertrophy'],
        'strength_days_per_week_min': 3,
        'strength_days_per_week_max': 3,
        'session_duration_min_minutes': 45,
        'session_duration_max_minutes': 60,
        'duration_weeks_min': 6,
        'duration_weeks_max': 8,
        'cycle_length_weeks': 2,
        'schedule_pattern': 'A-R-B-R-A-R-R',
        'recommended_weekdays': ['monday', 'wednesday', 'friday'],
        'equipment_required': ['barbell', 'bench', 'rack'],
        'environment': ['gym'],
      };

      final plan = UserTrainingPlan.fromJson(json);
      expect(plan.trainingPlanId, 1);
      expect(plan.splitType, 'Full Body A/B');
      expect(plan.recommendedWeekdays, contains('monday'));
      expect(plan.equipmentRequired, contains('barbell'));
    });

    test('ProgramPhase model fromJson and toJson', () {
      final json = {
        'program_phase_id': 1,
        'fitness_program_id': 101,
        'training_plan_id': 1,
        'phase_order': 1,
        'phase_name': 'Phase 1: Foundation',
        'phase_focus': 'Motor learning',
        'phase_start_day_offset': 0,
        'duration_weeks_min': 4,
        'duration_weeks_max': 6,
      };

      final phase = UserProgramPhase.fromJson(json);
      expect(phase.programPhaseId, 1);
      expect(phase.fitnessProgramId, 101);
      expect(phase.trainingPlanId, 1);
      expect(phase.phaseStartDayOffset, 0);
    });

    test('Workout model fromJson with v3 columns and legacy compatibility', () {
      final json = {
        'workout_id': 201,
        'training_plan_id': 1,
        'workout_name': 'Workout A: Squat Focus',
        'day_label': 'Day 1',
        'order_in_cycle': 1,
        'day_offset_in_cycle': 0,
        'week_number': 1,
        'summary': 'Heavy squat and press',
        'workout_type': 'strength',
        'duration_min_minutes': 50,
        'duration_max_minutes': 65,
        'estimated_duration_minutes': 55,
        'intensity_target': 'RPE 8',
        'environment': ['gym'],
        'equipment_required': ['barbell'],
        'is_optional': false,
        'calories_burned_stated_min': 250.0,
        'calories_burned_stated_max': 350.0,
      };

      final workout = UserWorkout.fromJson(json);
      expect(workout.workoutId, 201);
      expect(workout.id, 201); // legacy getter
      expect(workout.name, 'Workout A: Squat Focus'); // legacy getter
      expect(workout.dayOffsetInCycle, 0);
      expect(workout.estimatedDurationMinutes, 55);

      final date = workout.executionDate(DateTime(2026, 11, 1));
      expect(date, DateTime(2026, 11, 1));

      final serialized = workout.toJson();
      expect(serialized.containsKey('id'), isFalse);
      expect(serialized.containsKey('name'), isFalse);
      expect(serialized['workout_id'], 201);
      expect(serialized['workout_name'], 'Workout A: Squat Focus');
    });

    test('WorkoutExercise model fromJson and toJson', () {
      final json = {
        'workout_exercise_id': 1,
        'workout_id': 201,
        'exercise_id': 1,
        'block': 'main',
        'exercise_order': 1,
        'group_label': 'A1',
        'group_type': 'straight_set',
        'source_notation': '3x5',
        'estimated_time_seconds': 720,
      };

      final we = UserWorkoutExercise.fromJson(json);
      expect(we.workoutExerciseId, 1);
      expect(we.exerciseId, 1);
      expect(we.block, 'main');
      expect(we.sourceNotation, '3x5');
    });

    test('ExerciseSet model fromJson and toJson', () {
      final json = {
        'exercise_set_id': 1,
        'workout_exercise_id': 1,
        'week_number': 1,
        'set_order': 1,
        'set_count': 1,
        'set_type': 'working',
        'reps_min': 5,
        'reps_max': 5,
        'is_amrap': false,
        'intensity_type': '%1RM',
        'intensity_value': 80.0,
        'cadence': '3-1-1-0',
        'rest_seconds': 180,
      };

      final set = UserExerciseSet.fromJson(json);
      expect(set.exerciseSetId, 1);
      expect(set.repsMin, 5);
      expect(set.isAmrap, isFalse);
      expect(set.cadence, '3-1-1-0');
      expect(set.restSeconds, 180);
    });

    test('ProgressionRule model fromJson and toJson', () {
      final json = {
        'progression_rule_id': 1,
        'applies_to_type': 'training_plan',
        'applies_to_id': 1,
        'scope': 'all_exercises',
        'rule_kind': 'progression',
        'trigger_type': 'all_reps_completed',
        'action_type': 'add_load',
        'action_value_min': 2.5,
        'action_value_max': 5.0,
        'action_unit': 'kg',
        'rule_text': 'Add 2.5 kg on upper body, 5 kg on lower body',
      };

      final rule = UserProgressionRule.fromJson(json);
      expect(rule.progressionRuleId, 1);
      expect(rule.ruleKind, 'progression');
      expect(rule.actionType, 'add_load');
      expect(rule.actionValueMin, 2.5);
    });

    test('GoalGuideline model fromJson and toJson', () {
      final json = {
        'guideline_id': 1,
        'goal': 'Increasing strength',
        'difficulty_level': 'beginner',
        'category': 'protein',
        'parameter': 'daily protein intake',
        'value_min': 1.6,
        'value_max': 2.2,
        'unit': 'g/kg',
        'guideline_text': 'Consume 1.6 to 2.2 g of protein per kg of bodyweight',
      };

      final guideline = UserGoalGuideline.fromJson(json);
      expect(guideline.guidelineId, 1);
      expect(guideline.category, 'protein');
      expect(guideline.valueMin, 1.6);
      expect(guideline.unit, 'g/kg');
    });

    test('GoalLink model fromJson and toJson', () {
      final json = {
        'goal_link_id': 1,
        'entity_type': 'fitness_program',
        'entity_id': 101,
        'goal_id': 7,
        'goal_priority': 'primary',
        'evidence': 'Linear overload drives rapid neuromuscular force gains',
      };

      final link = UserGoalLink.fromJson(json);
      expect(link.goalLinkId, 1);
      expect(link.entityType, 'fitness_program');
      expect(link.goalPriority, 'primary');
      expect(link.goalId, 7);
      expect(link.toJson()['goal_id'], 7);
      expect(link.toJson().containsKey('goal'), isFalse);
    });

    test('GoalLink should parse legacy cached rows without goal_id', () {
      final link = UserGoalLink.fromJson({
        'goal_link_id': 2,
        'entity_type': 'workout',
        'entity_id': 5,
        'goal': 'Increasing strength',
        'goal_priority': 'secondary',
        'evidence': 'Legacy row',
      });
      expect(link.goalId, isNull);
    });

    test('Goal should parse centralized goals rows without category', () {
      final goal = UserGoal.fromJson({'goal_id': 3, 'goal_name': 'Fat loss'});
      expect(goal.goalId, 3);
      expect(goal.category, isNull);
    });

    test('SafetyNote model fromJson and toJson', () {
      final json = {
        'safety_note_id': 1,
        'entity_type': 'exercise',
        'entity_id': 1,
        'safety_type': 'contraindication',
        'applies_to_conditions': 'Lumbar disc herniation',
        'severity': 'caution (modify or monitor)',
        'recommended_action': 'Reduce spinal axial loading or switch to Goblet Squat',
        'display_moment': 'at exercise',
        'statement_text': 'Axial compressive load can exacerbate disc herniations',
        'statement_summary': 'Caution with lumbar disc issues; keep spine neutral',
      };

      final note = UserSafetyNote.fromJson(json);
      expect(note.safetyNoteId, 1);
      expect(note.severity, 'caution (modify or monitor)');
      expect(note.displayMoment, 'at exercise');
    });

    test('UserFitnessProgram model maintains complete user ownership and strongly typed storage', () {
      final json = {
        'id': '101',
        'fitness_program_id': 101,
        'dimension': 'fitness',
        'dimension_id': 2,
        'item_type': 'catalog_fitness_programs',
        'title': 'Starting Strength Novice Program',
        'execution_status': 'active',
        'acquisition_type': 'purchased',
        'start_date': '2026-11-13T10:00:00.000',
        'final_date': '2027-02-13T10:00:00.000',
      };

      final userProgram = UserFitnessProgram.fromJson(json);
      expect(userProgram.id, 101);
      expect(userProgram.fitnessProgramId, 101);
      expect(userProgram.dimension, 'fitness');
      expect(userProgram.dimensionId, 2);
      expect(userProgram.itemType, 'catalog_fitness_programs');
      expect(userProgram.title, 'Starting Strength Novice Program');
      expect(userProgram.executionStatus, 'active');
      expect(userProgram.acquisitionType, 'purchased');
      expect(userProgram.startDate, isNotNull);

      final serialized = userProgram.toJson();
      expect(serialized['id'], 101);
      expect(serialized['title'], 'Starting Strength Novice Program');
      expect(serialized['dimension'], 'fitness');
    });

    test('UserFitnessProgram fromRaw parses raw Supabase program row cleanly without legacy fields', () {
      final rawMap = {
        'fitness_program_id': 101,
        'program_name': 'Full Body Foundations',
        'summary': '3-day full body training',
        'author_or_organization': 'Dr. Strength',
        'difficulty_level': 'beginner',
        'target_sex': 'any',
        'duration_weeks_min': 8,
        'days_per_week_min': 3,
        'phases_summary': 'Phase 1: Adaptation',
        'category_id': 1,
        'media_url': 'https://example.com/video.mp4',
        'thumbnail_url': 'https://example.com/thumb.jpg',
      };

      final userProgram = UserFitnessProgram.fromRaw(
        rawMap,
        acquisitionType: 'purchased',
        executionStatus: 'active',
      );

      expect(userProgram.id, 101);
      expect(userProgram.fitnessProgramId, 101);
      expect(userProgram.title, 'Full Body Foundations');
      expect(userProgram.summary, '3-day full body training');
      expect(userProgram.authorOrOrganization, 'Dr. Strength');
      expect(userProgram.difficultyLevel, 'beginner');
      expect(userProgram.durationWeeksMin, 8);
      expect(userProgram.executionStatus, 'active');
      expect(userProgram.acquisitionType, 'purchased');

      final serialized = userProgram.toJson();
      expect(serialized.containsKey('duration_in_days'), isFalse);
      expect(serialized.containsKey('main_goal'), isFalse);
      expect(serialized.containsKey('intermediate_goals'), isFalse);
      expect(serialized.containsKey('media'), isFalse);
      expect(serialized.containsKey('workouts'), isFalse);
      expect(serialized.containsKey('workout_plans'), isFalse);
      expect(serialized.containsKey('activities'), isFalse);
      expect(serialized.containsKey('habits'), isFalse);
      expect(serialized.containsKey('tracking_modules'), isFalse);
      expect(serialized.containsKey('source_url'), isFalse);
      expect(serialized.containsKey('extraction_date'), isFalse);

      final summaryJson = userProgram.toSummaryJson();
      expect(summaryJson['id'], 101);
      expect(summaryJson['title'], 'Full Body Foundations');
      expect(summaryJson['execution_status'], 'active');
      expect(summaryJson.containsKey('summary'), isFalse);
      expect(summaryJson.containsKey('nutrition_summary'), isFalse);
      expect(summaryJson.containsKey('phases_summary'), isFalse);
    });

    test('11 Related tables bundle serialization and integrity verification', () {
      final sampleBundle = {
        'program': {'id': 101, 'fitness_program_id': 101, 'title': 'Test Program'},
        'program_phases': [
          {'program_phase_id': 1, 'fitness_program_id': 101, 'training_plan_id': 1, 'phase_order': 1}
        ],
        'training_plans': [
          {'training_plan_id': 1, 'plan_name': 'Phase A', 'summary': 'Plan', 'difficulty_level': 'beginner', 'split_type': 'Full Body'}
        ],
        'workouts': [
          {'workout_id': 1, 'training_plan_id': 1, 'workout_name': 'Workout A'}
        ],
        'workout_exercises': [
          {'workout_exercise_id': 1, 'workout_id': 1, 'block': 'main', 'exercise_order': 1, 'source_notation': '3x5'}
        ],
        'exercise_sets': [
          {'exercise_set_id': 1, 'workout_exercise_id': 1, 'set_order': 1, 'set_type': 'working'}
        ],
        'exercises': [
          {'exercise_id': 1, 'exercise_name': 'Squat', 'exercise_type': 'resistance', 'mechanics': 'compound', 'movement_pattern': 'squat', 'laterality': 'bilateral', 'difficulty_level': 'intermediate'}
        ],
        'progression_rules': [
          {'progression_rule_id': 1, 'applies_to_type': 'fitness_program', 'applies_to_id': 101, 'scope': 'program', 'rule_kind': 'progression', 'trigger_type': 'completion', 'action_type': 'advance', 'rule_text': 'Advance after 4 weeks'}
        ],
        'goals': [
          {'goal_id': 1, 'goal_name': 'Strength', 'category': 'General'}
        ],
        'goal_guidelines': [
          {'guideline_id': 1, 'goal': 'Strength', 'difficulty_level': 'beginner', 'category': 'load', 'parameter': 'intensity', 'guideline_text': 'Heavy load'}
        ],
        'goal_links': [
          {'goal_link_id': 1, 'entity_type': 'fitness_program', 'entity_id': 101, 'goal_id': 1, 'goal_priority': 'primary', 'evidence': 'Linear progression'}
        ],
        'safety_notes': [
          {'safety_note_id': 1, 'entity_type': 'exercise', 'entity_id': 1, 'safety_type': 'caution', 'applies_to_conditions': 'knee pain', 'severity': 'caution', 'recommended_action': 'modify', 'display_moment': 'before workout', 'statement_text': 'Caution', 'statement_summary': 'Caution'}
        ],
      };

      expect(sampleBundle.keys.length, 12);
      expect(sampleBundle.containsKey('program'), isTrue);
      expect(sampleBundle.containsKey('program_phases'), isTrue);
      expect(sampleBundle.containsKey('training_plans'), isTrue);
      expect(sampleBundle.containsKey('workouts'), isTrue);
      expect(sampleBundle.containsKey('workout_exercises'), isTrue);
      expect(sampleBundle.containsKey('exercise_sets'), isTrue);
      expect(sampleBundle.containsKey('exercises'), isTrue);
      expect(sampleBundle.containsKey('progression_rules'), isTrue);
      expect(sampleBundle.containsKey('goals'), isTrue);
      expect(sampleBundle.containsKey('goal_guidelines'), isTrue);
      expect(sampleBundle.containsKey('goal_links'), isTrue);
      expect(sampleBundle.containsKey('safety_notes'), isTrue);

      final phases = (sampleBundle['program_phases'] as List)
          .map((p) => UserProgramPhase.fromJson(p as Map<String, dynamic>))
          .toList();
      expect(phases.first.programPhaseId, 1);
      expect(phases.first.fitnessProgramId, 101);

      final workouts = (sampleBundle['workouts'] as List)
          .map((w) => UserWorkout.fromJson(w as Map<String, dynamic>))
          .toList();
      expect(workouts.first.workoutId, 1);
      expect(workouts.first.workoutName, 'Workout A');
    });
  });
}

