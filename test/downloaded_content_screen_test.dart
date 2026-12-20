import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/downloaded_content_screen.dart';
import 'package:life_system/ui/core/settings_screen.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';

class FakeLocalStorageService extends LocalStorageService {
  final List<Map<String, dynamic>> fakePrograms;
  final Map<String, Map<String, dynamic>> fakeContents;
  final List<Map<String, dynamic>> fakeTrainingPlans;
  final Map<int, Map<String, dynamic>> fakeTrainingPlanBundles;
  final List<Map<String, dynamic>> fakeWorkouts;
  final Map<int, Map<String, dynamic>> fakeWorkoutBundles;

  FakeLocalStorageService({
    List<Map<String, dynamic>>? fakePrograms,
    this.fakeContents = const {},
    List<Map<String, dynamic>>? fakeTrainingPlans,
    this.fakeTrainingPlanBundles = const {},
    List<Map<String, dynamic>>? fakeWorkouts,
    this.fakeWorkoutBundles = const {},
  })  : fakePrograms = fakePrograms ?? [],
        fakeTrainingPlans = fakeTrainingPlans ?? [],
        fakeWorkouts = fakeWorkouts ?? [];

  @override
  List<Map<String, dynamic>> getMyPrograms() => fakePrograms;

  @override
  Future<Map<String, dynamic>?> getProgramContent(String programId) async =>
      fakeContents[programId];

  @override
  List<Map<String, dynamic>> getMyTrainingPlans() => fakeTrainingPlans;

  @override
  Map<String, dynamic>? getStandaloneTrainingPlan(int planId) =>
      fakeTrainingPlanBundles[planId];

  @override
  List<Map<String, dynamic>> getAllStandaloneTrainingPlans() =>
      fakeTrainingPlanBundles.values.toList();

  @override
  List<Map<String, dynamic>> getMyWorkouts() => fakeWorkouts;

  @override
  Map<String, dynamic>? getSampleWorkout(int workoutId) =>
      fakeWorkoutBundles[workoutId];

  @override
  List<Map<String, dynamic>> getAllSampleWorkouts() =>
      fakeWorkoutBundles.values.toList();

  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => true;

  @override
  Future<void> updateProgramStatus(String programId, String executionStatus) async {
    final index = fakePrograms.indexWhere((p) => p['id'] == programId);
    if (index != -1) {
      fakePrograms[index]['execution_status'] = executionStatus;
    }
  }
}

