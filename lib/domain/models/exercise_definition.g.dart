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
      orderIndex: (json['order_index'] as num?)?.toInt(),
      media: json['localized_media'] == null
          ? null
          : LocalizedMediaAttachment.fromJson(
              json['localized_media'] as Map<String, dynamic>,
            ),
      level: json['level'] as String,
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
      'order_index': instance.orderIndex,
      'localized_media': instance.media?.toJson(),
      'level': instance.level,
      'tag_ids': instance.tagIds,
      'tags': const SupabaseTagsConverter().toJson(instance.tags),
    };
