import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/promotions_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/viewmodels/promotion_banner_viewmodel.dart';
import 'package:life_system/ui/fitness/fitness_dashboard.dart';
import 'package:life_system/ui/fitness/fitness_practices.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

class _FakeStorage extends LocalStorageService {
  final List<UserFitnessProgram> programs;
  final List<Map<String, dynamic>> trainingPlans;
  final List<Map<String, dynamic>> workouts;

  _FakeStorage({
    this.programs = const [],
    this.trainingPlans = const [],
    this.workouts = const [],
  });

  @override
  List<UserFitnessProgram> getMyUserPrograms() => programs;

  @override
  List<Map<String, dynamic>> getMyPrograms() =>
      programs.map((p) => p.toJson()).toList();

  @override
  Future<UserFitnessProgram?> getUserFitnessProgram(String programId) async {
    for (final p in programs) {
      if (p.id.toString() == programId ||
          p.fitnessProgramId.toString() == programId) {
        return p;
      }
    }
    return null;
  }

  @override
  Future<List<UserProgramPhase>> getProgramPhases(String programId) async =>
      const [];

  @override
  Future<List<UserTrainingPlan>> getProgramTrainingPlans(
    String programId,
  ) async =>
      const [];

  @override
  Future<List<UserWorkout>> getProgramWorkouts(
    String programId, [
    int? trainingPlanId,
  ]) async =>
      const [];

  @override
  List<Map<String, dynamic>> getMyTrainingPlans() => trainingPlans;

  @override
  List<Map<String, dynamic>> getAllStandaloneTrainingPlans() => const [];

  @override
  List<Map<String, dynamic>> getMyWorkouts() => workouts;

  @override
  List<Map<String, dynamic>> getAllSampleWorkouts() => const [];

  @override
  List<Map<String, dynamic>> getRawFitnessPrograms() => const [];

  @override
  List<Map<String, dynamic>> getFitnessPrograms() => const [];

  @override
  List<Map<String, dynamic>> getUserTrackingModules() => const [];

  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => false;
}

