// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_program_habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProgramHabit {

@JsonKey(name: 'program_habit_id') int get programHabitId;@JsonKey(name: 'holistic_profile_id') int get holisticProfileId;@JsonKey(name: 'fitness_program_id') int get fitnessProgramId;@JsonKey(name: 'habit_order') int get habitOrder; String get pillar;@JsonKey(name: 'habit_title') String get habitTitle; String get priority;@JsonKey(name: 'goal_id') int? get goalId;@JsonKey(name: 'frequency_type') String get frequencyType;@JsonKey(name: 'days_per_week_target') int get daysPerWeekTarget;@JsonKey(name: 'anchor_moment') String get anchorMoment;@JsonKey(name: 'tracking_mode') String get trackingMode;@JsonKey(name: 'target_value_min') double? get targetValueMin;@JsonKey(name: 'target_value_max') double? get targetValueMax;@JsonKey(name: 'target_unit') String? get targetUnit;@JsonKey(name: 'scaling_basis') String get scalingBasis;@JsonKey(name: 'implementation_tip') String get implementationTip;@JsonKey(name: 'goal_benefit') String get goalBenefit;@JsonKey(name: 'dimension_id') int get dimensionId;@JsonKey(name: 'start_day_offset') int get startDayOffset;@JsonKey(name: 'end_day_offset') int? get endDayOffset;@JsonKey(name: 'detailed_instructions') String? get detailedInstructions;@JsonKey(name: 'training_plan_id') int? get trainingPlanId;@JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList) List<int> get checkpointDayOffsets;@JsonKey(name: 'directionality') String? get directionality;@JsonKey(name: 'level_advancement_criterion') String? get levelAdvancementCriterion;
/// Create a copy of UserProgramHabit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProgramHabitCopyWith<UserProgramHabit> get copyWith => _$UserProgramHabitCopyWithImpl<UserProgramHabit>(this as UserProgramHabit, _$identity);

  /// Serializes this UserProgramHabit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserProgramHabit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProgramHabit&&(identical(other.programHabitId, _this.programHabitId) || other.programHabitId == _this.programHabitId)&&(identical(other.holisticProfileId, _this.holisticProfileId) || other.holisticProfileId == _this.holisticProfileId)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.habitOrder, _this.habitOrder) || other.habitOrder == _this.habitOrder)&&(identical(other.pillar, _this.pillar) || other.pillar == _this.pillar)&&(identical(other.habitTitle, _this.habitTitle) || other.habitTitle == _this.habitTitle)&&(identical(other.priority, _this.priority) || other.priority == _this.priority)&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.frequencyType, _this.frequencyType) || other.frequencyType == _this.frequencyType)&&(identical(other.daysPerWeekTarget, _this.daysPerWeekTarget) || other.daysPerWeekTarget == _this.daysPerWeekTarget)&&(identical(other.anchorMoment, _this.anchorMoment) || other.anchorMoment == _this.anchorMoment)&&(identical(other.trackingMode, _this.trackingMode) || other.trackingMode == _this.trackingMode)&&(identical(other.targetValueMin, _this.targetValueMin) || other.targetValueMin == _this.targetValueMin)&&(identical(other.targetValueMax, _this.targetValueMax) || other.targetValueMax == _this.targetValueMax)&&(identical(other.targetUnit, _this.targetUnit) || other.targetUnit == _this.targetUnit)&&(identical(other.scalingBasis, _this.scalingBasis) || other.scalingBasis == _this.scalingBasis)&&(identical(other.implementationTip, _this.implementationTip) || other.implementationTip == _this.implementationTip)&&(identical(other.goalBenefit, _this.goalBenefit) || other.goalBenefit == _this.goalBenefit)&&(identical(other.dimensionId, _this.dimensionId) || other.dimensionId == _this.dimensionId)&&(identical(other.startDayOffset, _this.startDayOffset) || other.startDayOffset == _this.startDayOffset)&&(identical(other.endDayOffset, _this.endDayOffset) || other.endDayOffset == _this.endDayOffset)&&(identical(other.detailedInstructions, _this.detailedInstructions) || other.detailedInstructions == _this.detailedInstructions)&&(identical(other.trainingPlanId, _this.trainingPlanId) || other.trainingPlanId == _this.trainingPlanId)&&const DeepCollectionEquality().equals(other.checkpointDayOffsets, _this.checkpointDayOffsets)&&(identical(other.directionality, _this.directionality) || other.directionality == _this.directionality)&&(identical(other.levelAdvancementCriterion, _this.levelAdvancementCriterion) || other.levelAdvancementCriterion == _this.levelAdvancementCriterion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserProgramHabit;
  return Object.hashAll([runtimeType,_this.programHabitId,_this.holisticProfileId,_this.fitnessProgramId,_this.habitOrder,_this.pillar,_this.habitTitle,_this.priority,_this.goalId,_this.frequencyType,_this.daysPerWeekTarget,_this.anchorMoment,_this.trackingMode,_this.targetValueMin,_this.targetValueMax,_this.targetUnit,_this.scalingBasis,_this.implementationTip,_this.goalBenefit,_this.dimensionId,_this.startDayOffset,_this.endDayOffset,_this.detailedInstructions,_this.trainingPlanId,const DeepCollectionEquality().hash(_this.checkpointDayOffsets),_this.directionality,_this.levelAdvancementCriterion]);
}

