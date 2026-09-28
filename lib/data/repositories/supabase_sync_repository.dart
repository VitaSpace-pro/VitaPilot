import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vita_pilot/domain/models/dimension.dart';
import 'package:vita_pilot/domain/models/category.dart';
import 'package:vita_pilot/domain/models/fitness_program.dart';
import 'package:vita_pilot/domain/models/improv_program.dart';
import 'package:vita_pilot/domain/models/improv_path.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/tracking_module.dart';
import 'package:vita_pilot/domain/models/tracking_measurement.dart';
import 'package:vita_pilot/domain/models/habit.dart';
import 'package:vita_pilot/domain/models/workout_plan.dart';
import 'package:vita_pilot/domain/models/workout.dart';
import 'package:vita_pilot/domain/models/exercise_definition.dart';
import 'package:vita_pilot/domain/models/exercise_prescription.dart';
import 'package:vita_pilot/domain/models/tag.dart';
import 'package:vita_pilot/data/utils/translation_flattener.dart';

class SupabaseSyncRepository {
  final SupabaseClient _client = Supabase.instance.client;

  Future<List<Dimension>> fetchDimensions() async {
    try {
      final response = await _client.from('dimensions').select();
      return (response as List<dynamic>)
          .map((json) => Dimension.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching dimensions: $e');
    }
  }

  Future<List<Category>> fetchCategories(String lang) async {
    try {
      final response = await _client.from('categories').select('*, category_translations(*)');
      flattenTranslationList(response as List<dynamic>, 'category_translations', ['name'], lang);
      return (response as List<dynamic>)
          .map((json) => Category.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  Future<List<FitnessProgram>> fetchFitnessPrograms(String lang) async {
    try {
      final response = await _client.from('fitness_programs').select(
        '*, fitness_program_translations(*), '
        'workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*)))))), '
        'workout_plans(*, workout_plan_translations(*), workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*))))))), '
        'activities(*, activity_translations(*)), '
        'tracking_modules(*, tracking_module_translations(*)), '
        'habits(*, habit_translations(*))'
      );

      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        flattenTranslation(rowMap, 'fitness_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
        
        flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        flattenTranslationList(rowMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
        flattenTranslationList(rowMap['tracking_modules'] as List<dynamic>? ?? [], 'tracking_module_translations', ['name', 'description'], lang);
        
        final workoutPlans = rowMap['workout_plans'] as List<dynamic>? ?? [];
        for (var plan in workoutPlans) {
          final planMap = plan as Map<String, dynamic>;
          flattenTranslation(planMap, 'workout_plan_translations', ['name'], lang);
          _flattenWorkouts(planMap['workouts'] as List<dynamic>? ?? [], lang);
        }

        _flattenWorkouts(rowMap['workouts'] as List<dynamic>? ?? [], lang);
      }

      return (response as List<dynamic>)
          .map((json) => FitnessProgram.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching fitness_programs: $e');
    }
  }

  void _flattenWorkouts(List<dynamic> workouts, String lang) {
    for (var w in workouts) {
      final wMap = w as Map<String, dynamic>;
      flattenTranslation(wMap, 'workout_translations', ['name'], lang);
      
      final tagsData = wMap['tags'] as List<dynamic>? ?? [];
      for (var tagData in tagsData) {
        final tagDataMap = tagData as Map<String, dynamic>;
        if (tagDataMap['tags'] != null) {
          flattenTranslation(tagDataMap['tags'] as Map<String, dynamic>, 'tag_translations', ['name'], lang);
        }
      }

      final exercises = wMap['exercises'] as List<dynamic>? ?? [];
      for (var ex in exercises) {
        final exMap = ex as Map<String, dynamic>;
        if (exMap['definition'] != null) {
          final defMap = exMap['definition'] as Map<String, dynamic>;
          flattenTranslation(defMap, 'exercise_definition_translations', ['name', 'description', 'instructions', 'level'], lang);
          
          final defTagsData = defMap['tags'] as List<dynamic>? ?? [];
          for (var defTag in defTagsData) {
            final defTagMap = defTag as Map<String, dynamic>;
            if (defTagMap['tags'] != null) {
              flattenTranslation(defTagMap['tags'] as Map<String, dynamic>, 'tag_translations', ['name'], lang);
            }
          }
        }
      }
    }
  }

  Future<List<ImprovProgram>> fetchImprovPrograms(String lang) async {
    try {
      final response = await _client.from('improv_programs').select(
        '*, improv_program_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*)), tracking_modules(*, tracking_module_translations(*))'
      );
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        flattenTranslation(rowMap, 'improv_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
        flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        flattenTranslationList(rowMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
        flattenTranslationList(rowMap['tracking_modules'] as List<dynamic>? ?? [], 'tracking_module_translations', ['name', 'description'], lang);
      }
      return (response as List<dynamic>)
          .map((json) => ImprovProgram.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching improv_programs: $e');
    }
  }

  Future<List<ImprovPath>> fetchImprovPaths(String lang) async {
    try {
      final response = await _client.from('improv_paths').select(
        '*, improv_path_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*)), tracking_modules(*, tracking_module_translations(*))'
      );
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        flattenTranslation(rowMap, 'improv_path_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
        flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        flattenTranslationList(rowMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
        flattenTranslationList(rowMap['tracking_modules'] as List<dynamic>? ?? [], 'tracking_module_translations', ['name', 'description'], lang);
      }
      return (response as List<dynamic>)
          .map((json) => ImprovPath.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching improv_paths: $e');
    }
  }

  Future<List<Activity>> fetchActivities(String lang) async {
    try {
      final response = await _client.from('activities').select('*, activity_translations(*)');
      flattenTranslationList(response as List<dynamic>, 'activity_translations', ['name', 'description'], lang);
      return (response as List<dynamic>)
          .map((json) => Activity.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching activities: $e');
    }
  }

  Future<List<TrackingModule>> fetchTrackingModules(String lang) async {
    try {
      final response = await _client.from('tracking_modules').select('*, tracking_module_translations(*)');
      flattenTranslationList(response as List<dynamic>, 'tracking_module_translations', ['name', 'description'], lang);
      return (response as List<dynamic>)
          .map((json) => TrackingModule.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching tracking_modules: $e');
    }
  }

  Future<List<TrackingMeasurement>> fetchTrackingMeasurements() async {
    try {
      final response = await _client.from('tracking_measurements').select();
      return (response as List<dynamic>)
          .map((json) => TrackingMeasurement.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching tracking_measurements: $e');
    }
  }

  Future<List<Habit>> fetchHabits(String lang) async {
    try {
      final response = await _client.from('habits').select('*, habit_translations(*)');
      flattenTranslationList(response as List<dynamic>, 'habit_translations', ['name', 'description'], lang);
      return (response as List<dynamic>)
          .map((json) => Habit.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching habits: $e');
    }
  }

  Future<List<WorkoutPlan>> fetchWorkoutPlans(String lang) async {
    try {
      final response = await _client.from('workout_plans').select('*, workout_plan_translations(*), workouts(*, workout_translations(*)), activities(*, activity_translations(*))');
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        flattenTranslation(rowMap, 'workout_plan_translations', ['name'], lang);
        flattenTranslationList(rowMap['workouts'] as List<dynamic>? ?? [], 'workout_translations', ['name'], lang);
        flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
      }
      return (response as List<dynamic>)
          .map((json) => WorkoutPlan.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching workout_plans: $e');
    }
  }

  Future<List<Workout>> fetchWorkouts(String lang) async {
    try {
      final response = await _client.from('workouts').select('*, workout_translations(*), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*))), activities(*, activity_translations(*))');
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        flattenTranslation(rowMap, 'workout_translations', ['name'], lang);
        flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        
        final exercises = rowMap['exercises'] as List<dynamic>? ?? [];
        for (var ex in exercises) {
          final exMap = ex as Map<String, dynamic>;
          if (exMap['definition'] != null) {
            flattenTranslation(exMap['definition'] as Map<String, dynamic>, 'exercise_definition_translations', ['name', 'description', 'instructions', 'level'], lang);
          }
        }
      }
      return (response as List<dynamic>)
          .map((json) => Workout.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching workouts: $e');
    }
  }

  Future<List<ExerciseDefinition>> fetchExerciseDefinitions(String lang) async {
    try {
      final response = await _client.from('exercise_definitions').select('*, exercise_definition_translations(*)');
      flattenTranslationList(response as List<dynamic>, 'exercise_definition_translations', ['name', 'description', 'instructions', 'level'], lang);
      return (response as List<dynamic>)
          .map((json) => ExerciseDefinition.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching exercise_definitions: $e');
    }
  }

  Future<List<ExercisePrescription>> fetchExercisePrescriptions(String lang) async {
    try {
      final response = await _client.from('exercise_prescriptions').select('*, definition:exercise_definitions(*, exercise_definition_translations(*))');
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        if (rowMap['definition'] != null) {
          flattenTranslation(rowMap['definition'] as Map<String, dynamic>, 'exercise_definition_translations', ['name', 'description', 'instructions', 'level'], lang);
        }
      }
      return (response as List<dynamic>)
          .map((json) => ExercisePrescription.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching exercise_prescriptions: $e');
    }
  }

  Future<List<Tag>> fetchTags(String lang) async {
    try {
      final response = await _client.from('tags').select('*, tag_translations(*)');
      flattenTranslationList(response as List<dynamic>, 'tag_translations', ['name'], lang);
      return (response as List<dynamic>)
          .map((json) => Tag.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching tags: $e');
    }
  }
}
