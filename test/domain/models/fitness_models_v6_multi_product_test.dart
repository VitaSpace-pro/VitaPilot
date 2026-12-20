import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';
import 'package:life_system/data/services/local_storage_service.dart';
import 'package:life_system/data/repositories/fitness_repository.dart';
import 'package:life_system/domain/models/cat_fit_aliases.dart';
import 'package:life_system/data/constants/supabase_fitness_tables.dart';

void main() {
  group('Supabase Fitness Tables & CatFit Typedef Aliases', () {
    test('SupabaseFitnessTables constants match renamed Supabase tables', () {
      expect(SupabaseFitnessTables.goals, 'goals');
      expect(SupabaseFitnessTables.goalGuidelines, 'cat_fit_goalguidelines');
      expect(SupabaseFitnessTables.goalLinks, 'cat_fit_goallinks');
      expect(SupabaseFitnessTables.exercises, 'cat_fit_exercises');
      expect(SupabaseFitnessTables.programs, 'cat_fit_programs');
      expect(SupabaseFitnessTables.programPhases, 'cat_fit_program_phases');
      expect(SupabaseFitnessTables.trainingPlans, 'cat_fit_training_plans');
      expect(SupabaseFitnessTables.workouts, 'cat_fit_workouts');
      expect(SupabaseFitnessTables.workoutExercises, 'cat_fit_workoutexercises');
      expect(SupabaseFitnessTables.exerciseSets, 'cat_fit_exercise_sets');
      expect(SupabaseFitnessTables.progressionRules, 'cat_fit_progression_rules');
      expect(SupabaseFitnessTables.safetyNotes, 'cat_fit_safety_notes');
      expect(SupabaseFitnessTables.holisticProfiles, 'cat_fit_holistic_profiles');
      expect(SupabaseFitnessTables.programHabits, 'cat_fit_program_habits');
    });

    test('CatFit typedef aliases map cleanly to User domain models', () {
      final CatFitTrainingPlan plan = UserTrainingPlan(
        trainingPlanId: 1,
        planName: 'Alias Plan',
        summary: 'Summary',
        difficultyLevel: 'beginner',
        splitType: 'full_body',
      );
      expect(plan, isA<UserTrainingPlan>());

      final CatFitWorkout workout = UserWorkout(
        workoutId: 1,
        workoutName: 'Alias Workout',
      );
      expect(workout, isA<UserWorkout>());
    });
  });
  group('Fitness v6 Multi-Product Data Classes', () {
    test('UserTrainingPlan parses v6 commercial fields and defaults correctly', () {
      final json = {
        'training_plan_id': 10,
        'plan_name': 'Hypertrophy Mesocycle A',
        'summary': 'Standalone 4-week mass plan',
        'difficulty_level': 'intermediate',
        'split_type': 'upper_lower',
        'duration_weeks_min': 4,
        'duration_weeks_max': 4,
        'schedule_pattern': 'U-L-R-U-L-R-R',
        // v6 Fields
        'goals': ['Gaining muscle mass', 'Increasing strength'],
        'is_standalone_sale': true,
        'price': 29.99,
        'status': 'available',
        'category_id': 3,
        'thumbnail_url': 'https://example.com/plan_thumb.jpg',
        'media_url': 'https://example.com/plan_trailer.mp4',
      };

      final plan = UserTrainingPlan.fromJson(json);

      expect(plan.trainingPlanId, 10);
      expect(plan.planName, 'Hypertrophy Mesocycle A');
      expect(plan.goals, containsAll(['Gaining muscle mass', 'Increasing strength']));
      expect(plan.isStandaloneSale, isTrue);
      expect(plan.price, 29.99);
      expect(plan.status, 'available');
      expect(plan.categoryId, 3);
      expect(plan.thumbnailUrl, 'https://example.com/plan_thumb.jpg');
      expect(plan.mediaUrl, 'https://example.com/plan_trailer.mp4');

      // Test typedef compatibility
      expect(plan, isA<TrainingPlan>());

      final serialized = plan.toJson();
      expect(serialized['goals'], containsAll(['Gaining muscle mass', 'Increasing strength']));
      expect(serialized['is_standalone_sale'], isTrue);
      expect(serialized['price'], 29.99);
      expect(serialized['status'], 'available');
      expect(serialized['category_id'], 3);
      expect(serialized['thumbnail_url'], 'https://example.com/plan_thumb.jpg');
      expect(serialized['media_url'], 'https://example.com/plan_trailer.mp4');
    });

    test('UserTrainingPlan defaults v6 fields when omitted in payload', () {
      final json = {
        'training_plan_id': 11,
        'plan_name': 'Legacy Plan Format',
        'summary': 'Summary',
        'difficulty_level': 'beginner',
        'split_type': 'full_body',
      };

      final plan = UserTrainingPlan.fromJson(json);

      expect(plan.goals, isEmpty);
      expect(plan.isStandaloneSale, isTrue);
      expect(plan.price, 0.00);
      expect(plan.status, 'available');
      expect(plan.categoryId, isNull);
      expect(plan.thumbnailUrl, isNull);
      expect(plan.mediaUrl, isNull);
    });

    test('UserTrainingPlan parses PostgreSQL TEXT[] array literal format', () {
      final json = {
        'training_plan_id': 12,
        'plan_name': 'Postgres Array Plan',
        'summary': 'Summary',
        'difficulty_level': 'advanced',
        'split_type': 'push_pull_legs',
        'goals': '{"Fat loss","Cardiovascular endurance"}',
      };

      final plan = UserTrainingPlan.fromJson(json);
      expect(plan.goals, ['Fat loss', 'Cardiovascular endurance']);
    });

    test('UserWorkout parses v6 freemium sample fields and allows nullable training_plan_id', () {
      final json = {
        'workout_id': 501,
        'training_plan_id': null, // Standalone sample
        'workout_name': 'Full Body Blast (Free Trial)',
        'day_label': 'Day 1',
        'order_in_cycle': 1,
        'day_offset_in_cycle': 0,
        'summary': 'Autonomous trial workout bout',
        'workout_type': 'strength',
        'estimated_duration_minutes': 45,
        // v6 Fields
        'difficulty_level': 'intermediate',
        'goals': ['Hypertrophy', 'Strength endurance'],
        'is_free_sample': true,
        'status': 'available',
        'thumbnail_url': 'https://example.com/sample_thumb.jpg',
        'media_url': 'https://example.com/sample_briefing.mp4',
        'price': 0.00,
      };

      final workout = UserWorkout.fromJson(json);

      expect(workout.workoutId, 501);
      expect(workout.trainingPlanId, isNull);
      expect(workout.workoutName, 'Full Body Blast (Free Trial)');
      expect(workout.difficultyLevel, 'intermediate');
      expect(workout.goals, containsAll(['Hypertrophy', 'Strength endurance']));
      expect(workout.isFreeSample, isTrue);
      expect(workout.status, 'available');
      expect(workout.thumbnailUrl, 'https://example.com/sample_thumb.jpg');
      expect(workout.mediaUrl, 'https://example.com/sample_briefing.mp4');
      expect(workout.price, 0.00);

      // Test typedef compatibility
      expect(workout, isA<Workout>());

      final serialized = workout.toJson();
      expect(serialized['training_plan_id'], isNull);
      expect(serialized['difficulty_level'], 'intermediate');
      expect(serialized['is_free_sample'], isTrue);
      expect(serialized['goals'], containsAll(['Hypertrophy', 'Strength endurance']));
      expect(serialized['price'], 0.00);
    });

    test('UserWorkout defaults v6 fields when omitted in payload', () {
      final json = {
        'workout_id': 502,
        'workout_name': 'Regular Plan Workout',
      };

      final workout = UserWorkout.fromJson(json);

      expect(workout.difficultyLevel, 'beginner');
      expect(workout.goals, isEmpty);
      expect(workout.isFreeSample, isFalse);
      expect(workout.status, 'available');
      expect(workout.thumbnailUrl, isNull);
      expect(workout.mediaUrl, isNull);
      expect(workout.price, 0.00);
    });
  });

  group('LocalStorageService Dedicated Multi-Product Hive Boxes', () {
    late Directory tempDir;
    late LocalStorageService storageService;

    setUp(() async {
      tempDir = Directory.systemTemp.createTempSync('hive_multi_product_test_');
      storageService = LocalStorageService();
      await storageService.init(tempDir.path);
    });

    tearDown(() async {
      try {
        tempDir.deleteSync(recursive: true);
      } catch (_) {}
    });

    test('Save, retrieve, list, and delete Standalone Training Plans', () async {
      final planBundle = {
        'training_plan': {
          'training_plan_id': 201,
          'plan_name': 'Standalone Powerlifting Mesocycle',
          'is_standalone_sale': true,
          'price': 49.99,
          'goals': ['Increasing strength'],
        },
        'workouts': [
          {'workout_id': 301, 'workout_name': 'Squat Heavy Day', 'training_plan_id': 201},
        ],
      };

      // Save into dedicated trainingplan_201_box
      await storageService.saveStandaloneTrainingPlan(201, planBundle);
      expect(LocalStorageService.trainingPlanBoxName(201), 'trainingplan_201_box');
      expect(Hive.isBoxOpen('trainingplan_201_box'), isTrue);

      // Retrieve
      final retrieved = storageService.getStandaloneTrainingPlan(201);
      expect(retrieved, isNotNull);
      expect(retrieved!['training_plan']['plan_name'], 'Standalone Powerlifting Mesocycle');
      expect(retrieved['training_plan']['price'], 49.99);

      // List all
      final allPlans = storageService.getAllStandaloneTrainingPlans();
      expect(allPlans.length, 1);
      expect(allPlans.first['training_plan']['training_plan_id'], 201);

      // Delete
      await storageService.deleteStandaloneTrainingPlan(201);
      expect(Hive.isBoxOpen('trainingplan_201_box'), isFalse);
      expect(storageService.getStandaloneTrainingPlan(201), isNull);
      expect(storageService.getAllStandaloneTrainingPlans(), isEmpty);
    });

    test('Save, retrieve, list, and delete Free Sample Workouts', () async {
      final sampleBundle = {
        'workout': {
          'workout_id': 401,
          'training_plan_id': null,
          'workout_name': 'Full Body HIIT Free Sample',
          'is_free_sample': true,
          'difficulty_level': 'beginner',
          'price': 0.00,
        },
        'workout_exercises': [],
        'exercise_sets': [],
        'exercises': [],
      };

      // Save into dedicated workout_401_box
      await storageService.saveSampleWorkout(401, sampleBundle);
      expect(LocalStorageService.workoutBoxName(401), 'workout_401_box');
      expect(Hive.isBoxOpen('workout_401_box'), isTrue);

      // Retrieve
      final retrieved = storageService.getSampleWorkout(401);
      expect(retrieved, isNotNull);
      expect(retrieved!['workout']['workout_name'], 'Full Body HIIT Free Sample');
      expect(retrieved['workout']['is_free_sample'], isTrue);

      // List all
      final allSamples = storageService.getAllSampleWorkouts();
      expect(allSamples.length, 1);
      expect(allSamples.first['workout']['workout_id'], 401);

      // Delete
      await storageService.deleteSampleWorkout(401);
      expect(Hive.isBoxOpen('workout_401_box'), isFalse);
      expect(storageService.getSampleWorkout(401), isNull);
      expect(storageService.getAllSampleWorkouts(), isEmpty);
    });

    test('FitnessRepository integration for standalone plans and sample workouts', () async {
      final repository = FitnessRepository(storageService);

      final planBundle = {
        'training_plan': {
          'training_plan_id': 777,
          'plan_name': 'Repo Standalone Plan',
        },
      };

      await repository.saveStandaloneTrainingPlan(777, planBundle);
      expect(repository.getStandaloneTrainingPlan(777), isNotNull);
      expect(repository.getAllStandaloneTrainingPlans().length, 1);

      final sampleBundle = {
        'workout': {
          'workout_id': 888,
          'workout_name': 'Repo Sample Workout',
          'is_free_sample': true,
        },
      };

      await repository.saveSampleWorkout(888, sampleBundle);
      expect(repository.getSampleWorkout(888), isNotNull);
      expect(repository.getAllSampleWorkouts().length, 1);

      await repository.deleteStandaloneTrainingPlan(777);
      await repository.deleteSampleWorkout(888);

      expect(repository.getAllStandaloneTrainingPlans(), isEmpty);
      expect(repository.getAllSampleWorkouts(), isEmpty);
    });

    test('my_trainingplans_box and my_workouts_box store ownership fields matching my_programs_box', () async {
      // 1. Training Plan ownership entry
      final planData = {
        'id': 501,
        'training_plan_id': 501,
        'title': 'Upper Body Power',
        'plan_name': 'Upper Body Power',
        'dimension': 'fitness',
        'dimension_id': 2,
        'item_type': 'training_plans',
        'execution_status': 'active',
        'acquisition_type': 'purchased',
        'start_date': DateTime.now().toIso8601String(),
        'final_date': null,
        'summary': '4-week upper power plan',
        'difficulty_level': 'intermediate',
        'split_type': 'Upper/Lower',
      };

      await storageService.saveMyTrainingPlan('501', planData);
      final myPlans = storageService.getMyTrainingPlans();
      expect(myPlans.length, 1);
      expect(myPlans.first['id'], 501);
      expect(myPlans.first['plan_name'], 'Upper Body Power');
      expect(myPlans.first['execution_status'], 'active');
      expect(myPlans.first['acquisition_type'], 'purchased');
      expect(myPlans.first['dimension'], 'fitness');
      expect(myPlans.first.containsKey('title'), isFalse);

      await storageService.updateTrainingPlanStatus('501', 'completed');
      final updatedPlans = storageService.getMyTrainingPlans();
      expect(updatedPlans.first['execution_status'], 'completed');

      // 2. Workout ownership entry
      final workoutData = {
        'id': 601,
        'workout_id': 601,
        'title': 'Full Body HIIT',
        'workout_name': 'Full Body HIIT',
        'dimension': 'fitness',
        'dimension_id': 2,
        'item_type': 'workouts',
        'execution_status': 'active',
        'acquisition_type': 'sample',
        'start_date': DateTime.now().toIso8601String(),
        'final_date': null,
        'summary': '30-minute HIIT circuit',
        'difficulty_level': 'advanced',
        'is_free_sample': true,
      };

      await storageService.saveMyWorkout('601', workoutData);
      final myWorkouts = storageService.getMyWorkouts();
      expect(myWorkouts.length, 1);
      expect(myWorkouts.first['id'], 601);
      expect(myWorkouts.first['workout_name'], 'Full Body HIIT');
      expect(myWorkouts.first['execution_status'], 'active');
      expect(myWorkouts.first['acquisition_type'], 'sample');
      expect(myWorkouts.first['difficulty_level'], 'advanced');
      expect(myWorkouts.first.containsKey('is_free_sample'), isFalse);

      await storageService.updateWorkoutStatus('601', 'archived');
      final updatedWorkouts = storageService.getMyWorkouts();
      expect(updatedWorkouts.first['execution_status'], 'archived');

      // Cleanup
      await storageService.deleteMyTrainingPlan('501');
      await storageService.deleteMyWorkout('601');
      expect(storageService.getMyTrainingPlans(), isEmpty);
      expect(storageService.getMyWorkouts(), isEmpty);
    });
  });
}
