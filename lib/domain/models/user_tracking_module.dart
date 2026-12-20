import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:life_system/domain/models/execution_status.dart';

part 'user_tracking_module.freezed.dart';
part 'user_tracking_module.g.dart';

@freezed
abstract class UserTrackingModule with _$UserTrackingModule {
  const factory UserTrackingModule({
    @JsonKey(name: 'tracking_module_id') required int trackingModuleId,
    @JsonKey(name: 'module_type') required String moduleType,
    @JsonKey(name: 'translated_name') required String translatedName,
    @JsonKey(name: 'translated_description') required String translatedDescription,
    @JsonKey(name: 'execution_status') required ExecutionStatus executionStatus,
    @JsonKey(name: 'user_device_id') String? userDeviceId,
    @JsonKey(name: 'user_device_type') String? userDeviceType,
    @JsonKey(name: 'acquisition_type') @Default('free_included') String acquisitionType,
    @JsonKey(name: 'linked_program_id') int? linkedProgramId,
    @JsonKey(name: 'linked_program_type') String? linkedProgramType,
  }) = _UserTrackingModule;

  factory UserTrackingModule.fromJson(Map<String, dynamic> json) => _$UserTrackingModuleFromJson(json);
}