void main() {
  group('Date format helpers & UserFitnessProgram defaults', () {
    test('should format start_date as YYYY-MM-DD and default execution_status to Draft', () {
      final raw = {
        'fitness_program_id': 7,
        'program_name': 'Draft Strength Program',
      };
      final program = UserFitnessProgram.fromRaw(
        raw,
        startDate: DateTime(2026, 4, 9, 15, 30, 45),
      );

      expect(program.executionStatus, 'Draft');
      expect(program.toJson()['start_date'], '2026-04-09');
      expect(program.toSummaryJson()['start_date'], '2026-04-09');
      expect(normalizeDateYmd('2026-12-04T16:50:05.123456'), '2026-12-04');
      expect(formatDateYmd(DateTime(2026, 1, 5)), '2026-01-05');
    });

    test('should build exact 14 fields in exact order for my_fit_programs_box, my_trainingplans_box, and my_workouts_box', () {
      expect(LocalStorageService.myFitProgramsBoxName, 'my_fit_programs_box');

      final fitProgram = UserFitnessProgram.fromRaw(
        {
          'fitness_program_id': 7,
          'program_name': 'Strength Foundations',
          'summary': 'Program summary',
          'training_modalities': ['Strength'],
          'difficulty_level': 'beginner',
          'primary_goals': ['Increasing strength'],
          'duration_weeks_min': 8,
        },
        startDate: DateTime(2026, 12, 4),
      );
      final programRecord = LocalStorageService.buildFitProgramBoxRecord(fitProgram);
      expect(programRecord.keys.toList(), [
        'id',
        'fitness_program_id',
        'dimension',
        'dimension_id',
        'program_name',
        'summary',
        'training_modalities',
        'difficulty_level',
        'primary_goals',
        'execution_status',
        'acquisition_type',
        'start_date',
        'duration_weeks_min',
        'final_date',
      ]);
      expect(programRecord['execution_status'], 'Draft');
      expect(programRecord['start_date'], '2026-12-04');

      final planRecord = LocalStorageService.buildTrainingPlanBoxRecord({
        'training_plan_id': 20,
        'plan_name': 'Core Plan',
        'summary': 'Plan summary',
        'training_modalities': ['Pilates'],
        'difficulty_level': 'intermediate',
        'primary_goals': ['Core strength'],
        'execution_status': 'Draft',
        'acquisition_type': 'purchased',
        'start_date': '2026-12-04',
        'duration_weeks_min': 4,
        'warm_up_protocol': 'Should be omitted',
      });
      expect(planRecord.keys.toList(), [
        'id',
        'training_plan_id',
        'dimension',
        'dimension_id',
        'plan_name',
        'summary',
        'training_modalities',
        'difficulty_level',
        'primary_goals',
        'execution_status',
        'acquisition_type',
        'start_date',
        'duration_weeks_min',
        'final_date',
      ]);

      final workoutRecord = LocalStorageService.buildWorkoutBoxRecord({
        'workout_id': 30,
        'workout_name': 'Express HIIT',
        'summary': 'Workout summary',
        'training_modalities': ['HIIT'],
        'difficulty_level': 'beginner',
        'primary_goals': ['Fat loss'],
        'execution_status': 'Draft',
        'acquisition_type': 'sample',
        'start_date': '2026-12-04',
        'estimated_duration_minutes': 25,
        'calories_burned_stated_min': 200,
      });
      expect(workoutRecord.keys.toList(), [
        'id',
        'workout_id',
        'dimension',
        'dimension_id',
        'workout_name',
        'summary',
        'training_modalities',
        'difficulty_level',
        'primary_goals',
        'execution_status',
        'acquisition_type',
        'start_date',
        'estimated_duration_minutes',
        'final_date',
      ]);
      expect(workoutRecord['difficulty_level'], 'beginner');
      expect(workoutRecord['estimated_duration_minutes'], 25);
    });
  });

  group('FitnessViewModel Draft and Active filtering', () {
    test('should include Draft and Active programs, training plans, and workouts and exclude other statuses', () async {
      final storage = _FakeStorage(
        programs: [
          UserFitnessProgram(
            id: 1,
            fitnessProgramId: 1,
            title: 'Draft Program',
            executionStatus: 'Draft',
          ),
          UserFitnessProgram(
            id: 2,
            fitnessProgramId: 2,
            title: 'Active Program',
            executionStatus: 'Active',
          ),
          UserFitnessProgram(
            id: 3,
            fitnessProgramId: 3,
            title: 'Paused Program',
            executionStatus: 'paused',
          ),
        ],
        trainingPlans: [
          {
            'training_plan_id': 10,
            'plan_name': 'Draft Plan',
            'summary': 'Plan summary',
            'difficulty_level': 'beginner',
            'split_type': 'full_body',
            'execution_status': 'Draft',
            'start_date': '2026-12-04',
          },
          {
            'training_plan_id': 11,
            'plan_name': 'Active Plan',
            'summary': 'Plan summary',
            'difficulty_level': 'intermediate',
            'split_type': 'upper_lower',
            'execution_status': 'Active',
            'start_date': '2026-12-04',
          },
          {
            'training_plan_id': 12,
            'plan_name': 'Completed Plan',
            'summary': 'Done',
            'difficulty_level': 'advanced',
            'split_type': 'ppl',
            'execution_status': 'completed',
          },
        ],
        workouts: [
          {
            'workout_id': 20,
            'workout_name': 'Draft Workout',
            'difficulty_level': 'beginner',
            'execution_status': 'Draft',
            'start_date': '2026-12-04',
          },
          {
            'workout_id': 21,
            'workout_name': 'Active Workout',
            'difficulty_level': 'intermediate',
            'execution_status': 'Active',
            'start_date': '2026-12-04',
          },
          {
            'workout_id': 22,
            'workout_name': 'Archived Workout',
            'difficulty_level': 'advanced',
            'execution_status': 'archived',
          },
        ],
      );

      final repo = FitnessRepository(storage);
      final vm = FitnessViewModel(repo, storage);
      await vm.loadActivePrograms();

      expect(
        vm.activePrograms.map((p) => p.name).toList(),
        ['Draft Program', 'Active Program'],
      );
      expect(
        vm.standaloneTrainingPlans.map((p) => p.planName).toList(),
        ['Draft Plan', 'Active Plan'],
      );
      expect(
        vm.sampleWorkouts.map((w) => w.name).toList(),
        ['Draft Workout', 'Active Workout'],
      );
    });
  });

  group('FitnessDashboard & FitnessPractices Draft/Active rendering', () {
    testWidgets(
      'FitnessDashboard should show Draft and Active programs, training plans, and workouts',
      (tester) async {
        final storage = _FakeStorage(
          programs: [
            UserFitnessProgram(
              id: 1,
              fitnessProgramId: 1,
              title: 'Draft Program',
              executionStatus: 'Draft',
            ),
            UserFitnessProgram(
              id: 2,
              fitnessProgramId: 2,
              title: 'Active Program',
              executionStatus: 'Active',
            ),
            UserFitnessProgram(
              id: 3,
              fitnessProgramId: 3,
              title: 'Finished Program',
              executionStatus: 'finished',
            ),
          ],
          trainingPlans: [
            {
              'training_plan_id': 10,
              'plan_name': 'Draft Plan',
              'summary': 'Draft plan summary',
              'difficulty_level': 'beginner',
              'split_type': 'full_body',
              'execution_status': 'Draft',
            },
            {
              'training_plan_id': 11,
              'plan_name': 'Paused Plan',
              'summary': 'Paused',
              'difficulty_level': 'beginner',
              'split_type': 'full_body',
              'execution_status': 'paused',
            },
          ],
          workouts: [
            {
              'workout_id': 20,
              'workout_name': 'Draft Workout',
              'summary': 'Draft workout summary',
              'difficulty_level': 'beginner',
              'execution_status': 'Draft',
            },
            {
              'workout_id': 21,
              'workout_name': 'Completed Workout',
              'summary': 'Done',
              'difficulty_level': 'beginner',
              'execution_status': 'completed',
            },
          ],
        );

        final repo = FitnessRepository(storage);
        final promosRepo = PromotionsRepository(storage);
        final vm = FitnessViewModel(repo, storage);
        await vm.loadActivePrograms();

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<LocalStorageService>.value(value: storage),
              ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
              ChangeNotifierProvider<PromotionBannerViewModel>(
                create: (_) => PromotionBannerViewModel(promosRepo, storage),
              ),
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

        expect(find.text('Draft Program'), findsOneWidget);
        expect(find.text('Active Program'), findsOneWidget);
        expect(find.text('Finished Program'), findsNothing);
        expect(find.text('Draft Plan'), findsOneWidget);
        expect(find.text('Paused Plan'), findsNothing);
        expect(find.text('Draft Workout'), findsOneWidget);
        expect(find.text('Completed Workout'), findsNothing);
      },
    );

    testWidgets(
      'FitnessPractices should show Draft and Active fitness programs only (no standalone plans or workouts)',
      (tester) async {
        final storage = _FakeStorage(
          programs: [
            UserFitnessProgram(
              id: 1,
              fitnessProgramId: 1,
              title: 'Draft Program',
              executionStatus: 'Draft',
            ),
            UserFitnessProgram(
              id: 2,
              fitnessProgramId: 2,
              title: 'Active Program',
              executionStatus: 'Active',
            ),
            UserFitnessProgram(
              id: 3,
              fitnessProgramId: 3,
              title: 'Paused Program',
              executionStatus: 'paused',
            ),
          ],
          trainingPlans: [
            {
              'training_plan_id': 10,
              'plan_name': 'Standalone Draft Plan',
              'summary': 'Summary',
              'difficulty_level': 'beginner',
              'split_type': 'full_body',
              'execution_status': 'Draft',
            },
          ],
          workouts: [
            {
              'workout_id': 20,
              'workout_name': 'Standalone Draft Workout',
              'summary': 'Summary',
              'difficulty_level': 'beginner',
              'execution_status': 'Draft',
            },
          ],
        );

        final repo = FitnessRepository(storage);
        final vm = FitnessViewModel(repo, storage);
        await vm.loadActivePrograms();

        await tester.pumpWidget(
          MultiProvider(
            providers: [
              Provider<LocalStorageService>.value(value: storage),
              ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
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

        expect(find.text('Draft Program'), findsOneWidget);
        expect(find.text('Active Program'), findsOneWidget);
        expect(find.text('Paused Program'), findsNothing);
        expect(find.text('Standalone Draft Plan'), findsNothing);
        expect(find.text('Standalone Draft Workout'), findsNothing);
      },
    );
  });
}
