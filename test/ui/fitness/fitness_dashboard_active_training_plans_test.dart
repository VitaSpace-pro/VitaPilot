import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';
import 'package:life_system/ui/fitness/fitness_dashboard.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

class MockDashboardLocalStorageService extends LocalStorageService {
  final List<Map<String, dynamic>> fakeStandalonePlans;
  final List<Map<String, dynamic>> fakeSampleWorkouts;
  final List<UserFitnessProgram> fakePrograms;
  final List<UserWorkout> fakeProgramWorkouts;
  final List<Map<String, dynamic>> fakeMyTrainingPlans;
  final List<Map<String, dynamic>> fakeMyWorkouts;

  MockDashboardLocalStorageService({
    this.fakeStandalonePlans = const [],
    this.fakeSampleWorkouts = const [],
    this.fakePrograms = const [],
    this.fakeProgramWorkouts = const [],
    this.fakeMyTrainingPlans = const [],
    this.fakeMyWorkouts = const [],
  });

  @override
  List<UserFitnessProgram> getMyUserPrograms() => fakePrograms;

  @override
  Future<List<UserWorkout>> getProgramWorkouts(String programId, [int? trainingPlanId]) async => fakeProgramWorkouts;

  @override
  Future<List<UserTrainingPlan>> getProgramTrainingPlans(String programId) async => [];

  @override
  Future<List<UserProgramPhase>> getProgramPhases(String programId) async => [];

  @override
  Future<UserFitnessProgram?> getUserFitnessProgram(String programId) async => null;

  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => false;

  @override
  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) => [];

  @override
  List<Map<String, dynamic>> getAllStandaloneTrainingPlans() => fakeStandalonePlans;

  @override
  List<Map<String, dynamic>> getAllSampleWorkouts() => fakeSampleWorkouts;

  @override
  List<Map<String, dynamic>> getMyTrainingPlans() => fakeMyTrainingPlans;

  @override
  List<Map<String, dynamic>> getMyWorkouts() => fakeMyWorkouts;
}

