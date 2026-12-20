import 'dart:convert';
import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:life_system/domain/models/date_format_helpers.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_progression_rule.dart';
import 'package:life_system/domain/models/user_safety_note.dart';
import 'package:life_system/domain/models/user_holistic_profile.dart';
import 'package:life_system/domain/models/user_program_habit.dart';
import 'package:life_system/domain/models/discovery_profile.dart';

class LocalStorageService {
  static const String fitnessProgramsBoxName = 'fitness_programs_box';
  static const String settingsBoxName = 'settings_box';
  static const String trackingLogsBoxName = 'tracking_logs_box';
  static const String userUserTrackingModulesBoxName = 'user_tracking_modules_box';
  static const String myFitProgramsBoxName = 'my_fit_programs_box';
  static const String myProgramsBoxName = myFitProgramsBoxName;
  static const String promotionsBoxName = 'promotions_box';
  static const String fitnessProgramsRawBoxName = 'fitness_programs_raw_box';
  static const String exerciseMaxHistoryBoxName = 'exercise_max_history_box';
  static const String myTrainingPlansBoxName = 'my_trainingplans_box';
  static const String myWorkoutsBoxName = 'my_workouts_box';

  static const String _downloadedTrainingPlanIdsKey = 'downloaded_trainingplan_ids';
  static const String _downloadedWorkoutIdsKey = 'downloaded_workout_ids';

  /// Returns the dedicated Hive box name for a downloaded training plan: `trainingplan_<id>_box`.
  static String trainingPlanBoxName(int planId) => 'trainingplan_${planId}_box';

  /// Returns the dedicated Hive box name for a downloaded workout: `workout_<id>_box`.
  static String workoutBoxName(int workoutId) => 'workout_${workoutId}_box';

  Future<void> init([String? testPath]) async {
    if (testPath != null) {
      Hive.init(testPath);
    } else {
      await Hive.initFlutter();
    }
    await Hive.openBox<String>(fitnessProgramsBoxName);
    await Hive.openBox<String>(settingsBoxName);
    await Hive.openBox<String>(trackingLogsBoxName);
    await Hive.openBox<String>(userUserTrackingModulesBoxName);
    await Hive.openBox<String>(myProgramsBoxName);
    await Hive.openBox<String>(promotionsBoxName);
    await Hive.openBox<String>(fitnessProgramsRawBoxName);
    await Hive.openBox<String>(exerciseMaxHistoryBoxName);
    await Hive.openBox<String>(myTrainingPlansBoxName);
    await Hive.openBox<String>(myWorkoutsBoxName);

    // Pre-open existing per-entity training plan and workout boxes for offline sync reads
    for (final planId in _allKnownTrainingPlanIds()) {
      await _getTrainingPlanBox(planId);
    }
    for (final workoutId in _allKnownWorkoutIds()) {
      await _getWorkoutBox(workoutId);
    }
  }

  Future<void> saveTrackingLog(Map<String, dynamic> logEntry) async {
    final box = Hive.box<String>(trackingLogsBoxName);
    await box.put(logEntry['id'].toString(), jsonEncode(logEntry));
  }

  Future<void> saveFitnessPrograms(List<Map<String, dynamic>> programs) async {
    final box = Hive.box<String>(fitnessProgramsBoxName);
    await box.clear(); // Clear old data

    final Map<String, String> entries = {
      for (var p in programs) p['id'].toString(): jsonEncode(p)
    };
    
    await box.putAll(entries);
  }

