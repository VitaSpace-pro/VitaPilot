import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/exercise_execution_payload.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/screens/single_exercise_execution_screen.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';
import 'package:life_system/ui/fitness/fitness_dashboard.dart';
import 'package:life_system/ui/fitness/fitness_exercise_execution.dart';
import 'package:life_system/ui/fitness/fitness_practices.dart';

import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';

class MockLocalStorageService extends LocalStorageService {
  final List<UserFitnessProgram> userPrograms;
  final List<UserProgramPhase> phases;
  final List<UserTrainingPlan> trainingPlans;
  final List<UserWorkout> workouts;
  final List<UserWorkoutExercise> workoutExercises;
  final List<UserExercise> exercises;
  final List<UserExerciseSet> exerciseSets;

  MockLocalStorageService({
    this.userPrograms = const [],
    this.phases = const [],
    this.trainingPlans = const [],
    this.workouts = const [],
    this.workoutExercises = const [],
    this.exercises = const [],
    this.exerciseSets = const [],
  });

  @override
  List<UserFitnessProgram> getMyUserPrograms() => userPrograms;

  @override
  Future<UserFitnessProgram?> getUserFitnessProgram(String programId) async {
    for (final p in userPrograms) {
      if (p.id.toString() == programId || p.fitnessProgramId.toString() == programId) {
        return p;
      }
    }
    return null;
  }

  @override
  Future<List<UserTrainingPlan>> getProgramTrainingPlans(String programId) async => trainingPlans;

  @override
  Future<List<UserWorkout>> getProgramWorkouts(String programId, [int? trainingPlanId]) async => workouts;

  @override
  Future<List<UserProgramPhase>> getProgramPhases(String programId) async => phases;

  @override
  Future<List<UserWorkoutExercise>> getWorkoutExercises(String programId, int workoutId) async => workoutExercises;

  @override
  Future<Map<int, UserExercise>> getProgramExercisesMap(String programId) async => {
    for (final ex in exercises) ex.exerciseId: ex,
  };

  @override
  Future<List<UserExerciseSet>> getExerciseSets(
    String programId,
    int workoutExerciseId, {
    int? weekNumber,
    int? stage,
  }) async => exerciseSets;

  @override
  List<Map<String, dynamic>> getUserTrackingModules() => [];

  @override
  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) => [];

  @override
  double getUserWeightKg() => 70.0;

  @override
  String? getContentLanguage() => 'en';
}

Widget _buildTestApp(Widget child, [LocalStorageService? storage]) {
  final localStore = storage ?? MockLocalStorageService();
  final fitnessRepo = FitnessRepository(localStore);
  final promoRepo = PromotionsRepository(localStore);
  final promoVm = PromotionBannerViewModel(promoRepo, localStore);
  final lifeFitnessVm = FitnessViewModel(fitnessRepo, localStore);

  return MultiProvider(
    providers: [
      Provider<LocalStorageService>.value(value: localStore),
      ChangeNotifierProvider<FitnessRepository>.value(value: fitnessRepo),
      ChangeNotifierProvider<PromotionsRepository>.value(value: promoRepo),
      ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
      ChangeNotifierProvider<FitnessViewModel>.value(value: lifeFitnessVm),
    ],
    child: MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: Scaffold(body: child),
    ),
  );
}

