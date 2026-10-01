// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'localized_media_attachment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LocalizedMediaAttachment _$LocalizedMediaAttachmentFromJson(
  Map<String, dynamic> json,
) => _LocalizedMediaAttachment(
  type: $enumDecode(_$MediaTypeEnumMap, json['type']),
  urls: Map<String, String>.from(json['urls'] as Map),
  thumbnailUrls: (json['thumbnail_urls'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
);

Map<String, dynamic> _$LocalizedMediaAttachmentToJson(
  _LocalizedMediaAttachment instance,
) => <String, dynamic>{
  'type': _$MediaTypeEnumMap[instance.type]!,
  'urls': instance.urls,
  'thumbnail_urls': instance.thumbnailUrls,
};

const _$MediaTypeEnumMap = {
  MediaType.video: 'video',
  MediaType.audio: 'audio',
  MediaType.image: 'image',
};