@override
String toString() {
  final _this = this as UserProgramHabit;
  return 'UserProgramHabit(programHabitId: ${_this.programHabitId}, holisticProfileId: ${_this.holisticProfileId}, fitnessProgramId: ${_this.fitnessProgramId}, habitOrder: ${_this.habitOrder}, pillar: ${_this.pillar}, habitTitle: ${_this.habitTitle}, priority: ${_this.priority}, goalId: ${_this.goalId}, frequencyType: ${_this.frequencyType}, daysPerWeekTarget: ${_this.daysPerWeekTarget}, anchorMoment: ${_this.anchorMoment}, trackingMode: ${_this.trackingMode}, targetValueMin: ${_this.targetValueMin}, targetValueMax: ${_this.targetValueMax}, targetUnit: ${_this.targetUnit}, scalingBasis: ${_this.scalingBasis}, implementationTip: ${_this.implementationTip}, goalBenefit: ${_this.goalBenefit}, dimensionId: ${_this.dimensionId}, startDayOffset: ${_this.startDayOffset}, endDayOffset: ${_this.endDayOffset}, detailedInstructions: ${_this.detailedInstructions}, trainingPlanId: ${_this.trainingPlanId}, checkpointDayOffsets: ${_this.checkpointDayOffsets}, directionality: ${_this.directionality}, levelAdvancementCriterion: ${_this.levelAdvancementCriterion})';
}


}

