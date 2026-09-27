import 'package:vita_pilot/domain/models/fitness_program.dart';
import 'package:vita_pilot/domain/models/tag.dart';

extension FitnessProgramTagsExt on FitnessProgram {
  Set<Tag> get uniqueTags {
    final tags = <Tag>{};

    // Aggregate tags from standalone workouts
    for (final workout in workouts) {
      if (workout.tags != null) {
        tags.addAll(workout.tags!);
      }
      for (final prescription in workout.exercises) {
        if (prescription.definition?.tags != null) {
          tags.addAll(prescription.definition!.tags!);
        }
      }
    }

    // Aggregate tags from workout plans
    for (final plan in workoutPlans) {
      for (final workout in plan.workouts) {
        if (workout.tags != null) {
          tags.addAll(workout.tags!);
        }
        for (final prescription in workout.exercises) {
          if (prescription.definition?.tags != null) {
            tags.addAll(prescription.definition!.tags!);
          }
        }
      }
    }

    return tags;
  }
}
