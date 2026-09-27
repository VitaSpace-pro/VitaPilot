// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'tracking_measurement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TrackingMeasurement _$TrackingMeasurementFromJson(Map<String, dynamic> json) =>
    _TrackingMeasurement(
      id: (json['id'] as num).toInt(),
      trackingModuleId: (json['tracking_module_id'] as num).toInt(),
      date: DateTime.parse(json['date'] as String),
      value: (json['value'] as num).toDouble(),
      notes: json['notes'] as String?,
    );

Map<String, dynamic> _$TrackingMeasurementToJson(
  _TrackingMeasurement instance,
) => <String, dynamic>{
  'id': instance.id,
  'tracking_module_id': instance.trackingModuleId,
  'date': instance.date.toIso8601String(),
  'value': instance.value,
  'notes': instance.notes,
};
