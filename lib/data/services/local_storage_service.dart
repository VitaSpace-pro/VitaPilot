import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String fitnessProgramsBoxName = 'fitness_programs_box';
  static const String settingsBoxName = 'settings_box';
  static const String trackingLogsBoxName = 'tracking_logs_box';
  static const String userUserTrackingModulesBoxName = 'user_tracking_modules_box';
  static const String myProgramsBoxName = 'my_programs_box';
  static const String promotionsBoxName = 'promotions_box';
  static const String fitnessProgramsRawBoxName = 'fitness_programs_raw_box';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(fitnessProgramsBoxName);
    await Hive.openBox<String>(settingsBoxName);
    await Hive.openBox<String>(trackingLogsBoxName);
    await Hive.openBox<String>(userUserTrackingModulesBoxName);
    await Hive.openBox<String>(myProgramsBoxName);
    await Hive.openBox<String>(promotionsBoxName);
    await Hive.openBox<String>(fitnessProgramsRawBoxName);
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
    final box = Hive.box<String>(userUserTrackingModulesBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  Future<void> clearUserTrackingModules() async {
    final box = Hive.box<String>(userUserTrackingModulesBoxName);
    await box.clear();
  }

  Future<void> saveContentLanguage(String lang) async {
    final box = Hive.box<String>(settingsBoxName);
    await box.put('content_language', lang);
  }

  String? getContentLanguage() {
    final box = Hive.box<String>(settingsBoxName);
    return box.get('content_language');
  }

  Future<void> setHasCompletedOnboarding(bool completed) async {
    final box = Hive.box<String>(settingsBoxName);
    await box.put('has_completed_onboarding', completed.toString());
  }

  bool getHasCompletedOnboarding() {
    final box = Hive.box<String>(settingsBoxName);
    return box.get('has_completed_onboarding') == 'true';
  }

  Future<void> saveMyProgram(String programId, Map<String, dynamic> programData) async {
    final box = Hive.box<String>(myProgramsBoxName);
    await box.put(programId, jsonEncode(programData));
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

  bool hasPurchasedPrograms() {
    final programs = getMyPrograms();
    return programs.any((p) => p['acquisition_type'] == 'purchased');
  }

  Future<void> saveProgramContent(String programId, Map<String, dynamic> contentData) async {
    final boxName = 'program_${programId}_box';
    final box = await Hive.openBox<String>(boxName);
    await box.put('content', jsonEncode(contentData));
  }

  Future<Map<String, dynamic>?> getProgramContent(String programId) async {
    final boxName = 'program_${programId}_box';
    final box = await Hive.openBox<String>(boxName);
    final str = box.get('content');
    if (str != null) {
      return jsonDecode(str) as Map<String, dynamic>;
    }
    return null;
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
}
