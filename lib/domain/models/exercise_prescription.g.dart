// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'exercise_prescription.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExercisePrescription _$ExercisePrescriptionFromJson(
  Map<String, dynamic> json,
) => _ExercisePrescription(
  id: (json['id'] as num).toInt(),
  exerciseDefinitionId: (json['exercise_definition_id'] as num).toInt(),
  definition: json['definition'] == null
      ? null
      : ExerciseDefinition.fromJson(json['definition'] as Map<String, dynamic>),
  sets: (json['sets'] as num?)?.toInt(),
  repetitions: (json['repetitions'] as num?)?.toInt(),
  durationSeconds: (json['duration_seconds'] as num?)?.toInt(),
  restSeconds: (json['rest_seconds'] as num?)?.toInt(),
  distance: (json['distance'] as num?)?.toDouble(),
  load: (json['load'] as num?)?.toDouble(),
  loadUnit: json['load_unit'] as String?,
  tempo: json['tempo'] as String?,
  intensityRPE: (json['intensity_r_p_e'] as num?)?.toDouble(),
  intensityRIR: (json['intensity_r_i_r'] as num?)?.toInt(),
  cadence: (json['cadence'] as num?)?.toInt(),
  frequency: json['frequency'] as String?,
  caloriesBurned: (json['calories_burned'] as num?)?.toDouble(),
  resistanceType: json['resistance_type'] as String?,
  resistanceQuantity: (json['resistance_quantity'] as num?)?.toInt(),
  resistanceValue: (json['resistance_value'] as num?)?.toDouble(),
  resistanceUnit: json['resistance_unit'] as String?,
  resistanceSide: json['resistance_side'] as String?,
  resistanceEquipmentId: json['resistance_equipment_id'] as String?,
  resistanceConfiguration: json['resistance_configuration'] as String?,
);

Map<String, dynamic> _$ExercisePrescriptionToJson(
  _ExercisePrescription instance,
) => <String, dynamic>{
  'id': instance.id,
  'exercise_definition_id': instance.exerciseDefinitionId,
  'definition': instance.definition?.toJson(),
  'sets': instance.sets,
  'repetitions': instance.repetitions,
  'duration_seconds': instance.durationSeconds,
  'rest_seconds': instance.restSeconds,
  'distance': instance.distance,
  'load': instance.load,
  'load_unit': instance.loadUnit,
  'tempo': instance.tempo,
  'intensity_r_p_e': instance.intensityRPE,
  'intensity_r_i_r': instance.intensityRIR,
  'cadence': instance.cadence,
  'frequency': instance.frequency,
  'calories_burned': instance.caloriesBurned,
  'resistance_type': instance.resistanceType,
  'resistance_quantity': instance.resistanceQuantity,
  'resistance_value': instance.resistanceValue,
  'resistance_unit': instance.resistanceUnit,
  'resistance_side': instance.resistanceSide,
  'resistance_equipment_id': instance.resistanceEquipmentId,
  'resistance_configuration': instance.resistanceConfiguration,
};
