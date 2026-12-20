// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_workout.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserWorkout _$UserWorkoutFromJson(Map<String, dynamic> json) => _UserWorkout(
  workoutId: (_readWorkoutId(json, 'workout_id') as num?)?.toInt(),
  trainingPlanId: (json['training_plan_id'] as num?)?.toInt(),
  workoutName: _readWorkoutName(json, 'workout_name') as String?,
  dayLabel: json['day_label'] as String?,
  orderInCycle: (json['order_in_cycle'] as num?)?.toInt(),
  dayOffsetInCycle: (json['day_offset_in_cycle'] as num?)?.toInt(),
  weekNumber: (json['week_number'] as num?)?.toInt(),
  summary: json['summary'] as String?,
  workoutType: json['workout_type'] as String? ?? 'strength',
  durationMinMinutes: (json['duration_min_minutes'] as num?)?.toInt(),
  durationMaxMinutes: (json['duration_max_minutes'] as num?)?.toInt(),
  estimatedDurationMinutes: (json['estimated_duration_minutes'] as num?)
      ?.toInt(),
  intensityTarget: json['intensity_target'] as String?,
  environment:
      (readStringList(json, 'environment') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  equipmentRequired:
      (readStringList(json, 'equipment_required') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  isOptional: json['is_optional'] as bool? ?? false,
  caloriesBurnedStatedMin: (json['calories_burned_stated_min'] as num?)
      ?.toDouble(),
  caloriesBurnedStatedMax: (json['calories_burned_stated_max'] as num?)
      ?.toDouble(),
  caloriesStatedReference: json['calories_stated_reference'] as String?,
  caloriesBurnedEstimateMin: (json['calories_burned_estimate_min'] as num?)
      ?.toDouble(),
  caloriesBurnedEstimateMax: (json['calories_burned_estimate_max'] as num?)
      ?.toDouble(),
  difficultyLevel: json['difficulty_level'] as String? ?? 'beginner',
  goals:
      (readStringList(json, 'goals') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  isFreeSample: json['is_free_sample'] as bool? ?? false,
  status: json['status'] as String? ?? 'available',
  thumbnailUrl: json['thumbnail_url'] as String?,
  mediaUrl: json['media_url'] as String?,
  price: (json['price'] as num?)?.toDouble() ?? 0.00,
  equipmentOptional:
      (readStringList(json, 'equipment_optional') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  targetSex: json['target_sex'] as String? ?? 'any',
  ageMin: (json['age_min'] as num?)?.toInt(),
  ageMax: (json['age_max'] as num?)?.toInt(),
  specialPopulations:
      (readStringList(json, 'special_populations') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  primaryGoals:
      (readStringList(json, 'primary_goals') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  trainingModalities:
      (readStringList(json, 'training_modalities') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  excludedInjuriesAndPain:
      (readStringList(json, 'excluded_injuries_and_pain') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  parqContraindications:
      (readStringList(json, 'parq_contraindications') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  clinicalContraindications:
      (readStringList(json, 'clinical_contraindications') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  isPregnancySafe:
      readBoolDefaultFalse(json, 'is_pregnancy_safe') as bool? ?? false,
  isPostpartumSafe:
      readBoolDefaultFalse(json, 'is_postpartum_safe') as bool? ?? false,
  isLowImpact: readBoolDefaultFalse(json, 'is_low_impact') as bool? ?? false,
  healthScreeningVerified:
      readBoolDefaultFalse(json, 'health_screening_verified') as bool? ?? false,
  matchScore: (json['match_score'] as num?)?.toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
  offsetDays: (json['offset_days'] as num?)?.toInt(),
  activities:
      (json['activities'] as List<dynamic>?)
          ?.map((e) => Activity.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
  tagIds:
      (json['tag_ids'] as List<dynamic>?)
          ?.map((e) => (e as num).toInt())
          .toList() ??
      const [],
  tags: const SupabaseTagsConverter().fromJson(json['tags'] as List?),
);

Map<String, dynamic> _$UserWorkoutToJson(_UserWorkout instance) =>
    <String, dynamic>{
      'workout_id': instance.workoutId,
      'training_plan_id': instance.trainingPlanId,
      'workout_name': instance.workoutName,
      'day_label': instance.dayLabel,
      'order_in_cycle': instance.orderInCycle,
      'day_offset_in_cycle': instance.dayOffsetInCycle,
      'week_number': instance.weekNumber,
      'summary': instance.summary,
      'workout_type': instance.workoutType,
      'duration_min_minutes': instance.durationMinMinutes,
      'duration_max_minutes': instance.durationMaxMinutes,
      'estimated_duration_minutes': instance.estimatedDurationMinutes,
      'intensity_target': instance.intensityTarget,
      'environment': instance.environment,
      'equipment_required': instance.equipmentRequired,
      'is_optional': instance.isOptional,
      'calories_burned_stated_min': instance.caloriesBurnedStatedMin,
      'calories_burned_stated_max': instance.caloriesBurnedStatedMax,
      'calories_stated_reference': instance.caloriesStatedReference,
      'calories_burned_estimate_min': instance.caloriesBurnedEstimateMin,
      'calories_burned_estimate_max': instance.caloriesBurnedEstimateMax,
      'difficulty_level': instance.difficultyLevel,
      'goals': instance.goals,
      'is_free_sample': instance.isFreeSample,
      'status': instance.status,
      'thumbnail_url': instance.thumbnailUrl,
      'media_url': instance.mediaUrl,
      'price': instance.price,
      'equipment_optional': instance.equipmentOptional,
      'target_sex': instance.targetSex,
      'age_min': instance.ageMin,
      'age_max': instance.ageMax,
      'special_populations': instance.specialPopulations,
      'primary_goals': instance.primaryGoals,
      'training_modalities': instance.trainingModalities,
      'excluded_injuries_and_pain': instance.excludedInjuriesAndPain,
      'parq_contraindications': instance.parqContraindications,
      'clinical_contraindications': instance.clinicalContraindications,
      'is_pregnancy_safe': instance.isPregnancySafe,
      'is_postpartum_safe': instance.isPostpartumSafe,
      'is_low_impact': instance.isLowImpact,
      'health_screening_verified': instance.healthScreeningVerified,
      'match_score': ?instance.matchScore,
      'fitness_program_id': instance.fitnessProgramId,
      'offset_days': instance.offsetDays,
      'activities': instance.activities.map((e) => e.toJson()).toList(),
      'tag_ids': instance.tagIds,
      'tags': const SupabaseTagsConverter().toJson(instance.tags),
    };
