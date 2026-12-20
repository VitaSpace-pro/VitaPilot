import 'dart:convert';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:life_system/domain/models/dimension.dart';
import 'package:life_system/domain/models/category.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/improv_program.dart';
import 'package:life_system/domain/models/improv_path.dart';
import 'package:life_system/domain/models/activity.dart';
import 'package:life_system/domain/models/user_tracking_module.dart';
import 'package:life_system/domain/models/catalog_tracking_module.dart';
import 'package:life_system/domain/models/habit.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/tag.dart';
import 'package:life_system/data/utils/translation_flattener.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';
import 'package:life_system/domain/models/user_goal.dart';
import 'package:life_system/domain/models/user_goal_guideline.dart';
import 'package:life_system/domain/models/user_goal_link.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
// Disabled per user request (2026-12-17): cat_fit_holistic_profiles is not downloaded in Flutter app.
// import 'package:life_system/domain/models/user_holistic_profile.dart';
import 'package:life_system/domain/models/user_program_habit.dart';
import 'package:life_system/domain/models/discovery_profile.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';
import 'package:life_system/data/constants/supabase_fitness_tables.dart';

class SupabaseSyncRepository {
  final SupabaseClient _client;

  SupabaseSyncRepository([SupabaseClient? client])
      : _client = client ?? Supabase.instance.client;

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

  Future<List<CatalogFitnessProgram>> fetchFitnessPrograms(String lang) async {
    for (final table in [
      SupabaseFitnessTables.programs,
      SupabaseFitnessTables.legacyPrograms,
      'fitness_programs',
    ]) {
      try {
        dynamic response;
        try {
          response = await _client.from(table).select(
            '*, fitness_program_translations(*), '
            'activities(*, activity_translations(*)), '
            'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
            'habits(*, habit_translations(*))'
          );
        } catch (_) {
          try {
            response = await _client.from(table).select(
              '*, '
              'activities(*, activity_translations(*)), '
              'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
              'habits(*, habit_translations(*))'
            );
          } catch (_) {
            response = await _client.from(table).select();
          }
        }

        final List<CatalogFitnessProgram> programs = [];
        for (var row in response as List<dynamic>) {
          final rowMap = row as Map<String, dynamic>;
          _mapFitnessProgram(rowMap, lang);
          programs.add(CatalogFitnessProgram.fromJson(rowMap));
        }

        return programs;
      } catch (_) {}
    }
    throw Exception('Error fetching fitness programs from catalog');
  }

  Future<Map<String, dynamic>?> fetchSingleFitnessProgramRaw(String id) async {
    final parsedId = int.tryParse(id);
    for (final table in [
      SupabaseFitnessTables.programs,
      SupabaseFitnessTables.legacyPrograms,
      'fitness_programs',
    ]) {
      try {
        final query = _client.from(table).select();
        final v3Res = parsedId != null
            ? await query.eq('fitness_program_id', parsedId).maybeSingle()
            : await query.eq('id', id).maybeSingle();
        if (v3Res != null) {
          return v3Res;
        }
      } catch (_) {}
    }

    for (final table in [
      SupabaseFitnessTables.programs,
      SupabaseFitnessTables.legacyPrograms,
    ]) {
      try {
        final response = await _client.from(table).select(
          '*, fitness_program_translations(*), '
          'workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*)))), '
          'activities(*, activity_translations(*)), '
          'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
          'habits(*, habit_translations(*))'
        ).eq('id', id).maybeSingle();

        if (response != null) return response;
      } catch (_) {}
    }
    return null;
  }

  static CatalogFitnessProgram parseFitnessProgramFromRaw(Map<String, dynamic> rawMap, String lang) {
    final copy = jsonDecode(jsonEncode(rawMap)) as Map<String, dynamic>;
    _mapFitnessProgramStatic(copy, lang);
    return CatalogFitnessProgram.fromJson(copy);
  }

  Future<CatalogFitnessProgram?> fetchSingleFitnessProgram(String id, String lang) async {
    final raw = await fetchSingleFitnessProgramRaw(id);
    if (raw == null) return null;
    return parseFitnessProgramFromRaw(raw, lang);
  }

  void _mapFitnessProgram(Map<String, dynamic> rowMap, String lang) {
    _mapFitnessProgramStatic(rowMap, lang);
  }

  static void _mapFitnessProgramStatic(Map<String, dynamic> rowMap, String lang) {
    flattenTranslation(rowMap, 'fitness_program_translations', ['name', 'level', 'main_goal', 'intermediate_goals'], lang);
    if (rowMap['name'] != null && rowMap['program_name'] == null) {
      rowMap['program_name'] = rowMap['name'];
    }
    if (rowMap['level'] != null && rowMap['difficulty_level'] == null) {
      rowMap['difficulty_level'] = rowMap['level'];
    }
    if (rowMap['id'] != null && rowMap['fitness_program_id'] == null) {
      rowMap['fitness_program_id'] = rowMap['id'];
    }
    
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

    _flattenWorkoutsStatic(rowMap['workouts'] as List<dynamic>? ?? [], lang);
  }

