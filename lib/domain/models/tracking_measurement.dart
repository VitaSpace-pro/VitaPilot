import 'package:freezed_annotation/freezed_annotation.dart';

part 'tracking_measurement.freezed.dart';
part 'tracking_measurement.g.dart';

@freezed
abstract class TrackingMeasurement with _$TrackingMeasurement {
  const factory TrackingMeasurement({
    required int id,
    required int trackingModuleId, // Reference to the Tracking module
    required DateTime date,
    required double value,
    String? notes,
  }) = _TrackingMeasurement;

  factory TrackingMeasurement.fromJson(Map<String, dynamic> json) => _$TrackingMeasurementFromJson(json);
}
