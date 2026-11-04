import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/catalog_status.dart';
import 'package:vita_pilot/domain/models/execution_status.dart';
import 'package:vita_pilot/domain/models/workout.dart';
import 'package:vita_pilot/domain/models/workout_plan.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/user_tracking_module.dart';
import 'package:vita_pilot/domain/models/habit.dart';
import 'package:vita_pilot/domain/models/media_attachment.dart';

part 'fitness_program.freezed.dart';
part 'fitness_program.g.dart';

@freezed
abstract class FitnessProgram with _$FitnessProgram {
  const FitnessProgram._();

  const factory FitnessProgram({
    required int id,
    @Default(0.0) double price,
    required int categoryId,
    required String name,
    required String level,
    @JsonKey(name: 'status') required CatalogStatus catalogStatus,
    @JsonKey(name: 'execution_status') ExecutionStatus? executionStatus,
    DateTime? startDate,
    DateTime? finalDate,
    int? durationInDays,
    required String mainGoal,
    required List<String> intermediateGoals,
    MediaAttachment? media,
    
    // Fitness specific composition
    @Default([]) List<Workout> workouts,
    @Default([]) List<WorkoutPlan> workoutPlans,
    @Default([]) List<Activity> activities,
    @Default([]) List<Habit> habits,
    @Default([]) List<UserTrackingModule> trackingModules,    
  }) = _FitnessProgram;

  factory FitnessProgram.fromJson(Map<String, dynamic> json) => _$FitnessProgramFromJson(json);

  bool get isFree => price == 0.0;
}