  void _flattenWorkouts(List<dynamic> workouts, String lang) {
    _flattenWorkoutsStatic(workouts, lang);
  }

  static void _flattenWorkoutsStatic(List<dynamic> workouts, String lang) {
    for (var w in workouts) {
      final wMap = w as Map<String, dynamic>;
      flattenTranslation(wMap, 'workout_translations', ['name'], lang);
      if (wMap['name'] != null && wMap['workout_name'] == null) {
        wMap['workout_name'] = wMap['name'];
      }
      if (wMap['id'] != null && wMap['workout_id'] == null) {
        wMap['workout_id'] = wMap['id'];
      }
      
      final tagsData = wMap['tags'] as List<dynamic>? ?? [];
      for (var tagData in tagsData) {
        final tagDataMap = tagData as Map<String, dynamic>;
        if (tagDataMap['tags'] != null) {
          flattenTranslation(tagDataMap['tags'] as Map<String, dynamic>, 'tag_translations', ['name'], lang);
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

  Future<List<UserTrainingPlan>> fetchTrainingPlans(String lang) async {
    for (final table in [SupabaseFitnessTables.trainingPlans, SupabaseFitnessTables.legacyTrainingPlans]) {
      try {
        final response = await _client.from(table).select();
        return (response as List<dynamic>)
            .map((json) => UserTrainingPlan.fromJson(json as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    throw Exception('Error fetching training_plans');
  }

  Future<List<UserTrainingPlan>> fetchCatalogTrainingPlans(String lang) async {
    for (final table in [SupabaseFitnessTables.trainingPlans, SupabaseFitnessTables.legacyTrainingPlans]) {
      try {
        final response = await _client
            .from(table)
            .select()
            .order('plan_name', ascending: true);
        final plans = (response as List<dynamic>)
            .map((json) => UserTrainingPlan.fromJson(json as Map<String, dynamic>))
            .toList();
        final available = plans.where((p) => p.status == 'available').toList();
        return available.isNotEmpty ? available : plans;
      } catch (_) {}
    }
    throw Exception('Error fetching catalog training plans');
  }

  Future<List<UserWorkout>> fetchCatalogWorkouts(String lang) async {
    for (final table in [SupabaseFitnessTables.workouts, SupabaseFitnessTables.legacyWorkouts]) {
      try {
        final response = await _client
            .from(table)
            .select();
        final workouts = (response as List<dynamic>)
            .map((json) => UserWorkout.fromJson(json as Map<String, dynamic>))
            .toList();
        final available = workouts.where((w) => w.status == 'available' || w.isFreeSample).toList();
        return available.isNotEmpty ? available : workouts;
      } catch (_) {}
    }
    throw Exception('Error fetching catalog workouts');
  }

  // --- v8.0 Server-Side Discovery & Health-Screening Filter RPCs ---

  Future<List<CatalogFitnessProgram>> filterFitnessPrograms(
    DiscoveryProfile profile, {
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _client.rpc(
      SupabaseFitnessTables.rpcFilterFitPrograms,
      params: profile.toProgramsRpcParams(limit: limit, offset: offset),
    );
    if (response is! List) return const [];
    return response
        .whereType<Map>()
        .map((row) => CatalogFitnessProgram.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<List<UserTrainingPlan>> filterTrainingPlans(
    DiscoveryProfile profile, {
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _client.rpc(
      SupabaseFitnessTables.rpcFilterFitPlans,
      params: profile.toPlansRpcParams(limit: limit, offset: offset),
    );
    if (response is! List) return const [];
    return response.whereType<Map>().map((row) {
      final map = Map<String, dynamic>.from(row);
      map['plan_name'] = (map['plan_name'] as String?) ?? '';
      map['summary'] = (map['summary'] as String?) ?? '';
      map['difficulty_level'] = (map['difficulty_level'] as String?) ?? 'beginner';
      map['split_type'] = (map['split_type'] as String?) ?? '';
      return UserTrainingPlan.fromJson(map);
    }).toList();
  }

  Future<List<UserWorkout>> filterWorkouts(
    DiscoveryProfile profile, {
    int? maxMinutes,
    bool freeOnly = true,
    int limit = 20,
    int offset = 0,
  }) async {
    final response = await _client.rpc(
      SupabaseFitnessTables.rpcFilterWorkouts,
      params: profile.toWorkoutsRpcParams(
        maxMinutes: maxMinutes,
        freeOnly: freeOnly,
        limit: limit,
        offset: offset,
      ),
    );
    if (response is! List) return const [];
    return response
        .whereType<Map>()
        .map((row) => UserWorkout.fromJson(Map<String, dynamic>.from(row)))
        .toList();
  }

  Future<List<UserExercise>> fetchExercises(String lang) async {
    for (final table in [SupabaseFitnessTables.exercises, SupabaseFitnessTables.legacyExercises]) {
      try {
        final response = await _client.from(table).select();
        return (response as List<dynamic>)
            .map((json) => UserExercise.fromJson(json as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    throw Exception('Error fetching exercises');
  }

  Future<List<UserWorkoutExercise>> fetchWorkoutExercises() async {
    for (final table in [SupabaseFitnessTables.workoutExercises, SupabaseFitnessTables.legacyWorkoutExercises]) {
      try {
        final response = await _client.from(table).select();
        return (response as List<dynamic>)
            .map((json) => UserWorkoutExercise.fromJson(json as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    throw Exception('Error fetching workout_exercises');
  }

  Future<List<UserExerciseSet>> fetchExerciseSets() async {
    for (final table in [SupabaseFitnessTables.exerciseSets, SupabaseFitnessTables.legacyExerciseSets]) {
      try {
        final response = await _client.from(table).select();
        return (response as List<dynamic>)
            .map((json) => UserExerciseSet.fromJson(json as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    throw Exception('Error fetching exercise_sets');
  }

  Future<List<UserWorkout>> fetchWorkouts(String lang) async {
    for (final table in [SupabaseFitnessTables.workouts, SupabaseFitnessTables.legacyWorkouts]) {
      try {
        final response = await _client.from(table).select('*, workout_translations(*), activities(*, activity_translations(*))');
        for (var row in response as List<dynamic>) {
          final rowMap = row as Map<String, dynamic>;
          flattenTranslation(rowMap, 'workout_translations', ['name'], lang);
          flattenTranslationList(rowMap['activities'] as List<dynamic>? ?? [], 'activity_translations', ['name', 'description'], lang);
        }
        return (response as List<dynamic>)
            .map((json) => UserWorkout.fromJson(json as Map<String, dynamic>))
            .toList();
      } catch (_) {}
    }
    throw Exception('Error fetching workouts');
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

  Future<List<CatalogFitnessProgram>> fetchUserFitnessPrograms(String lang) async {
    try {
      final response = await _client.from('user_fitness_programs').select(
        '*, catalog_fitness_programs(*, fitness_program_translations(*), '
        'workouts(*, workout_translations(*), tags:workout_tags(tags(*, tag_translations(*)))), '
        'activities(*, activity_translations(*)), '
        'program_tracking_modules(catalog_tracking_modules(*, tracking_modules_i18n(*))), '
        'habits(*, habit_translations(*)))'
      );

      final List<CatalogFitnessProgram> programs = [];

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
        
        _flattenWorkouts(catalogMap['workouts'] as List<dynamic>? ?? [], lang);

        catalogMap['start_date'] = rowMap['start_date'];
        catalogMap['final_date'] = rowMap['final_date'];
        catalogMap['execution_status'] = 'active';
        
        programs.add(CatalogFitnessProgram.fromJson(catalogMap));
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

  /// Downloads all 13 related relational tables for a given fitness program
  Future<Map<String, dynamic>> downloadCompleteFitnessProgramData(int programId) async {
    // 1. Fetch program_phases
    List<Map<String, dynamic>> phasesRows = [];
    try {
      final res = await _client
          .from(SupabaseFitnessTables.programPhases)
          .select()
          .eq('fitness_program_id', programId)
          .order('phase_order', ascending: true);
      phasesRows = List<Map<String, dynamic>>.from(res as List);
    } catch (_) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.legacyProgramPhases)
            .select()
            .eq('fitness_program_id', programId)
            .order('phase_order', ascending: true);
        phasesRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {}
    }

    // 2. Fetch training_plans
    final planIds = phasesRows
        .map((p) => p['training_plan_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> plansRows = [];
    if (planIds.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.trainingPlans)
            .select()
            .inFilter('training_plan_id', planIds);
        plansRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {
        try {
          final res = await _client
              .from(SupabaseFitnessTables.legacyTrainingPlans)
              .select()
              .inFilter('training_plan_id', planIds);
          plansRows = List<Map<String, dynamic>>.from(res as List);
        } catch (_) {}
      }
    }

    // 3. Fetch workouts
    List<Map<String, dynamic>> workoutsRows = [];
    if (planIds.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.workouts)
            .select()
            .inFilter('training_plan_id', planIds)
            .order('order_in_cycle', ascending: true);
        workoutsRows = (res as List).map((r) => {
              ...(r as Map<String, dynamic>),
              'fitness_program_id': programId,
            }).toList();
      } catch (_) {
        try {
          final res = await _client
              .from(SupabaseFitnessTables.legacyWorkouts)
              .select()
              .inFilter('training_plan_id', planIds)
              .order('order_in_cycle', ascending: true);
          workoutsRows = (res as List).map((r) => {
                ...(r as Map<String, dynamic>),
                'fitness_program_id': programId,
              }).toList();
        } catch (_) {}
      }
    }

    // 4. Fetch workout_exercises
    final workoutIds = workoutsRows
        .map((w) => w['workout_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> workoutExercisesRows = [];
    if (workoutIds.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.workoutExercises)
            .select()
            .inFilter('workout_id', workoutIds)
            .order('exercise_order', ascending: true);
        workoutExercisesRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {
        try {
          final res = await _client
              .from(SupabaseFitnessTables.legacyWorkoutExercises)
              .select()
              .inFilter('workout_id', workoutIds)
              .order('exercise_order', ascending: true);
          workoutExercisesRows = List<Map<String, dynamic>>.from(res as List);
        } catch (_) {}
      }
    }

    // 5. Fetch exercise_sets
    final workoutExerciseIds = workoutExercisesRows
        .map((we) => we['workout_exercise_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> exerciseSetsRows = [];
    if (workoutExerciseIds.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.exerciseSets)
            .select()
            .inFilter('workout_exercise_id', workoutExerciseIds)
            .order('set_order', ascending: true);
        exerciseSetsRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {
        try {
          final res = await _client
              .from(SupabaseFitnessTables.legacyExerciseSets)
              .select()
              .inFilter('workout_exercise_id', workoutExerciseIds)
              .order('set_order', ascending: true);
          exerciseSetsRows = List<Map<String, dynamic>>.from(res as List);
        } catch (_) {}
      }
    }

    // 6. Fetch exercises
    final exerciseIds = workoutExercisesRows
        .map((we) => we['exercise_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> exercisesRows = [];
    if (exerciseIds.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.exercises)
            .select()
            .inFilter('exercise_id', exerciseIds);
        exercisesRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {
        try {
          final res = await _client
              .from(SupabaseFitnessTables.legacyExercises)
              .select()
              .inFilter('exercise_id', exerciseIds);
          exercisesRows = List<Map<String, dynamic>>.from(res as List);
        } catch (_) {}
      }
    }

    // 7. Fetch progression_rules
    List<Map<String, dynamic>> progressionRulesRows = [];
    try {
      final res = await _client
          .from(SupabaseFitnessTables.progressionRules)
          .select()
          .order('rule_order', ascending: true);
      final allRules = List<Map<String, dynamic>>.from(res as List);
      progressionRulesRows = allRules.where((r) {
        final type = r['applies_to_type'];
        final id = r['applies_to_id'];
        if (type == 'fitness_program' && id == programId) return true;
        if (type == 'training_plan' && planIds.contains(id)) return true;
        if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
        if (type == 'exercise' && exerciseIds.contains(id)) return true;

        final targetEx = readIntList(r, 'target_exercise_ids') as List<int>;
        if (targetEx.any((tId) => exerciseIds.contains(tId))) return true;

        if (r['macro_transition_program_id'] == programId) return true;

        return false;
      }).toList();
    } catch (_) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.legacyProgressionRules)
            .select()
            .order('rule_order', ascending: true);
        final allRules = List<Map<String, dynamic>>.from(res as List);
        progressionRulesRows = allRules.where((r) {
          final type = r['applies_to_type'];
          final id = r['applies_to_id'];
          if (type == 'fitness_program' && id == programId) return true;
          if (type == 'training_plan' && planIds.contains(id)) return true;
          if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
          if (type == 'exercise' && exerciseIds.contains(id)) return true;
          final targetEx = readIntList(r, 'target_exercise_ids') as List<int>;
          if (targetEx.any((tId) => exerciseIds.contains(tId))) return true;
          if (r['macro_transition_program_id'] == programId) return true;
          return false;
        }).toList();
      } catch (_) {}
    }
    _sortProgressionRuleRows(progressionRulesRows);
    exercisesRows = await _appendReferencedExercises(
      exercisesRows,
      progressionRulesRows: progressionRulesRows,
    );

    // 8. Fetch goal_links
    List<Map<String, dynamic>> goalLinksRows = [];
    try {
      final res = await _client.from(SupabaseFitnessTables.goalLinks).select();
      final allLinks = List<Map<String, dynamic>>.from(res as List);
      goalLinksRows = allLinks.where((gl) {
        final type = gl['entity_type'];
        final id = gl['entity_id'];
        if (type == 'fitness_program' && id == programId) return true;
        if (type == 'training_plan' && planIds.contains(id)) return true;
        if (type == 'workout' && workoutIds.contains(id)) return true;
        if (type == 'exercise' && exerciseIds.contains(id)) return true;
        return false;
      }).toList();
    } catch (_) {
      try {
        final res = await _client.from(SupabaseFitnessTables.legacyGoalLinks).select();
        final allLinks = List<Map<String, dynamic>>.from(res as List);
        goalLinksRows = allLinks.where((gl) {
          final type = gl['entity_type'];
          final id = gl['entity_id'];
          if (type == 'fitness_program' && id == programId) return true;
          if (type == 'training_plan' && planIds.contains(id)) return true;
          if (type == 'workout' && workoutIds.contains(id)) return true;
          if (type == 'exercise' && exerciseIds.contains(id)) return true;
          return false;
        }).toList();
      } catch (_) {}
    }

    // 8b. Fetch holistic_profiles (disabled per user request 2026-12-17; kept commented per Rule 16)
    // List<Map<String, dynamic>> holisticProfilesRows = [];
    // try {
    //   final res = await _client
    //       .from(SupabaseFitnessTables.holisticProfiles)
    //       .select()
    //       .eq('fitness_program_id', programId)
    //       .order('match_priority', ascending: true);
    //   holisticProfilesRows = List<Map<String, dynamic>>.from(res as List);
    // } catch (_) {
    //   try {
    //     final res = await _client
    //         .from(SupabaseFitnessTables.legacyHolisticProfiles)
    //         .select()
    //         .eq('fitness_program_id', programId)
    //         .order('match_priority', ascending: true);
    //     holisticProfilesRows = List<Map<String, dynamic>>.from(res as List);
    //   } catch (_) {}
    // }

    // 8c. Fetch program_habits (v6.3)
    List<Map<String, dynamic>> programHabitsRows = [];
    try {
      final res = await _client
          .from(SupabaseFitnessTables.programHabits)
          .select()
          .eq('fitness_program_id', programId)
          .order('holistic_profile_id', ascending: true)
          .order('habit_order', ascending: true);
      programHabitsRows = List<Map<String, dynamic>>.from(res as List);
    } catch (_) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.legacyProgramHabits)
            .select()
            .eq('fitness_program_id', programId)
            .order('holistic_profile_id', ascending: true)
            .order('habit_order', ascending: true);
        programHabitsRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {}
    }

    // 9. Fetch goals from centralized `goals` table (Migration 012: by goal_id)
    final goalIds = <int>{
      ...goalLinksRows.map((gl) => _asInt(gl['goal_id'])).whereType<int>(),
      ...programHabitsRows.map((h) => _asInt(h['goal_id'])).whereType<int>(),
    }.toList();

    List<Map<String, dynamic>> goalsRows = [];
    if (goalIds.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.goals)
            .select()
            .inFilter('goal_id', goalIds);
        goalsRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {}
    }

    // Goal names are still needed: goal_guidelines & safety_notes link by text.
    final goalNames = goalsRows
        .map((g) => g['goal_name'])
        .whereType<String>()
        .toSet()
        .toList();

    // 10. Fetch goal_guidelines
    List<Map<String, dynamic>> goalGuidelinesRows = [];
    if (goalNames.isNotEmpty) {
      try {
        final res = await _client
            .from(SupabaseFitnessTables.goalGuidelines)
            .select()
            .inFilter('goal', goalNames);
        goalGuidelinesRows = List<Map<String, dynamic>>.from(res as List);
      } catch (_) {
        try {
          final res = await _client
              .from(SupabaseFitnessTables.legacyGoalGuidelines)
              .select()
              .inFilter('goal', goalNames);
          goalGuidelinesRows = List<Map<String, dynamic>>.from(res as List);
        } catch (_) {}
      }
    }

    // 11. Fetch safety_notes
    List<Map<String, dynamic>> safetyNotesRows = [];
    try {
      final res = await _client.from(SupabaseFitnessTables.safetyNotes).select();
      final allNotes = List<Map<String, dynamic>>.from(res as List);
      safetyNotesRows = allNotes.where((sn) {
        final type = sn['entity_type'];
        final id = sn['entity_id'];
        final goal = sn['goal'];
        if (type == 'fitness_program' && id == programId) return true;
        if (type == 'training_plan' && planIds.contains(id)) return true;
        if (type == 'workout' && workoutIds.contains(id)) return true;
        if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
        if (type == 'exercise' && exerciseIds.contains(id)) return true;
        if (goal != null && goalNames.contains(goal)) return true;
        return false;
      }).toList();
    } catch (_) {
      try {
        final res = await _client.from(SupabaseFitnessTables.legacySafetyNotes).select();
        final allNotes = List<Map<String, dynamic>>.from(res as List);
        safetyNotesRows = allNotes.where((sn) {
          final type = sn['entity_type'];
          final id = sn['entity_id'];
          final goal = sn['goal'];
          if (type == 'fitness_program' && id == programId) return true;
          if (type == 'training_plan' && planIds.contains(id)) return true;
          if (type == 'workout' && workoutIds.contains(id)) return true;
          if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
          if (type == 'exercise' && exerciseIds.contains(id)) return true;
          if (goal != null && goalNames.contains(goal)) return true;
          return false;
        }).toList();
      } catch (_) {}
    }

    return {
      'program_phases': phasesRows.map((r) => UserProgramPhase.fromJson(r).toJson()).toList(),
      'training_plans': plansRows.map((r) => UserTrainingPlan.fromJson(r).toJson()).toList(),
      'workouts': workoutsRows.map((r) => UserWorkout.fromJson(r).toJson()).toList(),
      'workout_exercises': workoutExercisesRows.map((r) => UserWorkoutExercise.fromJson(r).toJson()).toList(),
      'exercise_sets': exerciseSetsRows.map((r) => UserExerciseSet.fromJson(r).toJson()).toList(),
      'exercises': exercisesRows.map((r) => UserExercise.fromJson(r).toJson()).toList(),
      'progression_rules': progressionRulesRows.map((r) => UserProgressionRule.fromJson(r).toJson()).toList(),
      'goals': goalsRows.map((r) => UserGoal.fromJson(r).toJson()).toList(),
      'goal_guidelines': goalGuidelinesRows.map((r) => UserGoalGuideline.fromJson(r).toJson()).toList(),
      'goal_links': goalLinksRows.map((r) => UserGoalLink.fromJson(r).toJson()).toList(),
      'safety_notes': safetyNotesRows.map((r) => UserSafetyNote.fromJson(r).toJson()).toList(),
      // 'holistic_profiles': holisticProfilesRows.map((r) => UserHolisticProfile.fromJson(r).toJson()).toList(),
      'program_habits': programHabitsRows.map((r) => UserProgramHabit.fromJson(r).toJson()).toList(),
    };
  }

  /// Downloads a standalone training plan (v6 Section 5.1).
  /// Excludes `fitness_programs` and `program_phases`.
  Future<Map<String, dynamic>> downloadStandaloneTrainingPlan(int planId) async {
    // 1. Fetch training_plan
    dynamic planRes;
    for (final table in [SupabaseFitnessTables.trainingPlans, SupabaseFitnessTables.legacyTrainingPlans]) {
      try {
        planRes = await _client
            .from(table)
            .select()
            .eq('training_plan_id', planId)
            .maybeSingle();
        if (planRes != null) break;
      } catch (_) {}
    }

    if (planRes == null) {
      throw Exception('Training plan not found: $planId');
    }
    final plan = UserTrainingPlan.fromJson(planRes);

    // 2. Fetch workouts
    List<Map<String, dynamic>> workoutsRows = [];
    for (final table in [SupabaseFitnessTables.workouts, SupabaseFitnessTables.legacyWorkouts]) {
      try {
        final workoutsRes = await _client
            .from(table)
            .select()
            .eq('training_plan_id', planId)
            .order('order_in_cycle', ascending: true);
        workoutsRows = List<Map<String, dynamic>>.from(workoutsRes as List);
        if (workoutsRows.isNotEmpty) break;
      } catch (_) {}
    }

    // 3. Fetch workout_exercises
    final workoutIds = workoutsRows
        .map((w) => w['workout_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> workoutExercisesRows = [];
    if (workoutIds.isNotEmpty) {
      for (final table in [SupabaseFitnessTables.workoutExercises, SupabaseFitnessTables.legacyWorkoutExercises]) {
        try {
          final res = await _client
              .from(table)
              .select()
              .inFilter('workout_id', workoutIds)
              .order('exercise_order', ascending: true);
          workoutExercisesRows = List<Map<String, dynamic>>.from(res as List);
          if (workoutExercisesRows.isNotEmpty) break;
        } catch (_) {}
      }
    }

    // 4. Fetch exercise_sets
    final workoutExerciseIds = workoutExercisesRows
        .map((we) => we['workout_exercise_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> exerciseSetsRows = [];
    if (workoutExerciseIds.isNotEmpty) {
      for (final table in [SupabaseFitnessTables.exerciseSets, SupabaseFitnessTables.legacyExerciseSets]) {
        try {
          final res = await _client
              .from(table)
              .select()
              .inFilter('workout_exercise_id', workoutExerciseIds)
              .order('set_order', ascending: true);
          exerciseSetsRows = List<Map<String, dynamic>>.from(res as List);
          if (exerciseSetsRows.isNotEmpty) break;
        } catch (_) {}
      }
    }

    // 5. Fetch exercises
    final exerciseIds = workoutExercisesRows
        .map((we) => we['exercise_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> exercisesRows = [];
    if (exerciseIds.isNotEmpty) {
      for (final table in [SupabaseFitnessTables.exercises, SupabaseFitnessTables.legacyExercises]) {
        try {
          final res = await _client
              .from(table)
              .select()
              .inFilter('exercise_id', exerciseIds);
          exercisesRows = List<Map<String, dynamic>>.from(res as List);
          if (exercisesRows.isNotEmpty) break;
        } catch (_) {}
      }
    }

    // 6. Fetch progression_rules
    List<Map<String, dynamic>> progressionRulesRows = [];
    for (final table in [SupabaseFitnessTables.progressionRules, SupabaseFitnessTables.legacyProgressionRules]) {
      try {
        final res = await _client
            .from(table)
            .select()
            .order('rule_order', ascending: true);
        final allRules = List<Map<String, dynamic>>.from(res as List);
        progressionRulesRows = allRules.where((r) {
          final type = r['applies_to_type'];
          final id = r['applies_to_id'];
          if (type == 'training_plan' && id == planId) return true;
          if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
          if (type == 'exercise' && exerciseIds.contains(id)) return true;
          final targetEx = readIntList(r, 'target_exercise_ids') as List<int>;
          if (targetEx.any((tId) => exerciseIds.contains(tId))) return true;
          return false;
        }).toList();
        if (progressionRulesRows.isNotEmpty) break;
      } catch (_) {}
    }
    _sortProgressionRuleRows(progressionRulesRows);
    exercisesRows = await _appendReferencedExercises(
      exercisesRows,
      progressionRulesRows: progressionRulesRows,
    );

    // 7. Fetch safety_notes
    List<Map<String, dynamic>> safetyNotesRows = [];
    for (final table in [SupabaseFitnessTables.safetyNotes, SupabaseFitnessTables.legacySafetyNotes]) {
      try {
        final res = await _client.from(table).select();
        final allNotes = List<Map<String, dynamic>>.from(res as List);
        safetyNotesRows = allNotes.where((sn) {
          final type = sn['entity_type'];
          final id = sn['entity_id'];
          if (type == 'training_plan' && id == planId) return true;
          if (type == 'workout' && workoutIds.contains(id)) return true;
          if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
          if (type == 'exercise' && exerciseIds.contains(id)) return true;
          return false;
        }).toList();
        if (safetyNotesRows.isNotEmpty) break;
      } catch (_) {}
    }

    return {
      'training_plan': plan.toJson(),
      'workouts': workoutsRows.map((r) => UserWorkout.fromJson(r).toJson()).toList(),
      'workout_exercises': workoutExercisesRows.map((r) => UserWorkoutExercise.fromJson(r).toJson()).toList(),
      'exercise_sets': exerciseSetsRows.map((r) => UserExerciseSet.fromJson(r).toJson()).toList(),
      'exercises': exercisesRows.map((r) => UserExercise.fromJson(r).toJson()).toList(),
      'progression_rules': progressionRulesRows.map((r) => UserProgressionRule.fromJson(r).toJson()).toList(),
      'safety_notes': safetyNotesRows.map((r) => UserSafetyNote.fromJson(r).toJson()).toList(),
    };
  }

  /// Downloads a freemium free sample workout (v6 Section 5.2).
  /// Excludes parent plan, calendar projections, and macrocycles.
  Future<Map<String, dynamic>> downloadFreeSampleWorkout(int workoutId) async {
    // 1. Fetch workout
    dynamic workoutRes;
    for (final table in [SupabaseFitnessTables.workouts, SupabaseFitnessTables.legacyWorkouts]) {
      try {
        workoutRes = await _client
            .from(table)
            .select()
            .eq('workout_id', workoutId)
            .maybeSingle();
        if (workoutRes != null) break;
      } catch (_) {}
    }

    if (workoutRes == null) {
      throw Exception('Workout not found: $workoutId');
    }
    final workout = UserWorkout.fromJson(workoutRes);

    // 2. Fetch workout_exercises
    List<Map<String, dynamic>> workoutExercisesRows = [];
    for (final table in [SupabaseFitnessTables.workoutExercises, SupabaseFitnessTables.legacyWorkoutExercises]) {
      try {
        final res = await _client
            .from(table)
            .select()
            .eq('workout_id', workoutId)
            .order('exercise_order', ascending: true);
        workoutExercisesRows = List<Map<String, dynamic>>.from(res as List);
        if (workoutExercisesRows.isNotEmpty) break;
      } catch (_) {}
    }

    // 3. Fetch exercise_sets
    final workoutExerciseIds = workoutExercisesRows
        .map((we) => we['workout_exercise_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> exerciseSetsRows = [];
    if (workoutExerciseIds.isNotEmpty) {
      for (final table in [SupabaseFitnessTables.exerciseSets, SupabaseFitnessTables.legacyExerciseSets]) {
        try {
          final res = await _client
              .from(table)
              .select()
              .inFilter('workout_exercise_id', workoutExerciseIds)
              .order('set_order', ascending: true);
          exerciseSetsRows = List<Map<String, dynamic>>.from(res as List);
          if (exerciseSetsRows.isNotEmpty) break;
        } catch (_) {}
      }
    }

    // 4. Fetch exercises
    final exerciseIds = workoutExercisesRows
        .map((we) => we['exercise_id'])
        .whereType<int>()
        .toSet()
        .toList();

    List<Map<String, dynamic>> exercisesRows = [];
    if (exerciseIds.isNotEmpty) {
      for (final table in [SupabaseFitnessTables.exercises, SupabaseFitnessTables.legacyExercises]) {
        try {
          final res = await _client
              .from(table)
              .select()
              .inFilter('exercise_id', exerciseIds);
          exercisesRows = List<Map<String, dynamic>>.from(res as List);
          if (exercisesRows.isNotEmpty) break;
        } catch (_) {}
      }
    }
    exercisesRows = await _appendReferencedExercises(exercisesRows);

    // 5. Fetch safety_notes
    List<Map<String, dynamic>> safetyNotesRows = [];
    for (final table in [SupabaseFitnessTables.safetyNotes, SupabaseFitnessTables.legacySafetyNotes]) {
      try {
        final res = await _client.from(table).select();
        final allNotes = List<Map<String, dynamic>>.from(res as List);
        safetyNotesRows = allNotes.where((sn) {
          final type = sn['entity_type'];
          final id = sn['entity_id'];
          if (type == 'workout' && id == workoutId) return true;
          if (type == 'workout_exercise' && workoutExerciseIds.contains(id)) return true;
          if (type == 'exercise' && exerciseIds.contains(id)) return true;
          return false;
        }).toList();
        if (safetyNotesRows.isNotEmpty) break;
      } catch (_) {}
    }

    return {
      'workout': workout.toJson(),
      'workout_exercises': workoutExercisesRows.map((r) => UserWorkoutExercise.fromJson(r).toJson()).toList(),
      'exercise_sets': exerciseSetsRows.map((r) => UserExerciseSet.fromJson(r).toJson()).toList(),
      'exercises': exercisesRows.map((r) => UserExercise.fromJson(r).toJson()).toList(),
      'safety_notes': safetyNotesRows.map((r) => UserSafetyNote.fromJson(r).toJson()).toList(),
    };
  }

  /// Sorts progression rules by `(rule_priority ASC, rule_order ASC)` per v6.2 First-Match-Wins contract.
  void _sortProgressionRuleRows(List<Map<String, dynamic>> rows) {
    rows.sort((a, b) {
      final pA = (a['rule_priority'] as num?)?.toInt() ?? 60;
      final pB = (b['rule_priority'] as num?)?.toInt() ?? 60;
      final pCmp = pA.compareTo(pB);
      if (pCmp != 0) return pCmp;
      final oA = (a['rule_order'] as num?)?.toInt() ?? 0;
      final oB = (b['rule_order'] as num?)?.toInt() ?? 0;
      return oA.compareTo(oB);
    });
  }

  /// Fetches any playable alternative exercises (`regression_ids`, `progression_ids`,
  /// `substitute_ids`) and swap targets (`target_swap_exercise_id`) not already present
  /// in [exercisesRows], so they are available offline.
  Future<List<Map<String, dynamic>>> _appendReferencedExercises(
    List<Map<String, dynamic>> exercisesRows, {
    List<Map<String, dynamic>> progressionRulesRows = const [],
  }) async {
    final existingIds = exercisesRows
        .map((e) => (e['exercise_id'] as num?)?.toInt())
        .whereType<int>()
        .toSet();

    final referencedIds = <int>{};
    for (final row in exercisesRows) {
      referencedIds.addAll(readIntList(row, 'regression_ids') as List<int>);
      referencedIds.addAll(readIntList(row, 'progression_ids') as List<int>);
      referencedIds.addAll(readIntList(row, 'substitute_ids') as List<int>);
    }
    for (final rule in progressionRulesRows) {
      final swapId = (rule['target_swap_exercise_id'] as num?)?.toInt();
      if (swapId != null && swapId > 0) {
        referencedIds.add(swapId);
      }
    }

    final missingIds = referencedIds.difference(existingIds).toList();
    if (missingIds.isEmpty) return exercisesRows;

    for (final table in [
      SupabaseFitnessTables.exercises,
      SupabaseFitnessTables.legacyExercises,
    ]) {
      try {
        final res = await _client
            .from(table)
            .select()
            .inFilter('exercise_id', missingIds);
        final extraRows = List<Map<String, dynamic>>.from(res as List);
        if (extraRows.isNotEmpty) {
          final merged = List<Map<String, dynamic>>.from(exercisesRows);
          for (final extra in extraRows) {
            final id = (extra['exercise_id'] as num?)?.toInt();
            if (id != null && existingIds.add(id)) {
              merged.add(extra);
            }
          }
          return merged;
        }
      } catch (_) {}
    }
    return exercisesRows;
  }

  /// Defensively coerces a Supabase value (num or numeric string) to `int`.
  static int? _asInt(Object? value) {
    if (value is num) return value.toInt();
    if (value is String) return int.tryParse(value);
    return null;
  }
}
