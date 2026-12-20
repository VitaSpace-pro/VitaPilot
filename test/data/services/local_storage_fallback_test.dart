import 'dart:convert';
import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive/hive.dart';
import 'package:life_system/data/services/local_storage_service.dart';

void main() {
  late Directory tempDir;
  late LocalStorageService storage;

  setUp(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    tempDir = await Directory.systemTemp.createTemp('hive_fallback_test_');
    storage = LocalStorageService();
    await storage.init(tempDir.path);
  });

  tearDown(() async {
    await Hive.close();
    try {
      await tempDir.delete(recursive: true);
    } catch (_) {}
  });

  test('LocalStorageService falls back to content when individual box keys are missing', () async {
    final box = await Hive.openBox<String>('program_3_box');

    final trainingPlanJson = {
      "training_plan_id": 301,
      "plan_name": "10-Week Powerbuilding cycle",
      "summary": "Mesocycle",
      "difficulty_level": "intermediate",
      "split_type": "powerbuilding_split",
      "cycle_length_weeks": 2,
    };

    final contentData = {
      'program': {'id': 3, 'title': '10-Week Powerbuilding'},
      'training_plans': [trainingPlanJson],
      'program_phases': [
        {
          "program_phase_id": 301,
          "fitness_program_id": 3,
          "training_plan_id": 301,
          "phase_order": 1,
          "phase_name": "Phase 1",
          "phase_start_day_offset": 0,
        }
      ],
    };

    // Save ONLY 'content' into the box (individual keys like 'training_plans' are missing)
    await box.put('content', jsonEncode(contentData));

    // Verify getProgramTrainingPlans recovers data from content fallback
    final plans = await storage.getProgramTrainingPlans('3');
    expect(plans.length, 1);
    expect(plans.first.planName, '10-Week Powerbuilding cycle');
    expect(plans.first.splitType, 'powerbuilding_split');

    // Verify getProgramPhases recovers data from content fallback
    final phases = await storage.getProgramPhases('3');
    expect(phases.length, 1);
    expect(phases.first.phaseName, 'Phase 1');
  });
}
