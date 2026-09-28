import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/program_status.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/habit.dart';
import 'package:vita_pilot/domain/models/tracking_module.dart';

part 'improv_path.freezed.dart';
part 'improv_path.g.dart';

@freezed
abstract class ImprovPath with _$ImprovPath {
  const factory ImprovPath({
    required int id,
    required int categoryId,
    required String name,
    required String level,
    required ProgramStatus status,
    DateTime? initiationDate,
    DateTime? finalDate,
    required String mainGoal,
    required List<String> intermediateGoals,

    // Improvement Path specific measures
    @Default([]) List<Activity> activities,
    @Default([]) List<Habit> habits,
    @Default([]) List<TrackingModule> trackingModules,
  }) = _ImprovPath;

  factory ImprovPath.fromJson(Map<String, dynamic> json) => _$ImprovPathFromJson(json);
}
