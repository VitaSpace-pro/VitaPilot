import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_goal_link.freezed.dart';
part 'user_goal_link.g.dart';

@freezed
abstract class UserGoalLink with _$UserGoalLink {
  const factory UserGoalLink({
    @JsonKey(name: 'goal_link_id') required int goalLinkId,
    @JsonKey(name: 'entity_type') required String entityType,
    @JsonKey(name: 'entity_id') required int entityId,
    // Migration 012: text `goal` replaced by integer FK `goal_id` -> goals.
    // required String goal,
    @JsonKey(name: 'goal_id') int? goalId,
    @JsonKey(name: 'goal_priority') required String goalPriority,
    @JsonKey(name: 'goal_as_stated') String? goalAsStated,
    required String evidence,
    // Audit fields (commented out to keep payload clean)
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
    // @JsonKey(name: 'trainer_classified_fields') @Default([]) List<String> trainerClassifiedFields,
    // @JsonKey(name: 'professional_review_notes') String? professionalReviewNotes,
    // @JsonKey(name: 'additional_notes') String? additionalNotes,
  }) = _UserGoalLink;

  factory UserGoalLink.fromJson(Map<String, dynamic> json) => _$UserGoalLinkFromJson(json);
}
