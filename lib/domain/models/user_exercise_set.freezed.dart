// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_exercise_set.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserExerciseSet {

@JsonKey(name: 'exercise_set_id') int get exerciseSetId;@JsonKey(name: 'workout_exercise_id') int get workoutExerciseId;@JsonKey(name: 'week_number') int? get weekNumber; int? get stage;@JsonKey(name: 'set_order') int get setOrder;@JsonKey(name: 'set_mode') String? get setMode;@JsonKey(name: 'set_type') String get setType;@JsonKey(name: 'reps_min') int? get repsMin;@JsonKey(name: 'reps_max') int? get repsMax;@JsonKey(name: 'is_amrap') bool get isAmrap;@JsonKey(name: 'amrap_rep_cap') int? get amrapRepCap;@JsonKey(name: 'intensity_type') String? get intensityType;@JsonKey(name: 'intensity_value') double? get intensityValue;@JsonKey(name: 'load_value') double? get loadValue;@JsonKey(name: 'load_unit') String? get loadUnit;@JsonKey(name: 'duration_seconds') int? get durationSeconds;@JsonKey(name: 'distance_value') double? get distanceValue;@JsonKey(name: 'distance_unit') String? get distanceUnit; String? get cadence;@JsonKey(name: 'rest_seconds') int? get restSeconds;
/// Create a copy of UserExerciseSet
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserExerciseSetCopyWith<UserExerciseSet> get copyWith => _$UserExerciseSetCopyWithImpl<UserExerciseSet>(this as UserExerciseSet, _$identity);

  /// Serializes this UserExerciseSet to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserExerciseSet;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserExerciseSet&&(identical(other.exerciseSetId, _this.exerciseSetId) || other.exerciseSetId == _this.exerciseSetId)&&(identical(other.workoutExerciseId, _this.workoutExerciseId) || other.workoutExerciseId == _this.workoutExerciseId)&&(identical(other.weekNumber, _this.weekNumber) || other.weekNumber == _this.weekNumber)&&(identical(other.stage, _this.stage) || other.stage == _this.stage)&&(identical(other.setOrder, _this.setOrder) || other.setOrder == _this.setOrder)&&(identical(other.setMode, _this.setMode) || other.setMode == _this.setMode)&&(identical(other.setType, _this.setType) || other.setType == _this.setType)&&(identical(other.repsMin, _this.repsMin) || other.repsMin == _this.repsMin)&&(identical(other.repsMax, _this.repsMax) || other.repsMax == _this.repsMax)&&(identical(other.isAmrap, _this.isAmrap) || other.isAmrap == _this.isAmrap)&&(identical(other.amrapRepCap, _this.amrapRepCap) || other.amrapRepCap == _this.amrapRepCap)&&(identical(other.intensityType, _this.intensityType) || other.intensityType == _this.intensityType)&&(identical(other.intensityValue, _this.intensityValue) || other.intensityValue == _this.intensityValue)&&(identical(other.loadValue, _this.loadValue) || other.loadValue == _this.loadValue)&&(identical(other.loadUnit, _this.loadUnit) || other.loadUnit == _this.loadUnit)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.distanceValue, _this.distanceValue) || other.distanceValue == _this.distanceValue)&&(identical(other.distanceUnit, _this.distanceUnit) || other.distanceUnit == _this.distanceUnit)&&(identical(other.cadence, _this.cadence) || other.cadence == _this.cadence)&&(identical(other.restSeconds, _this.restSeconds) || other.restSeconds == _this.restSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserExerciseSet;
  return Object.hashAll([runtimeType,_this.exerciseSetId,_this.workoutExerciseId,_this.weekNumber,_this.stage,_this.setOrder,_this.setMode,_this.setType,_this.repsMin,_this.repsMax,_this.isAmrap,_this.amrapRepCap,_this.intensityType,_this.intensityValue,_this.loadValue,_this.loadUnit,_this.durationSeconds,_this.distanceValue,_this.distanceUnit,_this.cadence,_this.restSeconds]);
}

