import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/catalog_status.dart';
import 'package:life_system/domain/models/execution_status.dart';
import 'package:life_system/domain/models/activity.dart';
import 'package:life_system/domain/models/habit.dart';
import 'package:life_system/domain/models/user_tracking_module.dart';
import 'package:life_system/domain/models/media_attachment.dart';

part 'improv_path.freezed.dart';
part 'improv_path.g.dart';

@freezed
abstract class ImprovPath with _$ImprovPath {
  const ImprovPath._();

  const factory ImprovPath({
    required int id,
    @Default(0.0) double price,
    required int categoryId,
    required String name,
    required String level,
    @JsonKey(name: 'status') required CatalogStatus catalogStatus,
    @JsonKey(name: 'execution_status') ExecutionStatus? executionStatus,
    DateTime? initiationDate,
    DateTime? finalDate,
    required String mainGoal,
    required List<String> intermediateGoals,
    MediaAttachment? media,

    // Improvement Path specific measures
    @Default([]) List<Activity> activities,
    @Default([]) List<Habit> habits,
    @Default([]) List<UserTrackingModule> trackingModules,
  }) = _ImprovPath;

  factory ImprovPath.fromJson(Map<String, dynamic> json) => _$ImprovPathFromJson(json);

  bool get isFree => price == 0.0;
}
