import 'package:freezed_annotation/freezed_annotation.dart';

part 'tracking_module.freezed.dart';
part 'tracking_module.g.dart';

@Freezed(unionKey: 'module_type')
abstract class TrackingModule with _$TrackingModule {
  @FreezedUnionValue('BasicTrackingModule')
  const factory TrackingModule.basic({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @Default(true) bool isActive,
  }) = BasicTrackingModule;

  @FreezedUnionValue('AdditionalTrackingModule')
  const factory TrackingModule.additional({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @Default(false) bool isActive,
  }) = AdditionalTrackingModule;

  @FreezedUnionValue('SelfAssessment')
  const factory TrackingModule.selfAssessment({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @Default(false) bool isActive,
  }) = SelfAssessment;

  @FreezedUnionValue('SmartDeviceTrackModule')
  const factory TrackingModule.smartDevice({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @Default(false) bool isActive,
    String? deviceId,
    String? deviceType,
  }) = SmartDeviceTrackModule;

  @FreezedUnionValue('MedicalDeviceTrackModule')
  const factory TrackingModule.medicalDevice({
    required int id,
    int? improvPathId,
    int? improvProgramId,
    int? fitnessProgramId,
    required String name,
    required String description,
    @Default(false) bool isActive,
    String? deviceId,
    String? medicalMetricType,
  }) = MedicalDeviceTrackModule;

  factory TrackingModule.fromJson(Map<String, dynamic> json) => _$TrackingModuleFromJson(json);
}
