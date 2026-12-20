import 'package:flutter/foundation.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/catalog_status.dart';
import 'package:life_system/domain/models/catalog_tracking_module.dart';
import 'package:life_system/domain/models/discovery_profile.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';

/// ViewModel managing v6.1 server-side discovery & health-screening filters
/// across Programs, Training Plans, Workouts, and Tracking Modules.
class PurchaseFitnessDiscoveryViewModel extends ChangeNotifier {
  static const int pageSize = 20;

  final LocalStorageService _localStorage;
  final SupabaseSyncRepository? _syncRepoOverride;

  PurchaseFitnessDiscoveryViewModel({
    required LocalStorageService localStorage,
    SupabaseSyncRepository? syncRepository,
  })  : _localStorage = localStorage,
        _syncRepoOverride = syncRepository,
        _profile = localStorage.getDiscoveryProfile();

  SupabaseSyncRepository? _resolveRepo() {
    if (_syncRepoOverride != null) return _syncRepoOverride;
    try {
      return SupabaseSyncRepository();
    } catch (e) {
      debugPrint('SupabaseSyncRepository unavailable: $e');
      return null;
    }
  }

  DiscoveryProfile _profile;
  DiscoveryProfile get profile => _profile;

  int? _maxWorkoutMinutes;
  int? get maxWorkoutMinutes => _maxWorkoutMinutes;

  // Workouts tab always queries free sample workouts only (`p_free_only = true`).
  final bool _freeSamplesOnly = true;
  bool get freeSamplesOnly => _freeSamplesOnly;

  List<CatalogFitnessProgram> _programs = const [];
  List<CatalogFitnessProgram> get programs => _programs;

  List<UserTrainingPlan> _trainingPlans = const [];
  List<UserTrainingPlan> get trainingPlans => _trainingPlans;

  List<UserWorkout> _workouts = const [];
  List<UserWorkout> get workouts => _workouts;

  List<CatalogTrackingModule> _trackingModules = const [];
  List<CatalogTrackingModule> get trackingModules => _trackingModules;

  bool _isLoadingPrograms = false;
  bool get isLoadingPrograms => _isLoadingPrograms;

  bool _isLoadingPlans = false;
  bool get isLoadingPlans => _isLoadingPlans;

  bool _isLoadingWorkouts = false;
  bool get isLoadingWorkouts => _isLoadingWorkouts;

  bool _isLoadingModules = false;
  bool get isLoadingModules => _isLoadingModules;

  bool _isLoadingMorePrograms = false;
  bool get isLoadingMorePrograms => _isLoadingMorePrograms;

  bool _isLoadingMorePlans = false;
  bool get isLoadingMorePlans => _isLoadingMorePlans;

  bool _isLoadingMoreWorkouts = false;
  bool get isLoadingMoreWorkouts => _isLoadingMoreWorkouts;

  bool _hasMorePrograms = false;
  bool get hasMorePrograms => _hasMorePrograms;

  bool _hasMorePlans = false;
  bool get hasMorePlans => _hasMorePlans;

  bool _hasMoreWorkouts = false;
  bool get hasMoreWorkouts => _hasMoreWorkouts;

  String? _programsError;
  String? get programsError => _programsError;

  String? _plansError;
  String? get plansError => _plansError;

  String? _workoutsError;
  String? get workoutsError => _workoutsError;

  int _filterSeq = 0;
  bool _disposed = false;

  int get activeFilterCount {
    int count = 0;
    count += _profile.goals.length;
    count += _profile.modalities.length;
    count += _profile.levels.length;
    count += _profile.environments.length;
    if (_profile.equipment != null) {
      count += _profile.equipment!.isEmpty ? 1 : _profile.equipment!.length;
    }
    if (_profile.sex != null) count++;
    if (_profile.age != null) count++;
    count += _profile.parqYes.length;
    count += _profile.conditions.length;
    count += _profile.injuries.length;
    if (_profile.pregnant) count++;
    if (_profile.postpartum) count++;
    if (_profile.lowImpactOnly) count++;
    return count;
  }

  int activeFilterCountForTab(int tabIndex) {
    int count = activeFilterCount;
    if (tabIndex == 2) {
      if (_maxWorkoutMinutes != null) count++;
    }
    return count;
  }

  bool get hasSafetyFilters =>
      _profile.parqYes.isNotEmpty ||
      _profile.conditions.isNotEmpty ||
      _profile.injuries.isNotEmpty ||
      _profile.pregnant ||
      _profile.postpartum ||
      _profile.lowImpactOnly;

  bool get hasPreferenceFilters =>
      _profile.goals.isNotEmpty ||
      _profile.modalities.isNotEmpty ||
      _profile.levels.isNotEmpty ||
      _profile.environments.isNotEmpty ||
      _profile.equipment != null ||
      _profile.sex != null ||
      _profile.age != null ||
      _maxWorkoutMinutes != null;

