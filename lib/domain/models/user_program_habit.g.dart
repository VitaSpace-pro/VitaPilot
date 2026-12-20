// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_program_habit.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgramHabit _$UserProgramHabitFromJson(Map<String, dynamic> json) =>
    _UserProgramHabit(
      programHabitId: (json['program_habit_id'] as num).toInt(),
      holisticProfileId: (json['holistic_profile_id'] as num).toInt(),
      fitnessProgramId: (json['fitness_program_id'] as num).toInt(),
      habitOrder: (json['habit_order'] as num).toInt(),
      pillar: json['pillar'] as String,
      habitTitle: json['habit_title'] as String,
      priority: json['priority'] as String,
      goalId: (json['goal_id'] as num?)?.toInt(),
      frequencyType: json['frequency_type'] as String,
      daysPerWeekTarget: (json['days_per_week_target'] as num).toInt(),
      anchorMoment: json['anchor_moment'] as String,
      trackingMode: json['tracking_mode'] as String,
      targetValueMin: (json['target_value_min'] as num?)?.toDouble(),
      targetValueMax: (json['target_value_max'] as num?)?.toDouble(),
      targetUnit: json['target_unit'] as String?,
      scalingBasis: json['scaling_basis'] as String,
      implementationTip: json['implementation_tip'] as String,
      goalBenefit: json['goal_benefit'] as String,
      dimensionId: (json['dimension_id'] as num?)?.toInt() ?? 2,
      startDayOffset: (json['start_day_offset'] as num?)?.toInt() ?? 0,
      endDayOffset: (json['end_day_offset'] as num?)?.toInt(),
      detailedInstructions: json['detailed_instructions'] as String?,
      trainingPlanId: (json['training_plan_id'] as num?)?.toInt(),
      checkpointDayOffsets:
          (readNonNegativeIntList(
            json,
            'checkpoint_day_offsets',
          ) as List<dynamic>?)?.map((e) => (e as num).toInt()).toList() ??
          const [],
      directionality: json['directionality'] as String?,
      levelAdvancementCriterion: json['level_advancement_criterion'] as String?,
    );

Map<String, dynamic> _$UserProgramHabitToJson(_UserProgramHabit instance) =>
    <String, dynamic>{
      'program_habit_id': instance.programHabitId,
      'holistic_profile_id': instance.holisticProfileId,
      'fitness_program_id': instance.fitnessProgramId,
      'habit_order': instance.habitOrder,
      'pillar': instance.pillar,
      'habit_title': instance.habitTitle,
      'priority': instance.priority,
      'goal_id': instance.goalId,
      'frequency_type': instance.frequencyType,
      'days_per_week_target': instance.daysPerWeekTarget,
      'anchor_moment': instance.anchorMoment,
      'tracking_mode': instance.trackingMode,
      'target_value_min': instance.targetValueMin,
      'target_value_max': instance.targetValueMax,
      'target_unit': instance.targetUnit,
      'scaling_basis': instance.scalingBasis,
      'implementation_tip': instance.implementationTip,
      'goal_benefit': instance.goalBenefit,
      'dimension_id': instance.dimensionId,
      'start_day_offset': instance.startDayOffset,
      'end_day_offset': instance.endDayOffset,
      'detailed_instructions': instance.detailedInstructions,
      'training_plan_id': instance.trainingPlanId,
      'checkpoint_day_offsets': instance.checkpointDayOffsets,
      'directionality': instance.directionality,
      'level_advancement_criterion': instance.levelAdvancementCriterion,
    };
