import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String fitnessProgramsBoxName = 'fitness_programs_box';
  static const String settingsBoxName = 'settings_box';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(fitnessProgramsBoxName);
    await Hive.openBox<String>(settingsBoxName);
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

  Future<void> saveContentLanguage(String lang) async {
    final box = Hive.box<String>(settingsBoxName);
    await box.put('content_language', lang);
  }

  String? getContentLanguage() {
    final box = Hive.box<String>(settingsBoxName);
    return box.get('content_language');
  }
}
