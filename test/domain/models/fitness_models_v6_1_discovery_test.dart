import 'package:flutter_test/flutter_test.dart';
import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/discovery_profile.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';

void main() {
  group('json_list_helpers v6.1 additions', () {
    test('readNullableStringList preserves null vs empty list', () {
      expect(readNullableStringList({}, 'equipment'), isNull);
      expect(readNullableStringList({'equipment': null}, 'equipment'), isNull);
      expect(readNullableStringList({'equipment': <String>[]}, 'equipment'), isEmpty);
      expect(readNullableStringList({'equipment': '{}'}, 'equipment'), isEmpty);
      expect(
        readNullableStringList({'equipment': '{"dumbbells","bench"}'}, 'equipment'),
        ['dumbbells', 'bench'],
      );
    });

    test('readBoolDefaultFalse defaults safely to false and handles string/num flags', () {
      expect(readBoolDefaultFalse({}, 'flag'), isFalse);
      expect(readBoolDefaultFalse({'flag': null}, 'flag'), isFalse);
      expect(readBoolDefaultFalse({'flag': false}, 'flag'), isFalse);
      expect(readBoolDefaultFalse({'flag': true}, 'flag'), isTrue);
      expect(readBoolDefaultFalse({'flag': 'true'}, 'flag'), isTrue);
      expect(readBoolDefaultFalse({'flag': 't'}, 'flag'), isTrue);
      expect(readBoolDefaultFalse({'flag': 'yes'}, 'flag'), isTrue);
      expect(readBoolDefaultFalse({'flag': '1'}, 'flag'), isTrue);
      expect(readBoolDefaultFalse({'flag': 1}, 'flag'), isTrue);
      expect(readBoolDefaultFalse({'flag': 0}, 'flag'), isFalse);
      expect(readBoolDefaultFalse({'flag': 'false'}, 'flag'), isFalse);
      expect(readBoolDefaultFalse({'flag': 'unexpected'}, 'flag'), isFalse);
    });
  });

  group('Fitness v6.1 Discovery & Health-Screening Models', () {
    test('CatalogFitnessProgram parses all 12 v6.1 fields + match_score and round-trips', () {
      final json = {
        'fitness_program_id': 1,
        'program_name': 'Low Impact Chair Mobility',
        'summary': 'Gentle full-body mobility program',
        'difficulty_level': 'beginner',
        'primary_goals': ['Improving mobility', 'General health'],
        'training_modalities': ['Chair Yoga', 'Mobility'],
        'environment': ['home', 'office'],
        'equipment_required': ['bodyweight'],
        'equipment_optional': ['resistance_band'],
        'excluded_injuries_and_pain': ['shoulder'],
        'parq_contraindications': ['bone_joint_problem'],
        'clinical_contraindications': ['osteoporosis'],
        'is_pregnancy_safe': true,
        'is_postpartum_safe': true,
        'is_low_impact': true,
        'health_screening_verified': true,
        'match_score': 5,
      };

      final program = CatalogFitnessProgram.fromJson(json);

      expect(program.primaryGoals, ['Improving mobility', 'General health']);
      expect(program.trainingModalities, ['Chair Yoga', 'Mobility']);
      expect(program.environment, ['home', 'office']);
      expect(program.equipmentRequired, ['bodyweight']);
      expect(program.equipmentOptional, ['resistance_band']);
      expect(program.excludedInjuriesAndPain, ['shoulder']);
      expect(program.parqContraindications, ['bone_joint_problem']);
      expect(program.clinicalContraindications, ['osteoporosis']);
      expect(program.isPregnancySafe, isTrue);
      expect(program.isPostpartumSafe, isTrue);
      expect(program.isLowImpact, isTrue);
      expect(program.healthScreeningVerified, isTrue);
      expect(program.matchScore, 5);

      final out = program.toJson();
      expect(out['primary_goals'], ['Improving mobility', 'General health']);
      expect(out['training_modalities'], ['Chair Yoga', 'Mobility']);
      expect(out['environment'], ['home', 'office']);
      expect(out['equipment_required'], ['bodyweight']);
      expect(out['equipment_optional'], ['resistance_band']);
      expect(out['excluded_injuries_and_pain'], ['shoulder']);
      expect(out['parq_contraindications'], ['bone_joint_problem']);
      expect(out['clinical_contraindications'], ['osteoporosis']);
      expect(out['is_pregnancy_safe'], isTrue);
      expect(out['is_postpartum_safe'], isTrue);
      expect(out['is_low_impact'], isTrue);
      expect(out['health_screening_verified'], isTrue);
      expect(out['match_score'], 5);
    });

    test('CatalogFitnessProgram uses restrictive defaults and parses Postgres array literals', () {
      final legacy = CatalogFitnessProgram.fromJson({
        'fitness_program_id': 2,
        'program_name': 'Legacy Program',
      });

      expect(legacy.primaryGoals, isEmpty);
      expect(legacy.trainingModalities, isEmpty);
      expect(legacy.environment, isEmpty);
      expect(legacy.equipmentRequired, isEmpty);
      expect(legacy.equipmentOptional, isEmpty);
      expect(legacy.excludedInjuriesAndPain, isEmpty);
      expect(legacy.parqContraindications, isEmpty);
      expect(legacy.clinicalContraindications, isEmpty);
      expect(legacy.isPregnancySafe, isFalse);
      expect(legacy.isPostpartumSafe, isFalse);
      expect(legacy.isLowImpact, isFalse);
      expect(legacy.healthScreeningVerified, isFalse);
      expect(legacy.matchScore, isNull);
      expect(legacy.toJson().containsKey('match_score'), isFalse);

      final pgParsed = CatalogFitnessProgram.fromJson({
        'fitness_program_id': 3,
        'program_name': 'PG Array Program',
        'training_modalities': '{"Strength","Bodybuilding"}',
        'excluded_injuries_and_pain': '["knee","lumbar_spine"]',
        'is_low_impact': 'true',
      });
      expect(pgParsed.trainingModalities, ['Strength', 'Bodybuilding']);
      expect(pgParsed.excludedInjuriesAndPain, ['knee', 'lumbar_spine']);
      expect(pgParsed.isLowImpact, isTrue);
    });

    test('UserFitnessProgram preserves v6.1 fields through fromRaw and fromJson', () {
      final raw = {
        'fitness_program_id': 10,
        'program_name': 'Downloaded Strength Program',
        'primary_goals': ['Increasing strength'],
        'training_modalities': ['Strength'],
        'environment': ['commercial_gym'],
        'equipment_required': ['barbell', 'squat_rack'],
        'equipment_optional': ['dip_belt'],
        'excluded_injuries_and_pain': ['lumbar_spine', 'knee'],
        'parq_contraindications': ['heart_condition', 'hypertension_medication'],
        'clinical_contraindications': ['uncontrolled_hypertension'],
        'is_pregnancy_safe': false,
        'is_postpartum_safe': false,
        'is_low_impact': true,
        'health_screening_verified': true,
      };

      final userProgram = UserFitnessProgram.fromRaw(raw);
      expect(userProgram.primaryGoals, ['Increasing strength']);
      expect(userProgram.trainingModalities, ['Strength']);
      expect(userProgram.environment, ['commercial_gym']);
      expect(userProgram.equipmentRequired, ['barbell', 'squat_rack']);
      expect(userProgram.equipmentOptional, ['dip_belt']);
      expect(userProgram.excludedInjuriesAndPain, ['lumbar_spine', 'knee']);
      expect(userProgram.parqContraindications, ['heart_condition', 'hypertension_medication']);
      expect(userProgram.clinicalContraindications, ['uncontrolled_hypertension']);
      expect(userProgram.isPregnancySafe, isFalse);
      expect(userProgram.isPostpartumSafe, isFalse);
      expect(userProgram.isLowImpact, isTrue);
      expect(userProgram.healthScreeningVerified, isTrue);

      final roundTripped = UserFitnessProgram.fromJson(userProgram.toJson());
      expect(roundTripped, userProgram);
    });

    test('UserTrainingPlan parses all 9 v6.1 fields and defaults restrictively', () {
      final plan = UserTrainingPlan.fromJson({
        'training_plan_id': 20,
        'plan_name': 'Pilates Core Plan',
        'summary': 'Low impact core mesocycle',
        'difficulty_level': 'beginner',
        'split_type': 'full_body',
        'primary_goals': ['Core strength'],
        'training_modalities': ['Pilates', 'Mobility'],
        'excluded_injuries_and_pain': ['wrist'],
        'parq_contraindications': ['bone_joint_problem'],
        'clinical_contraindications': ['acute_hernia'],
        'is_pregnancy_safe': false,
        'is_postpartum_safe': true,
        'is_low_impact': true,
        'health_screening_verified': true,
        'match_score': 3,
      });

      expect(plan.primaryGoals, ['Core strength']);
      expect(plan.trainingModalities, ['Pilates', 'Mobility']);
      expect(plan.excludedInjuriesAndPain, ['wrist']);
      expect(plan.parqContraindications, ['bone_joint_problem']);
      expect(plan.clinicalContraindications, ['acute_hernia']);
      expect(plan.isPregnancySafe, isFalse);
      expect(plan.isPostpartumSafe, isTrue);
      expect(plan.isLowImpact, isTrue);
      expect(plan.healthScreeningVerified, isTrue);
      expect(plan.matchScore, 3);

      final legacy = UserTrainingPlan.fromJson({
        'training_plan_id': 21,
        'plan_name': 'Legacy Plan',
        'summary': 'Summary',
        'difficulty_level': 'beginner',
        'split_type': 'full_body',
      });
      expect(legacy.primaryGoals, isEmpty);
      expect(legacy.trainingModalities, isEmpty);
      expect(legacy.excludedInjuriesAndPain, isEmpty);
      expect(legacy.parqContraindications, isEmpty);
      expect(legacy.clinicalContraindications, isEmpty);
      expect(legacy.isPregnancySafe, isFalse);
      expect(legacy.isPostpartumSafe, isFalse);
      expect(legacy.isLowImpact, isFalse);
      expect(legacy.healthScreeningVerified, isFalse);
      expect(legacy.matchScore, isNull);
    });

    test('UserWorkout parses all 14 v6.1 fields and defaults restrictively', () {
      final workout = UserWorkout.fromJson({
        'workout_id': 30,
        'training_plan_id': null,
        'workout_name': 'Prenatal Gentle Flow',
        'equipment_optional': ['yoga_block', 'strap'],
        'target_sex': 'female',
        'age_min': 18,
        'age_max': 45,
        'special_populations': ['pregnant'],
        'primary_goals': ['Improving mobility'],
        'training_modalities': ['Yoga', 'Stretching'],
        'excluded_injuries_and_pain': ['ankle'],
        'parq_contraindications': ['dizziness_syncope'],
        'clinical_contraindications': ['glaucoma_or_retinal_risk'],
        'is_pregnancy_safe': true,
        'is_postpartum_safe': true,
        'is_low_impact': true,
        'health_screening_verified': true,
        'match_score': 4,
      });

      expect(workout.equipmentOptional, ['yoga_block', 'strap']);
      expect(workout.targetSex, 'female');
      expect(workout.ageMin, 18);
      expect(workout.ageMax, 45);
      expect(workout.specialPopulations, ['pregnant']);
      expect(workout.primaryGoals, ['Improving mobility']);
      expect(workout.trainingModalities, ['Yoga', 'Stretching']);
      expect(workout.excludedInjuriesAndPain, ['ankle']);
      expect(workout.parqContraindications, ['dizziness_syncope']);
      expect(workout.clinicalContraindications, ['glaucoma_or_retinal_risk']);
      expect(workout.isPregnancySafe, isTrue);
      expect(workout.isPostpartumSafe, isTrue);
      expect(workout.isLowImpact, isTrue);
      expect(workout.healthScreeningVerified, isTrue);
      expect(workout.matchScore, 4);

      final roundTripped = UserWorkout.fromJson(workout.toJson());
      expect(roundTripped, workout);

      final legacy = UserWorkout.fromJson({'workout_id': 31});
      expect(legacy.equipmentOptional, isEmpty);
      expect(legacy.targetSex, 'any');
      expect(legacy.ageMin, isNull);
      expect(legacy.ageMax, isNull);
      expect(legacy.specialPopulations, isEmpty);
      expect(legacy.primaryGoals, isEmpty);
      expect(legacy.trainingModalities, isEmpty);
      expect(legacy.excludedInjuriesAndPain, isEmpty);
      expect(legacy.parqContraindications, isEmpty);
      expect(legacy.clinicalContraindications, isEmpty);
      expect(legacy.isPregnancySafe, isFalse);
      expect(legacy.isPostpartumSafe, isFalse);
      expect(legacy.isLowImpact, isFalse);
      expect(legacy.healthScreeningVerified, isFalse);
      expect(legacy.matchScore, isNull);
    });

    test('UserExercise parses all 7 v6.1 catalog attributes and defaults restrictively', () {
      final exercise = UserExercise.fromJson({
        'exercise_id': 40,
        'exercise_name': 'Box Jump',
        'exercise_type': 'plyometric',
        'mechanics': 'compound',
        'movement_pattern': 'jump',
        'laterality': 'bilateral',
        'difficulty_level': 'intermediate',
        'training_modalities': ['Plyometrics', 'HIIT'],
        'impact_level': 'high',
        'stressed_joints': ['knee', 'ankle', 'hip'],
        'is_pregnancy_ok': false,
        'is_postpartum_ok': false,
        'parq_triggers': ['heart_condition', 'bone_joint_problem'],
        'clinical_contraindications': ['osteoporosis', 'uncontrolled_hypertension'],
      });

      expect(exercise.trainingModalities, ['Plyometrics', 'HIIT']);
      expect(exercise.impactLevel, 'high');
      expect(exercise.stressedJoints, ['knee', 'ankle', 'hip']);
      expect(exercise.isPregnancyOk, isFalse);
      expect(exercise.isPostpartumOk, isFalse);
      expect(exercise.parqTriggers, ['heart_condition', 'bone_joint_problem']);
      expect(exercise.clinicalContraindications, ['osteoporosis', 'uncontrolled_hypertension']);

      final legacy = UserExercise.fromJson({
        'exercise_id': 41,
        'exercise_name': 'Glute Bridge',
        'exercise_type': 'strength',
        'mechanics': 'compound',
        'movement_pattern': 'hinge',
        'laterality': 'bilateral',
        'difficulty_level': 'beginner',
      });
      expect(legacy.trainingModalities, isEmpty);
      expect(legacy.impactLevel, 'none');
      expect(legacy.stressedJoints, isEmpty);
      expect(legacy.isPregnancyOk, isFalse);
      expect(legacy.isPostpartumOk, isFalse);
      expect(legacy.parqTriggers, isEmpty);
      expect(legacy.clinicalContraindications, isEmpty);
    });

    test('DiscoveryProfile maps 1:1 to Supabase RPC params and preserves null vs bodyweight-only equipment', () {
      const emptyProfile = DiscoveryProfile();
      final emptyParams = emptyProfile.toProgramsRpcParams();

      expect(emptyParams['p_goals'], isNull);
      expect(emptyParams['p_modalities'], isNull);
      expect(emptyParams['p_levels'], isNull);
      expect(emptyParams['p_environments'], isNull);
      expect(emptyParams['p_equipment'], isNull); // null = no filter
      expect(emptyParams['p_sex'], isNull);
      expect(emptyParams['p_age'], isNull);
      expect(emptyParams['p_parq_yes'], isEmpty);
      expect(emptyParams['p_conditions'], isEmpty);
      expect(emptyParams['p_injuries'], isEmpty);
      expect(emptyParams['p_pregnant'], isFalse);
      expect(emptyParams['p_postpartum'], isFalse);
      expect(emptyParams['p_low_impact_only'], isFalse);
      expect(emptyParams['p_limit'], 20);
      expect(emptyParams['p_offset'], 0);

      const bodyweightProfile = DiscoveryProfile(
        goals: ['Fat loss'],
        modalities: ['Yoga', 'Mobility'],
        levels: ['beginner'],
        environments: ['home'],
        equipment: [], // empty list = bodyweight only
        sex: 'female',
        age: 34,
        parqYes: ['bone_joint_problem'],
        conditions: ['osteoporosis'],
        injuries: ['knee', 'lumbar_spine'],
        pregnant: true,
        postpartum: false,
        lowImpactOnly: true,
      );

      final workoutParams = bodyweightProfile.toWorkoutsRpcParams(
        maxMinutes: 30,
        freeOnly: true,
        limit: 10,
        offset: 5,
      );

      expect(workoutParams['p_goals'], ['Fat loss']);
      expect(workoutParams['p_modalities'], ['Yoga', 'Mobility']);
      expect(workoutParams['p_levels'], ['beginner']);
      expect(workoutParams['p_environments'], ['home']);
      expect(workoutParams['p_equipment'], isA<List<String>>());
      expect(workoutParams['p_equipment'], isEmpty);
      expect(workoutParams['p_sex'], 'female');
      expect(workoutParams['p_age'], 34);
      expect(workoutParams['p_parq_yes'], ['bone_joint_problem']);
      expect(workoutParams['p_conditions'], ['osteoporosis']);
      expect(workoutParams['p_injuries'], ['knee', 'lumbar_spine']);
      expect(workoutParams['p_pregnant'], isTrue);
      expect(workoutParams['p_postpartum'], isFalse);
      expect(workoutParams['p_low_impact_only'], isTrue);
      expect(workoutParams['p_max_minutes'], 30);
      expect(workoutParams['p_free_only'], isTrue);
      expect(workoutParams['p_limit'], 10);
      expect(workoutParams['p_offset'], 5);

      // JSON round-trip preserves empty list vs null
      final decodedBodyweight = DiscoveryProfile.fromJson(bodyweightProfile.toJson());
      expect(decodedBodyweight, bodyweightProfile);
      expect(decodedBodyweight.equipment, isNotNull);
      expect(decodedBodyweight.equipment, isEmpty);

      final decodedEmpty = DiscoveryProfile.fromJson(emptyProfile.toJson());
      expect(decodedEmpty.equipment, isNull);
    });
  });
}
