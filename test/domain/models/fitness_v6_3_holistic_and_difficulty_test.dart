import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:provider/provider.dart';
import 'package:life_system/data/constants/supabase_fitness_tables.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/domain/models/cat_fit_aliases.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_goal_guideline.dart';
import 'package:life_system/domain/models/user_holistic_profile.dart';
import 'package:life_system/domain/models/user_program_habit.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/l10n/app_localizations.dart';
import 'package:life_system/ui/core/downloaded_content_screen.dart';

Map<String, dynamic> _sampleHolisticProfileJson({
  int id = 101,
  int programId = 1,
  String personaCode = 'general_adult_fallback',
  int matchPriority = 99,
  bool isDefaultFallback = true,
  dynamic restDayModalities = const ['brisk_walking', 'mobility_flow'],
}) {
  return {
    'holistic_profile_id': id,
    'fitness_program_id': programId,
    'persona_code': personaCode,
    'persona_name': 'General Adult',
    'persona_description': 'Baseline adult holistic protocol',
    'is_default_fallback': isDefaultFallback,
    'match_priority': matchPriority,
    'target_sex': 'any',
    'age_min': 18,
    'age_max': 64,
    'lifestyle_activity_level': 'any',
    'bmi_band': 'any',
    'life_stage_tag': 'any',
    'caloric_strategy': 'recomposition',
    'caloric_delta_kcal_min': -200,
    'caloric_delta_kcal_max': 100,
    'protein_g_per_kg_min': 1.6,
    'protein_g_per_kg_max': 2.2,
    'protein_scaling_basis': 'total_bodyweight',
    'carbs_g_per_kg_min': 3.0,
    'carbs_g_per_kg_max': 5.0,
    'fat_g_per_kg_min': 0.7,
    'fat_g_per_kg_max': 1.0,
    'meal_frequency_per_day_min': 3,
    'meal_frequency_per_day_max': 5,
    'hydration_ml_per_kg_min': 35,
    'hydration_ml_per_kg_max': 45,
    'peri_workout_nutrition': 'Consume 25-40g protein and carbs within 2 hours.',
    'sleep_hours_min': 7.5,
    'sleep_hours_max': 9.0,
    'daily_steps_min': 7000,
    'daily_steps_max': 10000,
    'rest_day_modalities': restDayModalities,
    'stress_and_cns_recovery_guidance': '10 min nasal breathing post-session.',
    'nutrition_summary': 'Prioritize lean protein and whole carbs.',
    'recovery_sleep_guidance': 'Aim for consistent 7.5-9h nightly sleep.',
    'habit_behavior_guidance': 'Anchor habits to morning and evening routines.',
    // Audit fields present in Supabase should be ignored on serialization
    'source_url': 'https://example.com/holistic',
    'extraction_date': '2026-12-07',
    'trainer_classified_fields': ['caloric_strategy'],
    'professional_review_notes': 'Reviewed by CSCS',
    'additional_notes': 'Internal note',
  };
}

Map<String, dynamic> _sampleProgramHabitJson({
  int id = 10101,
  int profileId = 101,
  int programId = 1,
  int habitOrder = 1,
  String trackingMode = 'numeric_target',
  double? targetMin = 1.6,
  double? targetMax = 2.2,
  String? targetUnit = 'g/kg',
  String scalingBasis = 'per_kg_bodyweight',
}) {
  return {
    'program_habit_id': id,
    'holistic_profile_id': profileId,
    'fitness_program_id': programId,
    'habit_order': habitOrder,
    'pillar': 'nutrition',
    'habit_title': 'Hit daily protein target',
    'priority': 'core',
    'goal_id': 12,
    'frequency_type': 'daily',
    'days_per_week_target': 7,
    'anchor_moment': 'with_meals',
    'tracking_mode': trackingMode,
    'target_value_min': targetMin,
    'target_value_max': targetMax,
    'target_unit': targetUnit,
    'scaling_basis': scalingBasis,
    'implementation_tip': 'Include 30-40g protein at each main meal.',
    'goal_benefit': 'Supports muscle protein synthesis across the day.',
    'source_url': 'https://example.com/habits',
    'extraction_date': '2026-12-07',
    'trainer_classified_fields': ['anchor_moment'],
    'professional_review_notes': 'Reviewed',
    'additional_notes': 'Internal note',
  };
}