@override
String toString() {
  final _this = this as UserExerciseSet;
  return 'UserExerciseSet(exerciseSetId: ${_this.exerciseSetId}, workoutExerciseId: ${_this.workoutExerciseId}, weekNumber: ${_this.weekNumber}, stage: ${_this.stage}, setOrder: ${_this.setOrder}, setMode: ${_this.setMode}, setType: ${_this.setType}, repsMin: ${_this.repsMin}, repsMax: ${_this.repsMax}, isAmrap: ${_this.isAmrap}, amrapRepCap: ${_this.amrapRepCap}, intensityType: ${_this.intensityType}, intensityValue: ${_this.intensityValue}, loadValue: ${_this.loadValue}, loadUnit: ${_this.loadUnit}, durationSeconds: ${_this.durationSeconds}, distanceValue: ${_this.distanceValue}, distanceUnit: ${_this.distanceUnit}, cadence: ${_this.cadence}, restSeconds: ${_this.restSeconds})';
}


}

/// @nodoc
abstract mixin class $UserExerciseSetCopyWith<$Res>  {
  factory $UserExerciseSetCopyWith(UserExerciseSet value, $Res Function(UserExerciseSet) _then) = _$UserExerciseSetCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'exercise_set_id') int exerciseSetId,@JsonKey(name: 'workout_exercise_id') int workoutExerciseId,@JsonKey(name: 'week_number') int? weekNumber, int? stage,@JsonKey(name: 'set_order') int setOrder,@JsonKey(name: 'set_mode') String? setMode,@JsonKey(name: 'set_type') String setType,@JsonKey(name: 'reps_min') int? repsMin,@JsonKey(name: 'reps_max') int? repsMax,@JsonKey(name: 'is_amrap') bool isAmrap,@JsonKey(name: 'amrap_rep_cap') int? amrapRepCap,@JsonKey(name: 'intensity_type') String? intensityType,@JsonKey(name: 'intensity_value') double? intensityValue,@JsonKey(name: 'load_value') double? loadValue,@JsonKey(name: 'load_unit') String? loadUnit,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'distance_value') double? distanceValue,@JsonKey(name: 'distance_unit') String? distanceUnit, String? cadence,@JsonKey(name: 'rest_seconds') int? restSeconds
});




}
/// @nodoc
class _$UserExerciseSetCopyWithImpl<$Res>
    implements $UserExerciseSetCopyWith<$Res> {
  _$UserExerciseSetCopyWithImpl(this._self, this._then);

  final UserExerciseSet _self;
  final $Res Function(UserExerciseSet) _then;

/// Create a copy of UserExerciseSet
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exerciseSetId = null,Object? workoutExerciseId = null,Object? weekNumber = freezed,Object? stage = freezed,Object? setOrder = null,Object? setMode = freezed,Object? setType = null,Object? repsMin = freezed,Object? repsMax = freezed,Object? isAmrap = null,Object? amrapRepCap = freezed,Object? intensityType = freezed,Object? intensityValue = freezed,Object? loadValue = freezed,Object? loadUnit = freezed,Object? durationSeconds = freezed,Object? distanceValue = freezed,Object? distanceUnit = freezed,Object? cadence = freezed,Object? restSeconds = freezed,}) {
  return _then(UserExerciseSet(
exerciseSetId: null == exerciseSetId ? _self.exerciseSetId : exerciseSetId // ignore: cast_nullable_to_non_nullable
as int,workoutExerciseId: null == workoutExerciseId ? _self.workoutExerciseId : workoutExerciseId // ignore: cast_nullable_to_non_nullable
as int,weekNumber: freezed == weekNumber ? _self.weekNumber : weekNumber // ignore: cast_nullable_to_non_nullable
as int?,stage: freezed == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as int?,setOrder: null == setOrder ? _self.setOrder : setOrder // ignore: cast_nullable_to_non_nullable
as int,setMode: freezed == setMode ? _self.setMode : setMode // ignore: cast_nullable_to_non_nullable
as String?,setType: null == setType ? _self.setType : setType // ignore: cast_nullable_to_non_nullable
as String,repsMin: freezed == repsMin ? _self.repsMin : repsMin // ignore: cast_nullable_to_non_nullable
as int?,repsMax: freezed == repsMax ? _self.repsMax : repsMax // ignore: cast_nullable_to_non_nullable
as int?,isAmrap: null == isAmrap ? _self.isAmrap : isAmrap // ignore: cast_nullable_to_non_nullable
as bool,amrapRepCap: freezed == amrapRepCap ? _self.amrapRepCap : amrapRepCap // ignore: cast_nullable_to_non_nullable
as int?,intensityType: freezed == intensityType ? _self.intensityType : intensityType // ignore: cast_nullable_to_non_nullable
as String?,intensityValue: freezed == intensityValue ? _self.intensityValue : intensityValue // ignore: cast_nullable_to_non_nullable
as double?,loadValue: freezed == loadValue ? _self.loadValue : loadValue // ignore: cast_nullable_to_non_nullable
as double?,loadUnit: freezed == loadUnit ? _self.loadUnit : loadUnit // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,distanceValue: freezed == distanceValue ? _self.distanceValue : distanceValue // ignore: cast_nullable_to_non_nullable
as double?,distanceUnit: freezed == distanceUnit ? _self.distanceUnit : distanceUnit // ignore: cast_nullable_to_non_nullable
as String?,cadence: freezed == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String?,restSeconds: freezed == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserExerciseSet].
extension UserExerciseSetPatterns on UserExerciseSet {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserExerciseSet value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserExerciseSet() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserExerciseSet value)  $default,){
final _that = this;
switch (_that) {
case _UserExerciseSet():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserExerciseSet value)?  $default,){
final _that = this;
switch (_that) {
case _UserExerciseSet() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'exercise_set_id')  int exerciseSetId, @JsonKey(name: 'workout_exercise_id')  int workoutExerciseId, @JsonKey(name: 'week_number')  int? weekNumber,  int? stage, @JsonKey(name: 'set_order')  int setOrder, @JsonKey(name: 'set_mode')  String? setMode, @JsonKey(name: 'set_type')  String setType, @JsonKey(name: 'reps_min')  int? repsMin, @JsonKey(name: 'reps_max')  int? repsMax, @JsonKey(name: 'is_amrap')  bool isAmrap, @JsonKey(name: 'amrap_rep_cap')  int? amrapRepCap, @JsonKey(name: 'intensity_type')  String? intensityType, @JsonKey(name: 'intensity_value')  double? intensityValue, @JsonKey(name: 'load_value')  double? loadValue, @JsonKey(name: 'load_unit')  String? loadUnit, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'distance_value')  double? distanceValue, @JsonKey(name: 'distance_unit')  String? distanceUnit,  String? cadence, @JsonKey(name: 'rest_seconds')  int? restSeconds)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserExerciseSet() when $default != null:
return $default(_that.exerciseSetId,_that.workoutExerciseId,_that.weekNumber,_that.stage,_that.setOrder,_that.setMode,_that.setType,_that.repsMin,_that.repsMax,_that.isAmrap,_that.amrapRepCap,_that.intensityType,_that.intensityValue,_that.loadValue,_that.loadUnit,_that.durationSeconds,_that.distanceValue,_that.distanceUnit,_that.cadence,_that.restSeconds);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'exercise_set_id')  int exerciseSetId, @JsonKey(name: 'workout_exercise_id')  int workoutExerciseId, @JsonKey(name: 'week_number')  int? weekNumber,  int? stage, @JsonKey(name: 'set_order')  int setOrder, @JsonKey(name: 'set_mode')  String? setMode, @JsonKey(name: 'set_type')  String setType, @JsonKey(name: 'reps_min')  int? repsMin, @JsonKey(name: 'reps_max')  int? repsMax, @JsonKey(name: 'is_amrap')  bool isAmrap, @JsonKey(name: 'amrap_rep_cap')  int? amrapRepCap, @JsonKey(name: 'intensity_type')  String? intensityType, @JsonKey(name: 'intensity_value')  double? intensityValue, @JsonKey(name: 'load_value')  double? loadValue, @JsonKey(name: 'load_unit')  String? loadUnit, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'distance_value')  double? distanceValue, @JsonKey(name: 'distance_unit')  String? distanceUnit,  String? cadence, @JsonKey(name: 'rest_seconds')  int? restSeconds)  $default,) {final _that = this;
switch (_that) {
case _UserExerciseSet():
return $default(_that.exerciseSetId,_that.workoutExerciseId,_that.weekNumber,_that.stage,_that.setOrder,_that.setMode,_that.setType,_that.repsMin,_that.repsMax,_that.isAmrap,_that.amrapRepCap,_that.intensityType,_that.intensityValue,_that.loadValue,_that.loadUnit,_that.durationSeconds,_that.distanceValue,_that.distanceUnit,_that.cadence,_that.restSeconds);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'exercise_set_id')  int exerciseSetId, @JsonKey(name: 'workout_exercise_id')  int workoutExerciseId, @JsonKey(name: 'week_number')  int? weekNumber,  int? stage, @JsonKey(name: 'set_order')  int setOrder, @JsonKey(name: 'set_mode')  String? setMode, @JsonKey(name: 'set_type')  String setType, @JsonKey(name: 'reps_min')  int? repsMin, @JsonKey(name: 'reps_max')  int? repsMax, @JsonKey(name: 'is_amrap')  bool isAmrap, @JsonKey(name: 'amrap_rep_cap')  int? amrapRepCap, @JsonKey(name: 'intensity_type')  String? intensityType, @JsonKey(name: 'intensity_value')  double? intensityValue, @JsonKey(name: 'load_value')  double? loadValue, @JsonKey(name: 'load_unit')  String? loadUnit, @JsonKey(name: 'duration_seconds')  int? durationSeconds, @JsonKey(name: 'distance_value')  double? distanceValue, @JsonKey(name: 'distance_unit')  String? distanceUnit,  String? cadence, @JsonKey(name: 'rest_seconds')  int? restSeconds)?  $default,) {final _that = this;
switch (_that) {
case _UserExerciseSet() when $default != null:
return $default(_that.exerciseSetId,_that.workoutExerciseId,_that.weekNumber,_that.stage,_that.setOrder,_that.setMode,_that.setType,_that.repsMin,_that.repsMax,_that.isAmrap,_that.amrapRepCap,_that.intensityType,_that.intensityValue,_that.loadValue,_that.loadUnit,_that.durationSeconds,_that.distanceValue,_that.distanceUnit,_that.cadence,_that.restSeconds);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserExerciseSet extends UserExerciseSet {
  const _UserExerciseSet({@JsonKey(name: 'exercise_set_id') required this.exerciseSetId, @JsonKey(name: 'workout_exercise_id') required this.workoutExerciseId, @JsonKey(name: 'week_number') this.weekNumber, this.stage, @JsonKey(name: 'set_order') required this.setOrder, @JsonKey(name: 'set_mode') this.setMode, @JsonKey(name: 'set_type') required this.setType, @JsonKey(name: 'reps_min') this.repsMin, @JsonKey(name: 'reps_max') this.repsMax, @JsonKey(name: 'is_amrap') this.isAmrap = false, @JsonKey(name: 'amrap_rep_cap') this.amrapRepCap, @JsonKey(name: 'intensity_type') this.intensityType, @JsonKey(name: 'intensity_value') this.intensityValue, @JsonKey(name: 'load_value') this.loadValue, @JsonKey(name: 'load_unit') this.loadUnit, @JsonKey(name: 'duration_seconds') this.durationSeconds, @JsonKey(name: 'distance_value') this.distanceValue, @JsonKey(name: 'distance_unit') this.distanceUnit, this.cadence, @JsonKey(name: 'rest_seconds') this.restSeconds}): super._();
  factory _UserExerciseSet.fromJson(Map<String, dynamic> json) => _$UserExerciseSetFromJson(json);

@override@JsonKey(name: 'exercise_set_id') final  int exerciseSetId;
@override@JsonKey(name: 'workout_exercise_id') final  int workoutExerciseId;
@override@JsonKey(name: 'week_number') final  int? weekNumber;
@override final  int? stage;
@override@JsonKey(name: 'set_order') final  int setOrder;
@override@JsonKey(name: 'set_mode') final  String? setMode;
@override@JsonKey(name: 'set_type') final  String setType;
@override@JsonKey(name: 'reps_min') final  int? repsMin;
@override@JsonKey(name: 'reps_max') final  int? repsMax;
@override@JsonKey(name: 'is_amrap') final  bool isAmrap;
@override@JsonKey(name: 'amrap_rep_cap') final  int? amrapRepCap;
@override@JsonKey(name: 'intensity_type') final  String? intensityType;
@override@JsonKey(name: 'intensity_value') final  double? intensityValue;
@override@JsonKey(name: 'load_value') final  double? loadValue;
@override@JsonKey(name: 'load_unit') final  String? loadUnit;
@override@JsonKey(name: 'duration_seconds') final  int? durationSeconds;
@override@JsonKey(name: 'distance_value') final  double? distanceValue;
@override@JsonKey(name: 'distance_unit') final  String? distanceUnit;
@override final  String? cadence;
@override@JsonKey(name: 'rest_seconds') final  int? restSeconds;

/// Create a copy of UserExerciseSet
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserExerciseSetCopyWith<_UserExerciseSet> get copyWith => __$UserExerciseSetCopyWithImpl<_UserExerciseSet>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserExerciseSetToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserExerciseSet&&(identical(other.exerciseSetId, exerciseSetId) || other.exerciseSetId == exerciseSetId)&&(identical(other.workoutExerciseId, workoutExerciseId) || other.workoutExerciseId == workoutExerciseId)&&(identical(other.weekNumber, weekNumber) || other.weekNumber == weekNumber)&&(identical(other.stage, stage) || other.stage == stage)&&(identical(other.setOrder, setOrder) || other.setOrder == setOrder)&&(identical(other.setMode, setMode) || other.setMode == setMode)&&(identical(other.setType, setType) || other.setType == setType)&&(identical(other.repsMin, repsMin) || other.repsMin == repsMin)&&(identical(other.repsMax, repsMax) || other.repsMax == repsMax)&&(identical(other.isAmrap, isAmrap) || other.isAmrap == isAmrap)&&(identical(other.amrapRepCap, amrapRepCap) || other.amrapRepCap == amrapRepCap)&&(identical(other.intensityType, intensityType) || other.intensityType == intensityType)&&(identical(other.intensityValue, intensityValue) || other.intensityValue == intensityValue)&&(identical(other.loadValue, loadValue) || other.loadValue == loadValue)&&(identical(other.loadUnit, loadUnit) || other.loadUnit == loadUnit)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.distanceValue, distanceValue) || other.distanceValue == distanceValue)&&(identical(other.distanceUnit, distanceUnit) || other.distanceUnit == distanceUnit)&&(identical(other.cadence, cadence) || other.cadence == cadence)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,exerciseSetId,workoutExerciseId,weekNumber,stage,setOrder,setMode,setType,repsMin,repsMax,isAmrap,amrapRepCap,intensityType,intensityValue,loadValue,loadUnit,durationSeconds,distanceValue,distanceUnit,cadence,restSeconds]);
}

