import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:vita_pilot/domain/models/dimension.dart';
import 'package:vita_pilot/domain/models/category.dart';
import 'package:vita_pilot/domain/models/fitness_program.dart';
import 'package:vita_pilot/domain/models/improv_program.dart';
import 'package:vita_pilot/domain/models/improv_path.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/user_tracking_module.dart';
import 'package:vita_pilot/domain/models/catalog_tracking_module.dart';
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
      final response = await _client.from('catalog_fitness_programs').select(
        '*, fitness_program_translations(*), '
        'workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*)))))), '
        'workout_plans(*, workout_plan_translations(*), workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*))))))), '
        'activities(*, activity_translations(*)), '
        'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
        'habits(*, habit_translations(*))'
      );

      final List<FitnessProgram> programs = [];
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        _mapFitnessProgram(rowMap, lang);
        programs.add(FitnessProgram.fromJson(rowMap));
      }

      return programs;
    } catch (e) {
      throw Exception('Error fetching fitness_programs: $e');
    }
  }

  Future<Map<String, dynamic>?> fetchSingleFitnessProgramRaw(String id) async {
    try {
      final response = await _client.from('catalog_fitness_programs').select(
        '*, fitness_program_translations(*), '
        'workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*)))))), '
        'workout_plans(*, workout_plan_translations(*), workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*))))))), '
        'activities(*, activity_translations(*)), '
        'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
        'habits(*, habit_translations(*))'
      ).eq('id', id).maybeSingle();

      return response;
    } catch (e) {
      throw Exception('Error fetching single fitness program raw: $e');
    }
  }

  static FitnessProgram parseFitnessProgramFromRaw(Map<String, dynamic> rawMap, String lang) {
    final copy = jsonDecode(jsonEncode(rawMap)) as Map<String, dynamic>;
    _mapFitnessProgramStatic(copy, lang);
    return FitnessProgram.fromJson(copy);
  }

  Future<FitnessProgram?> fetchSingleFitnessProgram(String id, String lang) async {
    final raw = await fetchSingleFitnessProgramRaw(id);
    if (raw == null) return null;
    return parseFitnessProgramFromRaw(raw, lang);
  }

  void _mapFitnessProgram(Map<String, dynamic> rowMap, String lang) {
    _mapFitnessProgramStatic(rowMap, lang);
  }

  static void _mapFitnessProgramStatic(Map<String, dynamic> rowMap, String lang) {
    flattenTranslation(rowMap, 'fitness_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
    
    flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
    flattenTranslationList(rowMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
    
    final programTrackingModules = rowMap['program_tracking_modules'] as List<dynamic>? ?? [];
    final trackingModules = <Map<String, dynamic>>[];
    for (var ptm in programTrackingModules) {
      final tmMap = (ptm as Map<String, dynamic>)['catalog_tracking_modules'] as Map<String, dynamic>?;
      if (tmMap != null) {
        flattenTranslation(tmMap, 'tracking_modules_i18n', ['name', 'description'], lang);
        tmMap['tracking_module_id'] = tmMap['id'];
        tmMap['execution_status'] = 'not_started';
        tmMap['translated_name'] = tmMap['name'] ?? 'Unknown Module';
        tmMap['translated_description'] = tmMap['description'] ?? '';
        trackingModules.add(tmMap);
      }
    }
    rowMap['tracking_modules'] = trackingModules;
    rowMap.remove('program_tracking_modules');
    
    final workoutPlans = rowMap['workout_plans'] as List<dynamic>? ?? [];
    for (var plan in workoutPlans) {
      final planMap = plan as Map<String, dynamic>;
      flattenTranslation(planMap, 'workout_plan_translations', ['name'], lang);
      _flattenWorkoutsStatic(planMap['workouts'] as List<dynamic>? ?? [], lang);
    }

    _flattenWorkoutsStatic(rowMap['workouts'] as List<dynamic>? ?? [], lang);
  }

  void _flattenWorkouts(List<dynamic> workouts, String lang) {
    _flattenWorkoutsStatic(workouts, lang);
  }

  static void _flattenWorkoutsStatic(List<dynamic> workouts, String lang) {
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
      final response = await _client.from('catalog_improv_programs').select(
        '*, improv_program_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*))'
      );
      final List<ImprovProgram> programs = [];
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        _mapImprovProgram(rowMap, lang);
        programs.add(ImprovProgram.fromJson(rowMap));
      }
      return programs;
    } catch (e) {
      throw Exception('Error fetching improv_programs: $e');
    }
  }

  Future<ImprovProgram?> fetchSingleImprovProgram(String id, String lang) async {
    try {
      final response = await _client.from('catalog_improv_programs').select(
        '*, improv_program_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*))'
      ).eq('id', id).maybeSingle();
      if (response == null) return null;
      final rowMap = response;
      _mapImprovProgram(rowMap, lang);
      return ImprovProgram.fromJson(rowMap);
    } catch (e) {
      throw Exception('Error fetching single improv program: $e');
    }
  }

  void _mapImprovProgram(Map<String, dynamic> rowMap, String lang) {
    flattenTranslation(rowMap, 'improv_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
    flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
    flattenTranslationList(rowMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
    rowMap['tracking_modules'] = [];
  }

  Future<List<ImprovPath>> fetchImprovPaths(String lang) async {
    try {
      final response = await _client.from('catalog_improv_paths').select(
        '*, improv_path_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*))'
      );
      final List<ImprovPath> paths = [];
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        _mapImprovPath(rowMap, lang);
        paths.add(ImprovPath.fromJson(rowMap));
      }
      return paths;
    } catch (e) {
      throw Exception('Error fetching improv_paths: $e');
    }
  }

  Future<ImprovPath?> fetchSingleImprovPath(String id, String lang) async {
    try {
      final response = await _client.from('catalog_improv_paths').select(
        '*, improv_path_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*))'
      ).eq('id', id).maybeSingle();
      if (response == null) return null;
      final rowMap = response;
      _mapImprovPath(rowMap, lang);
      return ImprovPath.fromJson(rowMap);
    } catch (e) {
      throw Exception('Error fetching single improv path: $e');
    }
  }

  void _mapImprovPath(Map<String, dynamic> rowMap, String lang) {
    flattenTranslation(rowMap, 'improv_path_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
    flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
    flattenTranslationList(rowMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
    rowMap['tracking_modules'] = [];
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

  Future<List<CatalogTrackingModule>> fetchCatalogTrackingModules(String lang) async {
    try {
      final response = await _client.from('catalog_tracking_modules').select('*, tracking_modules_i18n(*)');
      
      return (response as List<dynamic>).map((row) {
        final rowMap = row as Map<String, dynamic>;
        
        flattenTranslation(rowMap, 'tracking_modules_i18n', ['name', 'description'], lang);
        
        return CatalogTrackingModule.fromJson({
          'id': rowMap['id'],
          'module_type': rowMap['module_type'] ?? 'Basic',
          'catalog_status': rowMap['catalog_status'] ?? 'draft',
          'price': rowMap['price'] ?? 0.0,
          'thumbnail_url': rowMap['thumbnail_url'],
          'translated_name': rowMap['name'] ?? 'Unknown Module',
          'translated_description': rowMap['description'] ?? '',
        });
      }).toList();
    } catch (e) {
      throw Exception('Error fetching catalog tracking_modules: $e');
    }
  }

  Future<List<UserTrackingModule>> fetchUserTrackingModules(String lang) async {
    try {
      final response = await _client.from('user_tracking_modules').select(
        '*, catalog_tracking_modules(*, tracking_modules_i18n(*))'
      );
      
      return (response as List<dynamic>).map((row) {
        final rowMap = row as Map<String, dynamic>;
        final module = rowMap['catalog_tracking_modules'] as Map<String, dynamic>? ?? {};
        
        flattenTranslation(module, 'tracking_modules_i18n', ['name', 'description'], lang);
        
        return UserTrackingModule.fromJson({
          'tracking_module_id': rowMap['tracking_module_id'],
          'module_type': module['module_type'] ?? 'Basic',
          'translated_name': module['name'] ?? 'Unknown Module',
          'translated_description': module['description'] ?? '',
          'execution_status': rowMap['execution_status'] ?? 'active',
          'user_device_id': rowMap['user_device_id'],
          'user_device_type': rowMap['user_device_type'],
        });
      }).toList();
    } catch (e) {
      throw Exception('Error fetching user_tracking_modules: $e');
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

  Future<void> redeemCode(String code, String email) async {
    try {
      final response = await _client.rpc(
        'test_redeem_code',
        params: {'p_code': code, 'p_email': email},
      );
      
      final Map<String, dynamic> result = response as Map<String, dynamic>;
      
      if (result['success'] == false) {
        throw Exception(result['message']);
      }
    } catch (e) {
      throw Exception('Error redeeming code: $e');
    }
  }

  Future<List<FitnessProgram>> fetchUserFitnessPrograms(String lang) async {
    try {
      final response = await _client.from('user_fitness_programs').select(
        '*, catalog_fitness_programs(*, fitness_program_translations(*), '
        'workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*)))))), '
        'workout_plans(*, workout_plan_translations(*), workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*))), exercises:exercise_prescriptions(*, definition:exercise_definitions(*, exercise_definition_translations(*), tags:exercise_definition_tags(tags(*, tag_translations(*))))))), '
        'activities(*, activity_translations(*)), '
        'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
        'habits(*, habit_translations(*)))'
      );

      final List<FitnessProgram> programs = [];

      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        final catalogMap = rowMap['catalog_fitness_programs'] as Map<String, dynamic>?;
        if (catalogMap == null) continue;

        flattenTranslation(catalogMap, 'fitness_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
        
        flattenTranslationList(catalogMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        flattenTranslationList(catalogMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
        
        final programTrackingModules = catalogMap['program_tracking_modules'] as List<dynamic>? ?? [];
        final trackingModules = <Map<String, dynamic>>[];
        for (var ptm in programTrackingModules) {
          final tmMap = (ptm as Map<String, dynamic>)['catalog_tracking_modules'] as Map<String, dynamic>?;
          if (tmMap != null) {
            flattenTranslation(tmMap, 'tracking_modules_i18n', ['name', 'description'], lang);
            tmMap['tracking_module_id'] = tmMap['id'];
            tmMap['execution_status'] = 'not_started';
            tmMap['translated_name'] = tmMap['name'] ?? 'Unknown Module';
            tmMap['translated_description'] = tmMap['description'] ?? '';
            trackingModules.add(tmMap);
          }
        }
        catalogMap['tracking_modules'] = trackingModules;
        catalogMap.remove('program_tracking_modules');
        
        final workoutPlans = catalogMap['workout_plans'] as List<dynamic>? ?? [];
        for (var plan in workoutPlans) {
          final planMap = plan as Map<String, dynamic>;
          flattenTranslation(planMap, 'workout_plan_translations', ['name'], lang);
          _flattenWorkouts(planMap['workouts'] as List<dynamic>? ?? [], lang);
        }

        _flattenWorkouts(catalogMap['workouts'] as List<dynamic>? ?? [], lang);

        catalogMap['start_date'] = rowMap['start_date'];
        catalogMap['final_date'] = rowMap['final_date'];
        catalogMap['execution_status'] = 'active';
        
        programs.add(FitnessProgram.fromJson(catalogMap));
      }
      return programs;
    } catch (e) {
      throw Exception('Error fetching user_fitness_programs: $e');
    }
  }

  Future<List<ImprovProgram>> fetchUserImprovPrograms(String lang) async {
    try {
      final response = await _client.from('user_improv_programs').select(
        '*, catalog_improv_programs(*, improv_program_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*)))'
      );
      
      final List<ImprovProgram> programs = [];
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        final catalogMap = rowMap['catalog_improv_programs'] as Map<String, dynamic>?;
        if (catalogMap == null) continue;

        flattenTranslation(catalogMap, 'improv_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
        flattenTranslationList(catalogMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        flattenTranslationList(catalogMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
        catalogMap['tracking_modules'] = [];

        catalogMap['start_date'] = rowMap['start_date'];
        catalogMap['final_date'] = rowMap['final_date'];
        catalogMap['execution_status'] = 'active';

        programs.add(ImprovProgram.fromJson(catalogMap));
      }
      return programs;
    } catch (e) {
      throw Exception('Error fetching user_improv_programs: $e');
    }
  }

  Future<List<ImprovPath>> fetchUserImprovPaths(String lang) async {
    try {
      final response = await _client.from('user_improv_paths').select(
        '*, catalog_improv_paths(*, improv_path_translations(*), activities(*, activity_translations(*)), habits(*, habit_translations(*)))'
      );
      
      final List<ImprovPath> paths = [];
      for (var row in response as List<dynamic>) {
        final rowMap = row as Map<String, dynamic>;
        final catalogMap = rowMap['catalog_improv_paths'] as Map<String, dynamic>?;
        if (catalogMap == null) continue;

        flattenTranslation(catalogMap, 'improv_path_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
        flattenTranslationList(catalogMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        flattenTranslationList(catalogMap['habits'] as List<dynamic>? ?? [], 'habit_translations', ['name', 'description'], lang);
        catalogMap['tracking_modules'] = [];

        catalogMap['start_date'] = rowMap['start_date'];
        catalogMap['final_date'] = rowMap['final_date'];
        catalogMap['execution_status'] = 'active';

        paths.add(ImprovPath.fromJson(catalogMap));
      }
      return paths;
    } catch (e) {
      throw Exception('Error fetching user_improv_paths: $e');
    }
  }
}
