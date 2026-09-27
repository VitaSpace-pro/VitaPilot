// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'dimension.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Dimension _$DimensionFromJson(Map<String, dynamic> json) => _Dimension(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  description: json['description'] as String,
);

Map<String, dynamic> _$DimensionToJson(_Dimension instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'description': instance.description,
    };
