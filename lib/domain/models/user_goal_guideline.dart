import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_goal_guideline.freezed.dart';
part 'user_goal_guideline.g.dart';

@freezed
abstract class UserGoalGuideline with _$UserGoalGuideline {
  const factory UserGoalGuideline({
    @JsonKey(name: 'guideline_id') required int guidelineId,
    required String goal,
    @JsonKey(name: 'difficulty_level') required String difficultyLevel,
    required String category,
    required String parameter,
    @JsonKey(name: 'value_min') double? valueMin,
    @JsonKey(name: 'value_max') double? valueMax,
    String? unit,
    String? condition,
    @JsonKey(name: 'guideline_text') required String guidelineText,
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserGoalGuideline;

  factory UserGoalGuideline.fromJson(Map<String, dynamic> json) => _$UserGoalGuidelineFromJson(json);
}
