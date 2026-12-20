import 'package:life_system/domain/models/catalog_fitness_program.dart';
import 'package:life_system/domain/models/tag.dart';

extension FitnessProgramTagsExt on CatalogFitnessProgram {
  Set<Tag> get uniqueTags {
    final tags = <Tag>{};

    for (final workout in workouts) {
      if (workout.tags != null) {
        tags.addAll(workout.tags!);
      }
    }

    return tags;
  }
}
