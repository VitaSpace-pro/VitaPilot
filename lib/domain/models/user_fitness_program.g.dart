// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_fitness_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserFitnessProgram _$UserFitnessProgramFromJson(Map<String, dynamic> json) =>
    _UserFitnessProgram(
      id: (json['id'] as num).toInt(),
      fitnessProgramId: (json['fitness_program_id'] as num).toInt(),
      acquisitionType: json['acquisition_type'] as String? ?? 'free_download',
      startDate: json['start_date'] == null
          ? null
          : DateTime.parse(json['start_date'] as String),
      finalDate: json['final_date'] == null
          ? null
          : DateTime.parse(json['final_date'] as String),
    );

Map<String, dynamic> _$UserFitnessProgramToJson(_UserFitnessProgram instance) =>
    <String, dynamic>{
      'id': instance.id,
      'fitness_program_id': instance.fitnessProgramId,
      'acquisition_type': instance.acquisitionType,
      'start_date': instance.startDate?.toIso8601String(),
      'final_date': instance.finalDate?.toIso8601String(),
    };
