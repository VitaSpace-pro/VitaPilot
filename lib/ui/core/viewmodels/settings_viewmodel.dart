import 'package:flutter/material.dart';
import 'package:life_system/data/repositories/supabase_sync_repository.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';

class SettingsViewModel extends ChangeNotifier {
  ThemeMode _themeMode = ThemeMode.light;
  Locale _locale = const Locale('en');
  bool _promotionsEnabled = true;
  double? _userWeightKg;
  double? _userHeightCm;
  double? _userBmi;
  
  bool _isSyncing = false;
  String _syncResult = '';
  
  final SupabaseSyncRepository? _syncRepoOverride;
  final FitnessRepository _fitnessRepository;
  final LocalStorageService _localStorageService;

  SupabaseSyncRepository get _syncRepository =>
      _syncRepoOverride ?? SupabaseSyncRepository();

  SettingsViewModel(
    this._fitnessRepository,
    this._localStorageService, {
    SupabaseSyncRepository? syncRepository,
  }) : _syncRepoOverride = syncRepository {
    final savedLang = _localStorageService.getContentLanguage();
    if (savedLang != null) {
      _locale = Locale(savedLang);
    }
    _promotionsEnabled = _localStorageService.getPromotionsEnabled();
    _userWeightKg = _localStorageService.getSavedUserWeightKg();
    _userHeightCm = _localStorageService.getUserHeightCm();
    _userBmi = _localStorageService.getUserBmi() ??
        LocalStorageService.calculateBmi(
          weightKg: _userWeightKg,
          heightCm: _userHeightCm,
        );
  }

  ThemeMode get themeMode => _themeMode;
  Locale get locale => _locale;
  bool get promotionsEnabled => _promotionsEnabled;
  bool get canDisablePromotions => _localStorageService.hasPurchasedPrograms();
  double? get userWeightKg => _userWeightKg;
  double? get userHeightCm => _userHeightCm;
  double? get userBmi => _userBmi;

  /// Persists the user's weight (kg), height (cm), and calculated BMI locally.
  Future<double?> saveBodyMetrics({
    required double weightKg,
    required double heightCm,
  }) async {
    final bmi = await _localStorageService.saveUserBodyMetrics(
      weightKg: weightKg,
      heightCm: heightCm,
    );
    if (bmi == null) return null;
    _userWeightKg = weightKg;
    _userHeightCm = heightCm;
    _userBmi = bmi;
    notifyListeners();
    return bmi;
  }

  Future<void> setPromotionsEnabled(bool value) async {
    // Only users who have purchased at least one program are allowed to disable promotions
    if (!canDisablePromotions) return;

    if (_promotionsEnabled != value) {
      _promotionsEnabled = value;
      await _localStorageService.savePromotionsEnabled(value);
      if (!value) {
        await _localStorageService.clearPromotions();
      }
      notifyListeners();
    }
  }

  void toggleTheme() {
    _themeMode = _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    notifyListeners();
  }

  void setLocale(Locale newLocale) {
    if (_locale != newLocale) {
      _locale = newLocale;
      _localStorageService.saveContentLanguage(newLocale.languageCode);
      _fitnessRepository.reloadForLanguage(newLocale.languageCode);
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
      final fitnessPrograms = await _syncRepository.fetchUserFitnessPrograms(lang);
      final userUserTrackingModules = await _syncRepository.fetchUserTrackingModules(lang);
      
      final results = await Future.wait([
        _syncRepository.fetchDimensions(),
        _syncRepository.fetchCategories(lang),
        Future.value(fitnessPrograms),
        _syncRepository.fetchUserImprovPrograms(lang),
        _syncRepository.fetchUserImprovPaths(lang),
        _syncRepository.fetchActivities(lang),
        Future.value(userUserTrackingModules),
        _syncRepository.fetchHabits(lang),
        _syncRepository.fetchTrainingPlans(lang),
        _syncRepository.fetchWorkouts(lang),
        _syncRepository.fetchWorkoutExercises(),
        _syncRepository.fetchExerciseSets(),
        _syncRepository.fetchExercises(lang),
        _syncRepository.fetchTags(lang),
      ]);

      // Save programs locally
      await _fitnessRepository.saveFitnessPrograms(fitnessPrograms);
      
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