void main() {
  group('UserHolisticProfile', () {
    test('should deserialize Supabase row, parse Postgres arrays defensively, and omit audit fields', () {
      final json = _sampleHolisticProfileJson(
        restDayModalities: '{brisk_walking,mobility_flow,breathwork_downregulation}',
      );
      json['is_default_fallback'] = 'true';

      final CatFitHolisticProfile profile = UserHolisticProfile.fromJson(json);

      expect(profile.holisticProfileId, 101);
      expect(profile.fitnessProgramId, 1);
      expect(profile.personaCode, 'general_adult_fallback');
      expect(profile.isDefaultFallback, isTrue);
      expect(profile.matchPriority, 99);
      expect(profile.proteinGPerKgMin, 1.6);
      expect(profile.sleepHoursMax, 9.0);
      expect(
        profile.restDayModalities,
        ['brisk_walking', 'mobility_flow', 'breathwork_downregulation'],
      );
      expect(profile.nutritionSummary, 'Prioritize lean protein and whole carbs.');
      expect(profile.recoverySleepGuidance, 'Aim for consistent 7.5-9h nightly sleep.');
      expect(profile.habitBehaviorGuidance, 'Anchor habits to morning and evening routines.');

      final serialized = profile.toJson();
      expect(serialized['holistic_profile_id'], 101);
      expect(serialized['rest_day_modalities'], hasLength(3));
      expect(serialized.containsKey('source_url'), isFalse);
      expect(serialized.containsKey('extraction_date'), isFalse);
      expect(serialized.containsKey('trainer_classified_fields'), isFalse);
      expect(serialized.containsKey('professional_review_notes'), isFalse);
      expect(serialized.containsKey('additional_notes'), isFalse);
    });
  });

  group('UserProgramHabit', () {
    test('should deserialize numeric_target and boolean_check habits and omit audit fields', () {
      final CatFitProgramHabit numericHabit = UserProgramHabit.fromJson(
        _sampleProgramHabitJson(),
      );
      expect(numericHabit.programHabitId, 10101);
      expect(numericHabit.holisticProfileId, 101);
      expect(numericHabit.trackingMode, 'numeric_target');
      expect(numericHabit.targetValueMin, 1.6);
      expect(numericHabit.targetValueMax, 2.2);
      expect(numericHabit.targetUnit, 'g/kg');
      expect(numericHabit.scalingBasis, 'per_kg_bodyweight');

      final serialized = numericHabit.toJson();
      expect(serialized.containsKey('source_url'), isFalse);
      expect(serialized.containsKey('extraction_date'), isFalse);
      expect(serialized.containsKey('trainer_classified_fields'), isFalse);
      expect(serialized.containsKey('professional_review_notes'), isFalse);
      expect(serialized.containsKey('additional_notes'), isFalse);

      final booleanHabit = UserProgramHabit.fromJson(
        _sampleProgramHabitJson(
          id: 10102,
          habitOrder: 2,
          trackingMode: 'boolean_check',
          targetMin: null,
          targetMax: null,
          targetUnit: null,
          scalingBasis: 'not_applicable',
        ),
      );
      expect(booleanHabit.trackingMode, 'boolean_check');
      expect(booleanHabit.targetValueMin, isNull);
      expect(booleanHabit.targetValueMax, isNull);
      expect(booleanHabit.targetUnit, isNull);
      expect(booleanHabit.scalingBasis, 'not_applicable');
    });
  });

  group('DifficultyLevelRenameAndRemovedProgramFields', () {
    test('should use difficulty_level strictly without experience_level or technical_difficulty fallbacks', () {
      final catalogProg = CatalogFitnessProgram.fromJson({
        'fitness_program_id': 5,
        'program_name': 'Hypertrophy v6.3',
        'difficulty_level': 'intermediate',
      });
      expect(catalogProg.difficultyLevel, 'intermediate');
      expect(catalogProg.toJson()['difficulty_level'], 'intermediate');
      expect(catalogProg.toJson().containsKey('experience_level'), isFalse);
      expect(catalogProg.toJson().containsKey('nutrition_summary'), isFalse);
      expect(catalogProg.toJson().containsKey('recovery_sleep_guidance'), isFalse);
      expect(catalogProg.toJson().containsKey('habit_behavior_guidance'), isFalse);

      // Verify NO fallback to removed experience_level column
      final catalogWithoutDifficulty = CatalogFitnessProgram.fromJson({
        'fitness_program_id': 6,
        'program_name': 'Old Key Test',
        'experience_level': 'advanced',
      });
      expect(catalogWithoutDifficulty.difficultyLevel, isNull);

      final userProg = UserFitnessProgram.fromRaw({
        'fitness_program_id': 5,
        'program_name': 'Hypertrophy v6.3',
        'difficulty_level': 'intermediate',
      });
      expect(userProg.difficultyLevel, 'intermediate');
      expect(userProg.toJson()['difficulty_level'], 'intermediate');
      expect(userProg.toJson().containsKey('nutrition_summary'), isFalse);

      final plan = UserTrainingPlan.fromJson({
        'training_plan_id': 50,
        'plan_name': 'Upper Lower',
        'summary': 'Summary',
        'difficulty_level': 'advanced',
        'split_type': 'upper_lower',
      });
      expect(plan.difficultyLevel, 'advanced');
      expect(plan.toJson()['difficulty_level'], 'advanced');

      final exercise = UserExercise.fromJson({
        'exercise_id': 10,
        'exercise_name': 'RDL',
        'exercise_type': 'resistance',
        'mechanics': 'compound',
        'movement_pattern': 'hinge',
        'laterality': 'bilateral',
        'difficulty_level': 'intermediate',
      });
      expect(exercise.difficultyLevel, 'intermediate');
      expect(exercise.toJson()['difficulty_level'], 'intermediate');

      final guideline = UserGoalGuideline.fromJson({
        'guideline_id': 1,
        'goal': 'Increasing strength',
        'difficulty_level': 'beginner',
        'category': 'load',
        'parameter': 'intensity',
        'guideline_text': 'Use 70-80% 1RM.',
      });
      expect(guideline.difficultyLevel, 'beginner');
      expect(guideline.toJson()['difficulty_level'], 'beginner');

      expect(SupabaseFitnessTables.holisticProfiles, 'cat_fit_holistic_profiles');
      expect(SupabaseFitnessTables.programHabits, 'cat_fit_program_habits');
    });
  });

  group('LocalStorageServiceHolisticAndHabits', () {
    late Directory tempDir;
    late LocalStorageService storage;

    setUp(() async {
      TestWidgetsFlutterBinding.ensureInitialized();
      tempDir = await Directory.systemTemp.createTemp('hive_v6_3_test_');
      storage = LocalStorageService();
      await storage.init(tempDir.path);
    });

    tearDown(() async {
      await Hive.close();
      try {
        await tempDir.delete(recursive: true);
      } catch (_) {}
    });

    test('should persist and read holistic_profiles sorted by match_priority and program_habits sorted and filtered', () async {
      final program = UserFitnessProgram.fromRaw({
        'fitness_program_id': 42,
        'program_name': 'Holistic Strength',
        'difficulty_level': 'intermediate',
      });

      await storage.saveUserFitnessProgram(program);
      await storage.saveProgramBundle(
        '42',
        programData: program.toJson(),
        relatedTables: {
          'holistic_profiles': [
            _sampleHolisticProfileJson(
              id: 4202,
              programId: 42,
              personaCode: 'general_adult_fallback',
              matchPriority: 99,
              isDefaultFallback: true,
            ),
            _sampleHolisticProfileJson(
              id: 4201,
              programId: 42,
              personaCode: 'older_adult_65_plus',
              matchPriority: 10,
              isDefaultFallback: false,
            ),
          ],
          'program_habits': [
            _sampleProgramHabitJson(id: 420202, profileId: 4202, programId: 42, habitOrder: 2),
            _sampleProgramHabitJson(id: 420101, profileId: 4201, programId: 42, habitOrder: 1),
            _sampleProgramHabitJson(id: 420201, profileId: 4202, programId: 42, habitOrder: 1),
          ],
        },
      );

      final profiles = await storage.getProgramHolisticProfiles('42');
      expect(profiles.map((p) => p.holisticProfileId).toList(), [4201, 4202]);
      expect(profiles.first.personaCode, 'older_adult_65_plus');
      expect(profiles.last.isDefaultFallback, isTrue);

      final allHabits = await storage.getProgramHabits('42');
      expect(allHabits.map((h) => h.programHabitId).toList(), [420101, 420201, 420202]);

      final filteredHabits = await storage.getProgramHabits('42', holisticProfileId: 4202);
      expect(filteredHabits.map((h) => h.programHabitId).toList(), [420201, 420202]);
    });
  });

  group('DownloadedContentScreenHolisticAndHabits', () {
    testWidgets('should display difficulty_level, holistic_profiles, and program_habits', (tester) async {
      final program = UserFitnessProgram.fromRaw({
        'fitness_program_id': 77,
        'program_name': 'Full Holistic Program',
        'difficulty_level': 'advanced',
      });
      final fakeStorage = _InMemoryHolisticStorage(
        programs: [LocalStorageService.buildFitProgramBoxRecord(program)],
        contents: {
          '77': {
            'program': program.toJson(),
            'holistic_profiles': [
              _sampleHolisticProfileJson(
                id: 7701,
                programId: 77,
                personaCode: 'physically_active_adult_18_64',
                matchPriority: 50,
              ),
            ],
            'program_habits': [
              _sampleProgramHabitJson(id: 770101, profileId: 7701, programId: 77, habitOrder: 1),
            ],
          },
        },
      );

      await tester.pumpWidget(
        Provider<LocalStorageService>.value(
          value: fakeStorage,
          child: const MaterialApp(
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: Locale('en'),
            home: DownloadedContentScreen(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(find.textContaining('difficulty_level'), findsAtLeastNWidgets(1));
      expect(find.textContaining('holistic_profiles'), findsOneWidget);
      expect(find.textContaining('physically_active_adult_18_64'), findsOneWidget);
      expect(find.textContaining('program_habits'), findsOneWidget);
      expect(find.textContaining('Hit daily protein target'), findsOneWidget);
    });
  });
}

class _InMemoryHolisticStorage extends LocalStorageService {
  final List<Map<String, dynamic>> programs;
  final Map<String, Map<String, dynamic>> contents;

  _InMemoryHolisticStorage({
    required this.programs,
    required this.contents,
  });

  @override
  List<Map<String, dynamic>> getMyPrograms() => programs;

  @override
  Future<Map<String, dynamic>?> getProgramContent(String programId) async =>
      contents[programId];

  @override
  List<Map<String, dynamic>> getMyTrainingPlans() => const [];

  @override
  List<Map<String, dynamic>> getMyWorkouts() => const [];
}
