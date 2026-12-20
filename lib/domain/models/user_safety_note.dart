import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:life_system/domain/models/json_list_helpers.dart';

part 'user_safety_note.freezed.dart';
part 'user_safety_note.g.dart';

Object? _readEntityType(Map json, String key) {
  final val = json[key];
  if (val == 'program') return 'fitness_program';
  return val;
}

@freezed
abstract class UserSafetyNote with _$UserSafetyNote {
  const factory UserSafetyNote({
    @JsonKey(name: 'safety_note_id') required int safetyNoteId,
    @JsonKey(name: 'entity_type', readValue: _readEntityType) required String entityType,
    @JsonKey(name: 'entity_id') int? entityId,
    String? goal,
    @JsonKey(name: 'safety_type') required String safetyType,
    @JsonKey(name: 'applies_to_conditions', readValue: readStringList) @Default([]) List<String> appliesToConditions,
    required String severity,
    @JsonKey(name: 'recommended_action') required String recommendedAction,
    @JsonKey(name: 'display_moment') required String displayMoment,
    @JsonKey(name: 'statement_text') required String statementText,
    @JsonKey(name: 'statement_summary') required String statementSummary,
    @JsonKey(name: 'additional_notes') String? additionalNotes,
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
  }) = _UserSafetyNote;

  factory UserSafetyNote.fromJson(Map<String, dynamic> json) => _$UserSafetyNoteFromJson(json);
}
