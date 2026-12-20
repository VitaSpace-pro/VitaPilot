import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/catalog_tracking_module.dart';
import 'package:life_system/domain/models/discovery_profile.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/screens/purchase_fitness_programs_screen.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

class MockTestLocalStorageService extends LocalStorageService {
  DiscoveryProfile _savedProfile = const DiscoveryProfile();

  @override
  List<UserFitnessProgram> getMyUserPrograms() => [];

  @override
  String? getContentLanguage() => 'en';

  @override
  bool getPromotionsEnabled() => true;

  @override
  DiscoveryProfile getDiscoveryProfile() => _savedProfile;

  @override
  Future<void> saveDiscoveryProfile(DiscoveryProfile profile) async {
    _savedProfile = profile;
  }
}

class _FakeScreenSyncRepo extends SupabaseSyncRepository {
  _FakeScreenSyncRepo()
      : super(
          SupabaseClient(
            'https://example.supabase.co',
            'anon-key',
            authOptions: const AuthClientOptions(autoRefreshToken: false),
          ),
        );

  DiscoveryProfile? lastProfile;
  List<CatalogFitnessProgram> programs = const [];
  List<UserTrainingPlan> plans = const [];
  List<UserWorkout> workouts = const [];

  @override
  Future<List<CatalogFitnessProgram>> filterFitnessPrograms(
    DiscoveryProfile profile, {
    int limit = 20,
    int offset = 0,
  }) async {
    lastProfile = profile;
    return programs;
  }

  @override
  Future<List<UserTrainingPlan>> filterTrainingPlans(
    DiscoveryProfile profile, {
    int limit = 20,
    int offset = 0,
  }) async {
    lastProfile = profile;
    return plans;
  }

  @override
  Future<List<UserWorkout>> filterWorkouts(
    DiscoveryProfile profile, {
    int? maxMinutes,
    bool freeOnly = true,
    int limit = 20,
    int offset = 0,
  }) async {
    lastProfile = profile;
    return workouts;
  }

  @override
  Future<List<CatalogTrackingModule>> fetchCatalogTrackingModules(String lang) async {
    return const [];
  }
}

