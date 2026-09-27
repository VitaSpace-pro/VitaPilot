import 'package:flutter/material.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';
import 'package:vita_pilot/data/repositories/fitness_repository.dart';

class SettingsViewModel extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');
  
  bool _isSyncing = false;
  String _syncResult = '';
  
  final SupabaseSyncRepository _syncRepository = SupabaseSyncRepository();
  final FitnessRepository _fitnessRepository;

  SettingsViewModel(this._fitnessRepository);

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    if (_locale != newLocale) {
      _locale = newLocale;
      notifyListeners();
    }
  }

  bool get isSyncing => _isSyncing;
  String get syncResult => _syncResult;

  Future<void> simulateSupabaseSync() async {
    _isSyncing = true;
    _syncResult = '';
    notifyListeners();

    try {
      final fitnessPrograms = await _syncRepository.fetchFitnessPrograms();
      
      final results = await Future.wait([
        _syncRepository.fetchDimensions(),
        _syncRepository.fetchCategories(),
        Future.value(fitnessPrograms), // We already fetched it above
        _syncRepository.fetchImprovPrograms(),
        _syncRepository.fetchImprovPaths(),
        _syncRepository.fetchActivities(),
        _syncRepository.fetchTrackingModules(),
        _syncRepository.fetchTrackingMeasurements(),
        _syncRepository.fetchHabits(),
        _syncRepository.fetchWorkoutPlans(),
        _syncRepository.fetchWorkouts(),
        _syncRepository.fetchExerciseDefinitions(),
        _syncRepository.fetchExercisePrescriptions(),
        _syncRepository.fetchTags(),
      ]);

      // Save programs locally
      await _fitnessRepository.saveFitnessPrograms(fitnessPrograms);

      int totalRecords = results.fold(0, (sum, list) => sum + (list as List).length);
      _syncResult = 'Success: Downloaded $totalRecords records across 14 tables.';
    } catch (e) {
      _syncResult = 'Error: $e';
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
}
