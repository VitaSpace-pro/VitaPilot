import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/program_status.dart';
import 'package:vita_pilot/domain/models/workout.dart';
import 'package:vita_pilot/domain/models/workout_plan.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/fitness_enums.dart';
import 'package:vita_pilot/domain/models/tracking_module.dart';
import 'package:vita_pilot/domain/models/habit.dart';

part 'fitness_program.freezed.dart';
part 'fitness_program.g.dart';

@freezed
abstract class FitnessProgram with _$FitnessProgram {
  const factory FitnessProgram({
    required int id,
    required int categoryId,
    required String name,
    required DifficultyLevel level,
    required ProgramStatus status,
    DateTime? initiationDate,
    DateTime? finalDate,
    required String mainGoal,
    required List<String> intermediateGoals,
    
    // Fitness specific composition
    @Default([]) List<Workout> workouts,
    @Default([]) List<WorkoutPlan> workoutPlans,
    @Default([]) List<Activity> activities,
    @Default([]) List<TrackingModule> trackingModules,
    @Default([]) List<Habit> habits,
  }) = _FitnessProgram;

  factory FitnessProgram.fromJson(Map<String, dynamic> json) => _$FitnessProgramFromJson(json);
}
