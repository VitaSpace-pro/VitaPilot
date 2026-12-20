import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_goal.freezed.dart';
part 'user_goal.g.dart';

@freezed
abstract class UserGoal with _$UserGoal {
  const factory UserGoal({
    @JsonKey(name: 'goal_id') required int goalId,
    @JsonKey(name: 'goal_name') required String goalName,
    // Nullable: centralized `goals` table may not populate `category`.
    String? category,
    String? description,
    @JsonKey(name: 'icon_key') String? iconKey,
    // @JsonKey(name: 'source_url') @Default('') String sourceUrl,
    // @JsonKey(name: 'extraction_date') DateTime? extractionDate,
  }) = _UserGoal;

  factory UserGoal.fromJson(Map<String, dynamic> json) => _$UserGoalFromJson(json);
}
