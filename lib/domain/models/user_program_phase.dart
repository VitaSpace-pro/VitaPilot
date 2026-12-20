import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_program_phase.freezed.dart';
part 'user_program_phase.g.dart';

@freezed
abstract class UserProgramPhase with _$UserProgramPhase {
  const factory UserProgramPhase({
    @JsonKey(name: 'program_phase_id') required int programPhaseId,
    @JsonKey(name: 'fitness_program_id') required int fitnessProgramId,
    @JsonKey(name: 'training_plan_id') required int trainingPlanId,
    @JsonKey(name: 'phase_order') required int phaseOrder,
    @JsonKey(name: 'phase_name') String? phaseName,
    @JsonKey(name: 'phase_focus') String? phaseFocus,
    @JsonKey(name: 'phase_start_day_offset') @Default(0) int phaseStartDayOffset,
    @JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,
    @JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,
    @JsonKey(name: 'entry_criteria') String? entryCriteria,
    @JsonKey(name: 'exit_criteria') String? exitCriteria,
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserProgramPhase;

  factory UserProgramPhase.fromJson(Map<String, dynamic> json) => _$UserProgramPhaseFromJson(json);
}
