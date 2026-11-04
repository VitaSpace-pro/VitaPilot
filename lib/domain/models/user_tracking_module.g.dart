// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'user_tracking_module.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserTrackingModule _$UserTrackingModuleFromJson(Map<String, dynamic> json) =>
    _UserTrackingModule(
      trackingModuleId: (json['tracking_module_id'] as num).toInt(),
      moduleType: json['module_type'] as String,
      translatedName: json['translated_name'] as String,
      translatedDescription: json['translated_description'] as String,
      executionStatus: $enumDecode(
        _$ExecutionStatusEnumMap,
        json['execution_status'],
      ),
      userDeviceId: json['user_device_id'] as String?,
      userDeviceType: json['user_device_type'] as String?,
      acquisitionType: json['acquisition_type'] as String? ?? 'free_included',
      linkedProgramId: (json['linked_program_id'] as num?)?.toInt(),
      linkedProgramType: json['linked_program_type'] as String?,
    );

Map<String, dynamic> _$UserTrackingModuleToJson(_UserTrackingModule instance) =>
    <String, dynamic>{
      'tracking_module_id': instance.trackingModuleId,
      'module_type': instance.moduleType,
      'translated_name': instance.translatedName,
      'translated_description': instance.translatedDescription,
      'execution_status': _$ExecutionStatusEnumMap[instance.executionStatus]!,
      'user_device_id': instance.userDeviceId,
      'user_device_type': instance.userDeviceType,
      'acquisition_type': instance.acquisitionType,
      'linked_program_id': instance.linkedProgramId,
      'linked_program_type': instance.linkedProgramType,
    };

const _$ExecutionStatusEnumMap = {
  ExecutionStatus.notStarted: 'not_started',
  ExecutionStatus.active: 'active',
  ExecutionStatus.paused: 'paused',
  ExecutionStatus.finished: 'finished',
};
