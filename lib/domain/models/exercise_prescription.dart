import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:vita_pilot/domain/models/exercise_definition.dart';

part 'exercise_prescription.freezed.dart';
part 'exercise_prescription.g.dart';

@freezed
abstract class ExercisePrescription with _$ExercisePrescription {
  const factory ExercisePrescription({
    required int id,
    required int exerciseDefinitionId, // Reference to the base exercise
    ExerciseDefinition? definition, // Hydrated object for UI (Name, Desc, etc)
    int? sets,
    int? repetitions,
    int? durationSeconds,
    int? restSeconds,
    double? distance,
    double? load,
    String? loadUnit,
    String? tempo,
    double? intensityRPE,
    int? intensityRIR,
    int? cadence,
    String? frequency,
    double? caloriesBurned,
    
    // Resistance Specifications
    String? resistanceType, // String for flexibility
    int? resistanceQuantity,
    double? resistanceValue,
    String? resistanceUnit,
    String? resistanceSide, // "LEFT", "RIGHT", "BOTH"
    String? resistanceEquipmentId,
    String? resistanceConfiguration,
  }) = _ExercisePrescription;

  factory ExercisePrescription.fromJson(Map<String, dynamic> json) => _$ExercisePrescriptionFromJson(json);
}
