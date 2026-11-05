import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String fitnessProgramsBoxName = 'fitness_programs_box';
  static const String settingsBoxName = 'settings_box';
  static const String trackingLogsBoxName = 'tracking_logs_box';
  static const String userUserTrackingModulesBoxName = 'user_tracking_modules_box';
  static const String myProgramsBoxName = 'my_programs_box';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(fitnessProgramsBoxName);
    await Hive.openBox<String>(settingsBoxName);
    await Hive.openBox<String>(trackingLogsBoxName);
    await Hive.openBox<String>(userUserTrackingModulesBoxName);
    await Hive.openBox<String>(myProgramsBoxName);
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
    final box = Hive.box<String>(fitnessProgramsBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
  }

  Future<void> clearFitnessPrograms() async {
    final box = Hive.box<String>(fitnessProgramsBoxName);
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
    final box = Hive.box<String>(myProgramsBoxName);
    return box.values.map((str) => jsonDecode(str) as Map<String, dynamic>).toList();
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
}