@override
String toString() {
    return 'UserExerciseSet(exerciseSetId: $exerciseSetId, workoutExerciseId: $workoutExerciseId, weekNumber: $weekNumber, stage: $stage, setOrder: $setOrder, setMode: $setMode, setType: $setType, repsMin: $repsMin, repsMax: $repsMax, isAmrap: $isAmrap, amrapRepCap: $amrapRepCap, intensityType: $intensityType, intensityValue: $intensityValue, loadValue: $loadValue, loadUnit: $loadUnit, durationSeconds: $durationSeconds, distanceValue: $distanceValue, distanceUnit: $distanceUnit, cadence: $cadence, restSeconds: $restSeconds)';
}


}

/// @nodoc
abstract mixin class _$UserExerciseSetCopyWith<$Res> implements $UserExerciseSetCopyWith<$Res> {
  factory _$UserExerciseSetCopyWith(_UserExerciseSet value, $Res Function(_UserExerciseSet) _then) = __$UserExerciseSetCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'exercise_set_id') int exerciseSetId,@JsonKey(name: 'workout_exercise_id') int workoutExerciseId,@JsonKey(name: 'week_number') int? weekNumber, int? stage,@JsonKey(name: 'set_order') int setOrder,@JsonKey(name: 'set_mode') String? setMode,@JsonKey(name: 'set_type') String setType,@JsonKey(name: 'reps_min') int? repsMin,@JsonKey(name: 'reps_max') int? repsMax,@JsonKey(name: 'is_amrap') bool isAmrap,@JsonKey(name: 'amrap_rep_cap') int? amrapRepCap,@JsonKey(name: 'intensity_type') String? intensityType,@JsonKey(name: 'intensity_value') double? intensityValue,@JsonKey(name: 'load_value') double? loadValue,@JsonKey(name: 'load_unit') String? loadUnit,@JsonKey(name: 'duration_seconds') int? durationSeconds,@JsonKey(name: 'distance_value') double? distanceValue,@JsonKey(name: 'distance_unit') String? distanceUnit, String? cadence,@JsonKey(name: 'rest_seconds') int? restSeconds
});




}
/// @nodoc
class __$UserExerciseSetCopyWithImpl<$Res>
    implements _$UserExerciseSetCopyWith<$Res> {
  __$UserExerciseSetCopyWithImpl(this._self, this._then);

  final _UserExerciseSet _self;
  final $Res Function(_UserExerciseSet) _then;

/// Create a copy of UserExerciseSet
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exerciseSetId = null,Object? workoutExerciseId = null,Object? weekNumber = freezed,Object? stage = freezed,Object? setOrder = null,Object? setMode = freezed,Object? setType = null,Object? repsMin = freezed,Object? repsMax = freezed,Object? isAmrap = null,Object? amrapRepCap = freezed,Object? intensityType = freezed,Object? intensityValue = freezed,Object? loadValue = freezed,Object? loadUnit = freezed,Object? durationSeconds = freezed,Object? distanceValue = freezed,Object? distanceUnit = freezed,Object? cadence = freezed,Object? restSeconds = freezed,}) {
  return _then(_UserExerciseSet(
exerciseSetId: null == exerciseSetId ? _self.exerciseSetId : exerciseSetId // ignore: cast_nullable_to_non_nullable
as int,workoutExerciseId: null == workoutExerciseId ? _self.workoutExerciseId : workoutExerciseId // ignore: cast_nullable_to_non_nullable
as int,weekNumber: freezed == weekNumber ? _self.weekNumber : weekNumber // ignore: cast_nullable_to_non_nullable
as int?,stage: freezed == stage ? _self.stage : stage // ignore: cast_nullable_to_non_nullable
as int?,setOrder: null == setOrder ? _self.setOrder : setOrder // ignore: cast_nullable_to_non_nullable
as int,setMode: freezed == setMode ? _self.setMode : setMode // ignore: cast_nullable_to_non_nullable
as String?,setType: null == setType ? _self.setType : setType // ignore: cast_nullable_to_non_nullable
as String,repsMin: freezed == repsMin ? _self.repsMin : repsMin // ignore: cast_nullable_to_non_nullable
as int?,repsMax: freezed == repsMax ? _self.repsMax : repsMax // ignore: cast_nullable_to_non_nullable
as int?,isAmrap: null == isAmrap ? _self.isAmrap : isAmrap // ignore: cast_nullable_to_non_nullable
as bool,amrapRepCap: freezed == amrapRepCap ? _self.amrapRepCap : amrapRepCap // ignore: cast_nullable_to_non_nullable
as int?,intensityType: freezed == intensityType ? _self.intensityType : intensityType // ignore: cast_nullable_to_non_nullable
as String?,intensityValue: freezed == intensityValue ? _self.intensityValue : intensityValue // ignore: cast_nullable_to_non_nullable
as double?,loadValue: freezed == loadValue ? _self.loadValue : loadValue // ignore: cast_nullable_to_non_nullable
as double?,loadUnit: freezed == loadUnit ? _self.loadUnit : loadUnit // ignore: cast_nullable_to_non_nullable
as String?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,distanceValue: freezed == distanceValue ? _self.distanceValue : distanceValue // ignore: cast_nullable_to_non_nullable
as double?,distanceUnit: freezed == distanceUnit ? _self.distanceUnit : distanceUnit // ignore: cast_nullable_to_non_nullable
as String?,cadence: freezed == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as String?,restSeconds: freezed == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