/// @nodoc
abstract mixin class $UserProgramHabitCopyWith<$Res>  {
  factory $UserProgramHabitCopyWith(UserProgramHabit value, $Res Function(UserProgramHabit) _then) = _$UserProgramHabitCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'program_habit_id') int programHabitId,@JsonKey(name: 'holistic_profile_id') int holisticProfileId,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'habit_order') int habitOrder, String pillar,@JsonKey(name: 'habit_title') String habitTitle, String priority,@JsonKey(name: 'goal_id') int? goalId,@JsonKey(name: 'frequency_type') String frequencyType,@JsonKey(name: 'days_per_week_target') int daysPerWeekTarget,@JsonKey(name: 'anchor_moment') String anchorMoment,@JsonKey(name: 'tracking_mode') String trackingMode,@JsonKey(name: 'target_value_min') double? targetValueMin,@JsonKey(name: 'target_value_max') double? targetValueMax,@JsonKey(name: 'target_unit') String? targetUnit,@JsonKey(name: 'scaling_basis') String scalingBasis,@JsonKey(name: 'implementation_tip') String implementationTip,@JsonKey(name: 'goal_benefit') String goalBenefit,@JsonKey(name: 'dimension_id') int dimensionId,@JsonKey(name: 'start_day_offset') int startDayOffset,@JsonKey(name: 'end_day_offset') int? endDayOffset,@JsonKey(name: 'detailed_instructions') String? detailedInstructions,@JsonKey(name: 'training_plan_id') int? trainingPlanId,@JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList) List<int> checkpointDayOffsets,@JsonKey(name: 'directionality') String? directionality,@JsonKey(name: 'level_advancement_criterion') String? levelAdvancementCriterion
});




}
/// @nodoc
class _$UserProgramHabitCopyWithImpl<$Res>
    implements $UserProgramHabitCopyWith<$Res> {
  _$UserProgramHabitCopyWithImpl(this._self, this._then);

  final UserProgramHabit _self;
  final $Res Function(UserProgramHabit) _then;

/// Create a copy of UserProgramHabit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? programHabitId = null,Object? holisticProfileId = null,Object? fitnessProgramId = null,Object? habitOrder = null,Object? pillar = null,Object? habitTitle = null,Object? priority = null,Object? goalId = freezed,Object? frequencyType = null,Object? daysPerWeekTarget = null,Object? anchorMoment = null,Object? trackingMode = null,Object? targetValueMin = freezed,Object? targetValueMax = freezed,Object? targetUnit = freezed,Object? scalingBasis = null,Object? implementationTip = null,Object? goalBenefit = null,Object? dimensionId = null,Object? startDayOffset = null,Object? endDayOffset = freezed,Object? detailedInstructions = freezed,Object? trainingPlanId = freezed,Object? checkpointDayOffsets = null,Object? directionality = freezed,Object? levelAdvancementCriterion = freezed,}) {
  return _then(UserProgramHabit(
programHabitId: null == programHabitId ? _self.programHabitId : programHabitId // ignore: cast_nullable_to_non_nullable
as int,holisticProfileId: null == holisticProfileId ? _self.holisticProfileId : holisticProfileId // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,habitOrder: null == habitOrder ? _self.habitOrder : habitOrder // ignore: cast_nullable_to_non_nullable
as int,pillar: null == pillar ? _self.pillar : pillar // ignore: cast_nullable_to_non_nullable
as String,habitTitle: null == habitTitle ? _self.habitTitle : habitTitle // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as int?,frequencyType: null == frequencyType ? _self.frequencyType : frequencyType // ignore: cast_nullable_to_non_nullable
as String,daysPerWeekTarget: null == daysPerWeekTarget ? _self.daysPerWeekTarget : daysPerWeekTarget // ignore: cast_nullable_to_non_nullable
as int,anchorMoment: null == anchorMoment ? _self.anchorMoment : anchorMoment // ignore: cast_nullable_to_non_nullable
as String,trackingMode: null == trackingMode ? _self.trackingMode : trackingMode // ignore: cast_nullable_to_non_nullable
as String,targetValueMin: freezed == targetValueMin ? _self.targetValueMin : targetValueMin // ignore: cast_nullable_to_non_nullable
as double?,targetValueMax: freezed == targetValueMax ? _self.targetValueMax : targetValueMax // ignore: cast_nullable_to_non_nullable
as double?,targetUnit: freezed == targetUnit ? _self.targetUnit : targetUnit // ignore: cast_nullable_to_non_nullable
as String?,scalingBasis: null == scalingBasis ? _self.scalingBasis : scalingBasis // ignore: cast_nullable_to_non_nullable
as String,implementationTip: null == implementationTip ? _self.implementationTip : implementationTip // ignore: cast_nullable_to_non_nullable
as String,goalBenefit: null == goalBenefit ? _self.goalBenefit : goalBenefit // ignore: cast_nullable_to_non_nullable
as String,dimensionId: null == dimensionId ? _self.dimensionId : dimensionId // ignore: cast_nullable_to_non_nullable
as int,startDayOffset: null == startDayOffset ? _self.startDayOffset : startDayOffset // ignore: cast_nullable_to_non_nullable
as int,endDayOffset: freezed == endDayOffset ? _self.endDayOffset : endDayOffset // ignore: cast_nullable_to_non_nullable
as int?,detailedInstructions: freezed == detailedInstructions ? _self.detailedInstructions : detailedInstructions // ignore: cast_nullable_to_non_nullable
as String?,trainingPlanId: freezed == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int?,checkpointDayOffsets: null == checkpointDayOffsets ? _self.checkpointDayOffsets : checkpointDayOffsets // ignore: cast_nullable_to_non_nullable
as List<int>,directionality: freezed == directionality ? _self.directionality : directionality // ignore: cast_nullable_to_non_nullable
as String?,levelAdvancementCriterion: freezed == levelAdvancementCriterion ? _self.levelAdvancementCriterion : levelAdvancementCriterion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProgramHabit].
extension UserProgramHabitPatterns on UserProgramHabit {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProgramHabit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProgramHabit() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProgramHabit value)  $default,){
final _that = this;
switch (_that) {
case _UserProgramHabit():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProgramHabit value)?  $default,){
final _that = this;
switch (_that) {
case _UserProgramHabit() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'program_habit_id')  int programHabitId, @JsonKey(name: 'holistic_profile_id')  int holisticProfileId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'habit_order')  int habitOrder,  String pillar, @JsonKey(name: 'habit_title')  String habitTitle,  String priority, @JsonKey(name: 'goal_id')  int? goalId, @JsonKey(name: 'frequency_type')  String frequencyType, @JsonKey(name: 'days_per_week_target')  int daysPerWeekTarget, @JsonKey(name: 'anchor_moment')  String anchorMoment, @JsonKey(name: 'tracking_mode')  String trackingMode, @JsonKey(name: 'target_value_min')  double? targetValueMin, @JsonKey(name: 'target_value_max')  double? targetValueMax, @JsonKey(name: 'target_unit')  String? targetUnit, @JsonKey(name: 'scaling_basis')  String scalingBasis, @JsonKey(name: 'implementation_tip')  String implementationTip, @JsonKey(name: 'goal_benefit')  String goalBenefit, @JsonKey(name: 'dimension_id')  int dimensionId, @JsonKey(name: 'start_day_offset')  int startDayOffset, @JsonKey(name: 'end_day_offset')  int? endDayOffset, @JsonKey(name: 'detailed_instructions')  String? detailedInstructions, @JsonKey(name: 'training_plan_id')  int? trainingPlanId, @JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList)  List<int> checkpointDayOffsets, @JsonKey(name: 'directionality')  String? directionality, @JsonKey(name: 'level_advancement_criterion')  String? levelAdvancementCriterion)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProgramHabit() when $default != null:
return $default(_that.programHabitId,_that.holisticProfileId,_that.fitnessProgramId,_that.habitOrder,_that.pillar,_that.habitTitle,_that.priority,_that.goalId,_that.frequencyType,_that.daysPerWeekTarget,_that.anchorMoment,_that.trackingMode,_that.targetValueMin,_that.targetValueMax,_that.targetUnit,_that.scalingBasis,_that.implementationTip,_that.goalBenefit,_that.dimensionId,_that.startDayOffset,_that.endDayOffset,_that.detailedInstructions,_that.trainingPlanId,_that.checkpointDayOffsets,_that.directionality,_that.levelAdvancementCriterion);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'program_habit_id')  int programHabitId, @JsonKey(name: 'holistic_profile_id')  int holisticProfileId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'habit_order')  int habitOrder,  String pillar, @JsonKey(name: 'habit_title')  String habitTitle,  String priority, @JsonKey(name: 'goal_id')  int? goalId, @JsonKey(name: 'frequency_type')  String frequencyType, @JsonKey(name: 'days_per_week_target')  int daysPerWeekTarget, @JsonKey(name: 'anchor_moment')  String anchorMoment, @JsonKey(name: 'tracking_mode')  String trackingMode, @JsonKey(name: 'target_value_min')  double? targetValueMin, @JsonKey(name: 'target_value_max')  double? targetValueMax, @JsonKey(name: 'target_unit')  String? targetUnit, @JsonKey(name: 'scaling_basis')  String scalingBasis, @JsonKey(name: 'implementation_tip')  String implementationTip, @JsonKey(name: 'goal_benefit')  String goalBenefit, @JsonKey(name: 'dimension_id')  int dimensionId, @JsonKey(name: 'start_day_offset')  int startDayOffset, @JsonKey(name: 'end_day_offset')  int? endDayOffset, @JsonKey(name: 'detailed_instructions')  String? detailedInstructions, @JsonKey(name: 'training_plan_id')  int? trainingPlanId, @JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList)  List<int> checkpointDayOffsets, @JsonKey(name: 'directionality')  String? directionality, @JsonKey(name: 'level_advancement_criterion')  String? levelAdvancementCriterion)  $default,) {final _that = this;
switch (_that) {
case _UserProgramHabit():
return $default(_that.programHabitId,_that.holisticProfileId,_that.fitnessProgramId,_that.habitOrder,_that.pillar,_that.habitTitle,_that.priority,_that.goalId,_that.frequencyType,_that.daysPerWeekTarget,_that.anchorMoment,_that.trackingMode,_that.targetValueMin,_that.targetValueMax,_that.targetUnit,_that.scalingBasis,_that.implementationTip,_that.goalBenefit,_that.dimensionId,_that.startDayOffset,_that.endDayOffset,_that.detailedInstructions,_that.trainingPlanId,_that.checkpointDayOffsets,_that.directionality,_that.levelAdvancementCriterion);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'program_habit_id')  int programHabitId, @JsonKey(name: 'holistic_profile_id')  int holisticProfileId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'habit_order')  int habitOrder,  String pillar, @JsonKey(name: 'habit_title')  String habitTitle,  String priority, @JsonKey(name: 'goal_id')  int? goalId, @JsonKey(name: 'frequency_type')  String frequencyType, @JsonKey(name: 'days_per_week_target')  int daysPerWeekTarget, @JsonKey(name: 'anchor_moment')  String anchorMoment, @JsonKey(name: 'tracking_mode')  String trackingMode, @JsonKey(name: 'target_value_min')  double? targetValueMin, @JsonKey(name: 'target_value_max')  double? targetValueMax, @JsonKey(name: 'target_unit')  String? targetUnit, @JsonKey(name: 'scaling_basis')  String scalingBasis, @JsonKey(name: 'implementation_tip')  String implementationTip, @JsonKey(name: 'goal_benefit')  String goalBenefit, @JsonKey(name: 'dimension_id')  int dimensionId, @JsonKey(name: 'start_day_offset')  int startDayOffset, @JsonKey(name: 'end_day_offset')  int? endDayOffset, @JsonKey(name: 'detailed_instructions')  String? detailedInstructions, @JsonKey(name: 'training_plan_id')  int? trainingPlanId, @JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList)  List<int> checkpointDayOffsets, @JsonKey(name: 'directionality')  String? directionality, @JsonKey(name: 'level_advancement_criterion')  String? levelAdvancementCriterion)?  $default,) {final _that = this;
switch (_that) {
case _UserProgramHabit() when $default != null:
return $default(_that.programHabitId,_that.holisticProfileId,_that.fitnessProgramId,_that.habitOrder,_that.pillar,_that.habitTitle,_that.priority,_that.goalId,_that.frequencyType,_that.daysPerWeekTarget,_that.anchorMoment,_that.trackingMode,_that.targetValueMin,_that.targetValueMax,_that.targetUnit,_that.scalingBasis,_that.implementationTip,_that.goalBenefit,_that.dimensionId,_that.startDayOffset,_that.endDayOffset,_that.detailedInstructions,_that.trainingPlanId,_that.checkpointDayOffsets,_that.directionality,_that.levelAdvancementCriterion);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProgramHabit implements UserProgramHabit {
  const _UserProgramHabit({@JsonKey(name: 'program_habit_id') required this.programHabitId, @JsonKey(name: 'holistic_profile_id') required this.holisticProfileId, @JsonKey(name: 'fitness_program_id') required this.fitnessProgramId, @JsonKey(name: 'habit_order') required this.habitOrder, required this.pillar, @JsonKey(name: 'habit_title') required this.habitTitle, required this.priority, @JsonKey(name: 'goal_id') this.goalId, @JsonKey(name: 'frequency_type') required this.frequencyType, @JsonKey(name: 'days_per_week_target') required this.daysPerWeekTarget, @JsonKey(name: 'anchor_moment') required this.anchorMoment, @JsonKey(name: 'tracking_mode') required this.trackingMode, @JsonKey(name: 'target_value_min') this.targetValueMin, @JsonKey(name: 'target_value_max') this.targetValueMax, @JsonKey(name: 'target_unit') this.targetUnit, @JsonKey(name: 'scaling_basis') required this.scalingBasis, @JsonKey(name: 'implementation_tip') required this.implementationTip, @JsonKey(name: 'goal_benefit') required this.goalBenefit, @JsonKey(name: 'dimension_id') this.dimensionId = 2, @JsonKey(name: 'start_day_offset') this.startDayOffset = 0, @JsonKey(name: 'end_day_offset') this.endDayOffset, @JsonKey(name: 'detailed_instructions') this.detailedInstructions, @JsonKey(name: 'training_plan_id') this.trainingPlanId, @JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList)  List<int> checkpointDayOffsets = const [], @JsonKey(name: 'directionality') this.directionality, @JsonKey(name: 'level_advancement_criterion') this.levelAdvancementCriterion}): _checkpointDayOffsets = checkpointDayOffsets;
  factory _UserProgramHabit.fromJson(Map<String, dynamic> json) => _$UserProgramHabitFromJson(json);

@override@JsonKey(name: 'program_habit_id') final  int programHabitId;
@override@JsonKey(name: 'holistic_profile_id') final  int holisticProfileId;
@override@JsonKey(name: 'fitness_program_id') final  int fitnessProgramId;
@override@JsonKey(name: 'habit_order') final  int habitOrder;
@override final  String pillar;
@override@JsonKey(name: 'habit_title') final  String habitTitle;
@override final  String priority;
@override@JsonKey(name: 'goal_id') final  int? goalId;
@override@JsonKey(name: 'frequency_type') final  String frequencyType;
@override@JsonKey(name: 'days_per_week_target') final  int daysPerWeekTarget;
@override@JsonKey(name: 'anchor_moment') final  String anchorMoment;
@override@JsonKey(name: 'tracking_mode') final  String trackingMode;
@override@JsonKey(name: 'target_value_min') final  double? targetValueMin;
@override@JsonKey(name: 'target_value_max') final  double? targetValueMax;
@override@JsonKey(name: 'target_unit') final  String? targetUnit;
@override@JsonKey(name: 'scaling_basis') final  String scalingBasis;
@override@JsonKey(name: 'implementation_tip') final  String implementationTip;
@override@JsonKey(name: 'goal_benefit') final  String goalBenefit;
@override@JsonKey(name: 'dimension_id') final  int dimensionId;
@override@JsonKey(name: 'start_day_offset') final  int startDayOffset;
@override@JsonKey(name: 'end_day_offset') final  int? endDayOffset;
@override@JsonKey(name: 'detailed_instructions') final  String? detailedInstructions;
@override@JsonKey(name: 'training_plan_id') final  int? trainingPlanId;
 final  List<int> _checkpointDayOffsets;
@override@JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList) List<int> get checkpointDayOffsets {
  if (_checkpointDayOffsets is EqualUnmodifiableListView) return _checkpointDayOffsets;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_checkpointDayOffsets);
}

