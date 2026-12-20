// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'catalog_tracking_module.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CatalogTrackingModule _$CatalogTrackingModuleFromJson(
  Map<String, dynamic> json,
) => _CatalogTrackingModule(
  id: (json['id'] as num).toInt(),
  moduleType: json['module_type'] as String,
  catalogStatus: $enumDecode(_$CatalogStatusEnumMap, json['catalog_status']),
  price: (json['price'] as num).toDouble(),
  thumbnailUrl: json['thumbnail_url'] as String?,
  translatedName: json['translated_name'] as String,
  translatedDescription: json['translated_description'] as String,
);

Map<String, dynamic> _$CatalogTrackingModuleToJson(
  _CatalogTrackingModule instance,
) => <String, dynamic>{
  'id': instance.id,
  'module_type': instance.moduleType,
  'catalog_status': _$CatalogStatusEnumMap[instance.catalogStatus]!,
  'price': instance.price,
  'thumbnail_url': instance.thumbnailUrl,
  'translated_name': instance.translatedName,
  'translated_description': instance.translatedDescription,
};

const _$CatalogStatusEnumMap = {
  CatalogStatus.draft: 'draft',
  CatalogStatus.available: 'available',
  CatalogStatus.archived: 'archived',
  CatalogStatus.retired: 'retired',
};
