// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_workout_exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserWorkoutExercise {

@JsonKey(name: 'workout_exercise_id') int get workoutExerciseId;@JsonKey(name: 'workout_id') int get workoutId;@JsonKey(name: 'exercise_id') int? get exerciseId; String get block;@JsonKey(name: 'exercise_order') int get exerciseOrder;@JsonKey(name: 'group_label') String? get groupLabel;@JsonKey(name: 'group_type', readValue: _readGroupType) String get groupType; String? get tier;@JsonKey(name: 'choice_slot_name') String? get choiceSlotName;@JsonKey(name: 'choice_options', readValue: readStringList) List<String> get choiceOptions;@JsonKey(name: 'choice_option_ids', readValue: readIntList) List<int> get choiceOptionIds;@JsonKey(name: 'choice_rule') String? get choiceRule;@JsonKey(name: 'rest_after_exercise_seconds') int? get restAfterExerciseSeconds;@JsonKey(name: 'frequency_note') String? get frequencyNote;@JsonKey(name: 'is_optional') bool get isOptional;@JsonKey(name: 'alternatives_stated') String? get alternativesStated;@JsonKey(name: 'source_notation') String get sourceNotation;@JsonKey(name: 'met_value_override') double? get metValueOverride;@JsonKey(name: 'estimated_time_seconds') int? get estimatedTimeSeconds;
/// Create a copy of UserWorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserWorkoutExerciseCopyWith<UserWorkoutExercise> get copyWith => _$UserWorkoutExerciseCopyWithImpl<UserWorkoutExercise>(this as UserWorkoutExercise, _$identity);

  /// Serializes this UserWorkoutExercise to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserWorkoutExercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserWorkoutExercise&&(identical(other.workoutExerciseId, _this.workoutExerciseId) || other.workoutExerciseId == _this.workoutExerciseId)&&(identical(other.workoutId, _this.workoutId) || other.workoutId == _this.workoutId)&&(identical(other.exerciseId, _this.exerciseId) || other.exerciseId == _this.exerciseId)&&(identical(other.block, _this.block) || other.block == _this.block)&&(identical(other.exerciseOrder, _this.exerciseOrder) || other.exerciseOrder == _this.exerciseOrder)&&(identical(other.groupLabel, _this.groupLabel) || other.groupLabel == _this.groupLabel)&&(identical(other.groupType, _this.groupType) || other.groupType == _this.groupType)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.choiceSlotName, _this.choiceSlotName) || other.choiceSlotName == _this.choiceSlotName)&&const DeepCollectionEquality().equals(other.choiceOptions, _this.choiceOptions)&&const DeepCollectionEquality().equals(other.choiceOptionIds, _this.choiceOptionIds)&&(identical(other.choiceRule, _this.choiceRule) || other.choiceRule == _this.choiceRule)&&(identical(other.restAfterExerciseSeconds, _this.restAfterExerciseSeconds) || other.restAfterExerciseSeconds == _this.restAfterExerciseSeconds)&&(identical(other.frequencyNote, _this.frequencyNote) || other.frequencyNote == _this.frequencyNote)&&(identical(other.isOptional, _this.isOptional) || other.isOptional == _this.isOptional)&&(identical(other.alternativesStated, _this.alternativesStated) || other.alternativesStated == _this.alternativesStated)&&(identical(other.sourceNotation, _this.sourceNotation) || other.sourceNotation == _this.sourceNotation)&&(identical(other.metValueOverride, _this.metValueOverride) || other.metValueOverride == _this.metValueOverride)&&(identical(other.estimatedTimeSeconds, _this.estimatedTimeSeconds) || other.estimatedTimeSeconds == _this.estimatedTimeSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserWorkoutExercise;
  return Object.hashAll([runtimeType,_this.workoutExerciseId,_this.workoutId,_this.exerciseId,_this.block,_this.exerciseOrder,_this.groupLabel,_this.groupType,_this.tier,_this.choiceSlotName,const DeepCollectionEquality().hash(_this.choiceOptions),const DeepCollectionEquality().hash(_this.choiceOptionIds),_this.choiceRule,_this.restAfterExerciseSeconds,_this.frequencyNote,_this.isOptional,_this.alternativesStated,_this.sourceNotation,_this.metValueOverride,_this.estimatedTimeSeconds]);
}

