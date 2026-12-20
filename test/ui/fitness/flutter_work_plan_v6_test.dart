import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/fitness_contract_mappers.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/screens/active_exercise.dart';
import 'package:life_system/ui/fitness/screens/workout_preparation_details.dart';

class MockV6LocalStorageService extends LocalStorageService {
  final Map<String, Map<String, dynamic>> _savedMaxes = {};
  final List<UserSafetyNote> _safetyNotes;

  MockV6LocalStorageService({
    List<UserSafetyNote>? safetyNotes,
  }) : _safetyNotes = safetyNotes ?? [];

  @override
  Future<List<UserSafetyNote>> getProgramSafetyNotes(String programId) async => _safetyNotes;

  @override
  Map<String, dynamic>? getLatestExerciseMax(int exerciseId, String metric) {
    return _savedMaxes['${exerciseId}_$metric'];
  }

  @override
  Future<void> saveExerciseMax({
    required int exerciseId,
    required String metric,
    required double valueKg,
    required String displayUnit,
    required String source,
    double? basisWeightKg,
    int? basisReps,
  }) async {
    _savedMaxes['${exerciseId}_$metric'] = {
      'exercise_id': exerciseId,
      'metric': metric,
      'value_kg': valueKg,
      'display_unit': displayUnit,
      'source': source,
    };
  }

  @override
  String getUserUnit() => 'kg';

  @override
  double getPlateIncrementKg() => 2.5;

  @override
  bool getAutoStartNextSet() => false;

  @override
  bool getSoundVibration() => true;

  @override
  bool getKeepScreenOn() => true;

  @override
  Future<Map<int, UserExercise>> getProgramExercisesMap(String programId) async => {};

  @override
  Future<List<UserWorkoutExercise>> getWorkoutExercises(String programId, int workoutId) async => [];

  @override
  Future<List<UserExerciseSet>> getExerciseSets(
    String programId,
    int workoutExerciseId, {
    int? weekNumber,
    int? stage,
  }) async => [];
}

Widget _wrapWithLocalization(Widget child, [LocalStorageService? storage]) {
  final localStore = storage ?? MockV6LocalStorageService();
  return MultiProvider(
    providers: [
      Provider<LocalStorageService>.value(value: localStore),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: child,
    ),
  );
}

