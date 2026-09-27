// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'improv_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImprovProgram _$ImprovProgramFromJson(Map<String, dynamic> json) =>
    _ImprovProgram(
      id: (json['id'] as num).toInt(),
      categoryId: (json['category_id'] as num).toInt(),
      name: json['name'] as String,
      level: (json['level'] as num).toInt(),
      status: $enumDecode(_$ProgramStatusEnumMap, json['status']),
      initiationDate: json['initiation_date'] == null
          ? null
          : DateTime.parse(json['initiation_date'] as String),
      finalDate: json['final_date'] == null
          ? null
          : DateTime.parse(json['final_date'] as String),
      mainGoal: json['main_goal'] as String,
      intermediateGoals: (json['intermediate_goals'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      activities:
          (json['activities'] as List<dynamic>?)
              ?.map((e) => Activity.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      habits:
          (json['habits'] as List<dynamic>?)
              ?.map((e) => Habit.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      trackingModules:
          (json['tracking_modules'] as List<dynamic>?)
              ?.map((e) => TrackingModule.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
    );

Map<String, dynamic> _$ImprovProgramToJson(
  _ImprovProgram instance,
) => <String, dynamic>{
  'id': instance.id,
  'category_id': instance.categoryId,
  'name': instance.name,
  'level': instance.level,
  'status': _$ProgramStatusEnumMap[instance.status]!,
  'initiation_date': instance.initiationDate?.toIso8601String(),
  'final_date': instance.finalDate?.toIso8601String(),
  'main_goal': instance.mainGoal,
  'intermediate_goals': instance.intermediateGoals,
  'activities': instance.activities.map((e) => e.toJson()).toList(),
  'habits': instance.habits.map((e) => e.toJson()).toList(),
  'tracking_modules': instance.trackingModules.map((e) => e.toJson()).toList(),
};

const _$ProgramStatusEnumMap = {
  ProgramStatus.notStarted: 'not_started',
  ProgramStatus.active: 'active',
  ProgramStatus.paused: 'paused',
  ProgramStatus.finished: 'finished',
};
