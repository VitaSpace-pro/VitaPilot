import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/fitness_contract_mappers.dart';

void main() {
  group('Flutter Player Contract v5 Compliance Tests', () {
    group('exercise_sets (UserExerciseSet)', () {
      test('deserializes one row per set with set_mode and 64-bit ID', () {
        final json = {
          'exercise_set_id': 301010101, // 64-bit BIGINT
          'workout_exercise_id': 101,
          'week_number': 1,
          'stage': null,
          'set_order': 3,
          'set_mode': 'REPS',
          'set_type': 'working',
          'reps_min': 8,
          'reps_max': 12,
          'is_amrap': false,
          'intensity_type': 'RPE',
          'intensity_value': 8.0,
          'load_value': 60.0,
          'load_unit': 'kg',
          'duration_seconds': null,
          'rest_seconds': 90,
        };

        final set = UserExerciseSet.fromJson(json);
        expect(set.exerciseSetId, 301010101);
        expect(set.setOrder, 3);
        expect(set.setMode, 'REPS');
        expect(set.setType, 'working');
        expect(set.repsMin, 8);
        expect(set.repsMax, 12);
        expect(set.intensityType, 'RPE');
        expect(set.loadUnit, 'kg');
        // Backwards compatibility getter returns 1
        expect(set.setCount, 1);

        final serialized = set.toJson();
        expect(serialized['exercise_set_id'], 301010101);
        expect(serialized['set_mode'], 'REPS');
        expect(serialized.containsKey('set_count'), isFalse);
      });

      test('supports all closed-list set_type and set_mode values', () {
        final modes = ['TIMED', 'DISTANCE', 'REPS', 'INVALID'];
        final setTypes = [
          'warm-up',
          'working',
          'top set',
          'amrap',
          'back-off',
          'drop set',
          'interval',
          'test'
        ];

        for (final mode in modes) {
          final set = UserExerciseSet.fromJson({
            'exercise_set_id': 1,
            'workout_exercise_id': 1,
            'set_order': 1,
            'set_mode': mode,
            'set_type': 'working',
          });
          expect(set.setMode, mode);
        }

        for (final st in setTypes) {
          final set = UserExerciseSet.fromJson({
            'exercise_set_id': 1,
            'workout_exercise_id': 1,
            'set_order': 1,
            'set_type': st,
          });
          expect(set.setType, st);
        }
      });
    });

    group('exercises (UserExercise)', () {
      test('execution_steps parses clean JSONB string array into List<String>', () {
        final json = {
          'exercise_id': 201,
          'exercise_name': 'Barbell Squat',
          'exercise_type': 'resistance',
          'mechanics': 'compound',
          'movement_pattern': 'squat',
          'laterality': 'bilateral',
          'difficulty_level': 'intermediate',
          'execution_steps': [
            'Set bar at mid-sternum height',
            'Unrack and step back into stable stance',
            'Descend with knees tracking toes',
            'Drive up through whole foot'
          ],
        };

        final ex = UserExercise.fromJson(json);
        expect(ex.executionSteps, isA<List<String>>());
        expect(ex.executionSteps.length, 4);
        expect(ex.executionSteps[0], 'Set bar at mid-sternum height');
        expect(ex.executionSteps[3], 'Drive up through whole foot');
      });

      test('execution_steps parses raw JSON string array or postgres literal', () {
        final json = {
          'exercise_id': 202,
          'exercise_name': 'Push Up',
          'exercise_type': 'calisthenics',
          'mechanics': 'compound',
          'movement_pattern': 'horizontal_push',
          'laterality': 'bilateral',
          'difficulty_level': 'beginner',
          'execution_steps': '["Assume plank position", "Lower chest to ground", "Push back up"]',
        };

        final ex = UserExercise.fromJson(json);
        expect(ex.executionSteps, isA<List<String>>());
        expect(ex.executionSteps.length, 3);
        expect(ex.executionSteps[1], 'Lower chest to ground');
      });
    });

    group('safety_notes (UserSafetyNote)', () {
      test('maps recommended_action, additional_notes and normalizes entity_type "program"', () {
        final json = {
          'safety_note_id': 501,
          'entity_type': 'program', // Legacy value to normalize to fitness_program
          'entity_id': 3,
          'safety_type': 'contraindication',
          'severity': 'high',
          'recommended_action': 'stop if symptoms appear',
          'additional_notes': 'If sharp pain occurs in the anterior shoulder, cease immediately.',
          'display_moment': 'at exercise',
          'statement_text': 'Caution with impingement',
          'statement_summary': 'Shoulder safety note',
        };

        final note = UserSafetyNote.fromJson(json);
        expect(note.entityType, 'fitness_program');
        expect(note.recommendedAction, 'stop if symptoms appear');
        expect(note.additionalNotes, contains('sharp pain'));
        expect(note.displayMoment, 'at exercise');
      });
    });

    group('workout_exercises (UserWorkoutExercise)', () {
      test('defaults empty/null group_type to straight_set and extracts groupLetter', () {
        final json1 = {
          'workout_exercise_id': 1,
          'workout_id': 10,
          'block': 'main',
          'exercise_order': 1,
          'group_label': 'A1',
          'group_type': '',
          'source_notation': '3x10',
        };

        final we1 = UserWorkoutExercise.fromJson(json1);
        expect(we1.groupType, 'straight_set');
        expect(we1.groupLetter, 'A');

        final json2 = {
          'workout_exercise_id': 2,
          'workout_id': 10,
          'block': 'main',
          'exercise_order': 2,
          'group_label': 'A2',
          'group_type': 'superset',
          'source_notation': '3x10',
        };

        final we2 = UserWorkoutExercise.fromJson(json2);
        expect(we2.groupType, 'superset');
        expect(we2.groupLetter, 'A');
        expect(we1.groupLetter, equals(we2.groupLetter)); // Superset grouping matches!
      });
    });

    group('FitnessContractMappers', () {
      test('maps group_type with fallback', () {
        expect(FitnessContractMappers.getGroupTypeLabel('straight_set'), 'Straight Set');
        expect(FitnessContractMappers.getGroupTypeLabel('superset'), 'Superset');
        expect(FitnessContractMappers.getGroupTypeLabel('circuit'), 'Circuit');
        expect(FitnessContractMappers.getGroupTypeLabel('giant_set'), 'Giant Set');
        expect(FitnessContractMappers.getGroupTypeLabel('unknown_group'), 'Straight Set');
        expect(FitnessContractMappers.getGroupTypeLabel(null), 'Straight Set');
      });

      test('maps set_type badge with fallback', () {
        expect(FitnessContractMappers.getSetTypeBadgeLabel('warm-up'), 'Warm-up');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('working'), 'Working');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('top set'), 'Top Set');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('amrap'), 'AMRAP');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('drop set'), 'Drop Set');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('interval'), 'Interval');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('test'), 'Test');
        expect(FitnessContractMappers.getSetTypeBadgeLabel('custom_type'), 'Working');
      });

      test('maps intensity_type with fallback', () {
        expect(FitnessContractMappers.getIntensityTypeDisplay('%1RM'), '%1RM');
        expect(FitnessContractMappers.getIntensityTypeDisplay('%TM'), '%TM');
        expect(FitnessContractMappers.getIntensityTypeDisplay('RPE'), 'RPE');
        expect(FitnessContractMappers.getIntensityTypeDisplay('RIR'), 'RIR');
        expect(FitnessContractMappers.getIntensityTypeDisplay('bodyweight'), 'Bodyweight');
        expect(FitnessContractMappers.getIntensityTypeDisplay('custom_intensity'), 'custom_intensity');
      });

      test('maps recommended_action with fallback', () {
        expect(
          FitnessContractMappers.getRecommendedActionLabel('substitute exercise'),
          'Substitute Exercise',
        );
        expect(
          FitnessContractMappers.getRecommendedActionLabel('stop if symptoms appear'),
          'Stop If Symptoms Appear',
        );
        expect(
          FitnessContractMappers.getRecommendedActionLabel('custom cautionary note'),
          'Custom Cautionary Note',
        );
      });

      test('formats reps and AMRAP according to Rule R1.5', () {
        expect(FitnessContractMappers.formatRepsOrAmrap(repsMin: 5, repsMax: 5), '5');
        expect(FitnessContractMappers.formatRepsOrAmrap(repsMin: 8, repsMax: 12), '8-12');
        expect(
          FitnessContractMappers.formatRepsOrAmrap(repsMin: 5, isAmrap: true),
          '5+',
        );
        expect(
          FitnessContractMappers.formatRepsOrAmrap(repsMin: 5, isAmrap: true, amrapRepCap: 10),
          '5+ (cap 10)',
        );
      });

      test('formats Set X of Y according to Rule R0.3', () {
        expect(FitnessContractMappers.formatSetOrder(2, 4), 'Set 2 of 4');
      });
    });
  });
}