void main() {
  testWidgets('SettingsScreen displays View Downloaded Programs option',
      (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageService();
    final fitnessRepository = FitnessRepository(fakeStorage);
    final settingsViewModel = SettingsViewModel(fitnessRepository, fakeStorage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<SettingsViewModel>.value(value: settingsViewModel),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: SettingsScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('View Downloaded Programs'), findsOneWidget);
    expect(find.byIcon(Icons.folder_special_outlined), findsOneWidget);
  });

  testWidgets('DownloadedContentScreen displays empty state when no programs downloaded',
      (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageService();

    await tester.pumpWidget(
      Provider<LocalStorageService>.value(
        value: fakeStorage,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: DownloadedContentScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('View Downloaded Programs'), findsOneWidget);
    expect(find.text('Downloaded Programs Summary'), findsOneWidget);
    expect(find.text('No downloaded programs found.'), findsOneWidget);
    expect(find.text('Program Content Details'), findsOneWidget);
    expect(find.text('No program content found.'), findsOneWidget);
  });

  testWidgets('DownloadedContentScreen renders downloaded programs with dimension and execution status',
      (WidgetTester tester) async {
    final fakeStorage = FakeLocalStorageService(
      fakePrograms: [
        {
          'id': 'test-prog-1',
          'dimension': 'fitness',
          'dimension_id': 2,
          'item_type': 'catalog_fitness_programs',
          'title': 'Test Full Body Plan',
          'execution_status': 'active',
        }
      ],
      fakeContents: {
        'test-prog-1': {
          'id': 'test-prog-1',
          'name': 'Test Full Body Plan',
          'exercises_count': 5,
        }
      },
    );

    await tester.pumpWidget(
      Provider<LocalStorageService>.value(
        value: fakeStorage,
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: DownloadedContentScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('ID: test-prog-1'), findsOneWidget);
    expect(find.byType(SelectableText), findsNWidgets(2));
    expect(find.textContaining('fitness_program_id'), findsOneWidget);
    expect(find.textContaining('dimension_id'), findsOneWidget);
    expect(find.textContaining('program_name'), findsOneWidget);
    expect(find.textContaining('summary'), findsOneWidget);
    expect(find.textContaining('training_modalities'), findsOneWidget);
    expect(find.textContaining('difficulty_level'), findsOneWidget);
    expect(find.textContaining('primary_goals'), findsOneWidget);
    expect(find.textContaining('execution_status'), findsOneWidget);
    expect(find.textContaining('acquisition_type'), findsOneWidget);
    expect(find.textContaining('start_date'), findsOneWidget);
    expect(find.textContaining('duration_weeks_min'), findsOneWidget);
    expect(find.textContaining('final_date'), findsOneWidget);
    expect(find.textContaining('active'), findsOneWidget);
    expect(find.textContaining('Test Full Body Plan'), findsAtLeastNWidgets(1));
    expect(find.textContaining('exercises_count'), findsOneWidget);
  });

  group('DownloadedContentScreen training plans and workouts', () {
    testWidgets(
      'should render training plan summary card first and content details card second',
      (WidgetTester tester) async {
        final fakeStorage = FakeLocalStorageService(
          fakeTrainingPlans: [
            {
              'id': 20,
              'training_plan_id': 20,
              'plan_name': 'Pilates Core Plan',
              'execution_status': 'active',
            },
          ],
          fakeTrainingPlanBundles: {
            20: {
              'training_plan': {
                'training_plan_id': 20,
                'plan_name': 'Pilates Core Plan',
              },
              'workouts': [
                {'workout_id': 101, 'workout_name': 'Core Day 1'},
              ],
            },
          },
        );

        await tester.pumpWidget(
          Provider<LocalStorageService>.value(
            value: fakeStorage,
            child: const MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: Locale('en'),
              home: DownloadedContentScreen(),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text('Downloaded Training Plan Summary'), findsOneWidget);
        expect(find.text('Training Plan Content Details'), findsOneWidget);
        expect(find.text('Downloaded Programs Summary'), findsOneWidget);
        expect(find.text('No downloaded programs found.'), findsOneWidget);
        expect(find.text('No program content found.'), findsOneWidget);
        expect(find.text('Downloaded Workout Summary'), findsOneWidget);
        expect(find.text('No downloaded workouts found.'), findsOneWidget);
        expect(find.text('No workout content found.'), findsOneWidget);
        expect(find.text('ID: 20'), findsOneWidget);
        expect(find.textContaining('Pilates Core Plan'), findsAtLeastNWidgets(1));
        expect(find.textContaining('Core Day 1'), findsOneWidget);

        final summaryY =
            tester.getTopLeft(find.text('Downloaded Training Plan Summary')).dy;
        final detailsY =
            tester.getTopLeft(find.text('Training Plan Content Details')).dy;
        expect(summaryY, lessThan(detailsY));
      },
    );

    testWidgets(
      'should render workout summary and details while ignoring non-fitness entries in my_programs_box',
      (WidgetTester tester) async {
        final fakeStorage = FakeLocalStorageService(
          fakePrograms: [
            {
              'id': 99,
              'dimension': 'mental',
              'item_type': 'catalog_improv_programs',
              'title': 'Non-Fitness Program',
            },
            {
              'id': 30,
              'dimension': 'fitness',
              'item_type': 'cat_fit_workouts',
              'title': 'Misclassified Workout In Programs Box',
            },
          ],
          fakeContents: {
            '99': {'name': 'Mental Content'},
            '30': {'name': 'Stale Content'},
          },
          fakeWorkouts: [
            {
              'id': 30,
              'workout_id': 30,
              'workout_name': 'Full Body Express',
              'execution_status': 'active',
            },
          ],
          fakeWorkoutBundles: {
            30: {
              'workout': {
                'workout_id': 30,
                'workout_name': 'Full Body Express',
                'estimated_duration_minutes': 35,
              },
              'exercises': [
                {'exercise_id': 40, 'exercise_name': 'Push Up'},
              ],
            },
          },
        );

        await tester.pumpWidget(
          Provider<LocalStorageService>.value(
            value: fakeStorage,
            child: const MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: Locale('en'),
              home: DownloadedContentScreen(),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text('Downloaded Programs Summary'), findsOneWidget);
        expect(find.text('No downloaded programs found.'), findsOneWidget);
        expect(find.text('No program content found.'), findsOneWidget);
        expect(find.textContaining('Non-Fitness Program'), findsNothing);
        expect(find.textContaining('Misclassified Workout In Programs Box'), findsNothing);
        expect(find.text('Downloaded Training Plan Summary'), findsOneWidget);
        expect(find.text('No downloaded training plans found.'), findsOneWidget);
        expect(find.text('No training plan content found.'), findsOneWidget);
        expect(find.text('Downloaded Workout Summary'), findsOneWidget);
        expect(find.text('Workout Content Details'), findsOneWidget);
        expect(find.text('ID: 30'), findsOneWidget);
        expect(find.textContaining('Full Body Express'), findsAtLeastNWidgets(1));
        expect(find.textContaining('"estimated_duration_minutes": 35'), findsAtLeastNWidgets(1));
        expect(find.textContaining('duration_weeks_min'), findsNothing);
        expect(find.textContaining('Push Up'), findsOneWidget);

        final summaryY =
            tester.getTopLeft(find.text('Downloaded Workout Summary')).dy;
        final detailsY =
            tester.getTopLeft(find.text('Workout Content Details')).dy;
        expect(summaryY, lessThan(detailsY));
      },
    );

    testWidgets(
      'should show empty cards when my_trainingplans_box and my_workouts_box are empty',
      (WidgetTester tester) async {
        final fakeStorage = FakeLocalStorageService(
          fakeTrainingPlanBundles: {
            21: {
              'training_plan': {
                'training_plan_id': 21,
                'plan_name': 'Standalone Plan From Store',
              },
              'workouts': [],
            },
          },
          fakeWorkoutBundles: {
            31: {
              'workout': {
                'workout_id': 31,
                'workout_name': 'Sample Workout From Store',
              },
              'exercises': [],
            },
          },
        );

        await tester.pumpWidget(
          Provider<LocalStorageService>.value(
            value: fakeStorage,
            child: const MaterialApp(
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLocalizations.supportedLocales,
              locale: Locale('en'),
              home: DownloadedContentScreen(),
            ),
          ),
        );

        await tester.pumpAndSettle();

        expect(find.text('No downloaded training plans found.'), findsOneWidget);
        expect(find.text('No training plan content found.'), findsOneWidget);
        expect(find.text('No downloaded workouts found.'), findsOneWidget);
        expect(find.text('No workout content found.'), findsOneWidget);
      },
    );
  });
}