@override@JsonKey(name: 'directionality') final  String? directionality;
@override@JsonKey(name: 'level_advancement_criterion') final  String? levelAdvancementCriterion;

/// Create a copy of UserProgramHabit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProgramHabitCopyWith<_UserProgramHabit> get copyWith => __$UserProgramHabitCopyWithImpl<_UserProgramHabit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProgramHabitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProgramHabit&&(identical(other.programHabitId, programHabitId) || other.programHabitId == programHabitId)&&(identical(other.holisticProfileId, holisticProfileId) || other.holisticProfileId == holisticProfileId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.habitOrder, habitOrder) || other.habitOrder == habitOrder)&&(identical(other.pillar, pillar) || other.pillar == pillar)&&(identical(other.habitTitle, habitTitle) || other.habitTitle == habitTitle)&&(identical(other.priority, priority) || other.priority == priority)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.frequencyType, frequencyType) || other.frequencyType == frequencyType)&&(identical(other.daysPerWeekTarget, daysPerWeekTarget) || other.daysPerWeekTarget == daysPerWeekTarget)&&(identical(other.anchorMoment, anchorMoment) || other.anchorMoment == anchorMoment)&&(identical(other.trackingMode, trackingMode) || other.trackingMode == trackingMode)&&(identical(other.targetValueMin, targetValueMin) || other.targetValueMin == targetValueMin)&&(identical(other.targetValueMax, targetValueMax) || other.targetValueMax == targetValueMax)&&(identical(other.targetUnit, targetUnit) || other.targetUnit == targetUnit)&&(identical(other.scalingBasis, scalingBasis) || other.scalingBasis == scalingBasis)&&(identical(other.implementationTip, implementationTip) || other.implementationTip == implementationTip)&&(identical(other.goalBenefit, goalBenefit) || other.goalBenefit == goalBenefit)&&(identical(other.dimensionId, dimensionId) || other.dimensionId == dimensionId)&&(identical(other.startDayOffset, startDayOffset) || other.startDayOffset == startDayOffset)&&(identical(other.endDayOffset, endDayOffset) || other.endDayOffset == endDayOffset)&&(identical(other.detailedInstructions, detailedInstructions) || other.detailedInstructions == detailedInstructions)&&(identical(other.trainingPlanId, trainingPlanId) || other.trainingPlanId == trainingPlanId)&&const DeepCollectionEquality().equals(other.checkpointDayOffsets, _checkpointDayOffsets)&&(identical(other.directionality, directionality) || other.directionality == directionality)&&(identical(other.levelAdvancementCriterion, levelAdvancementCriterion) || other.levelAdvancementCriterion == levelAdvancementCriterion));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,programHabitId,holisticProfileId,fitnessProgramId,habitOrder,pillar,habitTitle,priority,goalId,frequencyType,daysPerWeekTarget,anchorMoment,trackingMode,targetValueMin,targetValueMax,targetUnit,scalingBasis,implementationTip,goalBenefit,dimensionId,startDayOffset,endDayOffset,detailedInstructions,trainingPlanId,const DeepCollectionEquality().hash(_checkpointDayOffsets),directionality,levelAdvancementCriterion]);
}