  void _safeNotify() {
    if (!_disposed) {
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }

  Future<void> loadAll(String locale) async {
    await Future.wait([
      refreshFilteredCatalogs(),
      _loadTrackingModules(locale),
    ]);
  }

  Future<void> _loadTrackingModules(String locale) async {
    final repo = _resolveRepo();
    if (repo == null) return;
    _isLoadingModules = true;
    _safeNotify();
    try {
      final mods = await repo.fetchCatalogTrackingModules(locale);
      final avail = mods.where((m) => m.catalogStatus == CatalogStatus.available).toList();
      _trackingModules = avail.isNotEmpty ? avail : mods;
    } catch (e) {
      debugPrint('Error fetching catalog tracking modules: $e');
    } finally {
      _isLoadingModules = false;
      _safeNotify();
    }
  }

  /// Queries all three v6.1 discovery RPCs in parallel.
  /// Never falls back to unfiltered raw tables so health/safety exclusions are strictly enforced.
  Future<void> refreshFilteredCatalogs() async {
    final repo = _resolveRepo();
    if (repo == null) return;

    final seq = ++_filterSeq;
    _isLoadingPrograms = true;
    _isLoadingPlans = true;
    _isLoadingWorkouts = true;
    _programsError = null;
    _plansError = null;
    _workoutsError = null;
    _safeNotify();

    await Future.wait([
      _fetchProgramsPage(repo, seq: seq, offset: 0, append: false),
      _fetchPlansPage(repo, seq: seq, offset: 0, append: false),
      _fetchWorkoutsPage(repo, seq: seq, offset: 0, append: false),
    ]);
  }

  Future<void> _fetchProgramsPage(
    SupabaseSyncRepository repo, {
    required int seq,
    required int offset,
    required bool append,
  }) async {
    try {
      final results = await repo.filterFitnessPrograms(
        _profile,
        limit: pageSize,
        offset: offset,
      );
      if (seq != _filterSeq) return;
      _programs = append ? [..._programs, ...results] : results;
      _hasMorePrograms = results.length >= pageSize;
      _programsError = null;
    } catch (e) {
      if (seq != _filterSeq) return;
      debugPrint('Error filtering fitness programs via RPC: $e');
      _programsError = e.toString();
      if (!append) _programs = const [];
    } finally {
      if (seq == _filterSeq) {
        _isLoadingPrograms = false;
        _isLoadingMorePrograms = false;
        _safeNotify();
      }
    }
  }

  Future<void> _fetchPlansPage(
    SupabaseSyncRepository repo, {
    required int seq,
    required int offset,
    required bool append,
  }) async {
    try {
      final results = await repo.filterTrainingPlans(
        _profile,
        limit: pageSize,
        offset: offset,
      );
      if (seq != _filterSeq) return;
      _trainingPlans = append ? [..._trainingPlans, ...results] : results;
      _hasMorePlans = results.length >= pageSize;
      _plansError = null;
    } catch (e) {
      if (seq != _filterSeq) return;
      debugPrint('Error filtering training plans via RPC: $e');
      _plansError = e.toString();
      if (!append) _trainingPlans = const [];
    } finally {
      if (seq == _filterSeq) {
        _isLoadingPlans = false;
        _isLoadingMorePlans = false;
        _safeNotify();
      }
    }
  }

  Future<void> _fetchWorkoutsPage(
    SupabaseSyncRepository repo, {
    required int seq,
    required int offset,
    required bool append,
  }) async {
    try {
      final results = await repo.filterWorkouts(
        _profile,
        maxMinutes: _maxWorkoutMinutes,
        freeOnly: true,
        limit: pageSize,
        offset: offset,
      );
      if (seq != _filterSeq) return;
      _workouts = append ? [..._workouts, ...results] : results;
      _hasMoreWorkouts = results.length >= pageSize;
      _workoutsError = null;
    } catch (e) {
      if (seq != _filterSeq) return;
      debugPrint('Error filtering workouts via RPC: $e');
      _workoutsError = e.toString();
      if (!append) _workouts = const [];
    } finally {
      if (seq == _filterSeq) {
        _isLoadingWorkouts = false;
        _isLoadingMoreWorkouts = false;
        _safeNotify();
      }
    }
  }

  Future<void> loadMorePrograms() async {
    if (_isLoadingMorePrograms || !_hasMorePrograms) return;
    final repo = _resolveRepo();
    if (repo == null) return;
    _isLoadingMorePrograms = true;
    _safeNotify();
    await _fetchProgramsPage(repo, seq: _filterSeq, offset: _programs.length, append: true);
  }

  Future<void> loadMorePlans() async {
    if (_isLoadingMorePlans || !_hasMorePlans) return;
    final repo = _resolveRepo();
    if (repo == null) return;
    _isLoadingMorePlans = true;
    _safeNotify();
    await _fetchPlansPage(repo, seq: _filterSeq, offset: _trainingPlans.length, append: true);
  }

  Future<void> loadMoreWorkouts() async {
    if (_isLoadingMoreWorkouts || !_hasMoreWorkouts) return;
    final repo = _resolveRepo();
    if (repo == null) return;
    _isLoadingMoreWorkouts = true;
    _safeNotify();
    await _fetchWorkoutsPage(repo, seq: _filterSeq, offset: _workouts.length, append: true);
  }

  Future<void> applyFilters(
    DiscoveryProfile newProfile, {
    int? maxMinutes,
    bool? freeOnly,
    bool updateWorkoutExtras = false,
  }) async {
    _profile = newProfile;
    if (updateWorkoutExtras) {
      _maxWorkoutMinutes = maxMinutes;
      // freeSamplesOnly is always enforced as true for the Workouts discovery tab.
    }
    await _localStorage.saveDiscoveryProfile(_profile);
    _safeNotify();
    await refreshFilteredCatalogs();
  }

  Future<void> setMaxWorkoutMinutes(int? minutes) async {
    _maxWorkoutMinutes = minutes;
    _safeNotify();
    final repo = _resolveRepo();
    if (repo == null) return;
    final seq = ++_filterSeq;
    _isLoadingWorkouts = true;
    _workoutsError = null;
    _safeNotify();
    await _fetchWorkoutsPage(repo, seq: seq, offset: 0, append: false);
  }

  // Commented out: Workouts tab always queries free sample workouts only (freeOnly: true).
  // Future<void> setFreeSamplesOnly(bool freeOnly) async {
  //   _freeSamplesOnly = freeOnly;
  //   _safeNotify();
  //   final repo = _resolveRepo();
  //   if (repo == null) return;
  //   final seq = ++_filterSeq;
  //   _isLoadingWorkouts = true;
  //   _workoutsError = null;
  //   _safeNotify();
  //   await _fetchWorkoutsPage(repo, seq: seq, offset: 0, append: false);
  // }

  Future<void> removeGoal(String goal) => applyFilters(
        _profile.copyWith(goals: _profile.goals.where((g) => g != goal).toList()),
      );

  Future<void> removeModality(String modality) => applyFilters(
        _profile.copyWith(
          modalities: _profile.modalities.where((m) => m != modality).toList(),
        ),
      );

  Future<void> removeLevel(String level) => applyFilters(
        _profile.copyWith(levels: _profile.levels.where((l) => l != level).toList()),
      );

  Future<void> removeEnvironment(String env) => applyFilters(
        _profile.copyWith(
          environments: _profile.environments.where((e) => e != env).toList(),
        ),
      );

  Future<void> clearEquipmentFilter() =>
      applyFilters(_profile.copyWith(equipment: null));

  Future<void> removeEquipmentItem(String eq) {
    final current = _profile.equipment;
    if (current == null) return Future.value();
    final next = current.where((e) => e != eq).toList();
    return applyFilters(_profile.copyWith(equipment: next.isEmpty ? null : next));
  }

  Future<void> clearSex() => applyFilters(_profile.copyWith(sex: null));

  Future<void> clearAge() => applyFilters(_profile.copyWith(age: null));

  Future<void> removeParq(String item) => applyFilters(
        _profile.copyWith(parqYes: _profile.parqYes.where((p) => p != item).toList()),
      );

  Future<void> removeCondition(String condition) => applyFilters(
        _profile.copyWith(
          conditions: _profile.conditions.where((c) => c != condition).toList(),
        ),
      );

  Future<void> removeInjury(String injury) => applyFilters(
        _profile.copyWith(
          injuries: _profile.injuries.where((i) => i != injury).toList(),
        ),
      );

  Future<void> setPregnant(bool value) =>
      applyFilters(_profile.copyWith(pregnant: value));

  Future<void> setPostpartum(bool value) =>
      applyFilters(_profile.copyWith(postpartum: value));

  Future<void> setLowImpactOnly(bool value) =>
      applyFilters(_profile.copyWith(lowImpactOnly: value));

  /// Clears preference filters (goals, modalities, levels, environments, equipment,
  /// sex, age, max duration) while preserving all health & safety exclusions.
  Future<void> clearPreferenceFilters() async {
    await applyFilters(
      _profile.copyWith(
        goals: const [],
        modalities: const [],
        levels: const [],
        environments: const [],
        equipment: null,
        sex: null,
        age: null,
      ),
      maxMinutes: null,
      freeOnly: _freeSamplesOnly,
      updateWorkoutExtras: true,
    );
  }

  /// Resets every preference and safety filter back to defaults.
  Future<void> clearAllFilters() async {
    await applyFilters(
      const DiscoveryProfile(),
      maxMinutes: null,
      freeOnly: true,
      updateWorkoutExtras: true,
    );
  }
}
