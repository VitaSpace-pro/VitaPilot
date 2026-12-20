// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_program_phase.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserProgramPhase _$UserProgramPhaseFromJson(Map<String, dynamic> json) =>
    _UserProgramPhase(
      programPhaseId: (json['program_phase_id'] as num).toInt(),
      fitnessProgramId: (json['fitness_program_id'] as num).toInt(),
      trainingPlanId: (json['training_plan_id'] as num).toInt(),
      phaseOrder: (json['phase_order'] as num).toInt(),
      phaseName: json['phase_name'] as String?,
      phaseFocus: json['phase_focus'] as String?,
      phaseStartDayOffset:
          (json['phase_start_day_offset'] as num?)?.toInt() ?? 0,
      durationWeeksMin: (json['duration_weeks_min'] as num?)?.toInt(),
      durationWeeksMax: (json['duration_weeks_max'] as num?)?.toInt(),
      entryCriteria: json['entry_criteria'] as String?,
      exitCriteria: json['exit_criteria'] as String?,
    );

Map<String, dynamic> _$UserProgramPhaseToJson(_UserProgramPhase instance) =>
    <String, dynamic>{
      'program_phase_id': instance.programPhaseId,
      'fitness_program_id': instance.fitnessProgramId,
      'training_plan_id': instance.trainingPlanId,
      'phase_order': instance.phaseOrder,
      'phase_name': instance.phaseName,
      'phase_focus': instance.phaseFocus,
      'phase_start_day_offset': instance.phaseStartDayOffset,
      'duration_weeks_min': instance.durationWeeksMin,
      'duration_weeks_max': instance.durationWeeksMax,
      'entry_criteria': instance.entryCriteria,
      'exit_criteria': instance.exitCriteria,
    };
