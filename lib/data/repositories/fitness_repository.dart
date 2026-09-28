import 'package:flutter/foundation.dart';
import 'package:vita_pilot/domain/models/fitness_program.dart';
import 'package:vita_pilot/data/services/local_storage_service.dart';

class FitnessRepository extends ChangeNotifier {
  final LocalStorageService _localStorageService;

  FitnessRepository(this._localStorageService);

  Future<void> saveFitnessPrograms(List<FitnessProgram> programs) async {
    final rawPrograms = programs.map((p) => p.toJson()).toList();
    await _localStorageService.saveFitnessPrograms(rawPrograms);
    notifyListeners();
  }

  List<FitnessProgram> getLocalFitnessPrograms() {
    try {
      final rawPrograms = _localStorageService.getFitnessPrograms();
      return rawPrograms.map((json) => FitnessProgram.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error parsing local fitness programs, clearing local storage: $e');
      _localStorageService.clearFitnessPrograms();
      return [];
    }
  }

  Future<void> clearLocalFitnessPrograms() async {
    await _localStorageService.clearFitnessPrograms();
    notifyListeners();
  }
}

