import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/exercise_prescription.dart';
import 'package:vita_pilot/domain/models/activity.dart';
import 'package:vita_pilot/domain/models/tag.dart';
import 'package:vita_pilot/domain/models/supabase_tags_converter.dart';

part 'workout.freezed.dart';
part 'workout.g.dart';

@freezed
abstract class Workout with _$Workout {
  const Workout._();

  const factory Workout({
    required int id,
    required String name,
    int? workoutPlanId,
    int? fitnessProgramId,
    int? offsetDays,
    @Default([]) List<ExercisePrescription> exercises,
    @Default([]) List<Activity> activities,
    @Default([]) List<int> tagIds,
    @SupabaseTagsConverter() List<Tag>? tags,
  }) = _Workout;

  factory Workout.fromJson(Map<String, dynamic> json) =>
      _$WorkoutFromJson(json);

  DateTime? executionDate(DateTime? programStartDate) {
    if (programStartDate == null || offsetDays == null) return null;
    return programStartDate.add(Duration(days: offsetDays!));
  }
}
