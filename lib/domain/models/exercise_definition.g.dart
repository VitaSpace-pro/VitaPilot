// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'exercise_definition.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExerciseDefinition _$ExerciseDefinitionFromJson(Map<String, dynamic> json) =>
    _ExerciseDefinition(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      description: json['description'] as String,
      movementPattern: json['movement_pattern'] as String,
      primaryGoal: json['primary_goal'] as String,
      instructions: json['instructions'] as String,
      defaultResistanceType: json['default_resistance_type'] as String?,
      media: json['media'] == null
          ? null
          : MediaAttachment.fromJson(json['media'] as Map<String, dynamic>),
      recommendedDate: json['recommended_date'] == null
          ? null
          : DateTime.parse(json['recommended_date'] as String),
      difficultyLevel: $enumDecode(
        _$DifficultyLevelEnumMap,
        json['difficulty_level'],
      ),
      tagIds:
          (json['tag_ids'] as List<dynamic>?)
              ?.map((e) => (e as num).toInt())
              .toList() ??
          const [],
      tags: const SupabaseTagsConverter().fromJson(json['tags'] as List?),
    );

Map<String, dynamic> _$ExerciseDefinitionToJson(_ExerciseDefinition instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
      'movement_pattern': instance.movementPattern,
      'primary_goal': instance.primaryGoal,
      'instructions': instance.instructions,
      'default_resistance_type': instance.defaultResistanceType,
      'media': instance.media?.toJson(),
      'recommended_date': instance.recommendedDate?.toIso8601String(),
      'difficulty_level': _$DifficultyLevelEnumMap[instance.difficultyLevel]!,
      'tag_ids': instance.tagIds,
      'tags': const SupabaseTagsConverter().toJson(instance.tags),
    };

const _$DifficultyLevelEnumMap = {
  DifficultyLevel.beginner: 'beginner',
  DifficultyLevel.intermediate: 'intermediate',
  DifficultyLevel.advanced: 'advanced',
};
