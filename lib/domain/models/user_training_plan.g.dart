// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_training_plan.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserTrainingPlan _$UserTrainingPlanFromJson(
  Map<String, dynamic> json,
) => _UserTrainingPlan(
  trainingPlanId: (json['training_plan_id'] as num).toInt(),
  planName: json['plan_name'] as String,
  summary: json['summary'] as String,
  authorOrCoach: json['author_or_coach'] as String?,
  difficultyLevel: json['difficulty_level'] as String,
  targetSex: json['target_sex'] as String? ?? 'any',
  ageMin: (json['age_min'] as num?)?.toInt(),
  ageMax: (json['age_max'] as num?)?.toInt(),
  specialPopulations:
      (readStringList(json, 'special_populations') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  trainingFocus:
      (readStringList(json, 'training_focus') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  splitType: json['split_type'] as String,
  strengthDaysPerWeekMin: (json['strength_days_per_week_min'] as num?)?.toInt(),
  strengthDaysPerWeekMax: (json['strength_days_per_week_max'] as num?)?.toInt(),
  cardioDaysPerWeekMin: (json['cardio_days_per_week_min'] as num?)?.toInt(),
  cardioDaysPerWeekMax: (json['cardio_days_per_week_max'] as num?)?.toInt(),
  sessionDurationMinMinutes: (json['session_duration_min_minutes'] as num?)
      ?.toInt(),
  sessionDurationMaxMinutes: (json['session_duration_max_minutes'] as num?)
      ?.toInt(),
  durationWeeksMin: (json['duration_weeks_min'] as num?)?.toInt(),
  durationWeeksMax: (json['duration_weeks_max'] as num?)?.toInt(),
  cycleLengthWeeks: (json['cycle_length_weeks'] as num?)?.toInt(),
  schedulePattern: json['schedule_pattern'] as String?,
  recommendedWeekdays:
      (readStringList(json, 'recommended_weekdays') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  restDaysRule: json['rest_days_rule'] as String?,
  equipmentRequired:
      (readStringList(json, 'equipment_required') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  equipmentOptional:
      (readStringList(json, 'equipment_optional') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  environment:
      (readStringList(json, 'environment') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  intensityMethod: json['intensity_method'] as String?,
  periodizationModel: json['periodization_model'] as String?,
  startingLoadMethod: json['starting_load_method'] as String?,
  warmUpProtocol: json['warm_up_protocol'] as String?,
  coolDownProtocol: json['cool_down_protocol'] as String?,
  nextPlanRecommended: json['next_plan_recommended'] as String?,
  externalResources:
      readDynamicList(json, 'external_resources') as List<dynamic>? ?? const [],
  goals:
      (readStringList(json, 'goals') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  isStandaloneSale: json['is_standalone_sale'] as bool? ?? true,
  price: (json['price'] as num?)?.toDouble() ?? 0.00,
  status: json['status'] as String? ?? 'available',
  categoryId: (json['category_id'] as num?)?.toInt(),
  thumbnailUrl: json['thumbnail_url'] as String?,
  mediaUrl: json['media_url'] as String?,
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
  commercialPitch: json['commercial_pitch'] as String? ?? '',
  goalAchievementSummary: json['goal_achievement_summary'] as String?,
  levelAdvancementSummary: json['level_advancement_summary'] as String?,
);

Map<String, dynamic> _$UserTrainingPlanToJson(_UserTrainingPlan instance) =>
    <String, dynamic>{
      'training_plan_id': instance.trainingPlanId,
      'plan_name': instance.planName,
      'summary': instance.summary,
      'author_or_coach': instance.authorOrCoach,
      'difficulty_level': instance.difficultyLevel,
      'target_sex': instance.targetSex,
      'age_min': instance.ageMin,
      'age_max': instance.ageMax,
      'special_populations': instance.specialPopulations,
      'training_focus': instance.trainingFocus,
      'split_type': instance.splitType,
      'strength_days_per_week_min': instance.strengthDaysPerWeekMin,
      'strength_days_per_week_max': instance.strengthDaysPerWeekMax,
      'cardio_days_per_week_min': instance.cardioDaysPerWeekMin,
      'cardio_days_per_week_max': instance.cardioDaysPerWeekMax,
      'session_duration_min_minutes': instance.sessionDurationMinMinutes,
      'session_duration_max_minutes': instance.sessionDurationMaxMinutes,
      'duration_weeks_min': instance.durationWeeksMin,
      'duration_weeks_max': instance.durationWeeksMax,
      'cycle_length_weeks': instance.cycleLengthWeeks,
      'schedule_pattern': instance.schedulePattern,
      'recommended_weekdays': instance.recommendedWeekdays,
      'rest_days_rule': instance.restDaysRule,
      'equipment_required': instance.equipmentRequired,
      'equipment_optional': instance.equipmentOptional,
      'environment': instance.environment,
      'intensity_method': instance.intensityMethod,
      'periodization_model': instance.periodizationModel,
      'starting_load_method': instance.startingLoadMethod,
      'warm_up_protocol': instance.warmUpProtocol,
      'cool_down_protocol': instance.coolDownProtocol,
      'next_plan_recommended': instance.nextPlanRecommended,
      'external_resources': instance.externalResources,
      'goals': instance.goals,
      'is_standalone_sale': instance.isStandaloneSale,
      'price': instance.price,
      'status': instance.status,
      'category_id': instance.categoryId,
      'thumbnail_url': instance.thumbnailUrl,
      'media_url': instance.mediaUrl,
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
      'commercial_pitch': instance.commercialPitch,
      'goal_achievement_summary': instance.goalAchievementSummary,
      'level_advancement_summary': instance.levelAdvancementSummary,
    };