void main() {
  group('Flutter Work Plan v6 Tests', () {
    group('T3 - Display Formatters and Mappers', () {
      test('Reps formatting and unilateral suffix', () {
        expect(FitnessContractMappers.formatRepsText(repsMin: 8, repsMax: 8), '8');
        expect(FitnessContractMappers.formatRepsText(repsMin: 8, repsMax: 12), '8-12');
        expect(FitnessContractMappers.formatRepsText(repsMin: 8, isAmrap: true), '8+');
        expect(
          FitnessContractMappers.formatRepsText(repsMin: 10, repsMax: 10, laterality: 'unilateral'),
          '10 each side',
        );
      });

      test('Set summary formatting (singular and plural)', () {
        expect(
          FitnessContractMappers.formatSetSummary(setCount: 6, repsText: '8'),
          '6 sets x 8 reps',
        );
        expect(
          FitnessContractMappers.formatSetSummary(setCount: 1, repsText: '10'),
          '1 set x 10 reps',
        );
      });

      test('Time formatting (seconds, mm:ss, unilateral)', () {
        expect(FitnessContractMappers.formatTimeText(45), '45s');
        expect(FitnessContractMappers.formatTimeText(90), '01:30');
        expect(
          FitnessContractMappers.formatTimeText(45, laterality: 'unilateral'),
          '45s per side',
        );
      });

      test('Distance formatting', () {
        expect(FitnessContractMappers.formatDistanceText(400, 'm'), '400 m');
        expect(FitnessContractMappers.formatDistanceText(5.0, 'km'), '5 km');
      });

      test('Plate rounding and percentage load computation', () {
        // Nearest 2.5 kg: 100 kg * 75% = 75 kg
        final computed = FitnessContractMappers.computeAndFormatPercentageLoad(
          intensityValue: 75.0,
          maxKg: 100.0,
          intensityType: '%1RM',
          plateIncrementKg: 2.5,
          userUnit: 'kg',
        );
        expect(computed, '75 kg (75% %1RM)');

        // Nearest 2.5 kg: 97 kg rounded to 2.5 is 97.5 kg
        expect(FitnessContractMappers.roundToPlateIncrement(97.0, 2.5), 97.5);
      });

      test('Epley 1RM formula calculation', () {
        // 100 kg x 10 reps -> 100 * (1 + 10/30) = 133.33 kg
        final est = FitnessContractMappers.epleyEstimate1Rm(100.0, 10);
        expect(est, closeTo(133.33, 0.05));
      });

      test('RPE / RIR chip formatting', () {
        expect(FitnessContractMappers.formatRpeRirText('RPE', 8.0), 'RPE 8 (2 RIR)');
        expect(FitnessContractMappers.formatRpeRirText('RIR', 2.0), 'RIR 2');
      });

      test('Clean slug label without raw snake_case', () {
        expect(FitnessContractMappers.cleanSlugLabel('weight_plates'), 'Weight plates');
        expect(FitnessContractMappers.cleanSlugLabel('squat_rack'), 'Squat rack');
      });
    });

    group('T9 & T10 - Workout Details Preparation Screen', () {
      final sampleWorkout = const UserWorkout(
        workoutId: 10,
        trainingPlanId: 1,
        workoutName: 'Lower Body Strength',
        workoutType: 'strength',
        caloriesBurnedEstimateMin: 450,
        intensityTarget: 'High',
        estimatedDurationMinutes: 60,
      );

      final sampleExercise = const UserExercise(
        exerciseId: 101,
        exerciseName: 'Barbell Back Squat',
        exerciseType: 'strength',
        mechanics: 'compound',
        movementPattern: 'squat',
        primaryMuscles: ['quadriceps', 'glutes'],
        laterality: 'bilateral',
        equipment: ['barbell', 'weight_plates'],
        difficultyLevel: 'intermediate',
        setupInstructions: 'Set bar in rack at chest height.',
      );

      final sampleWorkoutExercise = const UserWorkoutExercise(
        workoutExerciseId: 1,
        workoutId: 10,
        exerciseId: 101,
        block: 'main',
        exerciseOrder: 1,
        groupLabel: 'A1',
        groupType: 'superset',
        sourceNotation: '6x8 @ 75% 1RM',
      );

      final sampleSets = List.generate(
        6,
        (i) => UserExerciseSet(
          exerciseSetId: 1000 + i,
          workoutExerciseId: 1,
          setOrder: i + 1,
          setMode: 'REPS',
          setType: 'working',
          repsMin: 8,
          repsMax: 8,
          intensityType: '%1RM',
          intensityValue: 75.0,
          restSeconds: 90,
        ),
      );

      testWidgets('Renders Workout Preparation with readable rows and pending load badge', (tester) async {
        final mockStorage = MockV6LocalStorageService();
        final payload = ExerciseExecutionPayload(
          workout: sampleWorkout,
          workoutExercise: sampleWorkoutExercise,
          exercise: sampleExercise,
          sets: sampleSets,
        );

        await tester.pumpWidget(
          _wrapWithLocalization(
            WorkoutPreparationDetails(payload: payload),
            mockStorage,
          ),
        );
        await tester.pumpAndSettle();

        // Check header chips
        expect(find.text('Lower Body Strength'), findsOneWidget);
        expect(find.text('Type: Strength'), findsOneWidget);
        expect(find.text('Cal to burn: 450 kCal'), findsOneWidget);

        // Check exercise row format "6 sets x 8 reps"
        expect(find.text('Barbell Back Squat'), findsOneWidget);
        expect(find.textContaining('6 sets x 8 reps'), findsOneWidget);

        // Check block chip (MAIN) and group text (Superset A)
        expect(find.text('MAIN'), findsOneWidget);
        expect(find.text('Superset A'), findsOneWidget);

        // Check pending load summary banner & row badge (since no 1RM saved yet)
        expect(find.text('Set load'), findsOneWidget);
        expect(find.text('1 exercise needs a starting load'), findsOneWidget);

        // Tap "Set loads" to open the bottom sheet
        await tester.tap(find.text('Set loads'));
        await tester.pumpAndSettle();

        // Bottom sheet options appear
        expect(find.textContaining('Set Your Starting Load'), findsOneWidget);
        expect(find.text('I know my maximum'), findsOneWidget);
        expect(find.text('Estimate it from a recent set'), findsOneWidget);

        // Enter known 1RM (100 kg)
        await tester.enterText(find.byType(TextField).first, '100');
        await tester.tap(find.text('Save and Apply'));
        await tester.pumpAndSettle();

        // The pending banner and badge disappear after saving 1RM
        expect(find.text('Set load'), findsNothing);
        expect(find.text('1 exercise needs a starting load'), findsNothing);
        // Computed load appears: "75 kg (75% %1RM)"
        expect(find.textContaining('75 kg (75% %1RM)'), findsOneWidget);
      });
    });

    group('T4, T5, T7, T8 - Active Exercise Player Screen', () {
      final sampleWorkout = const UserWorkout(
        workoutId: 10,
        fitnessProgramId: 1,
        workoutName: 'Upper Body Workout',
      );

      final sampleExercise = const UserExercise(
        exerciseId: 101,
        exerciseName: 'Dumbbell Bench Press',
        exerciseType: 'strength',
        mechanics: 'compound',
        movementPattern: 'horizontal_press',
        primaryMuscles: ['chest', 'triceps'],
        laterality: 'bilateral',
        equipment: ['dumbbells', 'flat_bench'],
        difficultyLevel: 'intermediate',
        coachingCues: ['Tuck elbows 45 degrees', 'Drive through feet'],
        executionSteps: ['Lie on bench', 'Press dumbbells up', 'Lower under control'],
        commonMistakes: ['Flaring elbows 90 degrees'],
      );

      final sampleWorkoutExercise = const UserWorkoutExercise(
        workoutExerciseId: 2,
        workoutId: 10,
        exerciseId: 101,
        block: 'main',
        exerciseOrder: 1,
        sourceNotation: '3x10',
      );

      final sampleSets = [
        const UserExerciseSet(
          exerciseSetId: 2001,
          workoutExerciseId: 2,
          setOrder: 1,
          setMode: 'REPS',
          setType: 'working',
          repsMin: 10,
          repsMax: 10,
          loadValue: 25.0,
          loadUnit: 'kg',
          restSeconds: 60,
        ),
        const UserExerciseSet(
          exerciseSetId: 2002,
          workoutExerciseId: 2,
          setOrder: 2,
          setMode: 'REPS',
          setType: 'working',
          repsMin: 10,
          repsMax: 10,
          loadValue: 25.0,
          loadUnit: 'kg',
          restSeconds: 60,
        ),
      ];

      final redSafetyNote = const UserSafetyNote(
        safetyNoteId: 501,
        entityType: 'exercise',
        entityId: 101,
        safetyType: 'contraindication',
        severity: 'do not do (stop)',
        recommendedAction: 'avoid exercise',
        displayMoment: 'at exercise',
        statementText: 'Avoid with acute shoulder impingement.',
        statementSummary: 'Contraindicated for acute shoulder impingement',
      );

      testWidgets('Preview screen enforces Red Safety Banner acknowledgement before starting', (tester) async {
        final mockStorage = MockV6LocalStorageService(safetyNotes: [redSafetyNote]);
        final payload = ExerciseExecutionPayload(
          workout: sampleWorkout,
          exercise: sampleExercise,
          workoutExercise: sampleWorkoutExercise,
          sets: sampleSets,
        );

        await tester.pumpWidget(
          _wrapWithLocalization(
            ActiveExercise(payload: payload),
            mockStorage,
          ),
        );
        await tester.pumpAndSettle();

        // Check Preview elements
        expect(find.text('Dumbbell Bench Press'), findsWidgets);
        expect(find.text('Contraindicated for acute shoulder impingement'), findsOneWidget);
        expect(find.text('I understand'), findsOneWidget);

        // Start button is disabled before acknowledgement
        final startButton = tester.widget<FilledButton>(find.byType(FilledButton));
        expect(startButton.onPressed, isNull);

        // Tap "I understand"
        await tester.ensureVisible(find.text('I understand'));
        await tester.tap(find.text('I understand'));
        await tester.pumpAndSettle();

        // Now button is enabled
        final startButtonEnabled = tester.widget<FilledButton>(find.byType(FilledButton));
        expect(startButtonEnabled.onPressed, isNotNull);

        // Tap "Start exercise" -> moves to Active state
        await tester.tap(find.text('Start exercise'));
        await tester.pumpAndSettle();

        // Active Set elements
        expect(find.text('Set 1 of 2'), findsOneWidget);
        expect(find.text('25 kg x 10'), findsOneWidget);
        expect(find.text('Done'), findsOneWidget);
        // Time in set stopwatch
        expect(find.textContaining('Time in set:'), findsOneWidget);
      });

      testWidgets('Active Player completes set and transitions to Rest screen with +15s and Skip', (tester) async {
        final mockStorage = MockV6LocalStorageService();
        final payload = ExerciseExecutionPayload(
          workout: sampleWorkout,
          exercise: sampleExercise,
          workoutExercise: sampleWorkoutExercise,
          sets: sampleSets,
        );

        await tester.pumpWidget(
          _wrapWithLocalization(
            ActiveExercise(payload: payload),
            mockStorage,
          ),
        );
        await tester.pumpAndSettle();

        // Start exercise directly (no red banner in this test)
        await tester.tap(find.text('Start exercise'));
        await tester.pumpAndSettle();

        expect(find.text('Done'), findsOneWidget);

        // Tap "Done" -> advances to REST screen
        await tester.tap(find.text('Done'));
        await tester.pumpAndSettle();

        // Rest screen elements
        expect(find.text('REST'), findsWidgets);
        expect(find.text('+15 s'), findsOneWidget);
        expect(find.text('Skip'), findsOneWidget);
        expect(find.textContaining('Next set: Set 2 of 2'), findsOneWidget);

        // Tap "+15 s"
        await tester.tap(find.text('+15 s'));
        await tester.pump();

        // Tap "Skip" -> advances to Set 2
        await tester.tap(find.text('Skip'));
        await tester.pumpAndSettle();

        expect(find.text('Set 2 of 2'), findsOneWidget);
      });
    });
  });
}
