import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/fitness_practices.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

class FakeLocalStorageForPracticesTest extends LocalStorageService {
  final List<UserFitnessProgram> userPrograms;
  final Map<String, List<UserTrainingPlan>> trainingPlans;
  final Map<String, List<UserProgramPhase>> phases;
  final Map<String, List<UserWorkout>> workouts;

  FakeLocalStorageForPracticesTest({
    required this.userPrograms,
    required this.trainingPlans,
    this.phases = const {},
    this.workouts = const {},
  });

  @override
  List<UserFitnessProgram> getMyUserPrograms() => userPrograms;

  @override
  Future<UserFitnessProgram?> getUserFitnessProgram(String programId) async {
    for (var p in userPrograms) {
      if (p.id.toString() == programId || p.fitnessProgramId.toString() == programId) {
        return p;
      }
    }
    return null;
  }

  @override
  Future<List<UserTrainingPlan>> getProgramTrainingPlans(String programId) async =>
      trainingPlans[programId] ?? const [];

  @override
  Future<List<UserProgramPhase>> getProgramPhases(String programId) async =>
      phases[programId] ?? const [];

  @override
  Future<List<UserWorkout>> getProgramWorkouts(String programId, [int? trainingPlanId]) async =>
      workouts[programId] ?? const [];

  @override
  List<Map<String, dynamic>> getUserTrackingModules() => [];
}

void main() {
  testWidgets('FitnessPractices renders downloaded program, training plan, and Show Details button', (tester) async {
    const userProgram = UserFitnessProgram(
      id: 3,
      fitnessProgramId: 3,
      title: '10-Week Powerbuilding',
      summary: 'A 10-week powerbuilding routine',
      difficultyLevel: 'intermediate',
      executionStatus: 'active',
      acquisitionType: 'purchased',
    );

    const trainingPlan = UserTrainingPlan(
      trainingPlanId: 301,
      planName: '10-Week Powerbuilding cycle',
      summary: 'Powerbuilding mesocycle',
      difficultyLevel: 'intermediate',
      splitType: 'powerbuilding_split',
      cycleLengthWeeks: 2,
      trainingFocus: ['strength', 'hypertrophy'],
      durationWeeksMin: 10,
    );

    final fakeStorage = FakeLocalStorageForPracticesTest(
      userPrograms: [userProgram],
      trainingPlans: {'3': [trainingPlan]},
    );

    final fitnessRepo = FitnessRepository(fakeStorage);
    final viewModel = FitnessViewModel(fitnessRepo, fakeStorage);

    await viewModel.loadActivePrograms();

    expect(viewModel.activePrograms.length, 1);
    expect(viewModel.getTrainingPlansFor(userProgram.id, userProgram.fitnessProgramId).length, 1);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: viewModel),
          Provider<LocalStorageService>.value(value: fakeStorage),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(
            body: FitnessPractices(),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify program title
    expect(find.text('10-Week Powerbuilding'), findsOneWidget);

    // Verify Training Plans header is rendered
    expect(find.text('Training Plans'), findsOneWidget);

    // Verify Training Plan name
    expect(find.text('10-Week Powerbuilding cycle'), findsOneWidget);

    // Verify training_focus and duration_weeks_min subtitle (and old split/cycle fields are hidden)
    expect(find.text('Strength, Hypertrophy • 10 weeks'), findsOneWidget);
    expect(find.textContaining('powerbuilding_split'), findsNothing);
    expect(find.textContaining('2 wks'), findsNothing);

    // Verify Show Details button
    expect(find.text('Show Details'), findsOneWidget);
  });

  testWidgets('FitnessPractices omits plan subtitle when trainingFocus and durationWeeksMin are empty/null', (tester) async {
    const userProgram = UserFitnessProgram(
      id: 4,
      fitnessProgramId: 4,
      title: 'Minimal Program',
      executionStatus: 'active',
    );

    const trainingPlan = UserTrainingPlan(
      trainingPlanId: 401,
      planName: 'Minimal Plan',
      summary: 'Summary',
      difficultyLevel: 'beginner',
      splitType: 'full_body',
      cycleLengthWeeks: 4,
    );

    final fakeStorage = FakeLocalStorageForPracticesTest(
      userPrograms: [userProgram],
      trainingPlans: {'4': [trainingPlan]},
    );

    final fitnessRepo = FitnessRepository(fakeStorage);
    final viewModel = FitnessViewModel(fitnessRepo, fakeStorage);
    await viewModel.loadActivePrograms();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: viewModel),
          Provider<LocalStorageService>.value(value: fakeStorage),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(body: FitnessPractices()),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Minimal Plan'), findsOneWidget);
    expect(find.textContaining('full_body'), findsNothing);
    expect(find.textContaining('4 wks'), findsNothing);
    expect(find.byIcon(Icons.fitness_center), findsNothing);
  });
}
