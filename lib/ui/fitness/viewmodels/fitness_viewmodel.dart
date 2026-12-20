import 'package:flutter/material.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/catalog_status.dart';
import 'package:life_system/domain/models/execution_status.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';

class FitnessViewModel extends ChangeNotifier {
  final FitnessRepository _fitnessRepository;
  final LocalStorageService _localStorageService;

  List<UserFitnessProgram> _activePrograms = [];
  Map<int, List<UserProgramPhase>> _phasesByProgram = {};
  Map<int, List<UserTrainingPlan>> _trainingPlansByProgram = {};
  Map<int, List<UserWorkout>> _workoutsByProgram = {};
  bool _isLoading = false;

  FitnessViewModel(
    this._fitnessRepository, [
    LocalStorageService? localStorageService,
  ]) : _localStorageService = localStorageService ?? LocalStorageService() {
    _fitnessRepository.addListener(loadActivePrograms);
    _syncInit();
    loadActivePrograms();
  }

  /// Returns true when [status] is `Draft` or `Active` (case-insensitive).
  static bool isDraftOrActive(String? status) {
    final normalized = status?.trim().toLowerCase() ?? '';
    return normalized == 'draft' || normalized == 'active';
  }

  void _syncInit() {
    final myPrograms = _localStorageService.getMyUserPrograms();
    var active = myPrograms
        .where((p) => isDraftOrActive(p.executionStatus))
        .toList();

    if (active.isEmpty) {
      final fallback = _fitnessRepository.getLocalFitnessPrograms();
      active = fallback
          .where((p) => p.executionStatus == ExecutionStatus.active || p.executionStatus == null)
          .map((p) => UserFitnessProgram(
                id: p.id,
                fitnessProgramId: p.id,
                title: p.name,
                summary: p.mainGoal,
                difficultyLevel: p.level,
                executionStatus: 'active',
              ))
          .toList();
    }
    _activePrograms = active;
  }

  @override
  void dispose() {
    _fitnessRepository.removeListener(loadActivePrograms);
    super.dispose();
  }

  bool get isLoading => _isLoading;
  List<UserFitnessProgram> get activePrograms => _activePrograms;

  List<UserProgramPhase> getPhasesFor(int programId, [int? fitnessProgramId]) {
    var phases = _phasesByProgram[programId];
    if ((phases == null || phases.isEmpty) && fitnessProgramId != null && fitnessProgramId > 0) {
      phases = _phasesByProgram[fitnessProgramId];
    }
    return phases ?? const [];
  }

  List<UserTrainingPlan> getTrainingPlansFor(int programId, [int? fitnessProgramId]) {
    var plans = _trainingPlansByProgram[programId];
    if ((plans == null || plans.isEmpty) && fitnessProgramId != null && fitnessProgramId > 0) {
      plans = _trainingPlansByProgram[fitnessProgramId];
    }
    return plans ?? const [];
  }

  List<UserWorkout> getWorkoutsFor(int programId, [int? fitnessProgramId]) {
    var workouts = _workoutsByProgram[programId];
    if ((workouts == null || workouts.isEmpty) && fitnessProgramId != null && fitnessProgramId > 0) {
      workouts = _workoutsByProgram[fitnessProgramId];
    }
    return workouts ?? const [];
  }

  /// User training plans (Draft and Active): consults my_trainingplans_box,
  /// with fallback to standalone_training_plans_box.
  List<UserTrainingPlan> get standaloneTrainingPlans {
    final myPlans = _localStorageService.getMyTrainingPlans();
    final List<Map<String, dynamic>> bundles;
    if (myPlans.isNotEmpty) {
      bundles = myPlans
          .where((b) => isDraftOrActive(b['execution_status']?.toString()))
          .toList();
    } else {
      bundles = _localStorageService
          .getAllStandaloneTrainingPlans()
          .where((b) {
            final status = b['execution_status']?.toString();
            return status == null || status.trim().isEmpty || isDraftOrActive(status);
          })
          .toList();
    }
    final standalonePlans = <UserTrainingPlan>[];
    for (final b in bundles) {
      try {
        final rawMap = b['training_plan'] as Map<dynamic, dynamic>? ?? b;
        final planMap = Map<String, dynamic>.from(rawMap);
        planMap['split_type'] ??= 'Standard';
        planMap['summary'] ??= '';
        planMap['difficulty_level'] ??= '';
        standalonePlans.add(UserTrainingPlan.fromJson(planMap));
      } catch (e) {
        debugPrint('Error parsing standalone training plan: $e');
      }
    }
    return standalonePlans;
  }

  /// Dashboard active training plans: consults ONLY my_trainingplans_box (or standalone training plans).
  List<UserTrainingPlan> get activeTrainingPlans => standaloneTrainingPlans;