  List<Map<String, dynamic>> getFitnessPrograms() {
    if (!Hive.isBoxOpen(fitnessProgramsBoxName)) return [];
    final box = Hive.box<String>(fitnessProgramsBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  Future<void> clearFitnessPrograms() async {
    if (!Hive.isBoxOpen(fitnessProgramsBoxName)) return;
    final box = Hive.box<String>(fitnessProgramsBoxName);
    await box.clear();
  }

  Future<void> saveRawFitnessPrograms(List<Map<String, dynamic>> rawPrograms) async {
    if (!Hive.isBoxOpen(fitnessProgramsRawBoxName)) return;
    final box = Hive.box<String>(fitnessProgramsRawBoxName);
    await box.clear();

    final Map<String, String> entries = {
      for (var p in rawPrograms) p['id'].toString(): jsonEncode(p)
    };
    await box.putAll(entries);
  }

  List<Map<String, dynamic>> getRawFitnessPrograms() {
    if (!Hive.isBoxOpen(fitnessProgramsRawBoxName)) return [];
    final box = Hive.box<String>(fitnessProgramsRawBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  Future<void> clearRawFitnessPrograms() async {
    if (!Hive.isBoxOpen(fitnessProgramsRawBoxName)) return;
    final box = Hive.box<String>(fitnessProgramsRawBoxName);
    await box.clear();
  }

  Future<void> saveUserTrackingModules(List<Map<String, dynamic>> modules) async {
    final box = Hive.box<String>(userUserTrackingModulesBoxName);
    await box.clear();

    final Map<String, String> entries = {
      for (var m in modules) m['tracking_module_id'].toString(): jsonEncode(m)
    };
    
    await box.putAll(entries);
  }

  List<Map<String, dynamic>> getUserTrackingModules() {
    if (!Hive.isBoxOpen(userUserTrackingModulesBoxName)) return [];
    final box = Hive.box<String>(userUserTrackingModulesBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  Future<void> clearUserTrackingModules() async {
    if (!Hive.isBoxOpen(userUserTrackingModulesBoxName)) return;
    final box = Hive.box<String>(userUserTrackingModulesBoxName);
    await box.clear();
  }

  Future<void> saveContentLanguage(String lang) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final box = Hive.box<String>(settingsBoxName);
    await box.put('content_language', lang);
  }

  String? getContentLanguage() {
    if (!Hive.isBoxOpen(settingsBoxName)) return null;
    final box = Hive.box<String>(settingsBoxName);
    return box.get('content_language');
  }

  Future<void> setHasCompletedOnboarding(bool completed) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final box = Hive.box<String>(settingsBoxName);
    await box.put('has_completed_onboarding', completed.toString());
  }

  bool getHasCompletedOnboarding() {
    if (!Hive.isBoxOpen(settingsBoxName)) return false;
    final box = Hive.box<String>(settingsBoxName);
    return box.get('has_completed_onboarding') == 'true';
  }

  /// Builds the slim 14-field ownership record stored in `my_fit_programs_box`.
  static Map<String, dynamic> buildFitProgramBoxRecord(UserFitnessProgram program) {
    return <String, dynamic>{
      'id': program.id,
      'fitness_program_id': program.fitnessProgramId,
      'dimension': program.dimension,
      'dimension_id': program.dimensionId,
      'program_name': program.programName ?? program.title,
      'summary': program.summary,
      'training_modalities': program.trainingModalities,
      'difficulty_level': program.difficultyLevel,
      'primary_goals': program.primaryGoals,
      'execution_status': program.executionStatus,
      'acquisition_type': program.acquisitionType,
      'start_date': dateOnlyToJson(program.startDate),
      'duration_weeks_min': program.durationWeeksMin,
      'final_date': dateOnlyToJson(program.finalDate),
    };
  }

  /// Builds the slim 14-field ownership record stored in `my_trainingplans_box`.
  static Map<String, dynamic> buildTrainingPlanBoxRecord(Map<String, dynamic> raw) {
    final planId = raw['training_plan_id'] ?? raw['id'];
    return <String, dynamic>{
      'id': raw['id'] ?? planId,
      'training_plan_id': planId,
      'dimension': raw['dimension'] ?? 'fitness',
      'dimension_id': raw['dimension_id'] ?? 2,
      'plan_name': raw['plan_name'] ?? raw['title'] ?? '',
      'summary': raw['summary'] ?? '',
      'training_modalities': raw['training_modalities'] ?? raw['sports_disciplines'] ?? const <String>[],
      'difficulty_level': raw['difficulty_level'] ?? '',
      'primary_goals': raw['primary_goals'] ?? const <String>[],
      'execution_status': raw['execution_status'] ?? 'Draft',
      'acquisition_type': raw['acquisition_type'] ?? 'purchased',
      'start_date': normalizeDateYmd(raw['start_date']),
      'duration_weeks_min': raw['duration_weeks_min'],
      'final_date': normalizeDateYmd(raw['final_date']),
    };
  }

  /// Builds the slim 14-field ownership record stored in `my_workouts_box`.
  static Map<String, dynamic> buildWorkoutBoxRecord(Map<String, dynamic> raw) {
    final workoutId = raw['workout_id'] ?? raw['id'];
    return <String, dynamic>{
      'id': raw['id'] ?? workoutId,
      'workout_id': workoutId,
      'dimension': raw['dimension'] ?? 'fitness',
      'dimension_id': raw['dimension_id'] ?? 2,
      'workout_name': raw['workout_name'] ?? raw['title'] ?? raw['name'] ?? '',
      'summary': raw['summary'] ?? '',
      'training_modalities': raw['training_modalities'] ?? raw['sports_disciplines'] ?? const <String>[],
      'difficulty_level': raw['difficulty_level'] ?? '',
      'primary_goals': raw['primary_goals'] ?? const <String>[],
      'execution_status': raw['execution_status'] ?? 'Draft',
      'acquisition_type': raw['acquisition_type'] ?? 'purchased',
      'start_date': normalizeDateYmd(raw['start_date']),
      'estimated_duration_minutes': raw['estimated_duration_minutes'],
      'final_date': normalizeDateYmd(raw['final_date']),
    };
  }

  Future<void> saveMyProgram(String programId, Map<String, dynamic> programData) async {
    final box = Hive.box<String>(myFitProgramsBoxName);
    await box.put(programId, jsonEncode(programData));
  }

  Future<void> saveUserFitnessProgram(UserFitnessProgram program) async {
    final box = Hive.box<String>(myFitProgramsBoxName);
    await box.put(program.id.toString(), jsonEncode(buildFitProgramBoxRecord(program)));
  }

  Future<void> updateProgramStatus(String programId, String executionStatus) async {
    final box = Hive.box<String>(myProgramsBoxName);
    final raw = box.get(programId);
    if (raw != null) {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      map['execution_status'] = executionStatus;
      await box.put(programId, jsonEncode(map));
    }
  }

  List<Map<String, dynamic>> getMyPrograms() {
    if (!Hive.isBoxOpen(myProgramsBoxName)) return [];
    final box = Hive.box<String>(myProgramsBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  List<UserFitnessProgram> getMyUserPrograms() {
    if (!Hive.isBoxOpen(myProgramsBoxName)) return [];
    final box = Hive.box<String>(myProgramsBoxName);
    final List<UserFitnessProgram> programs = [];
    for (final str in box.values) {
      try {
        final map = jsonDecode(str) as Map<String, dynamic>;
        programs.add(UserFitnessProgram.fromJson(map));
      } catch (e) {
        debugPrint('Error parsing user fitness program from my_programs_box: $e');
      }
    }
    return programs;
  }

  bool hasPurchasedPrograms() {
    final programs = getMyPrograms();
    return programs.any((p) => p['acquisition_type'] == 'purchased');
  }

  Future<Box<String>?> _getProgramBox(String programId) async {
    final boxName = 'program_${programId}_box';
    try {
      if (Hive.isBoxOpen(boxName)) {
        return Hive.box<String>(boxName);
      }
      return await Hive.openBox<String>(boxName);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveProgramContent(String programId, Map<String, dynamic> contentData) async {
    final box = await _getProgramBox(programId);
    if (box != null) {
      await box.put('content', jsonEncode(contentData));
    }
  }

  Future<void> saveProgramBundle(
    String programId, {
    required Map<String, dynamic> programData,
    required Map<String, dynamic> relatedTables,
  }) async {
    final box = await _getProgramBox(programId);
    if (box == null) return;

    final combined = {
      'program': programData,
      ...relatedTables,
    };
    await box.put('content', jsonEncode(combined));

    for (final entry in relatedTables.entries) {
      await box.put(entry.key, jsonEncode(entry.value));
    }
  }

  Future<Map<String, dynamic>?> getProgramContent(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return null;
    final str = box.get('content');
    if (str != null) {
      return jsonDecode(str) as Map<String, dynamic>;
    }
    return null;
  }

  Future<UserFitnessProgram?> getUserFitnessProgram(String programId) async {
    final box = await _getProgramBox(programId);
    if (box != null) {
      final str = box.get('content');
      if (str != null) {
        try {
          final map = jsonDecode(str) as Map<String, dynamic>;
          final pMap = map['program'] as Map<String, dynamic>?;
          if (pMap != null) {
            return UserFitnessProgram.fromJson(pMap);
          }
        } catch (_) {}
      }
    }
    final myPrograms = getMyUserPrograms();
    for (final p in myPrograms) {
      if (p.id.toString() == programId || p.fitnessProgramId.toString() == programId) {
        return p;
      }
    }
    return null;
  }

  List<dynamic>? _extractListFromBox(Box<String> box, String tableKey) {
    final str = box.get(tableKey);
    if (str != null) {
      try {
        final decoded = jsonDecode(str);
        if (decoded is List) return decoded;
      } catch (e) {
        debugPrint('Error decoding key "$tableKey" from program box: $e');
      }
    }
    // Resilient fallback: inspect 'content' bundle where all related tables reside
    final contentStr = box.get('content');
    if (contentStr != null) {
      try {
        final contentMap = jsonDecode(contentStr) as Map<String, dynamic>;
        final list = contentMap[tableKey];
        if (list is List) return list;
      } catch (e) {
        debugPrint('Error fallback decoding key "$tableKey" from content: $e');
      }
    }
    return null;
  }

  Future<List<UserProgramPhase>> getProgramPhases(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'program_phases');
    if (list != null) {
      try {
        final phases = list
            .map((e) => UserProgramPhase.fromJson(e as Map<String, dynamic>))
            .toList();
        phases.sort((a, b) => a.phaseOrder.compareTo(b.phaseOrder));
        return phases;
      } catch (e) {
        debugPrint('Error parsing program_phases for $programId: $e');
      }
    }
    return [];
  }

  Future<List<UserTrainingPlan>> getProgramTrainingPlans(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'training_plans');
    if (list != null) {
      try {
        return list.map((e) => UserTrainingPlan.fromJson(e as Map<String, dynamic>)).toList();
      } catch (e) {
        debugPrint('Error parsing training_plans for $programId: $e');
      }
    }
    return [];
  }

  Future<List<UserWorkout>> getProgramWorkouts(String programId, [int? trainingPlanId]) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'workouts');
    if (list != null) {
      try {
        final workouts = list.map((e) => UserWorkout.fromJson(e as Map<String, dynamic>)).toList();
        if (trainingPlanId != null) {
          return workouts.where((w) => w.trainingPlanId == trainingPlanId).toList();
        }
        return workouts;
      } catch (e) {
        debugPrint('Error parsing workouts for $programId: $e');
      }
    }
    return [];
  }

  Future<List<UserWorkoutExercise>> getWorkoutExercises(String programId, int workoutId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'workout_exercises');
    if (list != null) {
      try {
        final items = list
            .map((e) => UserWorkoutExercise.fromJson(e as Map<String, dynamic>))
            .where((we) => we.workoutId == workoutId)
            .toList();
        items.sort((a, b) => a.exerciseOrder.compareTo(b.exerciseOrder));
        return items;
      } catch (e) {
        debugPrint('Error parsing workout_exercises for $programId, workout $workoutId: $e');
      }
    }
    return [];
  }

  Future<List<UserExerciseSet>> getExerciseSets(
    String programId,
    int workoutExerciseId, {
    int? weekNumber,
    int? stage,
  }) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'exercise_sets');
    if (list != null) {
      try {
        final items = list
            .map((e) => UserExerciseSet.fromJson(e as Map<String, dynamic>))
            .where((es) {
              if (es.workoutExerciseId != workoutExerciseId) return false;
              if (weekNumber != null && es.weekNumber != null && es.weekNumber != weekNumber) {
                return false;
              }
              if (stage != null && es.stage != null && es.stage != stage) {
                return false;
              }
              return true;
            })
            .toList();
        items.sort((a, b) => a.setOrder.compareTo(b.setOrder));
        return items;
      } catch (e) {
        debugPrint('Error parsing exercise_sets for $programId, workoutExercise $workoutExerciseId: $e');
      }
    }
    return [];
  }

  Future<Map<int, UserExercise>> getProgramExercisesMap(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return {};
    final list = _extractListFromBox(box, 'exercises');
    if (list != null) {
      try {
        final exercises = list.map((e) => UserExercise.fromJson(e as Map<String, dynamic>));
        return {for (var ex in exercises) ex.exerciseId: ex};
      } catch (e) {
        debugPrint('Error parsing exercises map for $programId: $e');
      }
    }
    return {};
  }

  Future<List<UserProgressionRule>> getProgressionRules(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'progression_rules');
    if (list != null) {
      try {
        final items = list
            .map((e) => UserProgressionRule.fromJson(e as Map<String, dynamic>))
            .toList();
        items.sort((a, b) {
          final priorityCmp = a.rulePriority.compareTo(b.rulePriority);
          if (priorityCmp != 0) return priorityCmp;
          return (a.ruleOrder ?? 0).compareTo(b.ruleOrder ?? 0);
        });
        return items;
      } catch (e) {
        debugPrint('Error parsing progression_rules for $programId: $e');
      }
    }
    return [];
  }

