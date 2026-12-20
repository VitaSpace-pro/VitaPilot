import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';
import 'package:life_system/domain/models/user_safety_note.dart';

void main() {
  group('json_list_helpers Tests', () {
    test('readDynamicList parses JSON array string, postgres array, and list', () {
      final jsonMap = {
        'steps_json': '["Step 1", "Step 2"]',
        'steps_pg': '{"Step A","Step B"}',
        'steps_list': ['Step X', 'Step Y'],
        'steps_single': 'Single Step',
        'steps_empty': '',
        'steps_null': null,
      };

      expect(readDynamicList(jsonMap, 'steps_json'), equals(['Step 1', 'Step 2']));
      expect(readDynamicList(jsonMap, 'steps_pg'), equals(['Step A', 'Step B']));
      expect(readDynamicList(jsonMap, 'steps_list'), equals(['Step X', 'Step Y']));
      expect(readDynamicList(jsonMap, 'steps_single'), equals(['Single Step']));
      expect(readDynamicList(jsonMap, 'steps_empty'), isEmpty);
      expect(readDynamicList(jsonMap, 'steps_null'), isEmpty);
    });

    test('readStringList parses string lists across formats including semicolons', () {
      final jsonMap = {
        'items_json': '["barbell", "plates"]',
        'items_pg': '{"barbell","plates"}',
        'items_semicolon': 'Bench Press; Overhead Press',
        'items_list': ['barbell', 'plates'],
        'items_single': 'barbell',
        'items_empty': '',
        'items_null': null,
      };

      expect(readStringList(jsonMap, 'items_json'), equals(['barbell', 'plates']));
      expect(readStringList(jsonMap, 'items_pg'), equals(['barbell', 'plates']));
      expect(readStringList(jsonMap, 'items_semicolon'), equals(['Bench Press', 'Overhead Press']));
      expect(readStringList(jsonMap, 'items_list'), equals(['barbell', 'plates']));
      expect(readStringList(jsonMap, 'items_single'), equals(['barbell']));
      expect(readStringList(jsonMap, 'items_empty'), isEmpty);
      expect(readStringList(jsonMap, 'items_null'), isEmpty);
    });

    test('readIntList parses int lists across formats', () {
      final jsonMap = {
        'ids_json': [7, 15],
        'ids_pg': '{7,15}',
        'ids_semicolon': '7; 15',
        'ids_comma': '7, 15',
        'ids_empty': '',
        'ids_null': null,
      };

      expect(readIntList(jsonMap, 'ids_json'), equals([7, 15]));
      expect(readIntList(jsonMap, 'ids_pg'), equals([7, 15]));
      expect(readIntList(jsonMap, 'ids_semicolon'), equals([7, 15]));
      expect(readIntList(jsonMap, 'ids_comma'), equals([7, 15]));
      expect(readIntList(jsonMap, 'ids_empty'), isEmpty);
      expect(readIntList(jsonMap, 'ids_null'), isEmpty);
    });

    test('UserExercise deserializes when execution_steps is a JSON string from Supabase', () {
      final rawExercise = {
        'exercise_id': 1,
        'exercise_name': 'Back Squat',
        'exercise_type': 'strength',
        'mechanics': 'compound',
        'movement_pattern': 'squat',
        'laterality': 'bilateral',
        'difficulty_level': 'intermediate',
        'execution_steps': '["Unrack bar", "Squat below parallel", "Stand up"]',
        'equipment': '{"barbell","rack"}',
        'primary_muscles': ['quadriceps', 'glutes'],
      };

      final exercise = UserExercise.fromJson(rawExercise);
      expect(exercise.exerciseId, equals(1));
      expect(exercise.executionSteps.length, equals(3));
      expect(exercise.executionSteps.first, equals('Unrack bar'));
      expect(exercise.equipment, equals(['barbell', 'rack']));
      expect(exercise.primaryMuscles, equals(['quadriceps', 'glutes']));
    });

    test('UserWorkoutExercise deserializes choice_option_ids as List<int>', () {
      final rawWE = {
        'workout_exercise_id': 1,
        'workout_id': 10,
        'block': 'main',
        'exercise_order': 1,
        'source_notation': '3x10',
        'choice_options': ['Option A', 'Option B'],
        'choice_option_ids': [7, 15],
      };

      final we = UserWorkoutExercise.fromJson(rawWE);
      expect(we.choiceOptions, equals(['Option A', 'Option B']));
      expect(we.choiceOptionIds, equals([7, 15]));
    });

    test('UserProgressionRule deserializes scope_detail as List<String>', () {
      final rawRule = {
        'progression_rule_id': 1,
        'applies_to_type': 'fitness_program',
        'applies_to_id': 3,
        'scope': 'upper_body_lifts',
        'scope_detail': ['Bench Press', 'Overhead Press'],
        'rule_kind': 'progression',
        'trigger_type': 'reps',
        'action_type': 'add_load',
        'rule_text': 'Add weight',
      };

      final rule = UserProgressionRule.fromJson(rawRule);
      expect(rule.scopeDetail, equals(['Bench Press', 'Overhead Press']));
    });

    test('UserSafetyNote deserializes applies_to_conditions as List<String>', () {
      final rawNote = {
        'safety_note_id': 1,
        'entity_type': 'exercise',
        'safety_type': 'contraindication',
        'applies_to_conditions': ['Lumbar disc herniation', 'Hypertension'],
        'severity': 'caution',
        'recommended_action': 'modify',
        'display_moment': 'before workout',
        'statement_text': 'Caution',
        'statement_summary': 'Caution',
      };

      final note = UserSafetyNote.fromJson(rawNote);
      expect(note.appliesToConditions, equals(['Lumbar disc herniation', 'Hypertension']));
    });
  });
}