  /// User workouts (Draft and Active): consults my_workouts_box,
  /// with fallback to sample_workouts_box.
  List<UserWorkout> get sampleWorkouts {
    final myWorkouts = _localStorageService.getMyWorkouts();
    final List<Map<String, dynamic>> bundles;
    if (myWorkouts.isNotEmpty) {
      bundles = myWorkouts
          .where((b) => isDraftOrActive(b['execution_status']?.toString()))
          .toList();
    } else {
      bundles = _localStorageService
          .getAllSampleWorkouts()
          .where((b) {
            final status = b['execution_status']?.toString();
            return status == null || status.trim().isEmpty || isDraftOrActive(status);
          })
          .toList();
    }
    final workouts = <UserWorkout>[];
    for (final b in bundles) {
      try {
        final rawMap = b['workout'] as Map<dynamic, dynamic>? ?? b;
        final workoutMap = Map<String, dynamic>.from(rawMap);
        workoutMap['workout_name'] ??= workoutMap['name'] ?? 'Workout';
        workoutMap['summary'] ??= '';
        workoutMap['difficulty_level'] ??= 'beginner';
        workouts.add(UserWorkout.fromJson(workoutMap));
      } catch (e) {
        debugPrint('Error parsing sample workout: $e');
      }
    }
    return workouts;
  }

  /// Dashboard active workouts: consults ONLY my_workouts_box (or sample workouts).
  List<UserWorkout> get activeWorkouts => sampleWorkouts;

  // Commercial catalog programs for purchase/browse screen
  List<CatalogFitnessProgram> get availablePrograms => _fitnessRepository
      .getLocalFitnessPrograms()
      .where((p) => p.catalogStatus == CatalogStatus.available)
      .toList();

  Future<void> loadActivePrograms() async {
    _syncInit();
    _isLoading = true;
    notifyListeners();

    try {
      final myPrograms = _localStorageService.getMyUserPrograms();
      var active = myPrograms
          .where((p) => isDraftOrActive(p.executionStatus))
          .toList();

      if (active.isEmpty) {
        final fallback = _fitnessRepository.getLocalFitnessPrograms();
        active = fallback
            .where((p) => p.executionStatus == ExecutionStatus.active || p.executionStatus == null)
            .map((p) => UserFitnessProgram(
                  id: p.id,
                  fitnessProgramId: p.id,
                  title: p.name,
                  summary: p.mainGoal,
                  difficultyLevel: p.level,
                  executionStatus: 'active',
                ))
            .toList();
      }

      final Map<int, List<UserProgramPhase>> phasesMap = {};
      final Map<int, List<UserTrainingPlan>> plansMap = {};
      final Map<int, List<UserWorkout>> workoutsMap = {};
      final List<UserFitnessProgram> fullPrograms = [];

      for (final p in active) {
        final progId = p.fitnessProgramId > 0 ? p.fitnessProgramId.toString() : p.id.toString();
        // Load full program details if saved in bundle
        final full = await _localStorageService.getUserFitnessProgram(progId) ?? p;
        fullPrograms.add(full);

        // Load relational phases, training plans, and workouts from offline box
        final rawWorkouts = await _localStorageService.getProgramWorkouts(progId);
        final workouts = rawWorkouts
            .map((w) => (w.fitnessProgramId == null || w.fitnessProgramId == 0)
                ? w.copyWith(fitnessProgramId: p.fitnessProgramId > 0 ? p.fitnessProgramId : p.id)
                : w)
            .toList();
        final plans = await _localStorageService.getProgramTrainingPlans(progId);
        final phases = await _localStorageService.getProgramPhases(progId);

        plansMap[p.id] = plans;
        workoutsMap[p.id] = workouts;
        phasesMap[p.id] = phases;
        if (p.fitnessProgramId > 0) {
          plansMap[p.fitnessProgramId] = plans;
          workoutsMap[p.fitnessProgramId] = workouts;
          phasesMap[p.fitnessProgramId] = phases;
        }
        plansMap[full.id] = plans;
        workoutsMap[full.id] = workouts;
        phasesMap[full.id] = phases;
        if (full.fitnessProgramId > 0) {
          plansMap[full.fitnessProgramId] = plans;
          workoutsMap[full.fitnessProgramId] = workouts;
          phasesMap[full.fitnessProgramId] = phases;
        }
      }

      _activePrograms = fullPrograms;
      _phasesByProgram = phasesMap;
      _trainingPlansByProgram = plansMap;
      _workoutsByProgram = workoutsMap;
    } catch (e) {
      debugPrint('Error loading active user programs: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Map<int, String> _categoryNames = {};
  Map<int, String> get categoryNames => _categoryNames;

  Future<void> fetchCategoryNames([String lang = 'en']) async {
    if (_categoryNames.isNotEmpty) return;
    try {
      final repo = SupabaseSyncRepository();
      final cats = await repo.fetchCategories(lang);
      _categoryNames = {for (var c in cats) c.id: c.name};
      notifyListeners();
    } catch (e) {
      debugPrint('Error fetching category names: $e');
      if (_categoryNames.isEmpty) {
        _categoryNames = lang == 'es'
            ? {1: 'Bajar peso', 2: 'Aumentar músculos'}
            : {1: 'Lower weight', 2: 'Increase muscles'};
        notifyListeners();
      }
    }
  }
}
