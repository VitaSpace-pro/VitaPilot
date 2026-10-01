// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'activity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Activity _$ActivityFromJson(Map<String, dynamic> json) => _Activity(
  id: (json['id'] as num).toInt(),
  improvPathId: (json['improv_path_id'] as num?)?.toInt(),
  improvProgramId: (json['improv_program_id'] as num?)?.toInt(),
  fitnessProgramId: (json['fitness_program_id'] as num?)?.toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
  media: json['localized_media'] == null
      ? null
      : LocalizedMediaAttachment.fromJson(
          json['localized_media'] as Map<String, dynamic>,
        ),
  recommendedDate: json['recommended_date'] == null
      ? null
      : DateTime.parse(json['recommended_date'] as String),
);

Map<String, dynamic> _$ActivityToJson(_Activity instance) => <String, dynamic>{
  'id': instance.id,
  'improv_path_id': instance.improvPathId,
  'improv_program_id': instance.improvProgramId,
  'fitness_program_id': instance.fitnessProgramId,
  'name': instance.name,
  'description': instance.description,
  'localized_media': instance.media?.toJson(),
  'recommended_date': instance.recommendedDate?.toIso8601String(),
};
