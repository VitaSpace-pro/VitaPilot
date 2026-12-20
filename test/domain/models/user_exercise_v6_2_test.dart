import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/user_exercise.dart';

void main() {
  group('UserExercise', () {
    test('should parse v6.2 regression_ids, progression_ids, and substitute_ids from JSON arrays', () {
      final json = {
        'exercise_id': 10,
        'exercise_name': 'Barbell Back Squat',
        'exercise_type': 'strength',
        'mechanics': 'compound',
        'movement_pattern': 'squat',
        'laterality': 'bilateral',
        'difficulty_level': 'intermediate',
        'regression_ids': [2, 4],
        'progression_ids': [15, 22],
        'substitute_ids': [8],
      };

      final exercise = UserExercise.fromJson(json);

      expect(exercise.regressionIds, equals([2, 4]));
      expect(exercise.progressionIds, equals([15, 22]));
      expect(exercise.substituteIds, equals([8]));

      final roundTrip = exercise.toJson();
      expect(roundTrip['regression_ids'], equals([2, 4]));
      expect(roundTrip['progression_ids'], equals([15, 22]));
      expect(roundTrip['substitute_ids'], equals([8]));
    });

    test('should parse v6.2 alternative IDs from Postgres array literals and default to empty', () {
      final json = {
        'exercise_id': 11,
        'exercise_name': 'Goblet Squat',
        'exercise_type': 'strength',
        'mechanics': 'compound',
        'movement_pattern': 'squat',
        'laterality': 'bilateral',
        'difficulty_level': 'beginner',
        'regression_ids': '{1,3}',
        'progression_ids': '[10]',
        'substitute_ids': null,
      };

      final exercise = UserExercise.fromJson(json);

      expect(exercise.regressionIds, equals([1, 3]));
      expect(exercise.progressionIds, equals([10]));
      expect(exercise.substituteIds, isEmpty);
    });
  });
}
