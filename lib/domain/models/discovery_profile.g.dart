// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'discovery_profile.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DiscoveryProfile _$DiscoveryProfileFromJson(Map<String, dynamic> json) =>
    _DiscoveryProfile(
      goals:
          (readStringList(json, 'goals') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      modalities:
          (readStringList(json, 'modalities') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      levels:
          (readStringList(json, 'levels') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      environments:
          (readStringList(json, 'environments') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      equipment: (readNullableStringList(json, 'equipment') as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      sex: json['sex'] as String?,
      age: (json['age'] as num?)?.toInt(),
      parqYes:
          (readStringList(json, 'parq_yes') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      conditions:
          (readStringList(json, 'conditions') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      injuries:
          (readStringList(json, 'injuries') as List<dynamic>?)
              ?.map((e) => e as String)
              .toList() ??
          const [],
      pregnant: readBoolDefaultFalse(json, 'pregnant') as bool? ?? false,
      postpartum: readBoolDefaultFalse(json, 'postpartum') as bool? ?? false,
      lowImpactOnly:
          readBoolDefaultFalse(json, 'low_impact_only') as bool? ?? false,
    );

Map<String, dynamic> _$DiscoveryProfileToJson(_DiscoveryProfile instance) =>
    <String, dynamic>{
      'goals': instance.goals,
      'modalities': instance.modalities,
      'levels': instance.levels,
      'environments': instance.environments,
      'equipment': instance.equipment,
      'sex': instance.sex,
      'age': instance.age,
      'parq_yes': instance.parqYes,
      'conditions': instance.conditions,
      'injuries': instance.injuries,
      'pregnant': instance.pregnant,
      'postpartum': instance.postpartum,
      'low_impact_only': instance.lowImpactOnly,
    };
