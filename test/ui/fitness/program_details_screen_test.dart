import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/program_details_payload.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/screens/program_details_screen.dart';
import 'package:life_system/ui/fitness/screens/workout_preparation_details.dart';

class _FakeLocalStorageService extends LocalStorageService {
  final List<UserTrainingPlan> plans;
  final List<UserWorkout> workouts;

  _FakeLocalStorageService({
    this.plans = const [],
    this.workouts = const [],
  });

  @override
  String getUserUnit() => 'kg';

  @override
  double getPlateIncrementKg() => 2.5;

  @override
  Future<List<UserTrainingPlan>> getProgramTrainingPlans(String programId) async =>
      plans;

  @override
  Future<List<UserWorkout>> getProgramWorkouts(
    String programId, [
    int? trainingPlanId,
  ]) async =>
      workouts;

  @override
  Future<List<UserWorkoutExercise>> getWorkoutExercises(
    String programId,
    int workoutId,
  ) async =>
      const [];

  @override
  Future<Map<int, UserExercise>> getProgramExercisesMap(String programId) async =>
      const {};

  @override
  Future<List<UserExerciseSet>> getExerciseSets(
    String programId,
    int workoutExerciseId, {
    int? weekNumber,
    int? stage,
  }) async =>
      const [];

  @override
  Map<String, dynamic>? getLatestExerciseMax(int exerciseId, String metric) =>
      null;
}

void main() {
  ProgramDetailsPayload buildSamplePayload() {
    final program = UserFitnessProgram(
      id: 1,
      fitnessProgramId: 10,
      title: 'Strength Builder',
      summary: 'A 12-week progressive powerbuilding program.',
      difficultyLevel: 'intermediate',
      durationWeeksMin: 12,
      startDate: DateTime.now(),
    );

    final phases = [
      const UserProgramPhase(
        programPhaseId: 1,
        fitnessProgramId: 10,
        trainingPlanId: 100,
        phaseOrder: 1,
        phaseName: 'Phase 1: Hypertrophy Base',
        durationWeeksMin: 4,
        phaseStartDayOffset: 0,
        phaseFocus: 'Build work capacity',
        entryCriteria: 'Complete baseline assessment',
        exitCriteria: 'Hit all target reps',
      ),
      const UserProgramPhase(
        programPhaseId: 2,
        fitnessProgramId: 10,
        trainingPlanId: 100,
        phaseOrder: 2,
        phaseName: 'Phase 2: Max Strength',
        durationWeeksMin: 4,
        phaseStartDayOffset: 28,
        phaseFocus: 'Peak neural drive',
        entryCriteria: 'Finish Phase 1',
        exitCriteria: 'Test new 1RM',
      ),
    ];

    final plan = const UserTrainingPlan(
      trainingPlanId: 100,
      planName: 'Upper / Lower Split',
      summary: '4-day upper/lower strength progression',
      difficultyLevel: 'intermediate',
      splitType: 'Upper/Lower',
      strengthDaysPerWeekMin: 4,
      sessionDurationMinMinutes: 45,
      sessionDurationMaxMinutes: 60,
      intensityMethod: 'RPE',
      schedulePattern: 'Mon/Tue/Thu/Fri',
    );

    final workouts = [
      const UserWorkout(
        workoutId: 501,
        fitnessProgramId: 10,
        trainingPlanId: 100,
        weekNumber: 1,
        workoutName: 'Upper Body A',
        workoutType: 'Strength',
        estimatedDurationMinutes: 50,
      ),
      const UserWorkout(
        workoutId: 502,
        fitnessProgramId: 10,
        trainingPlanId: 100,
        weekNumber: 2,
        workoutName: 'Week 2 Workout',
        workoutType: 'Strength',
        estimatedDurationMinutes: 45,
      ),
    ];

    return ProgramDetailsPayload(
      program: program,
      phases: phases,
      trainingPlans: [plan],
      workouts: workouts,
      initialPlan: plan,
    );
  }

  testWidgets(
    'ProgramDetailsScreen renders full program view and opens WorkoutPreparationDetails on Details tap',
    (tester) async {
      final payload = buildSamplePayload();
      final storage = _FakeLocalStorageService(
        plans: payload.trainingPlans,
        workouts: payload.workouts,
      );

      final router = GoRouter(
        initialLocation: '/exercise_execution',
        routes: [
          GoRoute(
            path: '/exercise_execution',
            builder: (context, state) {
              final extra = state.extra ?? payload;
              if (extra is ProgramDetailsPayload || extra is UserTrainingPlan) {
                return ProgramDetailsScreen(payload: extra);
              }
              return WorkoutPreparationDetails(payload: extra);
            },
          ),
        ],
      );

      await tester.pumpWidget(
        Provider<LocalStorageService>.value(
          value: storage,
          child: MaterialApp.router(
            routerConfig: router,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: const Locale('en'),
          ),
        ),
      );
      await tester.pumpAndSettle();

      // 1. Program header: title only in AppBar (not duplicated in card), summary + badge + progress
      expect(find.byType(ProgramDetailsScreen), findsOneWidget);
      expect(find.text('Strength Builder'), findsOneWidget);
      expect(find.text('Program Summary:'), findsOneWidget);
      expect(
        find.text('A 12-week progressive powerbuilding program.'),
        findsOneWidget,
      );
      expect(find.text('INTERMEDIATE'), findsOneWidget);
      expect(find.byType(LinearProgressIndicator), findsOneWidget);

      // 2. Phases & phase detail card
      expect(find.text('Phase 1 of 2 Active'), findsOneWidget);
      expect(find.text('Hypertrophy Base'), findsOneWidget);
      expect(find.textContaining('Build work capacity'), findsOneWidget);
      expect(find.textContaining('Complete baseline assessment'), findsOneWidget);

      // Tapping Phase 2 updates the header status to Locked and updates the detail card
      await tester.tap(find.text('Max Strength'));
      await tester.pumpAndSettle();
      expect(find.text('Phase 2 of 2 Locked'), findsOneWidget);
      expect(find.textContaining('Peak neural drive'), findsOneWidget);

      // 3. Active Training Plan card
      expect(find.textContaining('Upper / Lower Split'), findsOneWidget);
      expect(find.text('RPE'), findsOneWidget);
      expect(find.textContaining('Upper/Lower'), findsOneWidget);

      // 4. Current week workouts (Week 1 shown, Week 2 filtered out)
      expect(find.text('Upper Body A'), findsOneWidget);
      expect(find.text('Strength • 50 min'), findsOneWidget);
      expect(find.text('Week 2 Workout'), findsNothing);

      // 5. Tapping Details opens WorkoutPreparationDetails
      await tester.ensureVisible(find.text('Details'));
      await tester.tap(find.text('Details'));
      await tester.pumpAndSettle();

      expect(find.byType(WorkoutPreparationDetails), findsOneWidget);
      expect(find.text('Upper Body A'), findsOneWidget);
    },
  );
}
