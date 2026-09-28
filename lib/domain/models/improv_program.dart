import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/program_status.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/habit.dart';
import 'package:vita_pilot/domain/models/tracking_module.dart';

part 'improv_program.freezed.dart';
part 'improv_program.g.dart';

@freezed
abstract class ImprovProgram with _$ImprovProgram {
  const factory ImprovProgram({
    required int id,
    required int categoryId,
    required String name,
    required String level,
    required ProgramStatus status,
    DateTime? initiationDate,
    DateTime? finalDate,
    required String mainGoal,
    required List<String> intermediateGoals,

    // Improvement Program specific measures
    @Default([]) List<Activity> activities,
    @Default([]) List<Habit> habits,
    @Default([]) List<TrackingModule> trackingModules,
  }) = _ImprovProgram;

  factory ImprovProgram.fromJson(Map<String, dynamic> json) => _$ImprovProgramFromJson(json);
}
