// GENERATED CODE - DO NOT MODIFY BY HAND

// ignore_for_file: type=lint

part of 'fitness_program.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_FitnessProgram _$FitnessProgramFromJson(Map<String, dynamic> json) =>
    _FitnessProgram(
      id: (json['id'] as num).toInt(),
      price: (json['price'] as num?)?.toDouble() ?? 0.0,
      categoryId: (json['category_id'] as num).toInt(),
      name: json['name'] as String,
      level: json['level'] as String,
      catalogStatus: $enumDecode(_$CatalogStatusEnumMap, json['status']),
      executionStatus: $enumDecodeNullable(
        _$ExecutionStatusEnumMap,
        json['execution_status'],
      ),
      startDate: json['start_date'] == null
          ? null
          : DateTime.parse(json['start_date'] as String),
      finalDate: json['final_date'] == null
          ? null
          : DateTime.parse(json['final_date'] as String),
      durationInDays: (json['duration_in_days'] as num?)?.toInt(),
      mainGoal: json['main_goal'] as String,
      intermediateGoals: (json['intermediate_goals'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      media: json['media'] == null
          ? null
          : MediaAttachment.fromJson(json['media'] as Map<String, dynamic>),
      workouts:
          (json['workouts'] as List<dynamic>?)
              ?.map((e) => Workout.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      workoutPlans:
          (json['workout_plans'] as List<dynamic>?)
              ?.map((e) => WorkoutPlan.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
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
              ?.map(
                (e) => UserTrackingModule.fromJson(e as Map<String, dynamic>),
              )
              .toList() ??
          const [],
    );

Map<String, dynamic> _$FitnessProgramToJson(
  _FitnessProgram instance,
) => <String, dynamic>{
  'id': instance.id,
  'price': instance.price,
  'category_id': instance.categoryId,
  'name': instance.name,
  'level': instance.level,
  'status': _$CatalogStatusEnumMap[instance.catalogStatus]!,
  'execution_status': _$ExecutionStatusEnumMap[instance.executionStatus],
  'start_date': instance.startDate?.toIso8601String(),
  'final_date': instance.finalDate?.toIso8601String(),
  'duration_in_days': instance.durationInDays,
  'main_goal': instance.mainGoal,
  'intermediate_goals': instance.intermediateGoals,
  'media': instance.media?.toJson(),
  'workouts': instance.workouts.map((e) => e.toJson()).toList(),
  'workout_plans': instance.workoutPlans.map((e) => e.toJson()).toList(),
  'activities': instance.activities.map((e) => e.toJson()).toList(),
  'habits': instance.habits.map((e) => e.toJson()).toList(),
  'tracking_modules': instance.trackingModules.map((e) => e.toJson()).toList(),
};

const _$CatalogStatusEnumMap = {
  CatalogStatus.draft: 'draft',
  CatalogStatus.available: 'available',
  CatalogStatus.archived: 'archived',
};

const _$ExecutionStatusEnumMap = {
  ExecutionStatus.notStarted: 'not_started',
  ExecutionStatus.active: 'active',
  ExecutionStatus.paused: 'paused',
  ExecutionStatus.finished: 'finished',
};
