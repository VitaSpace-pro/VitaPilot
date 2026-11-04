// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_improv_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserImprovProgram _$UserImprovProgramFromJson(Map<String, dynamic> json) =>
    _UserImprovProgram(
      id: (json['id'] as num).toInt(),
      improvProgramId: (json['improv_program_id'] as num).toInt(),
      acquisitionType: json['acquisition_type'] as String? ?? 'free_download',
      startDate: json['start_date'] == null
          ? null
          : DateTime.parse(json['start_date'] as String),
      finalDate: json['final_date'] == null
          ? null
          : DateTime.parse(json['final_date'] as String),
    );

Map<String, dynamic> _$UserImprovProgramToJson(_UserImprovProgram instance) =>
    <String, dynamic>{
      'id': instance.id,
      'improv_program_id': instance.improvProgramId,
      'acquisition_type': instance.acquisitionType,
      'start_date': instance.startDate?.toIso8601String(),
      'final_date': instance.finalDate?.toIso8601String(),
    };