void main() {
  testWidgets('PurchaseFitnessProgramsScreen renders 4 tabs including Workouts',
      (WidgetTester tester) async {
    final storage = MockTestLocalStorageService();
    final repo = FitnessRepository(storage);
    final vm = FitnessViewModel(repo, storage);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider<FitnessViewModel>.value(value: vm),
        ],
        child: const MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: Locale('en'),
          home: PurchaseFitnessProgramsScreen(),
        ),
      ),
    );

    await tester.pump();

    final tabFinder = find.byType(Tab);
    expect(tabFinder, findsNWidgets(4));

    expect(find.text('Programs'), findsOneWidget);
    expect(find.text('Training Plans'), findsOneWidget);
    expect(find.text('Workouts'), findsOneWidget);
    expect(find.text('Tracking Modules'), findsOneWidget);

    expect(find.byIcon(Icons.fitness_center), findsOneWidget);
    expect(find.byIcon(Icons.assignment), findsOneWidget);
    expect(find.byIcon(Icons.timer), findsOneWidget);
    expect(find.byIcon(Icons.track_changes), findsOneWidget);

    await tester.tap(find.text('Training Plans'));
    await tester.pump();
    expect(find.text('Training Plans'), findsOneWidget);

    await tester.tap(find.text('Workouts'));
    await tester.pump();
    expect(find.text('Workouts'), findsOneWidget);
  });

  testWidgets('Filter Sheet applies bodyweight-only & PAR-Q filters and shows physician warning',
      (WidgetTester tester) async {
    final storage = MockTestLocalStorageService();
    final fitnessRepo = FitnessRepository(storage);
    final fitnessVm = FitnessViewModel(fitnessRepo, storage);
    final syncRepo = _FakeScreenSyncRepo()
      ..programs = const [
        CatalogFitnessProgram(
          fitnessProgramId: 1,
          programName: 'Gentle Mobility',
          summary: 'Joint-friendly mobility program',
          difficultyLevel: 'beginner',
          isLowImpact: true,
          healthScreeningVerified: true,
        ),
      ]
      ..plans = const [
        UserTrainingPlan(
          trainingPlanId: 10,
          planName: 'Home Core Plan',
          summary: 'Bodyweight core plan',
          difficultyLevel: 'beginner',
          splitType: 'full_body',
          isLowImpact: true,
          healthScreeningVerified: true,
        ),
      ]
      ..workouts = const [
        UserWorkout(
          workoutId: 100,
          workoutName: 'Morning Stretch Sample',
          difficultyLevel: 'beginner',
          estimatedDurationMinutes: 20,
          isFreeSample: true,
          isLowImpact: true,
          healthScreeningVerified: true,
        ),
      ];

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalStorageService>.value(value: storage),
          ChangeNotifierProvider<FitnessRepository>.value(value: fitnessRepo),
          ChangeNotifierProvider<FitnessViewModel>.value(value: fitnessVm),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: PurchaseFitnessProgramsScreen(syncRepository: syncRepo),
        ),
      ),
    );

    await tester.pumpAndSettle();

    // Renders filtered program card with conditional Low Impact chip
    expect(find.text('Gentle Mobility'), findsOneWidget);
    expect(find.text('Low Impact'), findsOneWidget);

    // Open Discovery Filter Sheet
    await tester.tap(find.byKey(const Key('open_discovery_filters_button')));
    await tester.pumpAndSettle();

    // Scroll to Bodyweight only chip and select it
    final sheetScrollable = find.descendant(
      of: find.byKey(const Key('discovery_filter_sheet_list')),
      matching: find.byType(Scrollable),
    ).first;
    final bwChip = find.byKey(const Key('equipment_bodyweight_only_chip'));
    await tester.scrollUntilVisible(bwChip, 200, scrollable: sheetScrollable);
    await tester.ensureVisible(bwChip);
    await tester.pumpAndSettle();
    await tester.tap(bwChip);
    await tester.pumpAndSettle();

    // Scroll down to PAR-Q Q1 switch and toggle it ON
    final parqSwitch = find.byKey(const Key('parq_switch_heart_condition'));
    await tester.scrollUntilVisible(
      parqSwitch,
      300,
      scrollable: sheetScrollable,
    );
    await tester.ensureVisible(parqSwitch);
    await tester.pumpAndSettle();
    await tester.tap(parqSwitch);
    await tester.pumpAndSettle();

    // Physician clearance warning appears when Q1 is ON
    expect(find.byKey(const Key('parq_physician_clearance_warning')), findsOneWidget);

    // Apply filters
    await tester.tap(find.byKey(const Key('apply_discovery_filters_button')));
    await tester.pumpAndSettle();

    // Verify RPC received bodyweight-only ([]) and PAR-Q exclusion
    expect(syncRepo.lastProfile?.equipment, isNotNull);
    expect(syncRepo.lastProfile?.equipment, isEmpty);
    expect(syncRepo.lastProfile?.parqYes, contains('heart_condition'));

    // Verify shared filters also apply when switching to Workouts tab
    await tester.tap(find.text('Workouts'));
    await tester.pumpAndSettle();
    expect(find.text('Morning Stretch Sample'), findsOneWidget);
    expect(find.text('Free Sample'), findsOneWidget);
  });

  testWidgets('Empty filtered results show safety hint and Clear Preference Filters action',
      (WidgetTester tester) async {
    final storage = MockTestLocalStorageService();
    await storage.saveDiscoveryProfile(
      const DiscoveryProfile(
        goals: ['Increasing strength'],
        injuries: ['knee'],
      ),
    );
    final fitnessRepo = FitnessRepository(storage);
    final fitnessVm = FitnessViewModel(fitnessRepo, storage);
    final syncRepo = _FakeScreenSyncRepo(); // returns empty lists

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalStorageService>.value(value: storage),
          ChangeNotifierProvider<FitnessRepository>.value(value: fitnessRepo),
          ChangeNotifierProvider<FitnessViewModel>.value(value: fitnessVm),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: PurchaseFitnessProgramsScreen(syncRepository: syncRepo),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Clear Preference Filters'), findsOneWidget);
    expect(find.text('Adjust Filters'), findsOneWidget);

    // Tapping Clear Preference Filters clears goal but preserves knee injury exclusion
    await tester.tap(find.text('Clear Preference Filters'));
    await tester.pumpAndSettle();

    expect(syncRepo.lastProfile?.goals, isEmpty);
    expect(syncRepo.lastProfile?.injuries, ['knee']);
  });

  testWidgets('DiscoveryFilterSheet displays first 5 filters in exact requested order and names across tabs',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(800, 2400);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final storage = MockTestLocalStorageService();
    final fitnessRepo = FitnessRepository(storage);
    final fitnessVm = FitnessViewModel(fitnessRepo, storage);
    final syncRepo = _FakeScreenSyncRepo();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          Provider<LocalStorageService>.value(value: storage),
          ChangeNotifierProvider<FitnessRepository>.value(value: fitnessRepo),
          ChangeNotifierProvider<FitnessViewModel>.value(value: fitnessVm),
        ],
        child: MaterialApp(
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          locale: const Locale('en'),
          home: PurchaseFitnessProgramsScreen(syncRepository: syncRepo),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Switch to Workouts tab (Tab 3) to confirm even with workout extras, items 1-5 stay first
    await tester.tap(find.text('Workouts'));
    await tester.pumpAndSettle();

    // Free samples only filter chip must NOT appear in the Workouts filter bar
    expect(find.text('Free samples only'), findsNothing);

    await tester.tap(find.byKey(const Key('open_discovery_filters_button')));
    await tester.pumpAndSettle();

    // Free samples only toggle must NOT appear in the Filter Sheet either
    expect(find.text('Free samples only'), findsNothing);

    final goalsY = tester.getTopLeft(find.text('Your Goal')).dy;
    final modalitiesY = tester.getTopLeft(find.text('Training Modalities')).dy;
    final difficultyY = tester.getTopLeft(find.text('Difficulty Level')).dy;
    final environmentY = tester.getTopLeft(find.text('Training Environment')).dy;
    final equipmentY = tester.getTopLeft(find.text('Equipment Required')).dy;

    expect(goalsY, lessThan(modalitiesY));
    expect(modalitiesY, lessThan(difficultyY));
    expect(difficultyY, lessThan(environmentY));
    expect(environmentY, lessThan(equipmentY));

    // Training Modalities starts collapsed, expands on tap, filters by search, and updates selected count
    expect(find.byKey(const Key('search_modalities_field')), findsNothing);
    await tester.tap(find.byKey(const Key('filter_section_modalities')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('search_modalities_field')), findsOneWidget);

    await tester.enterText(find.byKey(const Key('search_modalities_field')), 'TRX');
    await tester.pumpAndSettle();
    expect(find.text('Suspension Training (TRX)'), findsOneWidget);
    expect(find.text('Walking'), findsNothing);

    await tester.tap(find.text('Suspension Training (TRX)'));
    await tester.pumpAndSettle();
    expect(find.text('Training Modalities (1)'), findsOneWidget);
  });
}