@override
String toString() {
    return 'UserProgramHabit(programHabitId: $programHabitId, holisticProfileId: $holisticProfileId, fitnessProgramId: $fitnessProgramId, habitOrder: $habitOrder, pillar: $pillar, habitTitle: $habitTitle, priority: $priority, goalId: $goalId, frequencyType: $frequencyType, daysPerWeekTarget: $daysPerWeekTarget, anchorMoment: $anchorMoment, trackingMode: $trackingMode, targetValueMin: $targetValueMin, targetValueMax: $targetValueMax, targetUnit: $targetUnit, scalingBasis: $scalingBasis, implementationTip: $implementationTip, goalBenefit: $goalBenefit, dimensionId: $dimensionId, startDayOffset: $startDayOffset, endDayOffset: $endDayOffset, detailedInstructions: $detailedInstructions, trainingPlanId: $trainingPlanId, checkpointDayOffsets: $checkpointDayOffsets, directionality: $directionality, levelAdvancementCriterion: $levelAdvancementCriterion)';
}


}

/// @nodoc
abstract mixin class _$UserProgramHabitCopyWith<$Res> implements $UserProgramHabitCopyWith<$Res> {
  factory _$UserProgramHabitCopyWith(_UserProgramHabit value, $Res Function(_UserProgramHabit) _then) = __$UserProgramHabitCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'program_habit_id') int programHabitId,@JsonKey(name: 'holistic_profile_id') int holisticProfileId,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'habit_order') int habitOrder, String pillar,@JsonKey(name: 'habit_title') String habitTitle, String priority,@JsonKey(name: 'goal_id') int? goalId,@JsonKey(name: 'frequency_type') String frequencyType,@JsonKey(name: 'days_per_week_target') int daysPerWeekTarget,@JsonKey(name: 'anchor_moment') String anchorMoment,@JsonKey(name: 'tracking_mode') String trackingMode,@JsonKey(name: 'target_value_min') double? targetValueMin,@JsonKey(name: 'target_value_max') double? targetValueMax,@JsonKey(name: 'target_unit') String? targetUnit,@JsonKey(name: 'scaling_basis') String scalingBasis,@JsonKey(name: 'implementation_tip') String implementationTip,@JsonKey(name: 'goal_benefit') String goalBenefit,@JsonKey(name: 'dimension_id') int dimensionId,@JsonKey(name: 'start_day_offset') int startDayOffset,@JsonKey(name: 'end_day_offset') int? endDayOffset,@JsonKey(name: 'detailed_instructions') String? detailedInstructions,@JsonKey(name: 'training_plan_id') int? trainingPlanId,@JsonKey(name: 'checkpoint_day_offsets', readValue: readNonNegativeIntList) List<int> checkpointDayOffsets,@JsonKey(name: 'directionality') String? directionality,@JsonKey(name: 'level_advancement_criterion') String? levelAdvancementCriterion
});




}
/// @nodoc
class __$UserProgramHabitCopyWithImpl<$Res>
    implements _$UserProgramHabitCopyWith<$Res> {
  __$UserProgramHabitCopyWithImpl(this._self, this._then);

  final _UserProgramHabit _self;
  final $Res Function(_UserProgramHabit) _then;

/// Create a copy of UserProgramHabit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programHabitId = null,Object? holisticProfileId = null,Object? fitnessProgramId = null,Object? habitOrder = null,Object? pillar = null,Object? habitTitle = null,Object? priority = null,Object? goalId = freezed,Object? frequencyType = null,Object? daysPerWeekTarget = null,Object? anchorMoment = null,Object? trackingMode = null,Object? targetValueMin = freezed,Object? targetValueMax = freezed,Object? targetUnit = freezed,Object? scalingBasis = null,Object? implementationTip = null,Object? goalBenefit = null,Object? dimensionId = null,Object? startDayOffset = null,Object? endDayOffset = freezed,Object? detailedInstructions = freezed,Object? trainingPlanId = freezed,Object? checkpointDayOffsets = null,Object? directionality = freezed,Object? levelAdvancementCriterion = freezed,}) {
  return _then(_UserProgramHabit(
programHabitId: null == programHabitId ? _self.programHabitId : programHabitId // ignore: cast_nullable_to_non_nullable
as int,holisticProfileId: null == holisticProfileId ? _self.holisticProfileId : holisticProfileId // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,habitOrder: null == habitOrder ? _self.habitOrder : habitOrder // ignore: cast_nullable_to_non_nullable
as int,pillar: null == pillar ? _self.pillar : pillar // ignore: cast_nullable_to_non_nullable
as String,habitTitle: null == habitTitle ? _self.habitTitle : habitTitle // ignore: cast_nullable_to_non_nullable
as String,priority: null == priority ? _self.priority : priority // ignore: cast_nullable_to_non_nullable
as String,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as int?,frequencyType: null == frequencyType ? _self.frequencyType : frequencyType // ignore: cast_nullable_to_non_nullable
as String,daysPerWeekTarget: null == daysPerWeekTarget ? _self.daysPerWeekTarget : daysPerWeekTarget // ignore: cast_nullable_to_non_nullable
as int,anchorMoment: null == anchorMoment ? _self.anchorMoment : anchorMoment // ignore: cast_nullable_to_non_nullable
as String,trackingMode: null == trackingMode ? _self.trackingMode : trackingMode // ignore: cast_nullable_to_non_nullable
as String,targetValueMin: freezed == targetValueMin ? _self.targetValueMin : targetValueMin // ignore: cast_nullable_to_non_nullable
as double?,targetValueMax: freezed == targetValueMax ? _self.targetValueMax : targetValueMax // ignore: cast_nullable_to_non_nullable
as double?,targetUnit: freezed == targetUnit ? _self.targetUnit : targetUnit // ignore: cast_nullable_to_non_nullable
as String?,scalingBasis: null == scalingBasis ? _self.scalingBasis : scalingBasis // ignore: cast_nullable_to_non_nullable
as String,implementationTip: null == implementationTip ? _self.implementationTip : implementationTip // ignore: cast_nullable_to_non_nullable
as String,goalBenefit: null == goalBenefit ? _self.goalBenefit : goalBenefit // ignore: cast_nullable_to_non_nullable
as String,dimensionId: null == dimensionId ? _self.dimensionId : dimensionId // ignore: cast_nullable_to_non_nullable
as int,startDayOffset: null == startDayOffset ? _self.startDayOffset : startDayOffset // ignore: cast_nullable_to_non_nullable
as int,endDayOffset: freezed == endDayOffset ? _self.endDayOffset : endDayOffset // ignore: cast_nullable_to_non_nullable
as int?,detailedInstructions: freezed == detailedInstructions ? _self.detailedInstructions : detailedInstructions // ignore: cast_nullable_to_non_nullable
as String?,trainingPlanId: freezed == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int?,checkpointDayOffsets: null == checkpointDayOffsets ? _self._checkpointDayOffsets : checkpointDayOffsets // ignore: cast_nullable_to_non_nullable
as List<int>,directionality: freezed == directionality ? _self.directionality : directionality // ignore: cast_nullable_to_non_nullable
as String?,levelAdvancementCriterion: freezed == levelAdvancementCriterion ? _self.levelAdvancementCriterion : levelAdvancementCriterion // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
