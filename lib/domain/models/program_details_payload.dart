import 'package:life_system/domain/models/user_fitness_program.dart';
import 'package:life_system/domain/models/user_program_phase.dart';
import 'package:life_system/domain/models/user_training_plan.dart';
import 'package:life_system/domain/models/user_workout.dart';

/// Encapsulates full program hierarchy data required by the redesigned
/// Program & Training Plan Details screen.
class ProgramDetailsPayload {
  final UserFitnessProgram program;
  final List<UserProgramPhase> phases;
  final List<UserTrainingPlan> trainingPlans;
  final List<UserWorkout> workouts;
  final UserTrainingPlan? initialPlan;

  const ProgramDetailsPayload({
    required this.program,
    this.phases = const [],
    this.trainingPlans = const [],
    this.workouts = const [],
    this.initialPlan,
  });
}
