import 'package:flutter/material.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';
import 'package:vita_pilot/data/repositories/fitness_repository.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';
import 'package:vita_pilot/domain/models/execution_status.dart';

class SettingsViewModel extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');
  
  bool _isSyncing = false;
  String _syncResult = '';
  
  final SupabaseSyncRepository _syncRepository = SupabaseSyncRepository();
  final FitnessRepository _fitnessRepository;
  final LocalStorageService _localStorageService;

  SettingsViewModel(this._fitnessRepository, this._localStorageService) {
    final savedLang = _localStorageService.getContentLanguage();
    if (savedLang != null) {
      _locale = Locale(savedLang);
    }
  }

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    if (_locale != newLocale) {
      _locale = newLocale;
      _localStorageService.saveContentLanguage(newLocale.languageCode);
      _fitnessRepository.clearLocalFitnessPrograms();
      simulateSupabaseSync();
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
      final lang = _locale.languageCode;
      final fitnessPrograms = await _syncRepository.fetchFitnessPrograms(lang);
      final userUserTrackingModules = await _syncRepository.fetchUserTrackingModules(lang);
      
      final results = await Future.wait([
        _syncRepository.fetchDimensions(),
        _syncRepository.fetchCategories(lang),
        Future.value(fitnessPrograms),
        _syncRepository.fetchImprovPrograms(lang),
        _syncRepository.fetchImprovPaths(lang),
        _syncRepository.fetchActivities(lang),
        Future.value(userUserTrackingModules),
        _syncRepository.fetchHabits(lang),
        _syncRepository.fetchWorkoutPlans(lang),
        _syncRepository.fetchWorkouts(lang),
        _syncRepository.fetchExerciseDefinitions(lang),
        _syncRepository.fetchExercisePrescriptions(lang),
        _syncRepository.fetchTags(lang),
      ]);

      // Simulate "purchasing" all downloaded programs by setting the start and final dates
      final now = DateTime.now();
      final purchasedPrograms = fitnessPrograms.map((program) {
        return program.copyWith(
          startDate: now,
          executionStatus: ExecutionStatus.active,
          finalDate: program.durationInDays != null 
              ? now.add(Duration(days: program.durationInDays!)) 
              : null,
        );
      }).toList();

      // Save programs locally
      await _fitnessRepository.saveFitnessPrograms(purchasedPrograms);
      
      // Save user tracking modules locally
      await _localStorageService.saveUserTrackingModules(userUserTrackingModules.map((m) => m.toJson()).toList());

      int totalRecords = results.fold(0, (sum, list) => sum + (list as List).length);
      _syncResult = 'Success: Downloaded $totalRecords records across 14 tables in $lang.';
    } catch (e) {
      _syncResult = 'Error: $e';
    } finally {
      _isSyncing = false;
      notifyListeners();
    }
  }
}