@override
String toString() {
  final _this = this as UserWorkoutExercise;
  return 'UserWorkoutExercise(workoutExerciseId: ${_this.workoutExerciseId}, workoutId: ${_this.workoutId}, exerciseId: ${_this.exerciseId}, block: ${_this.block}, exerciseOrder: ${_this.exerciseOrder}, groupLabel: ${_this.groupLabel}, groupType: ${_this.groupType}, tier: ${_this.tier}, choiceSlotName: ${_this.choiceSlotName}, choiceOptions: ${_this.choiceOptions}, choiceOptionIds: ${_this.choiceOptionIds}, choiceRule: ${_this.choiceRule}, restAfterExerciseSeconds: ${_this.restAfterExerciseSeconds}, frequencyNote: ${_this.frequencyNote}, isOptional: ${_this.isOptional}, alternativesStated: ${_this.alternativesStated}, sourceNotation: ${_this.sourceNotation}, metValueOverride: ${_this.metValueOverride}, estimatedTimeSeconds: ${_this.estimatedTimeSeconds})';
}


}

/// @nodoc
abstract mixin class $UserWorkoutExerciseCopyWith<$Res>  {
  factory $UserWorkoutExerciseCopyWith(UserWorkoutExercise value, $Res Function(UserWorkoutExercise) _then) = _$UserWorkoutExerciseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'workout_exercise_id') int workoutExerciseId,@JsonKey(name: 'workout_id') int workoutId,@JsonKey(name: 'exercise_id') int? exerciseId, String block,@JsonKey(name: 'exercise_order') int exerciseOrder,@JsonKey(name: 'group_label') String? groupLabel,@JsonKey(name: 'group_type', readValue: _readGroupType) String groupType, String? tier,@JsonKey(name: 'choice_slot_name') String? choiceSlotName,@JsonKey(name: 'choice_options', readValue: readStringList) List<String> choiceOptions,@JsonKey(name: 'choice_option_ids', readValue: readIntList) List<int> choiceOptionIds,@JsonKey(name: 'choice_rule') String? choiceRule,@JsonKey(name: 'rest_after_exercise_seconds') int? restAfterExerciseSeconds,@JsonKey(name: 'frequency_note') String? frequencyNote,@JsonKey(name: 'is_optional') bool isOptional,@JsonKey(name: 'alternatives_stated') String? alternativesStated,@JsonKey(name: 'source_notation') String sourceNotation,@JsonKey(name: 'met_value_override') double? metValueOverride,@JsonKey(name: 'estimated_time_seconds') int? estimatedTimeSeconds
});




}
/// @nodoc
class _$UserWorkoutExerciseCopyWithImpl<$Res>
    implements $UserWorkoutExerciseCopyWith<$Res> {
  _$UserWorkoutExerciseCopyWithImpl(this._self, this._then);

  final UserWorkoutExercise _self;
  final $Res Function(UserWorkoutExercise) _then;

/// Create a copy of UserWorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workoutExerciseId = null,Object? workoutId = null,Object? exerciseId = freezed,Object? block = null,Object? exerciseOrder = null,Object? groupLabel = freezed,Object? groupType = null,Object? tier = freezed,Object? choiceSlotName = freezed,Object? choiceOptions = null,Object? choiceOptionIds = null,Object? choiceRule = freezed,Object? restAfterExerciseSeconds = freezed,Object? frequencyNote = freezed,Object? isOptional = null,Object? alternativesStated = freezed,Object? sourceNotation = null,Object? metValueOverride = freezed,Object? estimatedTimeSeconds = freezed,}) {
  return _then(UserWorkoutExercise(
workoutExerciseId: null == workoutExerciseId ? _self.workoutExerciseId : workoutExerciseId // ignore: cast_nullable_to_non_nullable
as int,workoutId: null == workoutId ? _self.workoutId : workoutId // ignore: cast_nullable_to_non_nullable
as int,exerciseId: freezed == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as int?,block: null == block ? _self.block : block // ignore: cast_nullable_to_non_nullable
as String,exerciseOrder: null == exerciseOrder ? _self.exerciseOrder : exerciseOrder // ignore: cast_nullable_to_non_nullable
as int,groupLabel: freezed == groupLabel ? _self.groupLabel : groupLabel // ignore: cast_nullable_to_non_nullable
as String?,groupType: null == groupType ? _self.groupType : groupType // ignore: cast_nullable_to_non_nullable
as String,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String?,choiceSlotName: freezed == choiceSlotName ? _self.choiceSlotName : choiceSlotName // ignore: cast_nullable_to_non_nullable
as String?,choiceOptions: null == choiceOptions ? _self.choiceOptions : choiceOptions // ignore: cast_nullable_to_non_nullable
as List<String>,choiceOptionIds: null == choiceOptionIds ? _self.choiceOptionIds : choiceOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>,choiceRule: freezed == choiceRule ? _self.choiceRule : choiceRule // ignore: cast_nullable_to_non_nullable
as String?,restAfterExerciseSeconds: freezed == restAfterExerciseSeconds ? _self.restAfterExerciseSeconds : restAfterExerciseSeconds // ignore: cast_nullable_to_non_nullable
as int?,frequencyNote: freezed == frequencyNote ? _self.frequencyNote : frequencyNote // ignore: cast_nullable_to_non_nullable
as String?,isOptional: null == isOptional ? _self.isOptional : isOptional // ignore: cast_nullable_to_non_nullable
as bool,alternativesStated: freezed == alternativesStated ? _self.alternativesStated : alternativesStated // ignore: cast_nullable_to_non_nullable
as String?,sourceNotation: null == sourceNotation ? _self.sourceNotation : sourceNotation // ignore: cast_nullable_to_non_nullable
as String,metValueOverride: freezed == metValueOverride ? _self.metValueOverride : metValueOverride // ignore: cast_nullable_to_non_nullable
as double?,estimatedTimeSeconds: freezed == estimatedTimeSeconds ? _self.estimatedTimeSeconds : estimatedTimeSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserWorkoutExercise].
extension UserWorkoutExercisePatterns on UserWorkoutExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserWorkoutExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserWorkoutExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserWorkoutExercise value)  $default,){
final _that = this;
switch (_that) {
case _UserWorkoutExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserWorkoutExercise value)?  $default,){
final _that = this;
switch (_that) {
case _UserWorkoutExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'workout_exercise_id')  int workoutExerciseId, @JsonKey(name: 'workout_id')  int workoutId, @JsonKey(name: 'exercise_id')  int? exerciseId,  String block, @JsonKey(name: 'exercise_order')  int exerciseOrder, @JsonKey(name: 'group_label')  String? groupLabel, @JsonKey(name: 'group_type', readValue: _readGroupType)  String groupType,  String? tier, @JsonKey(name: 'choice_slot_name')  String? choiceSlotName, @JsonKey(name: 'choice_options', readValue: readStringList)  List<String> choiceOptions, @JsonKey(name: 'choice_option_ids', readValue: readIntList)  List<int> choiceOptionIds, @JsonKey(name: 'choice_rule')  String? choiceRule, @JsonKey(name: 'rest_after_exercise_seconds')  int? restAfterExerciseSeconds, @JsonKey(name: 'frequency_note')  String? frequencyNote, @JsonKey(name: 'is_optional')  bool isOptional, @JsonKey(name: 'alternatives_stated')  String? alternativesStated, @JsonKey(name: 'source_notation')  String sourceNotation, @JsonKey(name: 'met_value_override')  double? metValueOverride, @JsonKey(name: 'estimated_time_seconds')  int? estimatedTimeSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserWorkoutExercise() when $default != null:
return $default(_that.workoutExerciseId,_that.workoutId,_that.exerciseId,_that.block,_that.exerciseOrder,_that.groupLabel,_that.groupType,_that.tier,_that.choiceSlotName,_that.choiceOptions,_that.choiceOptionIds,_that.choiceRule,_that.restAfterExerciseSeconds,_that.frequencyNote,_that.isOptional,_that.alternativesStated,_that.sourceNotation,_that.metValueOverride,_that.estimatedTimeSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'workout_exercise_id')  int workoutExerciseId, @JsonKey(name: 'workout_id')  int workoutId, @JsonKey(name: 'exercise_id')  int? exerciseId,  String block, @JsonKey(name: 'exercise_order')  int exerciseOrder, @JsonKey(name: 'group_label')  String? groupLabel, @JsonKey(name: 'group_type', readValue: _readGroupType)  String groupType,  String? tier, @JsonKey(name: 'choice_slot_name')  String? choiceSlotName, @JsonKey(name: 'choice_options', readValue: readStringList)  List<String> choiceOptions, @JsonKey(name: 'choice_option_ids', readValue: readIntList)  List<int> choiceOptionIds, @JsonKey(name: 'choice_rule')  String? choiceRule, @JsonKey(name: 'rest_after_exercise_seconds')  int? restAfterExerciseSeconds, @JsonKey(name: 'frequency_note')  String? frequencyNote, @JsonKey(name: 'is_optional')  bool isOptional, @JsonKey(name: 'alternatives_stated')  String? alternativesStated, @JsonKey(name: 'source_notation')  String sourceNotation, @JsonKey(name: 'met_value_override')  double? metValueOverride, @JsonKey(name: 'estimated_time_seconds')  int? estimatedTimeSeconds)  $default,) {final _that = this;
switch (_that) {
case _UserWorkoutExercise():
return $default(_that.workoutExerciseId,_that.workoutId,_that.exerciseId,_that.block,_that.exerciseOrder,_that.groupLabel,_that.groupType,_that.tier,_that.choiceSlotName,_that.choiceOptions,_that.choiceOptionIds,_that.choiceRule,_that.restAfterExerciseSeconds,_that.frequencyNote,_that.isOptional,_that.alternativesStated,_that.sourceNotation,_that.metValueOverride,_that.estimatedTimeSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'workout_exercise_id')  int workoutExerciseId, @JsonKey(name: 'workout_id')  int workoutId, @JsonKey(name: 'exercise_id')  int? exerciseId,  String block, @JsonKey(name: 'exercise_order')  int exerciseOrder, @JsonKey(name: 'group_label')  String? groupLabel, @JsonKey(name: 'group_type', readValue: _readGroupType)  String groupType,  String? tier, @JsonKey(name: 'choice_slot_name')  String? choiceSlotName, @JsonKey(name: 'choice_options', readValue: readStringList)  List<String> choiceOptions, @JsonKey(name: 'choice_option_ids', readValue: readIntList)  List<int> choiceOptionIds, @JsonKey(name: 'choice_rule')  String? choiceRule, @JsonKey(name: 'rest_after_exercise_seconds')  int? restAfterExerciseSeconds, @JsonKey(name: 'frequency_note')  String? frequencyNote, @JsonKey(name: 'is_optional')  bool isOptional, @JsonKey(name: 'alternatives_stated')  String? alternativesStated, @JsonKey(name: 'source_notation')  String sourceNotation, @JsonKey(name: 'met_value_override')  double? metValueOverride, @JsonKey(name: 'estimated_time_seconds')  int? estimatedTimeSeconds)?  $default,) {final _that = this;
switch (_that) {
case _UserWorkoutExercise() when $default != null:
return $default(_that.workoutExerciseId,_that.workoutId,_that.exerciseId,_that.block,_that.exerciseOrder,_that.groupLabel,_that.groupType,_that.tier,_that.choiceSlotName,_that.choiceOptions,_that.choiceOptionIds,_that.choiceRule,_that.restAfterExerciseSeconds,_that.frequencyNote,_that.isOptional,_that.alternativesStated,_that.sourceNotation,_that.metValueOverride,_that.estimatedTimeSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserWorkoutExercise extends UserWorkoutExercise {
  const _UserWorkoutExercise({@JsonKey(name: 'workout_exercise_id') required this.workoutExerciseId, @JsonKey(name: 'workout_id') required this.workoutId, @JsonKey(name: 'exercise_id') this.exerciseId, required this.block, @JsonKey(name: 'exercise_order') required this.exerciseOrder, @JsonKey(name: 'group_label') this.groupLabel, @JsonKey(name: 'group_type', readValue: _readGroupType) this.groupType = 'straight_set', this.tier, @JsonKey(name: 'choice_slot_name') this.choiceSlotName, @JsonKey(name: 'choice_options', readValue: readStringList)  List<String> choiceOptions = const [], @JsonKey(name: 'choice_option_ids', readValue: readIntList)  List<int> choiceOptionIds = const [], @JsonKey(name: 'choice_rule') this.choiceRule, @JsonKey(name: 'rest_after_exercise_seconds') this.restAfterExerciseSeconds, @JsonKey(name: 'frequency_note') this.frequencyNote, @JsonKey(name: 'is_optional') this.isOptional = false, @JsonKey(name: 'alternatives_stated') this.alternativesStated, @JsonKey(name: 'source_notation') required this.sourceNotation, @JsonKey(name: 'met_value_override') this.metValueOverride, @JsonKey(name: 'estimated_time_seconds') this.estimatedTimeSeconds}): _choiceOptions = choiceOptions,_choiceOptionIds = choiceOptionIds,super._();
  factory _UserWorkoutExercise.fromJson(Map<String, dynamic> json) => _$UserWorkoutExerciseFromJson(json);

@override@JsonKey(name: 'workout_exercise_id') final  int workoutExerciseId;
@override@JsonKey(name: 'workout_id') final  int workoutId;
@override@JsonKey(name: 'exercise_id') final  int? exerciseId;
@override final  String block;
@override@JsonKey(name: 'exercise_order') final  int exerciseOrder;
@override@JsonKey(name: 'group_label') final  String? groupLabel;
@override@JsonKey(name: 'group_type', readValue: _readGroupType) final  String groupType;
@override final  String? tier;
@override@JsonKey(name: 'choice_slot_name') final  String? choiceSlotName;
 final  List<String> _choiceOptions;
@override@JsonKey(name: 'choice_options', readValue: readStringList) List<String> get choiceOptions {
  if (_choiceOptions is EqualUnmodifiableListView) return _choiceOptions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choiceOptions);
}

 final  List<int> _choiceOptionIds;
@override@JsonKey(name: 'choice_option_ids', readValue: readIntList) List<int> get choiceOptionIds {
  if (_choiceOptionIds is EqualUnmodifiableListView) return _choiceOptionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_choiceOptionIds);
}

@override@JsonKey(name: 'choice_rule') final  String? choiceRule;
@override@JsonKey(name: 'rest_after_exercise_seconds') final  int? restAfterExerciseSeconds;
@override@JsonKey(name: 'frequency_note') final  String? frequencyNote;
@override@JsonKey(name: 'is_optional') final  bool isOptional;
@override@JsonKey(name: 'alternatives_stated') final  String? alternativesStated;
@override@JsonKey(name: 'source_notation') final  String sourceNotation;
@override@JsonKey(name: 'met_value_override') final  double? metValueOverride;
@override@JsonKey(name: 'estimated_time_seconds') final  int? estimatedTimeSeconds;

/// Create a copy of UserWorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserWorkoutExerciseCopyWith<_UserWorkoutExercise> get copyWith => __$UserWorkoutExerciseCopyWithImpl<_UserWorkoutExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserWorkoutExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserWorkoutExercise&&(identical(other.workoutExerciseId, workoutExerciseId) || other.workoutExerciseId == workoutExerciseId)&&(identical(other.workoutId, workoutId) || other.workoutId == workoutId)&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.block, block) || other.block == block)&&(identical(other.exerciseOrder, exerciseOrder) || other.exerciseOrder == exerciseOrder)&&(identical(other.groupLabel, groupLabel) || other.groupLabel == groupLabel)&&(identical(other.groupType, groupType) || other.groupType == groupType)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.choiceSlotName, choiceSlotName) || other.choiceSlotName == choiceSlotName)&&const DeepCollectionEquality().equals(other.choiceOptions, _choiceOptions)&&const DeepCollectionEquality().equals(other.choiceOptionIds, _choiceOptionIds)&&(identical(other.choiceRule, choiceRule) || other.choiceRule == choiceRule)&&(identical(other.restAfterExerciseSeconds, restAfterExerciseSeconds) || other.restAfterExerciseSeconds == restAfterExerciseSeconds)&&(identical(other.frequencyNote, frequencyNote) || other.frequencyNote == frequencyNote)&&(identical(other.isOptional, isOptional) || other.isOptional == isOptional)&&(identical(other.alternativesStated, alternativesStated) || other.alternativesStated == alternativesStated)&&(identical(other.sourceNotation, sourceNotation) || other.sourceNotation == sourceNotation)&&(identical(other.metValueOverride, metValueOverride) || other.metValueOverride == metValueOverride)&&(identical(other.estimatedTimeSeconds, estimatedTimeSeconds) || other.estimatedTimeSeconds == estimatedTimeSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,workoutExerciseId,workoutId,exerciseId,block,exerciseOrder,groupLabel,groupType,tier,choiceSlotName,const DeepCollectionEquality().hash(_choiceOptions),const DeepCollectionEquality().hash(_choiceOptionIds),choiceRule,restAfterExerciseSeconds,frequencyNote,isOptional,alternativesStated,sourceNotation,metValueOverride,estimatedTimeSeconds]);
}

@override
String toString() {
    return 'UserWorkoutExercise(workoutExerciseId: $workoutExerciseId, workoutId: $workoutId, exerciseId: $exerciseId, block: $block, exerciseOrder: $exerciseOrder, groupLabel: $groupLabel, groupType: $groupType, tier: $tier, choiceSlotName: $choiceSlotName, choiceOptions: $choiceOptions, choiceOptionIds: $choiceOptionIds, choiceRule: $choiceRule, restAfterExerciseSeconds: $restAfterExerciseSeconds, frequencyNote: $frequencyNote, isOptional: $isOptional, alternativesStated: $alternativesStated, sourceNotation: $sourceNotation, metValueOverride: $metValueOverride, estimatedTimeSeconds: $estimatedTimeSeconds)';
}


}