  Future<void> savePromotions(List<Map<String, dynamic>> promotions) async {
    final box = Hive.box<String>(promotionsBoxName);
    await box.clear();

    final Map<String, String> entries = {
      for (var p in promotions) p['id'].toString(): jsonEncode(p)
    };
    await box.putAll(entries);
  }

  List<Map<String, dynamic>> getCachedPromotions() {
    if (!Hive.isBoxOpen(promotionsBoxName)) return [];
    final box = Hive.box<String>(promotionsBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  List<Map<String, dynamic>> getCachedPromotionsByDimension(int dimensionId) {
    return getCachedPromotions()
        .where((p) => p['dimension_id'] == dimensionId)
        .toList();
  }

  Future<void> clearPromotions() async {
    if (!Hive.isBoxOpen(promotionsBoxName)) return;
    final box = Hive.box<String>(promotionsBoxName);
    await box.clear();
  }

  Future<void> savePromotionsEnabled(bool enabled) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final box = Hive.box<String>(settingsBoxName);
    await box.put('promotions_enabled', enabled ? 'true' : 'false');
  }

  bool getPromotionsEnabled() {
    if (!Hive.isBoxOpen(settingsBoxName)) return true;
    final box = Hive.box<String>(settingsBoxName);
    final val = box.get('promotions_enabled');
    if (val == null) return true; // Enabled by default
    return val == 'true';
  }

  static const String userWeightKgKey = 'user_weight_kg';
  static const String userHeightCmKey = 'user_height_cm';
  static const String userBmiKey = 'user_bmi';

  /// Computes Body Mass Index (kg / m^2) rounded to 1 decimal place.
  /// Returns `null` if either [weightKg] or [heightCm] is missing or non-positive.
  static double? calculateBmi({
    required double? weightKg,
    required double? heightCm,
  }) {
    if (weightKg == null || heightCm == null || weightKg <= 0 || heightCm <= 0) {
      return null;
    }
    final heightMeters = heightCm / 100.0;
    final bmi = weightKg / (heightMeters * heightMeters);
    return double.parse(bmi.toStringAsFixed(1));
  }

  /// Returns the user's saved weight in kg, or `null` if never saved.
  double? getSavedUserWeightKg() {
    if (!Hive.isBoxOpen(settingsBoxName)) return null;
    final val = Hive.box<String>(settingsBoxName).get(userWeightKgKey);
    return val != null ? double.tryParse(val) : null;
  }

  double getUserWeightKg() {
    return getSavedUserWeightKg() ?? 70.0;
  }

  Future<void> saveUserWeightKg(double weight) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final box = Hive.box<String>(settingsBoxName);
    await box.put(userWeightKgKey, weight.toString());
  }

