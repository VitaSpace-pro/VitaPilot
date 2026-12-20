import 'package:life_system/domain/models/user_workout_exercise.dart';
import 'package:life_system/domain/models/user_exercise.dart';
import 'package:life_system/domain/models/user_exercise_set.dart';
import 'package:life_system/domain/models/user_workout.dart';

/// Carrier model for running real-time exercise executions adhering to
/// NSCA-CSCS (periodization, load prescription, rest ratios),
/// ACSM (cardiorespiratory & MET formulas), and
/// NASM (kinetic chain, movement patterns, cadence/tempo).
class ExerciseExecutionPayload {
  final UserWorkoutExercise workoutExercise;
  final UserExercise? exercise;
  final List<UserExerciseSet> sets;
  final UserWorkout? workout;

  const ExerciseExecutionPayload({
    required this.workoutExercise,
    this.exercise,
    this.sets = const [],
    this.workout,
  });
}
