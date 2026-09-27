import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/workout.dart';
import 'package:vita_pilot/domain/models/activity.dart';

part 'workout_plan.freezed.dart';
part 'workout_plan.g.dart';

@freezed
abstract class WorkoutPlan with _$WorkoutPlan {
  const factory WorkoutPlan({
    required int id,
    required String name,
    int? fitnessProgramId,
    @Default([]) List<Workout> workouts,
    @Default([]) List<Activity> activities,
  }) = _WorkoutPlan;

  factory WorkoutPlan.fromJson(Map<String, dynamic> json) => _$WorkoutPlanFromJson(json);
}
