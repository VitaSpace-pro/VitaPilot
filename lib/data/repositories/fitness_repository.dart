import 'package:flutter/foundation.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/data/services/local_storage_service.dart';

class FitnessRepository extends ChangeNotifier {
  final LocalStorageService _localStorageService;

  FitnessRepository(this._localStorageService);

  /// Saves raw multi-language programs into local Hive storage.
  /// Also projects and caches the current language version for backwards compatibility.
  Future<void> saveRawFitnessPrograms(List<Map<String, dynamic>> rawPrograms) async {
    await _localStorageService.saveRawFitnessPrograms(rawPrograms);

    // Also project for current language
    final currentLang = _localStorageService.getContentLanguage() ?? 'en';
    final parsed = rawPrograms
        .map((raw) => SupabaseSyncRepository.parseFitnessProgramFromRaw(raw, currentLang))
        .toList();
    final rawJsonList = parsed.map((p) => p.toJson()).toList();
    await _localStorageService.saveFitnessPrograms(rawJsonList);

    notifyListeners();
  }

  /// Legacy save method for already-flattened programs
  Future<void> saveFitnessPrograms(List<CatalogFitnessProgram> programs) async {
    final rawPrograms = programs.map((p) => p.toJson()).toList();
    await _localStorageService.saveFitnessPrograms(rawPrograms);
    notifyListeners();
  }

  /// Retrieves programs parsed dynamically from local multi-language raw cache.
  /// If no raw cache is present, falls back to legacy flat cache.
  List<CatalogFitnessProgram> getLocalFitnessPrograms([String? lang]) {
    final currentLang = lang ?? _localStorageService.getContentLanguage() ?? 'en';
    final rawPrograms = _localStorageService.getRawFitnessPrograms();

    if (rawPrograms.isNotEmpty) {
      try {
        return rawPrograms
            .map((raw) => SupabaseSyncRepository.parseFitnessProgramFromRaw(raw, currentLang))
            .toList();
      } catch (e) {
        debugPrint('Error parsing raw programs for lang $currentLang: $e');
      }
    }

    try {
      final flatPrograms = _localStorageService.getFitnessPrograms();
      return flatPrograms.map((json) => CatalogFitnessProgram.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error parsing local fitness programs, clearing local storage: $e');
      _localStorageService.clearFitnessPrograms();
      return [];
    }
  }

  /// Triggers local state refresh for a new language without making any network requests.
  void reloadForLanguage(String lang) {
    notifyListeners();
  }

  Future<void> clearLocalFitnessPrograms() async {
    await _localStorageService.clearFitnessPrograms();
    await _localStorageService.clearRawFitnessPrograms();
    notifyListeners();
  }

  // --- STANDALONE TRAINING PLANS (v6 Multi-Product) ---

  Future<void> saveStandaloneTrainingPlan(int planId, Map<String, dynamic> bundle) async {
    await _localStorageService.saveStandaloneTrainingPlan(planId, bundle);
    notifyListeners();
  }

  Map<String, dynamic>? getStandaloneTrainingPlan(int planId) {
    return _localStorageService.getStandaloneTrainingPlan(planId);
  }

  List<Map<String, dynamic>> getAllStandaloneTrainingPlans() {
    return _localStorageService.getAllStandaloneTrainingPlans();
  }

  Future<void> deleteStandaloneTrainingPlan(int planId) async {
    await _localStorageService.deleteStandaloneTrainingPlan(planId);
    notifyListeners();
  }

  // --- FREEMIUM SAMPLE WORKOUTS (v6 Multi-Product) ---

  Future<void> saveSampleWorkout(int workoutId, Map<String, dynamic> bundle) async {
    await _localStorageService.saveSampleWorkout(workoutId, bundle);
    notifyListeners();
  }

  Map<String, dynamic>? getSampleWorkout(int workoutId) {
    return _localStorageService.getSampleWorkout(workoutId);
  }

  List<Map<String, dynamic>> getAllSampleWorkouts() {
    return _localStorageService.getAllSampleWorkouts();
  }

  Future<void> deleteSampleWorkout(int workoutId) async {
    await _localStorageService.deleteSampleWorkout(workoutId);
    notifyListeners();
  }

  // --- USER ACQUIRED TRAINING PLANS & WORKOUTS (my_trainingplans_box & my_workouts_box) ---

  Future<void> saveMyTrainingPlan(String planId, Map<String, dynamic> planData) async {
    await _localStorageService.saveMyTrainingPlan(planId, planData);
    notifyListeners();
  }

  List<Map<String, dynamic>> getMyTrainingPlans() {
    return _localStorageService.getMyTrainingPlans();
  }

  Future<void> updateTrainingPlanStatus(String planId, String executionStatus) async {
    await _localStorageService.updateTrainingPlanStatus(planId, executionStatus);
    notifyListeners();
  }

  Future<void> saveMyWorkout(String workoutId, Map<String, dynamic> workoutData) async {
    await _localStorageService.saveMyWorkout(workoutId, workoutData);
    notifyListeners();
  }

  List<Map<String, dynamic>> getMyWorkouts() {
    return _localStorageService.getMyWorkouts();
  }

  Future<void> updateWorkoutStatus(String workoutId, String executionStatus) async {
    await _localStorageService.updateWorkoutStatus(workoutId, executionStatus);
    notifyListeners();
  }
}
