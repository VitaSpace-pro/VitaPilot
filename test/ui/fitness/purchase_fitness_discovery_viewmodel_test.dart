import 'dart:io';
import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/data/constants/supabase_fitness_tables.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/constants/discovery_filter_vocabularies.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/catalog_tracking_module.dart';
import 'package:life_system/domain/models/discovery_profile.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/fitness/viewmodels/purchase_fitness_discovery_viewmodel.dart';
import 'package:life_system/ui/fitness/widgets/discovery_filter_l10n.dart';

class _FakeDiscoverySyncRepository extends SupabaseSyncRepository {
  _FakeDiscoverySyncRepository()
      : super(
          SupabaseClient(
            'https://example.supabase.co',
            'anon-key',
            authOptions: const AuthClientOptions(autoRefreshToken: false),
          ),
        );

  DiscoveryProfile? lastProgramsProfile;
  int? lastProgramsOffset;
  DiscoveryProfile? lastPlansProfile;
  DiscoveryProfile? lastWorkoutsProfile;
  int? lastWorkoutsMaxMinutes;
  bool? lastWorkoutsFreeOnly;

  bool throwOnPrograms = false;
  List<CatalogFitnessProgram> programsResponse = const [];
  List<UserTrainingPlan> plansResponse = const [];
  List<UserWorkout> workoutsResponse = const [];
  List<CatalogTrackingModule> modulesResponse = const [];

  @override
  Future<List<CatalogFitnessProgram>> filterFitnessPrograms(
    DiscoveryProfile profile, {
    int limit = 20,
    int offset = 0,
  }) async {
    lastProgramsProfile = profile;
    lastProgramsOffset = offset;
    if (throwOnPrograms) throw Exception('Network error');
    return programsResponse;
  }

  @override
  Future<List<UserTrainingPlan>> filterTrainingPlans(
    DiscoveryProfile profile, {
    int limit = 20,
    int offset = 0,
  }) async {
    lastPlansProfile = profile;
    return plansResponse;
  }

  @override
  Future<List<UserWorkout>> filterWorkouts(
    DiscoveryProfile profile, {
    int? maxMinutes,
    bool freeOnly = true,
    int limit = 20,
    int offset = 0,
  }) async {
    lastWorkoutsProfile = profile;
    lastWorkoutsMaxMinutes = maxMinutes;
    lastWorkoutsFreeOnly = freeOnly;
    return workoutsResponse;
  }

  @override
  Future<List<CatalogTrackingModule>> fetchCatalogTrackingModules(String lang) async {
    return modulesResponse;
  }
}

