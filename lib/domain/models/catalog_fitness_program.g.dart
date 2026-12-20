// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'catalog_fitness_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogFitnessProgram _$CatalogFitnessProgramFromJson(
  Map<String, dynamic> json,
) => _CatalogFitnessProgram(
  fitnessProgramId: (_readFitnessProgramId(json, 'fitness_program_id') as num?)
      ?.toInt(),
  programName: _readProgramName(json, 'program_name') as String?,
  summary: json['summary'] as String?,
  authorOrOrganization: json['author_or_organization'] as String?,
  difficultyLevel: _readDifficultyLevel(json, 'difficulty_level') as String?,
  targetSex: json['target_sex'] as String? ?? 'any',
  ageMin: (json['age_min'] as num?)?.toInt(),
  ageMax: (json['age_max'] as num?)?.toInt(),
  specialPopulations:
      (readStringList(json, 'special_populations') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  durationWeeksMin: (json['duration_weeks_min'] as num?)?.toInt(),
  durationWeeksMax: (json['duration_weeks_max'] as num?)?.toInt(),
  daysPerWeekMin: (json['days_per_week_min'] as num?)?.toInt(),
  daysPerWeekMax: (json['days_per_week_max'] as num?)?.toInt(),
  phasesSummary: json['phases_summary'] as String?,
  baselineAssessment: json['baseline_assessment'] as String?,
  progressMetrics: json['progress_metrics'] as String?,
  expectedOutcomes: json['expected_outcomes'] as String?,
  categoryId: (json['category_id'] as num?)?.toInt(),
  rawStatus: json['status'],
  price: (json['price'] as num?)?.toDouble() ?? 0.0,
  mediaUrl: json['media_url'] as String?,
  thumbnailUrl: json['thumbnail_url'] as String?,
  externalResources:
      readDynamicList(json, 'external_resources') as List<dynamic>? ?? const [],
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
  equipmentOptional:
      (readStringList(json, 'equipment_optional') as List<dynamic>?)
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

Map<String, dynamic> _$CatalogFitnessProgramToJson(
  _CatalogFitnessProgram instance,
) => <String, dynamic>{
  'fitness_program_id': instance.fitnessProgramId,
  'program_name': instance.programName,
  'summary': instance.summary,
  'author_or_organization': instance.authorOrOrganization,
  'difficulty_level': instance.difficultyLevel,
  'target_sex': instance.targetSex,
  'age_min': instance.ageMin,
  'age_max': instance.ageMax,
  'special_populations': instance.specialPopulations,
  'duration_weeks_min': instance.durationWeeksMin,
  'duration_weeks_max': instance.durationWeeksMax,
  'days_per_week_min': instance.daysPerWeekMin,
  'days_per_week_max': instance.daysPerWeekMax,
  'phases_summary': instance.phasesSummary,
  'baseline_assessment': instance.baselineAssessment,
  'progress_metrics': instance.progressMetrics,
  'expected_outcomes': instance.expectedOutcomes,
  'category_id': instance.categoryId,
  'status': instance.rawStatus,
  'price': instance.price,
  'media_url': instance.mediaUrl,
  'thumbnail_url': instance.thumbnailUrl,
  'external_resources': instance.externalResources,
  'primary_goals': instance.primaryGoals,
  'training_modalities': instance.trainingModalities,
  'environment': instance.environment,
  'equipment_required': instance.equipmentRequired,
  'equipment_optional': instance.equipmentOptional,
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