  /// Returns the user's saved height in cm, or `null` if never saved.
  double? getUserHeightCm() {
    if (!Hive.isBoxOpen(settingsBoxName)) return null;
    final val = Hive.box<String>(settingsBoxName).get(userHeightCmKey);
    return val != null ? double.tryParse(val) : null;
  }

  Future<void> saveUserHeightCm(double heightCm) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final box = Hive.box<String>(settingsBoxName);
    await box.put(userHeightCmKey, heightCm.toString());
  }

  /// Returns the user's saved Body Mass Index (BMI), or `null` if never saved.
  double? getUserBmi() {
    if (!Hive.isBoxOpen(settingsBoxName)) return null;
    final val = Hive.box<String>(settingsBoxName).get(userBmiKey);
    return val != null ? double.tryParse(val) : null;
  }

  Future<void> saveUserBmi(double bmi) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final box = Hive.box<String>(settingsBoxName);
    await box.put(userBmiKey, bmi.toString());
  }

  /// Saves [weightKg], [heightCm], and the calculated BMI locally in `settings_box`.
  /// Returns the saved BMI, or `null` if inputs are non-positive.
  Future<double?> saveUserBodyMetrics({
    required double weightKg,
    required double heightCm,
  }) async {
    final bmi = calculateBmi(weightKg: weightKg, heightCm: heightCm);
    if (bmi == null) return null;
    await saveUserWeightKg(weightKg);
    await saveUserHeightCm(heightCm);
    await saveUserBmi(bmi);
    return bmi;
  }

  // --- Flutter Work Plan v6: App Preferences & Max History ---

  String getUserUnit() {
    if (!Hive.isBoxOpen(settingsBoxName)) return 'kg';
    return Hive.box<String>(settingsBoxName).get('unit') ?? 'kg';
  }

  Future<void> saveUserUnit(String unit) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    await Hive.box<String>(settingsBoxName).put('unit', unit);
  }

  double getPlateIncrementKg() {
    if (!Hive.isBoxOpen(settingsBoxName)) return 2.5;
    final val = Hive.box<String>(settingsBoxName).get('plate_increment_kg');
    return val != null ? double.tryParse(val) ?? 2.5 : 2.5;
  }

  bool getShowTimeInSet() {
    if (!Hive.isBoxOpen(settingsBoxName)) return true;
    final val = Hive.box<String>(settingsBoxName).get('show_time_in_set');
    return val != null ? val == 'true' : true;
  }

  bool getSoundVibration() {
    if (!Hive.isBoxOpen(settingsBoxName)) return true;
    final val = Hive.box<String>(settingsBoxName).get('sound_vibration');
    return val != null ? val == 'true' : true;
  }

  bool getKeepScreenOn() {
    if (!Hive.isBoxOpen(settingsBoxName)) return true;
    final val = Hive.box<String>(settingsBoxName).get('keep_screen_on');
    return val != null ? val == 'true' : true;
  }

  bool getAutoStartNextSet() {
    if (!Hive.isBoxOpen(settingsBoxName)) return false;
    final val = Hive.box<String>(settingsBoxName).get('auto_start_next_set');
    return val != null ? val == 'true' : false;
  }

  Future<void> saveExerciseMax({
    required int exerciseId,
    required String metric,
    required double valueKg,
    required String displayUnit,
    required String source,
    double? basisWeightKg,
    int? basisReps,
  }) async {
    if (!Hive.isBoxOpen(exerciseMaxHistoryBoxName)) return;
    final box = Hive.box<String>(exerciseMaxHistoryBoxName);
    final id = box.length + 1;
    final row = {
      'id': id,
      'exercise_id': exerciseId,
      'metric': metric,
      'value_kg': valueKg,
      'display_unit': displayUnit,
      'source': source,
      if (basisWeightKg != null) 'basis_weight_kg': basisWeightKg, // ignore: use_null_aware_elements
      if (basisReps != null) 'basis_reps': basisReps, // ignore: use_null_aware_elements
      'recorded_at': DateTime.now().toIso8601String(),
    };
    await box.put(id.toString(), jsonEncode(row));
  }

  Map<String, dynamic>? getLatestExerciseMax(int exerciseId, String metric) {
    if (!Hive.isBoxOpen(exerciseMaxHistoryBoxName)) return null;
    final box = Hive.box<String>(exerciseMaxHistoryBoxName);
    final rows = box.values
        .map((str) {
          try {
            return jsonDecode(str) as Map<String, dynamic>;
          } catch (_) {
            return null;
          }
        })
        .whereType<Map<String, dynamic>>()
        .where((r) => r['exercise_id'] == exerciseId && r['metric'] == metric)
        .toList();

    if (rows.isEmpty) return null;
    rows.sort((a, b) => (b['recorded_at'] ?? '').compareTo(a['recorded_at'] ?? ''));
    return rows.first;
  }

  Future<List<UserSafetyNote>> getProgramSafetyNotes(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'safety_notes');
    if (list != null) {
      try {
        return list
            .map((e) => UserSafetyNote.fromJson(e as Map<String, dynamic>))
            .toList();
      } catch (e) {
        debugPrint('Error parsing safety_notes for $programId: $e');
      }
    }
    return [];
  }

  /// Returns persona-specific holistic profiles for [programId] ordered by
  /// `match_priority ASC` (v6.3 deterministic first-match-wins order).
  Future<List<UserHolisticProfile>> getProgramHolisticProfiles(String programId) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'holistic_profiles');
    if (list != null) {
      try {
        final items = list
            .map((e) => UserHolisticProfile.fromJson(e as Map<String, dynamic>))
            .toList();
        items.sort((a, b) => a.matchPriority.compareTo(b.matchPriority));
        return items;
      } catch (e) {
        debugPrint('Error parsing holistic_profiles for $programId: $e');
      }
    }
    return [];
  }

  /// Returns adoptable program habits for [programId], optionally filtered to
  /// [holisticProfileId], ordered by `(holistic_profile_id ASC, habit_order ASC)`.
  Future<List<UserProgramHabit>> getProgramHabits(
    String programId, {
    int? holisticProfileId,
  }) async {
    final box = await _getProgramBox(programId);
    if (box == null) return [];
    final list = _extractListFromBox(box, 'program_habits');
    if (list != null) {
      try {
        final items = list
            .map((e) => UserProgramHabit.fromJson(e as Map<String, dynamic>))
            .where((h) => holisticProfileId == null || h.holisticProfileId == holisticProfileId)
            .toList();
        items.sort((a, b) {
          final profileCmp = a.holisticProfileId.compareTo(b.holisticProfileId);
          if (profileCmp != 0) return profileCmp;
          return a.habitOrder.compareTo(b.habitOrder);
        });
        return items;
      } catch (e) {
        debugPrint('Error parsing program_habits for $programId: $e');
      }
    }
    return [];
  }

  // --- STANDALONE TRAINING PLANS STORAGE (per-entity: trainingplan_<id>_box) ---

  List<int> _getTrackedIds(String settingsKey) {
    if (!Hive.isBoxOpen(settingsBoxName)) return [];
    final raw = Hive.box<String>(settingsBoxName).get(settingsKey);
    if (raw == null || raw.isEmpty) return [];
    try {
      final decoded = jsonDecode(raw);
      if (decoded is List) {
        return decoded
            .map((e) => e is int ? e : int.tryParse(e.toString()))
            .whereType<int>()
            .toList();
      }
    } catch (_) {}
    return [];
  }

  Future<void> _addTrackedId(String settingsKey, int id) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final ids = _getTrackedIds(settingsKey).toSet()..add(id);
    await Hive.box<String>(settingsBoxName).put(settingsKey, jsonEncode(ids.toList()));
  }

  Future<void> _removeTrackedId(String settingsKey, int id) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    final ids = _getTrackedIds(settingsKey).toSet()..remove(id);
    await Hive.box<String>(settingsBoxName).put(settingsKey, jsonEncode(ids.toList()));
  }

  Set<int> _allKnownTrainingPlanIds() {
    final ids = _getTrackedIds(_downloadedTrainingPlanIdsKey).toSet();
    for (final p in getMyTrainingPlans()) {
      final rawId = p['training_plan_id'] ?? p['id'];
      final parsed = rawId is int ? rawId : int.tryParse(rawId?.toString() ?? '');
      if (parsed != null) ids.add(parsed);
    }
    return ids;
  }

  Set<int> _allKnownWorkoutIds() {
    final ids = _getTrackedIds(_downloadedWorkoutIdsKey).toSet();
    for (final w in getMyWorkouts()) {
      final rawId = w['workout_id'] ?? w['id'];
      final parsed = rawId is int ? rawId : int.tryParse(rawId?.toString() ?? '');
      if (parsed != null) ids.add(parsed);
    }
    return ids;
  }

  Future<Box<String>?> _getTrainingPlanBox(int planId) async {
    final boxName = trainingPlanBoxName(planId);
    try {
      if (Hive.isBoxOpen(boxName)) {
        return Hive.box<String>(boxName);
      }
      return await Hive.openBox<String>(boxName);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveStandaloneTrainingPlan(int planId, Map<String, dynamic> bundle) async {
    final box = await _getTrainingPlanBox(planId);
    if (box == null) return;
    await box.put('content', jsonEncode(bundle));
    for (final entry in bundle.entries) {
      await box.put(entry.key, jsonEncode(entry.value));
    }
    await _addTrackedId(_downloadedTrainingPlanIdsKey, planId);
  }

  Map<String, dynamic>? getStandaloneTrainingPlan(int planId) {
    final boxName = trainingPlanBoxName(planId);
    if (!Hive.isBoxOpen(boxName)) return null;
    final box = Hive.box<String>(boxName);
    final str = box.get('content');
    if (str != null) {
      try {
        return jsonDecode(str) as Map<String, dynamic>;
      } catch (e) {
        debugPrint('Error decoding training plan $planId from $boxName: $e');
      }
    }
    return null;
  }

  Future<Map<String, dynamic>?> getTrainingPlanContent(int planId) async {
    final box = await _getTrainingPlanBox(planId);
    if (box == null) return null;
    final str = box.get('content');
    if (str != null) {
      try {
        return jsonDecode(str) as Map<String, dynamic>;
      } catch (e) {
        debugPrint('Error decoding training plan $planId content: $e');
      }
    }
    return null;
  }

  List<Map<String, dynamic>> getAllStandaloneTrainingPlans() {
    final results = <Map<String, dynamic>>[];
    for (final planId in _allKnownTrainingPlanIds()) {
      final bundle = getStandaloneTrainingPlan(planId);
      if (bundle != null) results.add(bundle);
    }
    return results;
  }

  Future<void> deleteStandaloneTrainingPlan(int planId) async {
    final boxName = trainingPlanBoxName(planId);
    if (Hive.isBoxOpen(boxName)) {
      final box = Hive.box<String>(boxName);
      await box.clear();
      await box.close();
    }
    try {
      await Hive.deleteBoxFromDisk(boxName);
    } catch (_) {}
    await _removeTrackedId(_downloadedTrainingPlanIdsKey, planId);
  }

  // --- STANDALONE / SAMPLE WORKOUTS STORAGE (per-entity: workout_<id>_box) ---

  Future<Box<String>?> _getWorkoutBox(int workoutId) async {
    final boxName = workoutBoxName(workoutId);
    try {
      if (Hive.isBoxOpen(boxName)) {
        return Hive.box<String>(boxName);
      }
      return await Hive.openBox<String>(boxName);
    } catch (_) {
      return null;
    }
  }

  Future<void> saveSampleWorkout(int workoutId, Map<String, dynamic> bundle) async {
    final box = await _getWorkoutBox(workoutId);
    if (box == null) return;
    await box.put('content', jsonEncode(bundle));
    for (final entry in bundle.entries) {
      await box.put(entry.key, jsonEncode(entry.value));
    }
    await _addTrackedId(_downloadedWorkoutIdsKey, workoutId);
  }

  Map<String, dynamic>? getSampleWorkout(int workoutId) {
    final boxName = workoutBoxName(workoutId);
    if (!Hive.isBoxOpen(boxName)) return null;
    final box = Hive.box<String>(boxName);
    final str = box.get('content');
    if (str != null) {
      try {
        return jsonDecode(str) as Map<String, dynamic>;
      } catch (e) {
        debugPrint('Error decoding workout $workoutId from $boxName: $e');
      }
    }
    return null;
  }

  Future<Map<String, dynamic>?> getWorkoutContent(int workoutId) async {
    final box = await _getWorkoutBox(workoutId);
    if (box == null) return null;
    final str = box.get('content');
    if (str != null) {
      try {
        return jsonDecode(str) as Map<String, dynamic>;
      } catch (e) {
        debugPrint('Error decoding workout $workoutId content: $e');
      }
    }
    return null;
  }

  List<Map<String, dynamic>> getAllSampleWorkouts() {
    final results = <Map<String, dynamic>>[];
    for (final workoutId in _allKnownWorkoutIds()) {
      final bundle = getSampleWorkout(workoutId);
      if (bundle != null) results.add(bundle);
    }
    return results;
  }

  Future<void> deleteSampleWorkout(int workoutId) async {
    final boxName = workoutBoxName(workoutId);
    if (Hive.isBoxOpen(boxName)) {
      final box = Hive.box<String>(boxName);
      await box.clear();
      await box.close();
    }
    try {
      await Hive.deleteBoxFromDisk(boxName);
    } catch (_) {}
    await _removeTrackedId(_downloadedWorkoutIdsKey, workoutId);
  }

  // --- USER ACQUIRED TRAINING PLANS & WORKOUTS (my_trainingplans_box & my_workouts_box) ---

  Future<void> saveMyTrainingPlan(String planId, Map<String, dynamic> planData) async {
    final box = Hive.box<String>(myTrainingPlansBoxName);
    await box.put(planId, jsonEncode(buildTrainingPlanBoxRecord(planData)));
  }

  List<Map<String, dynamic>> getMyTrainingPlans() {
    if (!Hive.isBoxOpen(myTrainingPlansBoxName)) return [];
    final box = Hive.box<String>(myTrainingPlansBoxName);
    return box.values
        .map((str) {
          try {
            return jsonDecode(str) as Map<String, dynamic>;
          } catch (_) {
            return null;
          }
        })
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  Future<void> updateTrainingPlanStatus(String planId, String executionStatus) async {
    if (!Hive.isBoxOpen(myTrainingPlansBoxName)) return;
    final box = Hive.box<String>(myTrainingPlansBoxName);
    final raw = box.get(planId);
    if (raw != null) {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      map['execution_status'] = executionStatus;
      await box.put(planId, jsonEncode(map));
    }
  }

  Future<void> deleteMyTrainingPlan(String planId) async {
    if (!Hive.isBoxOpen(myTrainingPlansBoxName)) return;
    final box = Hive.box<String>(myTrainingPlansBoxName);
    await box.delete(planId);
  }

  Future<void> saveMyWorkout(String workoutId, Map<String, dynamic> workoutData) async {
    final box = Hive.box<String>(myWorkoutsBoxName);
    await box.put(workoutId, jsonEncode(buildWorkoutBoxRecord(workoutData)));
  }

  List<Map<String, dynamic>> getMyWorkouts() {
    if (!Hive.isBoxOpen(myWorkoutsBoxName)) return [];
    final box = Hive.box<String>(myWorkoutsBoxName);
    return box.values
        .map((str) {
          try {
            return jsonDecode(str) as Map<String, dynamic>;
          } catch (_) {
            return null;
          }
        })
        .whereType<Map<String, dynamic>>()
        .toList();
  }

  Future<void> updateWorkoutStatus(String workoutId, String executionStatus) async {
    if (!Hive.isBoxOpen(myWorkoutsBoxName)) return;
    final box = Hive.box<String>(myWorkoutsBoxName);
    final raw = box.get(workoutId);
    if (raw != null) {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      map['execution_status'] = executionStatus;
      await box.put(workoutId, jsonEncode(map));
    }
  }

  Future<void> deleteMyWorkout(String workoutId) async {
    if (!Hive.isBoxOpen(myWorkoutsBoxName)) return;
    final box = Hive.box<String>(myWorkoutsBoxName);
    await box.delete(workoutId);
  }

  // --- v6.1 Discovery & Health-Screening Profile (Offline-First on-device) ---
  static const String _discoveryProfileKey = 'discovery_profile_v6_1';

  DiscoveryProfile getDiscoveryProfile() {
    if (!Hive.isBoxOpen(settingsBoxName)) return const DiscoveryProfile();
    final raw = Hive.box<String>(settingsBoxName).get(_discoveryProfileKey);
    if (raw == null || raw.trim().isEmpty) return const DiscoveryProfile();
    try {
      final decoded = jsonDecode(raw);
      if (decoded is Map<String, dynamic>) {
        return DiscoveryProfile.fromJson(decoded);
      }
      if (decoded is Map) {
        return DiscoveryProfile.fromJson(Map<String, dynamic>.from(decoded));
      }
    } catch (e) {
      debugPrint('Error decoding saved DiscoveryProfile: $e');
    }
    return const DiscoveryProfile();
  }

  Future<void> saveDiscoveryProfile(DiscoveryProfile profile) async {
    if (!Hive.isBoxOpen(settingsBoxName)) return;
    await Hive.box<String>(settingsBoxName)
        .put(_discoveryProfileKey, jsonEncode(profile.toJson()));
  }
}
