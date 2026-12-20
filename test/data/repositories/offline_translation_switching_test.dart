import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/ui/core/viewmodels/settings_viewmodel.dart';
import 'package:life_system/ui/fitness/viewmodels/fitness_viewmodel.dart';

class FakeLocalStorageForTranslationTest extends LocalStorageService {
  String? contentLanguage = 'en';
  List<Map<String, dynamic>> rawPrograms = [];
  List<Map<String, dynamic>> flatPrograms = [];

  @override
  String? getContentLanguage() => contentLanguage;

  @override
  Future<void> saveContentLanguage(String lang) async {
    contentLanguage = lang;
  }

  @override
  List<Map<String, dynamic>> getRawFitnessPrograms() => rawPrograms;

  @override
  Future<void> saveRawFitnessPrograms(List<Map<String, dynamic>> programs) async {
    rawPrograms = List.from(programs);
  }

  @override
  List<Map<String, dynamic>> getFitnessPrograms() => flatPrograms;

  @override
  Future<void> saveFitnessPrograms(List<Map<String, dynamic>> programs) async {
    flatPrograms = List.from(programs);
  }

  @override
  Future<void> clearFitnessPrograms() async {
    flatPrograms.clear();
  }

  @override
  Future<void> clearRawFitnessPrograms() async {
    rawPrograms.clear();
  }

  @override
  List<UserFitnessProgram> getMyUserPrograms() => [];

  @override
  Future<UserFitnessProgram?> getUserFitnessProgram(String programId) async => null;

  @override
  Future<List<UserTrainingPlan>> getProgramTrainingPlans(String programId) async => [];

  @override
  Future<List<UserWorkout>> getProgramWorkouts(String programId, [int? trainingPlanId]) async => [];

  @override
  Future<List<UserProgramPhase>> getProgramPhases(String programId) async => [];
}

void main() {
  group('Offline-First Translation & Dynamic Language Switching Tests', () {
    late FakeLocalStorageForTranslationTest fakeStorage;
    late FitnessRepository fitnessRepository;
    late SettingsViewModel settingsViewModel;
    late FitnessViewModel fitnessViewModel;

    final sampleRawProgram = {
      'id': 101,
      'category_id': 1,
      'status': 'available',
      'execution_status': 'active',
      'price': 0.0,
      'fitness_program_translations': [
        {
          'language_code': 'en',
          'name': 'Strength & Conditioning',
          'level': 'Beginner',
          'main_goal': 'Build stamina',
          'intermediate_goals': ['Run 5k', 'Lift 20kg'],
        },
        {
          'language_code': 'es',
          'name': 'Fuerza y Acondicionamiento',
          'level': 'Principiante',
          'main_goal': 'Desarrollar resistencia',
          'intermediate_goals': ['Correr 5k', 'Levantar 20kg'],
        },
        {
          'language_code': 'pt',
          'name': 'Força e Condicionamento',
          'level': 'Iniciante',
          'main_goal': 'Construir resistência',
          'intermediate_goals': ['Correr 5k', 'Levantar 20kg'],
        },
      ],
      'workouts': [],
      'workout_plans': [],
      'activities': [],
      'habits': [],
      'program_tracking_modules': [],
    };

    setUp(() async {
      fakeStorage = FakeLocalStorageForTranslationTest();
      fitnessRepository = FitnessRepository(fakeStorage);
      settingsViewModel = SettingsViewModel(fitnessRepository, fakeStorage);
      fitnessViewModel = FitnessViewModel(fitnessRepository, fakeStorage);

      // Save raw multi-language program to local storage
      await fitnessRepository.saveRawFitnessPrograms([sampleRawProgram]);
    });

    test('getLocalFitnessPrograms dynamically returns translations based on active language', () {
      // 1. Initial language is English
      final enPrograms = fitnessRepository.getLocalFitnessPrograms('en');
      expect(enPrograms.length, 1);
      expect(enPrograms.first.name, 'Strength & Conditioning');
      expect(enPrograms.first.level, 'Beginner');

      // 2. Query in Spanish without any network call
      final esPrograms = fitnessRepository.getLocalFitnessPrograms('es');
      expect(esPrograms.length, 1);
      expect(esPrograms.first.name, 'Fuerza y Acondicionamiento');
      expect(esPrograms.first.level, 'Principiante');

      // 3. Query in Portuguese
      final ptPrograms = fitnessRepository.getLocalFitnessPrograms('pt');
      expect(ptPrograms.length, 1);
      expect(ptPrograms.first.name, 'Força e Condicionamento');
    });

    test('settingsViewModel.setLocale triggers instant local update with zero network calls', () {
      // Initially English
      expect(fitnessViewModel.activePrograms.first.name, 'Strength & Conditioning');

      // Switch to Spanish via SettingsViewModel
      settingsViewModel.setLocale(const Locale('es'));

      // Active program in ViewModel instantly updates to Spanish offline
      expect(settingsViewModel.locale.languageCode, 'es');
      expect(fakeStorage.contentLanguage, 'es');
      expect(fitnessViewModel.activePrograms.first.name, 'Fuerza y Acondicionamiento');

      // Switch to Portuguese
      settingsViewModel.setLocale(const Locale('pt'));
      expect(fitnessViewModel.activePrograms.first.name, 'Força e Condicionamento');
    });

    test('falls back to English when a requested language translation is missing', () {
      // German ('de') is not in sampleRawProgram translations
      final dePrograms = fitnessRepository.getLocalFitnessPrograms('de');
      expect(dePrograms.length, 1);
      // Fallback is English
      expect(dePrograms.first.name, 'Strength & Conditioning');
    });
  });
}