/// @nodoc
abstract mixin class _$UserWorkoutExerciseCopyWith<$Res> implements $UserWorkoutExerciseCopyWith<$Res> {
  factory _$UserWorkoutExerciseCopyWith(_UserWorkoutExercise value, $Res Function(_UserWorkoutExercise) _then) = __$UserWorkoutExerciseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'workout_exercise_id') int workoutExerciseId,@JsonKey(name: 'workout_id') int workoutId,@JsonKey(name: 'exercise_id') int? exerciseId, String block,@JsonKey(name: 'exercise_order') int exerciseOrder,@JsonKey(name: 'group_label') String? groupLabel,@JsonKey(name: 'group_type', readValue: _readGroupType) String groupType, String? tier,@JsonKey(name: 'choice_slot_name') String? choiceSlotName,@JsonKey(name: 'choice_options', readValue: readStringList) List<String> choiceOptions,@JsonKey(name: 'choice_option_ids', readValue: readIntList) List<int> choiceOptionIds,@JsonKey(name: 'choice_rule') String? choiceRule,@JsonKey(name: 'rest_after_exercise_seconds') int? restAfterExerciseSeconds,@JsonKey(name: 'frequency_note') String? frequencyNote,@JsonKey(name: 'is_optional') bool isOptional,@JsonKey(name: 'alternatives_stated') String? alternativesStated,@JsonKey(name: 'source_notation') String sourceNotation,@JsonKey(name: 'met_value_override') double? metValueOverride,@JsonKey(name: 'estimated_time_seconds') int? estimatedTimeSeconds
});




}
/// @nodoc
class __$UserWorkoutExerciseCopyWithImpl<$Res>
    implements _$UserWorkoutExerciseCopyWith<$Res> {
  __$UserWorkoutExerciseCopyWithImpl(this._self, this._then);

  final _UserWorkoutExercise _self;
  final $Res Function(_UserWorkoutExercise) _then;

/// Create a copy of UserWorkoutExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workoutExerciseId = null,Object? workoutId = null,Object? exerciseId = freezed,Object? block = null,Object? exerciseOrder = null,Object? groupLabel = freezed,Object? groupType = null,Object? tier = freezed,Object? choiceSlotName = freezed,Object? choiceOptions = null,Object? choiceOptionIds = null,Object? choiceRule = freezed,Object? restAfterExerciseSeconds = freezed,Object? frequencyNote = freezed,Object? isOptional = null,Object? alternativesStated = freezed,Object? sourceNotation = null,Object? metValueOverride = freezed,Object? estimatedTimeSeconds = freezed,}) {
  return _then(_UserWorkoutExercise(
workoutExerciseId: null == workoutExerciseId ? _self.workoutExerciseId : workoutExerciseId // ignore: cast_nullable_to_non_nullable
as int,workoutId: null == workoutId ? _self.workoutId : workoutId // ignore: cast_nullable_to_non_nullable
as int,exerciseId: freezed == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as int?,block: null == block ? _self.block : block // ignore: cast_nullable_to_non_nullable
as String,exerciseOrder: null == exerciseOrder ? _self.exerciseOrder : exerciseOrder // ignore: cast_nullable_to_non_nullable
as int,groupLabel: freezed == groupLabel ? _self.groupLabel : groupLabel // ignore: cast_nullable_to_non_nullable
as String?,groupType: null == groupType ? _self.groupType : groupType // ignore: cast_nullable_to_non_nullable
as String,tier: freezed == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String?,choiceSlotName: freezed == choiceSlotName ? _self.choiceSlotName : choiceSlotName // ignore: cast_nullable_to_non_nullable
as String?,choiceOptions: null == choiceOptions ? _self._choiceOptions : choiceOptions // ignore: cast_nullable_to_non_nullable
as List<String>,choiceOptionIds: null == choiceOptionIds ? _self._choiceOptionIds : choiceOptionIds // ignore: cast_nullable_to_non_nullable
as List<int>,choiceRule: freezed == choiceRule ? _self.choiceRule : choiceRule // ignore: cast_nullable_to_non_nullable
as String?,restAfterExerciseSeconds: freezed == restAfterExerciseSeconds ? _self.restAfterExerciseSeconds : restAfterExerciseSeconds // ignore: cast_nullable_to_non_nullable
as int?,frequencyNote: freezed == frequencyNote ? _self.frequencyNote : frequencyNote // ignore: cast_nullable_to_non_nullable
as String?,isOptional: null == isOptional ? _self.isOptional : isOptional // ignore: cast_nullable_to_non_nullable
as bool,alternativesStated: freezed == alternativesStated ? _self.alternativesStated : alternativesStated // ignore: cast_nullable_to_non_nullable
as String?,sourceNotation: null == sourceNotation ? _self.sourceNotation : sourceNotation // ignore: cast_nullable_to_non_nullable
as String,metValueOverride: freezed == metValueOverride ? _self.metValueOverride : metValueOverride // ignore: cast_nullable_to_non_nullable
as double?,estimatedTimeSeconds: freezed == estimatedTimeSeconds ? _self.estimatedTimeSeconds : estimatedTimeSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
