import 'package:flutter/foundation.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';
import 'package:vita_pilot/domain/models/fitness_program.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';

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
  Future<void> saveFitnessPrograms(List<FitnessProgram> programs) async {
    final rawPrograms = programs.map((p) => p.toJson()).toList();
    await _localStorageService.saveFitnessPrograms(rawPrograms);
    notifyListeners();
  }

  /// Retrieves programs parsed dynamically from local multi-language raw cache.
  /// If no raw cache is present, falls back to legacy flat cache.
  List<FitnessProgram> getLocalFitnessPrograms([String? lang]) {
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
      return flatPrograms.map((json) => FitnessProgram.fromJson(json)).toList();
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
}
