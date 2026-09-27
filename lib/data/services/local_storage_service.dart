import 'dart:convert';
import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String fitnessProgramsBoxName = 'fitness_programs_box';

  Future<void> init() async {
    await Hive.initFlutter();
    await Hive.openBox<String>(fitnessProgramsBoxName);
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
}