void main() {
  group('FitnessExerciseExecution v3 Tests', () {
    testWidgets('renders UserTrainingPlan periodization details correctly', (tester) async {
      const plan = UserTrainingPlan(
        trainingPlanId: 10,
        planName: 'Hypertrophy Block A',
        summary: 'Targeted hypertrophy mesocycle focusing on mechanical tension.',
        difficultyLevel: 'intermediate',
        splitType: 'Upper/Lower',
        periodizationModel: 'Linear Periodization',
        cycleLengthWeeks: 4,
      );

      await tester.pumpWidget(_buildTestApp(const FitnessExerciseExecution(payload: plan)));
      await tester.pumpAndSettle();

      expect(find.text('Hypertrophy Block A'), findsWidgets);
      expect(find.text('INTERMEDIATE'), findsOneWidget);
      expect(find.textContaining('Upper/Lower'), findsOneWidget);
      // Workouts list is empty in this test, so CURRENT WEEK WORKOUTS section is hidden
      expect(find.text('CURRENT WEEK WORKOUTS'), findsNothing);
    });

    testWidgets('renders UserWorkout metadata correctly', (tester) async {
      const workout = UserWorkout(
        workoutId: 1,
        workoutName: 'Upper Power A',
        workoutType: 'strength',
        summary: 'Maximum strength session targeting horizontal push and pull.',
        estimatedDurationMinutes: 60,
        intensityTarget: 'RPE 8-9',
      );

      await tester.pumpWidget(_buildTestApp(const FitnessExerciseExecution(payload: workout)));
      await tester.pumpAndSettle();

      expect(find.text('Workout Details'), findsOneWidget);
      expect(find.text('Upper Power A'), findsOneWidget);
      expect(find.text('Type: strength'), findsOneWidget);
      expect(find.text('Cal to burn: 350 kCal'), findsOneWidget);
      expect(find.textContaining('RPE 8-9'), findsOneWidget);
      expect(find.textContaining('60 min'), findsOneWidget);
      // Exercise list is empty, so header is hidden
      expect(find.text('Exercises in this Workout:'), findsNothing);
      expect(find.widgetWithText(ElevatedButton, 'End Workout'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'End Exercise'), findsNothing);
    });

    testWidgets('opens Exercise Definition modal with correct title, inline labels, numbered execution steps, mistakes to avoid, and no MET value', (tester) async {
      const workout = UserWorkout(
        workoutId: 1,
        workoutName: 'Upper Power A',
        workoutType: 'strength',
        summary: 'Maximum strength session.',
        estimatedDurationMinutes: 60,
      );

      const workoutExercise = UserWorkoutExercise(
        workoutExerciseId: 10,
        workoutId: 1,
        exerciseId: 5,
        block: 'main',
        groupType: 'straight_set',
        exerciseOrder: 1,
        sourceNotation: 'Barbell Back Squat 1x8-10',
        restAfterExerciseSeconds: 90,
      );

      const exercise = UserExercise(
        exerciseId: 5,
        exerciseName: 'Barbell Back Squat',
        exerciseType: 'strength',
        mechanics: 'compound',
        movementPattern: 'Squat',
        primaryMuscles: ['Quadriceps', 'Gluteus Maximus'],
        equipment: ['Barbell', 'Squat Rack'],
        laterality: 'bilateral',
        difficultyLevel: 'intermediate',
        setupInstructions: 'Unrack the bar cleanly and set feet shoulder-width apart.',
        executionSteps: [
          'Descend until hips are below parallel.',
          'Drive upwards through midfoot.',
        ],
        commonMistakes: [
          'Knees caving inward',
          'Rounded lower back',
        ],
        metValue: 6.0,
      );

      const sets = [
        UserExerciseSet(
          exerciseSetId: 50,
          workoutExerciseId: 10,
          setOrder: 1,
          setType: 'work',
          repsMin: 8,
          repsMax: 10,
          loadValue: 80.0,
          loadUnit: 'kg',
          intensityType: 'RPE',
          intensityValue: 8.0,
          cadence: '3-0-1-0',
          restSeconds: 90,
        ),
      ];

      final mockStorage = MockLocalStorageService(
        userPrograms: const [
          UserFitnessProgram(
            id: 1,
            fitnessProgramId: 1,
            title: 'Power Program',
            executionStatus: 'active',
          ),
        ],
        workouts: const [workout],
        workoutExercises: const [workoutExercise],
        exercises: const [exercise],
        exerciseSets: sets,
      );

      await tester.pumpWidget(_buildTestApp(const FitnessExerciseExecution(payload: workout), mockStorage));
      await tester.pumpAndSettle();

      // Find the (i) info button on the exercise card and tap it
      final infoButton = find.byIcon(Icons.info_outline);
      expect(infoButton, findsOneWidget);
      await tester.tap(infoButton);
      await tester.pumpAndSettle();

      // 1. Title: exercise_name + " " + Definition, smaller size font
      expect(find.text('Barbell Back Squat Definition'), findsOneWidget);

      // 2. Standalone "Definition" subtitle below title must be removed (only Divider preserved)
      expect(find.text('Definition'), findsNothing);

      // 3. Subtitles with colons and inline values (using Text.rich)
      expect(find.textContaining('Movement Pattern: Squat'), findsOneWidget);
      expect(find.textContaining('Primary Muscles: Quadriceps, Gluteus Maximus'), findsOneWidget);
      expect(find.textContaining('Equipment: Barbell, Squat Rack'), findsOneWidget);
      expect(find.textContaining('Difficulty: intermediate'), findsOneWidget);
      expect(find.textContaining('Block: main'), findsOneWidget);
      expect(find.textContaining('Group Type: straight_set'), findsOneWidget);
      expect(find.textContaining('Mechanics: compound'), findsOneWidget);
      expect(find.textContaining('Laterality: bilateral'), findsOneWidget);
      expect(find.textContaining('Setup Instructions: Unrack the bar cleanly and set feet shoulder-width apart.'), findsOneWidget);

      // 4. Execution Steps with numbered steps
      expect(find.textContaining('Execution Steps: 1. Descend until hips are below parallel.'), findsOneWidget);
      expect(find.textContaining('2. Drive upwards through midfoot.'), findsOneWidget);

      // 5. Mistakes to avoid with bullet points
      expect(find.textContaining('Mistakes to avoid: • Knees caving inward'), findsOneWidget);
      expect(find.textContaining('• Rounded lower back'), findsOneWidget);

      // 6. Prescription section
      expect(find.text('Prescription:'), findsOneWidget);
      expect(find.textContaining('Sets: 1'), findsOneWidget);
      expect(find.textContaining('Reps: 8 - 10'), findsOneWidget);
      expect(find.textContaining('Rest (s): 90s'), findsOneWidget);

      // 7. MET Value subtitle and its value MUST be removed (not found in widget tree)
      expect(find.textContaining('MET Value'), findsNothing);
      expect(find.textContaining('METs'), findsNothing);

      // Close dialog
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();
      expect(find.text('Barbell Back Squat Definition'), findsNothing);
    });

    testWidgets('renders ProgramDetailsPayload with Program Overview, Phases, Training Plan, and Current Week Workouts', (tester) async {
      final program = UserFitnessProgram(
        id: 1,
        fitnessProgramId: 1,
        title: 'BarBend 10-Week Powerbuilding',
        difficultyLevel: 'intermediate',
        durationWeeksMin: 10,
        startDate: DateTime.now().subtract(const Duration(days: 0)),
      );

      final phases = [
        const UserProgramPhase(
          programPhaseId: 1,
          fitnessProgramId: 1,
          phaseOrder: 1,
          phaseName: 'Hypertrophy & Work Cap.',
          phaseFocus: 'Skeletal muscle hypertrophy, structural balance, and work capacity.',
          durationWeeksMin: 4,
          phaseStartDayOffset: 0,
          entryCriteria: '12+ months lifting experience.',
          exitCriteria: 'Complete 4 weeks volume.',
          trainingPlanId: 10,
        ),
        const UserProgramPhase(
          programPhaseId: 2,
          fitnessProgramId: 1,
          phaseOrder: 2,
          phaseName: 'Strength Intensification',
          phaseFocus: 'High intensity strength.',
          durationWeeksMin: 6,
          phaseStartDayOffset: 28,
          trainingPlanId: 10,
        ),
      ];

      const plan = UserTrainingPlan(
        trainingPlanId: 10,
        planName: '4-Day Powerbuilding',
        summary: 'Powerbuilding mesocycle focusing on compound strength and hypertrophy.',
        difficultyLevel: 'intermediate',
        splitType: 'Upper/Lower + Arms',
        schedulePattern: 'A-B-Rest-C-D-Rest-Rest',
        strengthDaysPerWeekMin: 4,
        sessionDurationMinMinutes: 50,
        sessionDurationMaxMinutes: 75,
        intensityMethod: 'RPE 7-9',
      );

      const workout = UserWorkout(
        workoutId: 101,
        trainingPlanId: 10,
        workoutName: 'Workout 1: Squat Hypertrophy',
        workoutType: 'strength',
        estimatedDurationMinutes: 48,
        weekNumber: 1,
      );

      final payload = ProgramDetailsPayload(
        program: program,
        phases: phases,
        trainingPlans: [plan],
        workouts: [workout],
      );

      await tester.pumpWidget(_buildTestApp(FitnessExerciseExecution(payload: payload)));
      await tester.pumpAndSettle();

      // Program Overview Header
      expect(find.text('BarBend 10-Week Powerbuilding'), findsWidgets);
      expect(find.text('INTERMEDIATE'), findsOneWidget);
      expect(find.text('10 Weeks Total'), findsOneWidget);
      expect(find.text('Week 1'), findsWidgets);
      expect(find.text('Overall Progress'), findsOneWidget);
      expect(find.text('10%'), findsOneWidget);

      // Program Phases Section
      expect(find.text('PROGRAM PHASES'), findsOneWidget);
      expect(find.text('Phase 1 of 2 Active'), findsOneWidget);
      expect(find.text('Hypertrophy & Work Cap.'), findsOneWidget);
      expect(find.text('Strength Intensification'), findsOneWidget);
      expect(find.text('In Progress'), findsOneWidget);
      expect(find.text('Locked'), findsOneWidget);

      // Selected Phase Details Card
      expect(find.textContaining('PHASE 1:'), findsOneWidget);
      expect(find.text('ACTIVE'), findsOneWidget);
      expect(find.textContaining('Skeletal muscle hypertrophy'), findsOneWidget);
      expect(find.textContaining('12+ months lifting experience.'), findsOneWidget);
      expect(find.textContaining('Complete 4 weeks volume.'), findsOneWidget);

      // Active Training Plan Card (no #id suffix)
      expect(find.text('Active Training Plan: 4-Day Powerbuilding'), findsOneWidget);
      expect(find.textContaining('#10'), findsNothing);
      expect(find.text('4 Days/Wk'), findsOneWidget);
      expect(find.text('50–75 Min'), findsOneWidget);
      expect(find.text('RPE 7-9'), findsOneWidget);
      expect(find.textContaining('Upper/Lower + Arms'), findsOneWidget);
      expect(find.textContaining('A-B-Rest-C-D-Rest-Rest'), findsOneWidget);

      // Current Week Workouts Section
      expect(find.text('CURRENT WEEK WORKOUTS'), findsOneWidget);
      expect(find.text('Workout 1: Squat Hypertrophy'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Details'), findsOneWidget);
    });

    testWidgets('omits Program Phases when phases is empty, and omits Training Plan when trainingPlans is empty', (tester) async {
      final program = UserFitnessProgram(
        id: 2,
        fitnessProgramId: 2,
        title: 'Simple Program',
        durationWeeksMin: 8,
      );

      final payload = ProgramDetailsPayload(
        program: program,
        phases: const [],
        trainingPlans: const [],
        workouts: const [],
      );

      await tester.pumpWidget(_buildTestApp(FitnessExerciseExecution(payload: payload)));
      await tester.pumpAndSettle();

      expect(find.text('Simple Program'), findsWidgets);
      expect(find.text('PROGRAM PHASES'), findsNothing);
      expect(find.textContaining('Active Training Plan'), findsNothing);
      expect(find.text('CURRENT WEEK WORKOUTS'), findsNothing);
    });

    testWidgets('strips redundant PHASE X prefix from phaseName in cards and details', (tester) async {
      final program = UserFitnessProgram(
        id: 99,
        fitnessProgramId: 99,
        title: 'Periodized Program',
        durationWeeksMin: 12,
      );

      final phases = [
        const UserProgramPhase(
          programPhaseId: 10,
          fitnessProgramId: 99,
          trainingPlanId: 1,
          phaseOrder: 1,
          phaseName: 'PHASE 1: ACCUMULATION',
          durationWeeksMin: 4,
        ),
        const UserProgramPhase(
          programPhaseId: 20,
          fitnessProgramId: 99,
          trainingPlanId: 1,
          phaseOrder: 2,
          phaseName: 'Phase 2 - Intensification',
          durationWeeksMin: 4,
        ),
      ];

      final payload = ProgramDetailsPayload(
        program: program,
        phases: phases,
      );

      await tester.pumpWidget(_buildTestApp(FitnessExerciseExecution(payload: payload)));
      await tester.pumpAndSettle();

      // Horizontal cards should show sanitized names, not duplicate "PHASE 1: ..."
      expect(find.text('ACCUMULATION'), findsOneWidget);
      expect(find.text('Intensification'), findsOneWidget);

      // Selected Phase Details Card header should not repeat "PHASE 1: PHASE 1:"
      expect(find.textContaining('PHASE 1: ACCUMULATION'), findsOneWidget);
      expect(find.textContaining('PHASE 1: PHASE 1:'), findsNothing);
    });
  });

  group('SingleExerciseExecutionScreen v3 Tests', () {
    testWidgets('renders ExerciseExecutionPayload with NSCA and NASM metrics', (tester) async {
      const workoutExercise = UserWorkoutExercise(
        workoutExerciseId: 101,
        workoutId: 1,
        exerciseId: 5,
        block: 'main',
        exerciseOrder: 1,
        sourceNotation: 'Barbell Back Squat 4x5 @ 80%',
        restAfterExerciseSeconds: 120,
      );

      const exercise = UserExercise(
        exerciseId: 5,
        exerciseName: 'Barbell Back Squat',
        exerciseType: 'strength',
        mechanics: 'compound',
        movementPattern: 'Squat',
        primaryMuscles: ['Quadriceps', 'Gluteus Maximus'],
        equipment: ['Barbell', 'Squat Rack'],
        laterality: 'bilateral',
        difficultyLevel: 'intermediate',
        executionSteps: [
          'Stand with feet shoulder-width apart.',
          'Descend by bending knees and hips.',
          'Drive through heels to return to starting position.',
        ],
        coachingCues: ['Chest up', 'Knees tracking toes', 'Drive through midfoot'],
      );

      const sets = [
        UserExerciseSet(
          exerciseSetId: 501,
          workoutExerciseId: 101,
          setOrder: 1,
          setType: 'work',
          repsMin: 5,
          repsMax: 5,
          loadValue: 100.0,
          loadUnit: 'kg',
          intensityType: 'RPE',
          intensityValue: 8.0,
          cadence: '3-0-1-0',
          restSeconds: 90,
        ),
      ];

      const payload = ExerciseExecutionPayload(
        workoutExercise: workoutExercise,
        exercise: exercise,
        sets: sets,
      );

      await tester.pumpWidget(_buildTestApp(const SingleExerciseExecutionScreen(payload: payload)));
      await tester.pumpAndSettle();

      // Verify AppBar Title: Exercise Name + Execution
      expect(find.text('Barbell Back Squat Execution'), findsOneWidget);

      // Verify redundant Exercise Name in body was removed
      expect(find.text('Barbell Back Squat'), findsNothing);

      // Verify movement_pattern chip was removed but muscles list text is shown beside Cadence (Point 3)
      expect(find.text('Movement Pattern: Squat'), findsNothing);
      expect(find.textContaining('Quadriceps, Gluteus Maximus'), findsOneWidget);

      // Verify intensity_type text is shown beside muscles text (Point 4)
      expect(find.text('RPE'), findsWidgets);

      // Verify Cadence / Tempo in card below Reps and Sets
      expect(find.textContaining('3-0-1-0'), findsOneWidget);

      // Verify Point 5: Set Metrics Card before Cadence card displaying intensity and load
      expect(find.text('RPE: 8.0'), findsOneWidget);
      expect(find.text('100.0 kg'), findsOneWidget);

      // Verify Countdown Timer in the same row
      expect(find.text('Countdown Timer: '), findsOneWidget);
      expect(find.text('00:20'), findsOneWidget);
      expect(find.text('5/5'), findsOneWidget);

      // Verify Point 6: Execution Steps Card (numbered steps on the left side)
      await tester.scrollUntilVisible(find.text('Execution Steps'), 100);
      expect(find.text('Execution Steps'), findsOneWidget);
      expect(find.text('Stand with feet shoulder-width apart.'), findsOneWidget);
      expect(find.text('1. '), findsOneWidget);
      expect(find.text('2. '), findsOneWidget);

      // Verify NASM Coaching Cues (scroll down to view)
      await tester.scrollUntilVisible(find.text('Coaching Cues'), 100);
      expect(find.text('Coaching Cues'), findsOneWidget);
      expect(find.text('• Chest up'), findsOneWidget);
      expect(find.text('• Knees tracking toes'), findsOneWidget);

      // Verify Play / Pause Floating Action Button
      expect(find.byType(FloatingActionButton), findsOneWidget);
      await tester.ensureVisible(find.byType(FloatingActionButton));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump(const Duration(seconds: 1));
      expect(find.text('00:19'), findsOneWidget);
    });

    testWidgets('advances to next exercise on Next Exercise button and pops on End Workout button', (tester) async {
      const ex1 = UserExercise(
        exerciseId: 1,
        exerciseName: 'Push-Up',
        exerciseType: 'calisthenics',
        mechanics: 'compound',
        movementPattern: 'Horizontal Push',
        laterality: 'bilateral',
        difficultyLevel: 'beginner',
      );
      const ex2 = UserExercise(
        exerciseId: 2,
        exerciseName: 'Pull-Up',
        exerciseType: 'calisthenics',
        mechanics: 'compound',
        movementPattern: 'Vertical Pull',
        laterality: 'bilateral',
        difficultyLevel: 'intermediate',
      );
      const we1 = UserWorkoutExercise(
        workoutExerciseId: 1,
        workoutId: 1,
        exerciseId: 1,
        block: 'main',
        exerciseOrder: 1,
        sourceNotation: 'Push-Up 1x10-12',
      );
      const we2 = UserWorkoutExercise(
        workoutExerciseId: 2,
        workoutId: 1,
        exerciseId: 2,
        block: 'main',
        exerciseOrder: 2,
        sourceNotation: 'Pull-Up 1x6-8',
      );
      const sets1 = [
        UserExerciseSet(
          exerciseSetId: 1,
          workoutExerciseId: 1,
          setOrder: 1,
          setType: 'work',
          repsMin: 10,
          repsMax: 12,
        ),
      ];
      const sets2 = [
        UserExerciseSet(
          exerciseSetId: 2,
          workoutExerciseId: 2,
          setOrder: 1,
          setType: 'work',
          repsMin: 6,
          repsMax: 8,
        ),
      ];

      const payload1 = ExerciseExecutionPayload(
        workoutExercise: we1,
        exercise: ex1,
        sets: sets1,
      );
      const payload2 = ExerciseExecutionPayload(
        workoutExercise: we2,
        exercise: ex2,
        sets: sets2,
      );

      bool popped = false;
      await tester.pumpWidget(
        _buildTestApp(
          Navigator(
            onDidRemovePage: (page) {
              popped = true;
            },
            pages: [
              const MaterialPage(
                child: SingleExerciseExecutionScreen(
                  exercises: [payload1, payload2],
                  initialIndex: 0,
                ),
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Initial exercise should be Push-Up, button label should be "Next Exercise"
      expect(find.text('Push-Up Execution'), findsOneWidget);
      expect(find.text('12/12'), findsOneWidget);
      expect(find.text('Pull-Up Execution'), findsNothing);
      expect(find.widgetWithText(ElevatedButton, 'Next Exercise'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'End Workout'), findsNothing);

      // 2. Tap "Next Exercise" button
      final nextExerciseButton = find.widgetWithText(ElevatedButton, 'Next Exercise');
      expect(nextExerciseButton, findsOneWidget);
      await tester.scrollUntilVisible(nextExerciseButton, 100);
      await tester.tap(nextExerciseButton);
      await tester.pumpAndSettle();

      // 3. Screen should now display Pull-Up, button label should dynamically change to "End Workout"
      expect(find.text('Pull-Up Execution'), findsOneWidget);
      expect(find.text('8/8'), findsOneWidget);
      expect(find.text('Push-Up Execution'), findsNothing);
      expect(find.widgetWithText(ElevatedButton, 'End Workout'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Next Exercise'), findsNothing);
      expect(popped, isFalse);

      // 4. Tap "End Workout" on the final exercise
      final endWorkoutButton = find.widgetWithText(ElevatedButton, 'End Workout');
      await tester.scrollUntilVisible(endWorkoutButton, 100);
      await tester.tap(endWorkoutButton);
      await tester.pumpAndSettle();

      // 5. Screen should now pop back to previous screen
      expect(popped, isTrue);
    });

    testWidgets('SingleExerciseExecutionScreen displays segmented progress bar for 5 exercises (3 green, 2 gray for exercise 3 of 5)', (tester) async {
      final exercises = List.generate(
        5,
        (i) => ExerciseExecutionPayload(
          workoutExercise: UserWorkoutExercise(
            workoutExerciseId: 200 + i,
            workoutId: 1,
            exerciseId: i + 1,
            block: 'main',
            exerciseOrder: i + 1,
            sourceNotation: 'Ex ${i + 1}',
          ),
          exercise: UserExercise(
            exerciseId: i + 1,
            exerciseName: 'Exercise ${i + 1}',
            exerciseType: 'strength',
            mechanics: 'compound',
            movementPattern: 'Pattern',
            laterality: 'bilateral',
            difficultyLevel: 'beginner',
          ),
        ),
      );

      await tester.pumpWidget(
        _buildTestApp(
          SingleExerciseExecutionScreen(
            exercises: exercises,
            initialIndex: 2, // 3rd exercise (3 of 5)
          ),
        ),
      );
      await tester.pumpAndSettle();

      // Find the segmented bar containers
      final containerFinder = find.byWidgetPredicate((widget) {
        if (widget is Container && widget.decoration is BoxDecoration) {
          final box = widget.decoration as BoxDecoration;
          return box.color == Colors.green || box.color == Colors.grey.shade300;
        }
        return false;
      });

      expect(containerFinder, findsNWidgets(5));

      int greenCount = 0;
      int grayCount = 0;
      for (final element in containerFinder.evaluate()) {
        final container = element.widget as Container;
        final box = container.decoration as BoxDecoration;
        if (box.color == Colors.green) greenCount++;
        if (box.color == Colors.grey.shade300) grayCount++;
      }

      // 3 green dashes and 2 gray dashes
      expect(greenCount, equals(3));
      expect(grayCount, equals(2));
    });

    testWidgets('SingleExerciseExecutionScreen displays Skip button during rest and tapping it advances to next set', (tester) async {
      const workoutExercise = UserWorkoutExercise(
        workoutExerciseId: 101,
        workoutId: 1,
        exerciseId: 5,
        block: 'main',
        exerciseOrder: 1,
        sourceNotation: 'Squat 2x1',
      );

      const exercise = UserExercise(
        exerciseId: 5,
        exerciseName: 'Squat',
        exerciseType: 'strength',
        mechanics: 'compound',
        movementPattern: 'Squat',
        laterality: 'bilateral',
        difficultyLevel: 'beginner',
      );

      const sets = [
        UserExerciseSet(
          exerciseSetId: 501,
          workoutExerciseId: 101,
          setOrder: 1,
          setType: 'work',
          repsMin: 1,
          repsMax: 1,
          durationSeconds: 1,
          restSeconds: 60,
        ),
        UserExerciseSet(
          exerciseSetId: 502,
          workoutExerciseId: 101,
          setOrder: 2,
          setType: 'work',
          repsMin: 1,
          repsMax: 1,
          durationSeconds: 10,
          restSeconds: 60,
        ),
      ];

      const payload = ExerciseExecutionPayload(
        workoutExercise: workoutExercise,
        exercise: exercise,
        sets: sets,
      );

      await tester.pumpWidget(_buildTestApp(const SingleExerciseExecutionScreen(payload: payload)));
      await tester.pumpAndSettle();

      // Initially not resting -> Skip button must not exist
      expect(find.text('Skip'), findsNothing);
      expect(find.text('Countdown Timer: '), findsOneWidget);

      // Start timer
      await tester.ensureVisible(find.byType(FloatingActionButton));
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pump(const Duration(seconds: 1)); // Work interval ticks down (1 -> 0)
      await tester.pump(const Duration(seconds: 1)); // Transitions to Rest interval

      // Now resting -> Skip button must be displayed
      expect(find.text('Resting Time: '), findsOneWidget);
      expect(find.text('Skip'), findsOneWidget);

      // Tap Skip button
      await tester.tap(find.text('Skip'));
      await tester.pumpAndSettle();

      // Rest skipped -> advanced to Set 2, Skip button disappears
      expect(find.text('Skip'), findsNothing);
      expect(find.text('Countdown Timer: '), findsOneWidget);
    });

    testWidgets('SingleExerciseExecutionScreen renders intensity_type beside Cadence and long muscles text on separate row without overflow', (tester) async {
      const workoutExercise = UserWorkoutExercise(
        workoutExerciseId: 102,
        workoutId: 1,
        exerciseId: 6,
        block: 'main',
        exerciseOrder: 1,
        sourceNotation: 'Hollow Body Hold 1x20',
      );

      const exercise = UserExercise(
        exerciseId: 6,
        exerciseName: 'Hollow Body Hold',
        exerciseType: 'core',
        mechanics: 'isolation',
        movementPattern: 'Anti-Extension',
        laterality: 'bilateral',
        difficultyLevel: 'beginner',
        primaryMuscles: [
          'rectus_abdominis',
          'transversus_abdominis',
          'internal_oblique',
          'external_oblique',
        ],
        executionSteps: [
          'Extend arms overhead past ears with pointed toes.',
        ],
      );

      const sets = [
        UserExerciseSet(
          exerciseSetId: 503,
          workoutExerciseId: 102,
          setOrder: 1,
          setType: 'work',
          repsMin: 20,
          repsMax: 20,
          intensityType: 'RPE',
          cadence: '2-0-1-0',
          durationSeconds: 60,
        ),
      ];

      const payload = ExerciseExecutionPayload(
        workoutExercise: workoutExercise,
        exercise: exercise,
        sets: sets,
      );

      await tester.pumpWidget(_buildTestApp(const SingleExerciseExecutionScreen(payload: payload)));
      await tester.pumpAndSettle();

      // Verify Cadence card is present
      expect(find.text('2-0-1-0'), findsOneWidget);

      // Verify intensityType text is present beside Cadence
      expect(find.text('RPE'), findsOneWidget);

      // Verify Primary Muscles text is rendered and contains all muscles
      expect(
        find.textContaining('rectus_abdominis, transversus_abdominis, internal_oblique, external_oblique'),
        findsOneWidget,
      );

      // Verify relative vertical positioning: Cadence is above Muscles text, which is above Execution Steps
      final cadenceCenter = tester.getCenter(find.text('2-0-1-0'));
      final musclesCenter = tester.getCenter(find.textContaining('rectus_abdominis'));
      expect(cadenceCenter.dy, lessThan(musclesCenter.dy));
    });
  });

  group('FitnessDashboard & Practices v3 Integration Tests', () {
    const userProgram = UserFitnessProgram(
      id: 3,
      fitnessProgramId: 3,
      title: 'Strength Foundations 101',
      summary: 'Complete introductory strength training curriculum.',
      executionStatus: 'active',
      difficultyLevel: 'beginner',
    );

    const trainingPlan = UserTrainingPlan(
      trainingPlanId: 30,
      planName: 'Phase 1 - Hypertrophy',
      summary: 'Core volume accumulation block.',
      difficultyLevel: 'beginner',
      splitType: 'Full Body',
      trainingFocus: ['hypertrophy'],
      durationWeeksMin: 4,
      cycleLengthWeeks: 4,
    );

    const workout = UserWorkout(
      workoutId: 301,
      workoutName: 'Full Body Day 1',
      workoutType: 'strength',
      estimatedDurationMinutes: 50,
      intensityTarget: 'RPE 7-8',
    );

    testWidgets('FitnessDashboard displays active downloaded UserFitnessProgram', (tester) async {
      final mockStorage = MockLocalStorageService(
        userPrograms: [userProgram],
        trainingPlans: [trainingPlan],
        workouts: [workout],
      );

      await tester.pumpWidget(_buildTestApp(const FitnessDashboard(), mockStorage));
      await tester.pumpAndSettle();

      // Should show the active program title
      expect(find.text('Strength Foundations 101'), findsOneWidget);
      expect(find.text('Complete introductory strength training curriculum.'), findsOneWidget);
      expect(find.text('BEGINNER'), findsOneWidget);
    });

    testWidgets('FitnessPractices displays training plans with Show Details button and omits direct workouts', (tester) async {
      final mockStorage = MockLocalStorageService(
        userPrograms: [userProgram],
        trainingPlans: [trainingPlan],
        workouts: [workout],
      );

      await tester.pumpWidget(_buildTestApp(const FitnessPractices(), mockStorage));
      await tester.pumpAndSettle();

      // Should show the program name
      expect(find.text('Strength Foundations 101'), findsOneWidget);

      // Should display the v3 Training Plan
      expect(find.text('Phase 1 - Hypertrophy'), findsOneWidget);
      expect(find.textContaining('Hypertrophy • 4 weeks'), findsOneWidget);

      // Workouts should NOT be rendered directly on the practices card
      expect(find.text('Full Body Day 1'), findsNothing);
      expect(find.widgetWithText(ElevatedButton, 'Start'), findsNothing);

      // Should find the Show Details button for Training Plan
      expect(find.widgetWithText(ElevatedButton, 'Show Details'), findsOneWidget);
    });

    testWidgets('FitnessPractices renders long training plan name and split without overflow on narrow viewport', (tester) async {
      const barBendProgram = UserFitnessProgram(
        id: 4,
        fitnessProgramId: 4,
        title: 'The BarBend 10-Week Powerbuilding Program',
        executionStatus: 'active',
      );

      const barBendPlan = UserTrainingPlan(
        trainingPlanId: 40,
        planName: 'BarBend 10-Week Powerbuilding Mesocycle',
        summary: '10-week powerbuilding mesocycle combining powerlifting and hypertrophy.',
        difficultyLevel: 'intermediate',
        splitType: 'powerbuilding_split',
        trainingFocus: ['powerbuilding_split'],
        durationWeeksMin: 10,
        cycleLengthWeeks: 10,
      );

      final mockStorage = MockLocalStorageService(
        userPrograms: [barBendProgram],
        trainingPlans: [barBendPlan],
      );

      await tester.pumpWidget(_buildTestApp(const FitnessPractices(), mockStorage));
      await tester.pumpAndSettle();

      // Verify no overflow exception was thrown
      expect(tester.takeException(), isNull);

      // Verify plan name, focus/duration subtitle, and Show Details button are rendered
      expect(find.text('BarBend 10-Week Powerbuilding Mesocycle'), findsOneWidget);
      expect(find.textContaining('Powerbuilding split • 10 weeks'), findsOneWidget);
      expect(find.widgetWithText(ElevatedButton, 'Show Details'), findsOneWidget);
    });

    testWidgets('FitnessDashboard omits difficulty chip and modal sections when fields are empty', (tester) async {
      final emptyProgram = UserFitnessProgram(
        id: 101,
        fitnessProgramId: 101,
        title: 'Minimal Program',
        difficultyLevel: '',
        executionStatus: 'Draft',
      );

      final mockStorage = MockLocalStorageService(
        userPrograms: [emptyProgram],
        trainingPlans: [],
        workouts: [],
      );

      await tester.pumpWidget(_buildTestApp(const FitnessDashboard(), mockStorage));
      await tester.pumpAndSettle();

      expect(find.text('Minimal Program'), findsOneWidget);
      // Level chip omitted because level is empty
      expect(find.byType(Chip), findsNothing);

      // Tap on program card to open modal
      await tester.tap(find.text('Minimal Program'));
      await tester.pumpAndSettle();

      // Training plans and workouts headers should be omitted
      expect(find.text('Training Plans'), findsNothing);
      expect(find.text('No training plans available'), findsNothing);
      expect(find.text('Workouts'), findsNothing);
      expect(find.text('No workouts available'), findsNothing);
    });

    testWidgets('FitnessPractices omits Training Plans and Tracking Modules sections when empty', (tester) async {
      final emptyProgram = UserFitnessProgram(
        id: 102,
        fitnessProgramId: 102,
        title: 'Empty Program',
      );

      final mockStorage = MockLocalStorageService(
        userPrograms: [emptyProgram],
        trainingPlans: [],
        workouts: [],
      );

      await tester.pumpWidget(_buildTestApp(const FitnessPractices(), mockStorage));
      await tester.pumpAndSettle();

      expect(find.text('Empty Program'), findsOneWidget);
      // When training plans is empty, subtitle and placeholder are omitted
      expect(find.text('Training Plans'), findsNothing);
      expect(find.text('No training plans available'), findsNothing);
      // When tracking modules is empty, subtitle and placeholder are omitted
      expect(find.text('Tracking Modules'), findsNothing);
      expect(find.text('No tracking modules available'), findsNothing);
    });
  });
}
