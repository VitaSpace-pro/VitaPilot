import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/catalog_status.dart';
import 'package:life_system/domain/models/execution_status.dart';
import 'package:life_system/domain/models/activity.dart';
import 'package:life_system/domain/models/habit.dart';
import 'package:life_system/domain/models/user_tracking_module.dart';
import 'package:life_system/domain/models/media_attachment.dart';

part 'improv_program.freezed.dart';
part 'improv_program.g.dart';

@freezed
abstract class ImprovProgram with _$ImprovProgram {
  const ImprovProgram._();

  const factory ImprovProgram({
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

    // Improvement Program specific measures
    @Default([]) List<Activity> activities,
    @Default([]) List<Habit> habits,
    @Default([]) List<UserTrackingModule> trackingModules,
  }) = _ImprovProgram;

  factory ImprovProgram.fromJson(Map<String, dynamic> json) => _$ImprovProgramFromJson(json);

  bool get isFree => price == 0.0;
}