void main() {
  group('SupabaseFitnessTables v6.1 RPC names', () {
    test('uses renamed RPC procedure names', () {
      expect(SupabaseFitnessTables.rpcFilterFitPrograms, 'rpc_filter_fit_programs');
      expect(SupabaseFitnessTables.rpcFilterFitPlans, 'rpc_filter_fit_plans');
      expect(SupabaseFitnessTables.rpcFilterWorkouts, 'rpc_filter_workouts');
    });
  });

  group('PurchaseFitnessDiscoveryViewModel & Hive persistence', () {
    late Directory tempDir;
    late LocalStorageService storage;
    late _FakeDiscoverySyncRepository fakeRepo;

    setUp(() async {
      tempDir = Directory.systemTemp.createTempSync('hive_discovery_vm_test_');
      storage = LocalStorageService();
      await storage.init(tempDir.path);
      fakeRepo = _FakeDiscoverySyncRepository();
    });

    tearDown(() {
      try {
        tempDir.deleteSync(recursive: true);
      } catch (_) {}
    });

    test('persists DiscoveryProfile in Hive and restores across instances', () async {
      final vm = PurchaseFitnessDiscoveryViewModel(
        localStorage: storage,
        syncRepository: fakeRepo,
      );

      const profile = DiscoveryProfile(
        goals: ['Gaining muscle mass'],
        modalities: ['Strength', 'Yoga'],
        levels: ['beginner'],
        environments: ['home'],
        equipment: [], // bodyweight only
        sex: 'female',
        age: 32,
        parqYes: ['bone_joint_problem'],
        conditions: ['osteoporosis'],
        injuries: ['knee'],
        pregnant: true,
        postpartum: false,
        lowImpactOnly: true,
      );

      await vm.applyFilters(
        profile,
        maxMinutes: 30,
        freeOnly: false,
        updateWorkoutExtras: true,
      );

      expect(fakeRepo.lastProgramsProfile, profile);
      expect(fakeRepo.lastPlansProfile, profile);
      expect(fakeRepo.lastWorkoutsProfile, profile);
      expect(fakeRepo.lastWorkoutsMaxMinutes, 30);
      expect(fakeRepo.lastWorkoutsFreeOnly, isTrue);

      // Reload from Hive in a fresh ViewModel instance
      final restoredVm = PurchaseFitnessDiscoveryViewModel(
        localStorage: storage,
        syncRepository: fakeRepo,
      );
      expect(restoredVm.profile, profile);
      expect(restoredVm.profile.equipment, isNotNull);
      expect(restoredVm.profile.equipment, isEmpty);
      expect(restoredVm.hasSafetyFilters, isTrue);
      expect(restoredVm.hasPreferenceFilters, isTrue);
    });

    test('clearPreferenceFilters clears preferences while keeping safety exclusions', () async {
      final vm = PurchaseFitnessDiscoveryViewModel(
        localStorage: storage,
        syncRepository: fakeRepo,
      );

      await vm.applyFilters(
        const DiscoveryProfile(
          goals: ['Fat loss'],
          modalities: ['HIIT'],
          levels: ['advanced'],
          environments: ['gym'],
          equipment: ['barbell'],
          sex: 'male',
          age: 40,
          parqYes: ['heart_condition'],
          conditions: ['uncontrolled_hypertension'],
          injuries: ['lumbar_spine'],
          pregnant: false,
          postpartum: false,
          lowImpactOnly: true,
        ),
        maxMinutes: 45,
        freeOnly: true,
        updateWorkoutExtras: true,
      );

      await vm.clearPreferenceFilters();

      expect(vm.profile.goals, isEmpty);
      expect(vm.profile.modalities, isEmpty);
      expect(vm.profile.levels, isEmpty);
      expect(vm.profile.environments, isEmpty);
      expect(vm.profile.equipment, isNull);
      expect(vm.profile.sex, isNull);
      expect(vm.profile.age, isNull);
      expect(vm.maxWorkoutMinutes, isNull);

      // Safety exclusions MUST remain intact
      expect(vm.profile.parqYes, ['heart_condition']);
      expect(vm.profile.conditions, ['uncontrolled_hypertension']);
      expect(vm.profile.injuries, ['lumbar_spine']);
      expect(vm.profile.lowImpactOnly, isTrue);
      expect(vm.hasSafetyFilters, isTrue);
    });

    test('pagination appends next page and errors keep list empty without fallback leak', () async {
      fakeRepo.programsResponse = List.generate(
        PurchaseFitnessDiscoveryViewModel.pageSize,
        (i) => CatalogFitnessProgram(
          fitnessProgramId: i + 1,
          programName: 'Program ${i + 1}',
        ),
      );

      final vm = PurchaseFitnessDiscoveryViewModel(
        localStorage: storage,
        syncRepository: fakeRepo,
      );

      await vm.refreshFilteredCatalogs();
      expect(vm.programs.length, PurchaseFitnessDiscoveryViewModel.pageSize);
      expect(vm.hasMorePrograms, isTrue);

      fakeRepo.programsResponse = const [
        CatalogFitnessProgram(fitnessProgramId: 99, programName: 'Page 2 Program'),
      ];
      await vm.loadMorePrograms();
      expect(fakeRepo.lastProgramsOffset, PurchaseFitnessDiscoveryViewModel.pageSize);
      expect(vm.programs.length, PurchaseFitnessDiscoveryViewModel.pageSize + 1);
      expect(vm.hasMorePrograms, isFalse);

      // Simulate RPC error: must clear results and expose error (never leak unscreened rows)
      fakeRepo.throwOnPrograms = true;
      await vm.refreshFilteredCatalogs();
      expect(vm.programs, isEmpty);
      expect(vm.programsError, isNotNull);
    });
  });

  group('DiscoveryFilterL10n coverage across all 6 locales', () {
    test('every closed-list value resolves to a non-empty label in all 6 languages', () {
      for (final locale in AppLocalizations.supportedLocales) {
        final l10n = lookupAppLocalizations(Locale(locale.languageCode));

        for (final goal in DiscoveryFilterVocabularies.primaryGoals) {
          expect(DiscoveryFilterL10n.goalLabel(l10n, goal).trim(), isNotEmpty);
        }
        expect(DiscoveryFilterVocabularies.sportsModalities.length, 41);
        expect(DiscoveryFilterVocabularies.sportsModalities.first, 'Walking');
        expect(DiscoveryFilterVocabularies.sportsModalities.last, 'Kickboxing');
        expect(DiscoveryFilterVocabularies.sportsModalities, isNot(contains('Olympic Lifts')));
        for (final mod in DiscoveryFilterVocabularies.sportsModalities) {
          expect(DiscoveryFilterL10n.modalityLabel(l10n, mod).trim(), isNotEmpty);
        }
        for (final lvl in DiscoveryFilterVocabularies.difficultyLevels) {
          expect(DiscoveryFilterL10n.levelLabel(l10n, lvl).trim(), isNotEmpty);
        }
        for (final env in DiscoveryFilterVocabularies.environments) {
          expect(DiscoveryFilterL10n.environmentLabel(l10n, env).trim(), isNotEmpty);
        }
        for (final eq in DiscoveryFilterVocabularies.equipment) {
          expect(DiscoveryFilterL10n.equipmentLabel(l10n, eq).trim(), isNotEmpty);
        }
        for (final parq in DiscoveryFilterVocabularies.parqItems) {
          expect(DiscoveryFilterL10n.parqLabel(l10n, parq).trim(), isNotEmpty);
        }
        for (final cond in DiscoveryFilterVocabularies.clinicalConditions) {
          expect(DiscoveryFilterL10n.clinicalLabel(l10n, cond).trim(), isNotEmpty);
        }
        for (final inj in DiscoveryFilterVocabularies.injuryRegions) {
          expect(DiscoveryFilterL10n.injuryLabel(l10n, inj).trim(), isNotEmpty);
        }
      }
    });
  });
}
