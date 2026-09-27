// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'tracking_module.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BasicTrackingModule _$BasicTrackingModuleFromJson(Map<String, dynamic> json) =>
    BasicTrackingModule(
      id: (json['id'] as num).toInt(),
      improvPathId: (json['improv_path_id'] as num?)?.toInt(),
      improvProgramId: (json['improv_program_id'] as num?)?.toInt(),
      fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      isActive: json['is_active'] as bool? ?? true,
      $type: json['module_type'] as String?,
    );

Map<String, dynamic> _$BasicTrackingModuleToJson(
  BasicTrackingModule instance,
) => <String, dynamic>{
  'id': instance.id,
  'improv_path_id': instance.improvPathId,
  'improv_program_id': instance.improvProgramId,
  'fitness_program_id': instance.fitnessProgramId,
  'name': instance.name,
  'description': instance.description,
  'is_active': instance.isActive,
  'module_type': instance.$type,
};

AdditionalTrackingModule _$AdditionalTrackingModuleFromJson(
  Map<String, dynamic> json,
) => AdditionalTrackingModule(
  id: (json['id'] as num).toInt(),
  improvPathId: (json['improv_path_id'] as num?)?.toInt(),
  improvProgramId: (json['improv_program_id'] as num?)?.toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
  isActive: json['is_active'] as bool? ?? false,
  $type: json['module_type'] as String?,
);

Map<String, dynamic> _$AdditionalTrackingModuleToJson(
  AdditionalTrackingModule instance,
) => <String, dynamic>{
  'id': instance.id,
  'improv_path_id': instance.improvPathId,
  'improv_program_id': instance.improvProgramId,
  'fitness_program_id': instance.fitnessProgramId,
  'name': instance.name,
  'description': instance.description,
  'is_active': instance.isActive,
  'module_type': instance.$type,
};

SelfAssessment _$SelfAssessmentFromJson(Map<String, dynamic> json) =>
    SelfAssessment(
      id: (json['id'] as num).toInt(),
      improvPathId: (json['improv_path_id'] as num?)?.toInt(),
      improvProgramId: (json['improv_program_id'] as num?)?.toInt(),
      fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      isActive: json['is_active'] as bool? ?? false,
      $type: json['module_type'] as String?,
    );

Map<String, dynamic> _$SelfAssessmentToJson(SelfAssessment instance) =>
    <String, dynamic>{
      'id': instance.id,
      'improv_path_id': instance.improvPathId,
      'improv_program_id': instance.improvProgramId,
      'fitness_program_id': instance.fitnessProgramId,
      'name': instance.name,
      'description': instance.description,
      'is_active': instance.isActive,
      'module_type': instance.$type,
    };

SmartDeviceTrackModule _$SmartDeviceTrackModuleFromJson(
  Map<String, dynamic> json,
) => SmartDeviceTrackModule(
  id: (json['id'] as num).toInt(),
  improvPathId: (json['improv_path_id'] as num?)?.toInt(),
  improvProgramId: (json['improv_program_id'] as num?)?.toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
  isActive: json['is_active'] as bool? ?? false,
  deviceId: json['device_id'] as String?,
  deviceType: json['device_type'] as String?,
  $type: json['module_type'] as String?,
);

Map<String, dynamic> _$SmartDeviceTrackModuleToJson(
  SmartDeviceTrackModule instance,
) => <String, dynamic>{
  'id': instance.id,
  'improv_path_id': instance.improvPathId,
  'improv_program_id': instance.improvProgramId,
  'fitness_program_id': instance.fitnessProgramId,
  'name': instance.name,
  'description': instance.description,
  'is_active': instance.isActive,
  'device_id': instance.deviceId,
  'device_type': instance.deviceType,
  'module_type': instance.$type,
};

MedicalDeviceTrackModule _$MedicalDeviceTrackModuleFromJson(
  Map<String, dynamic> json,
) => MedicalDeviceTrackModule(
  id: (json['id'] as num).toInt(),
  improvPathId: (json['improv_path_id'] as num?)?.toInt(),
  improvProgramId: (json['improv_program_id'] as num?)?.toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
  isActive: json['is_active'] as bool? ?? false,
  deviceId: json['device_id'] as String?,
  medicalMetricType: json['medical_metric_type'] as String?,
  $type: json['module_type'] as String?,
);

Map<String, dynamic> _$MedicalDeviceTrackModuleToJson(
  MedicalDeviceTrackModule instance,
) => <String, dynamic>{
  'id': instance.id,
  'improv_path_id': instance.improvPathId,
  'improv_program_id': instance.improvProgramId,
  'fitness_program_id': instance.fitnessProgramId,
  'name': instance.name,
  'description': instance.description,
  'is_active': instance.isActive,
  'device_id': instance.deviceId,
  'medical_metric_type': instance.medicalMetricType,
  'module_type': instance.$type,
};
