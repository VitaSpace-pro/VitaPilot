import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:vita_pilot/domain/models/localized_media_attachment.dart';
import 'package:vita_pilot/domain/models/tag.dart';
import 'package:vita_pilot/domain/models/supabase_tags_converter.dart';

part 'exercise_definition.freezed.dart';
part 'exercise_definition.g.dart';

@freezed
abstract class ExerciseDefinition with _$ExerciseDefinition {
  const factory ExerciseDefinition({
    required int id,
    required String name,
    required String description,
    required String movementPattern,
    required String primaryGoal,  
    required String instructions,
    String? defaultResistanceType,
    int? orderIndex,
    @JsonKey(name: 'localized_media') LocalizedMediaAttachment? media,
        
    // Classification Lists
    required String level,
    @Default([]) List<int> tagIds,
    @SupabaseTagsConverter() List<Tag>? tags,
  }) = _ExerciseDefinition;

  factory ExerciseDefinition.fromJson(Map<String, dynamic> json) =>
      _$ExerciseDefinitionFromJson(json);
}
