import 'package:flutter/material.dart';
import 'package:vita_pilot/data/repositories/fitness_repository.dart';
import 'package:vita_pilot/domain/models/fitness_program.dart';
import 'package:vita_pilot/domain/models/execution_status.dart';
import 'package:vita_pilot/domain/models/workout_plan.dart';
import 'package:vita_pilot/domain/models/workout.dart';
import 'package:vita_pilot/data/repositories/supabase_sync_repository.dart';
import 'package:vita_pilot/domain/models/catalog_status.dart';

class VitaFitnessViewModel extends ChangeNotifier {
  final FitnessRepository _fitnessRepository;

  List<FitnessProgram> _activePrograms = [];

  VitaFitnessViewModel(this._fitnessRepository) {
    _fitnessRepository.addListener(loadActivePrograms);
    _initPrograms();
  }

  @override
  void dispose() {
    _fitnessRepository.removeListener(loadActivePrograms);
    super.dispose();
  }

  List<FitnessProgram> get activePrograms => _activePrograms;
  
  List<FitnessProgram> get availablePrograms => 
      _fitnessRepository.getLocalFitnessPrograms().where((p) => p.catalogStatus == CatalogStatus.available).toList();
  
  List<WorkoutPlan> get activeWorkoutPlans => 
      _activePrograms.expand((p) => p.workoutPlans).toList();

  List<Workout> get activeWorkouts => 
      _activePrograms.expand((p) => p.workouts).toList();

  void _initPrograms() {
    final allPrograms = _fitnessRepository.getLocalFitnessPrograms();
    _activePrograms = allPrograms.where((p) => 
        p.executionStatus == ExecutionStatus.active || p.executionStatus == null
    ).toList();
  }

  void loadActivePrograms() {
    _initPrograms();
    notifyListeners();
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
        // Offline fallbacks from seed categories
        _categoryNames = lang == 'es'
            ? {1: 'Bajar peso', 2: 'Aumentar músculos'}
            : {1: 'Lower weight', 2: 'Increase muscles'};
        notifyListeners();
      }
    }
  }
}

