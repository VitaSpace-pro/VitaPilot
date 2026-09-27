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

  Future<List<Category>> fetchCategories() async {
    try {
      final response = await _client.from('categories').select();
      return (response as List<dynamic>)
          .map((json) => Category.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching categories: $e');
    }
  }

  Future<List<FitnessProgram>> fetchFitnessPrograms() async {
    try {
      final response = await _client.from('fitness_programs').select(
        '*, '
        'workouts(*, tags:workout_tags(tags(*)), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, tags:exercise_definition_tags(tags(*))))), '
        'workout_plans(*, workouts(*, tags:workout_tags(tags(*)), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, tags:exercise_definition_tags(tags(*)))))), '
        'activities(*), '
        'tracking_modules(*), '
        'habits(*)'
      );
      return (response as List<dynamic>)
          .map((json) => FitnessProgram.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching fitness_programs: $e');
    }
  }

  Future<List<ImprovProgram>> fetchImprovPrograms() async {
    try {
      final response = await _client.from('improv_programs').select('*, activities(*), habits(*), tracking_modules(*)');
      return (response as List<dynamic>)
          .map((json) => ImprovProgram.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching improv_programs: $e');
    }
  }

  Future<List<ImprovPath>> fetchImprovPaths() async {
    try {
      final response = await _client.from('improv_paths').select('*, activities(*), habits(*), tracking_modules(*)');
      return (response as List<dynamic>)
          .map((json) => ImprovPath.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching improv_paths: $e');
    }
  }

  Future<List<Activity>> fetchActivities() async {
    try {
      final response = await _client.from('activities').select();
      return (response as List<dynamic>)
          .map((json) => Activity.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching activities: $e');
    }
  }

  Future<List<TrackingModule>> fetchTrackingModules() async {
    try {
      final response = await _client.from('tracking_modules').select();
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

  Future<List<Habit>> fetchHabits() async {
    try {
      final response = await _client.from('habits').select();
      return (response as List<dynamic>)
          .map((json) => Habit.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching habits: $e');
    }
  }

  Future<List<WorkoutPlan>> fetchWorkoutPlans() async {
    try {
      final response = await _client.from('workout_plans').select('*, workouts(*), activities(*)');
      return (response as List<dynamic>)
          .map((json) => WorkoutPlan.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching workout_plans: $e');
    }
  }

  Future<List<Workout>> fetchWorkouts() async {
    try {
      final response = await _client.from('workouts').select('*, exercises:exercise_prescriptions(*), activities(*)');
      return (response as List<dynamic>)
          .map((json) => Workout.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching workouts: $e');
    }
  }

  Future<List<ExerciseDefinition>> fetchExerciseDefinitions() async {
    try {
      final response = await _client.from('exercise_definitions').select();
      return (response as List<dynamic>)
          .map((json) => ExerciseDefinition.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching exercise_definitions: $e');
    }
  }

  Future<List<ExercisePrescription>> fetchExercisePrescriptions() async {
    try {
      final response = await _client.from('exercise_prescriptions').select('*, definition:exercise_definitions(*)');
      return (response as List<dynamic>)
          .map((json) => ExercisePrescription.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching exercise_prescriptions: $e');
    }
  }

  Future<List<Tag>> fetchTags() async {
    try {
      final response = await _client.from('tags').select();
      return (response as List<dynamic>)
          .map((json) => Tag.fromJson(json as Map<String, dynamic>))
          .toList();
    } catch (e) {
      throw Exception('Error fetching tags: $e');
    }
  }
}