void main() {
  testWidgets('FitnessDashboard omits Active Training Plans section when empty (Rule 21)',
      (WidgetTester tester) async {
    final storage = MockDashboardLocalStorageService(fakeStandalonePlans: []);
    final repo = FitnessRepository(storage);
    final vm = FitnessViewModel(repo, storage);
    final promoRepo = PromotionsRepository(storage);
    final promoVm = PromotionBannerViewModel(promoRepo, storage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(body: FitnessDashboard()),
        ),
      ),
    );

    await tester.pump();

    // Verify Active Training Plans section is NOT rendered
    expect(find.text('Active Training Plans'), findsNothing);
  });

  testWidgets('FitnessDashboard displays Active Training Plans with only title, summary, level',
      (WidgetTester tester) async {
    final fakePlans = [
      {
        'training_plan': {
          'training_plan_id': 42,
          'plan_name': 'Upper Body Hypertrophy',
          'summary': 'Dedicated 4-week upper body hypertrophy plan.',
          'difficulty_level': 'Intermediate',
          'split_type': 'Upper/Lower',
          'duration_weeks_max': 4,
          'price': 19.99,
        }
      }
    ];

    final storage = MockDashboardLocalStorageService(fakeStandalonePlans: fakePlans);
    final repo = FitnessRepository(storage);
    final vm = FitnessViewModel(repo, storage);
    final promoRepo = PromotionsRepository(storage);
    final promoVm = PromotionBannerViewModel(promoRepo, storage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(body: FitnessDashboard()),
        ),
      ),
    );

    await tester.pump();

    // Verify Active Training Plans subtitle appears
    expect(find.text('Active Training Plans'), findsOneWidget);

    // Verify ONLY title, summary, and difficulty_level appear
    expect(find.text('Upper Body Hypertrophy'), findsOneWidget);
    expect(find.text('Dedicated 4-week upper body hypertrophy plan.'), findsOneWidget);
    expect(find.text('Intermediate'), findsOneWidget);

    // Verify duration / price chips are NOT present on this dashboard card (per "only" requirement)
    expect(find.text('\$19.99'), findsNothing);
    expect(find.text('4 w'), findsNothing);
  });

  testWidgets('FitnessDashboard omits Active Workouts section when empty (Rule 21)',
      (WidgetTester tester) async {
    final storage = MockDashboardLocalStorageService(fakeSampleWorkouts: []);
    final repo = FitnessRepository(storage);
    final vm = FitnessViewModel(repo, storage);
    final promoRepo = PromotionsRepository(storage);
    final promoVm = PromotionBannerViewModel(promoRepo, storage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(body: FitnessDashboard()),
        ),
      ),
    );

    await tester.pump();

    // Verify Active Workouts section is NOT rendered
    expect(find.text('Active Workouts'), findsNothing);
  });

  testWidgets('FitnessDashboard displays Active Workouts with only name, summary, difficulty_level',
      (WidgetTester tester) async {
    final fakeWorkouts = [
      {
        'workout': {
          'workout_id': 99,
          'workout_name': 'Full Body Blast',
          'summary': 'High intensity full body session.',
          'difficulty_level': 'Advanced',
          'estimated_duration_minutes': 45,
          'price': 9.99,
          'is_free_sample': true,
        }
      }
    ];

    final storage = MockDashboardLocalStorageService(fakeSampleWorkouts: fakeWorkouts);
    final repo = FitnessRepository(storage);
    final vm = FitnessViewModel(repo, storage);
    final promoRepo = PromotionsRepository(storage);
    final promoVm = PromotionBannerViewModel(promoRepo, storage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(body: FitnessDashboard()),
        ),
      ),
    );

    await tester.pump();

    // Verify Active Workouts subtitle appears
    expect(find.text('Active Workouts'), findsOneWidget);

    // Verify ONLY name, summary, and difficulty_level appear
    expect(find.text('Full Body Blast'), findsOneWidget);
    expect(find.text('High intensity full body session.'), findsOneWidget);
    expect(find.text('Advanced'), findsOneWidget);

    // Verify duration / price / free sample chips are NOT present on this dashboard card (per "only" requirement)
    expect(find.text('\$9.99'), findsNothing);
    expect(find.text('45 min'), findsNothing);
    expect(find.text('Free Sample'), findsNothing);
  });

  testWidgets('FitnessDashboard displays ONLY sample workouts in Active Workouts, excluding program workouts',
      (WidgetTester tester) async {
    final activeProgram = const UserFitnessProgram(
      id: 1,
      fitnessProgramId: 101,
      title: 'Powerbuilding 10-Week',
      executionStatus: 'active',
    );

    final programWorkouts = [
      const UserWorkout(
        workoutId: 501,
        workoutName: 'Program Heavy Squat Day',
        summary: 'Squats from active program',
        difficultyLevel: 'intermediate',
      ),
      const UserWorkout(
        workoutId: 502,
        workoutName: 'Program Bench Press Day',
        summary: 'Bench from active program',
        difficultyLevel: 'intermediate',
      ),
    ];

    final sampleWorkouts = [
      {
        'workout': {
          'workout_id': 99,
          'workout_name': 'Downloaded Sample Blast',
          'summary': 'Exclusive sample workout.',
          'difficulty_level': 'Advanced',
          'is_free_sample': true,
        }
      }
    ];

    final storage = MockDashboardLocalStorageService(
      fakePrograms: [activeProgram],
      fakeProgramWorkouts: programWorkouts,
      fakeSampleWorkouts: sampleWorkouts,
    );
    final repo = FitnessRepository(storage);
    final vm = FitnessViewModel(repo, storage);
    final promoRepo = PromotionsRepository(storage);
    final promoVm = PromotionBannerViewModel(promoRepo, storage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
          ChangeNotifierProvider<PromotionBannerViewModel>.value(value: promoVm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: Scaffold(body: FitnessDashboard()),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Verify Active Workouts section is displayed
    expect(find.text('Active Workouts'), findsOneWidget);

    // Verify ONLY the standalone sample workout is rendered
    expect(find.text('Downloaded Sample Blast'), findsOneWidget);
    expect(find.text('Exclusive sample workout.'), findsOneWidget);

    // Verify program-enrolled workouts are strictly NOT rendered in Active Workouts
    expect(find.text('Program Heavy Squat Day'), findsNothing);
    expect(find.text('Program Bench Press Day'), findsNothing);
  });
}

