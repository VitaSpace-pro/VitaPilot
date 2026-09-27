// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'fitness_program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$FitnessProgram {

 int get id; int get categoryId; String get name; DifficultyLevel get level; ProgramStatus get status; DateTime? get initiationDate; DateTime? get finalDate; String get mainGoal; List<String> get intermediateGoals; List<Workout> get workouts; List<WorkoutPlan> get workoutPlans; List<Activity> get activities; List<TrackingModule> get trackingModules; List<Habit> get habits;
/// Create a copy of FitnessProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$FitnessProgramCopyWith<FitnessProgram> get copyWith => _$FitnessProgramCopyWithImpl<FitnessProgram>(this as FitnessProgram, _$identity);

  /// Serializes this FitnessProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as FitnessProgram;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FitnessProgram&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.initiationDate, _this.initiationDate) || other.initiationDate == _this.initiationDate)&&(identical(other.finalDate, _this.finalDate) || other.finalDate == _this.finalDate)&&(identical(other.mainGoal, _this.mainGoal) || other.mainGoal == _this.mainGoal)&&const DeepCollectionEquality().equals(other.intermediateGoals, _this.intermediateGoals)&&const DeepCollectionEquality().equals(other.workouts, _this.workouts)&&const DeepCollectionEquality().equals(other.workoutPlans, _this.workoutPlans)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.trackingModules, _this.trackingModules)&&const DeepCollectionEquality().equals(other.habits, _this.habits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as FitnessProgram;
  return Object.hash(runtimeType,_this.id,_this.categoryId,_this.name,_this.level,_this.status,_this.initiationDate,_this.finalDate,_this.mainGoal,const DeepCollectionEquality().hash(_this.intermediateGoals),const DeepCollectionEquality().hash(_this.workouts),const DeepCollectionEquality().hash(_this.workoutPlans),const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.trackingModules),const DeepCollectionEquality().hash(_this.habits));
}

@override
String toString() {
  final _this = this as FitnessProgram;
  return 'FitnessProgram(id: ${_this.id}, categoryId: ${_this.categoryId}, name: ${_this.name}, level: ${_this.level}, status: ${_this.status}, initiationDate: ${_this.initiationDate}, finalDate: ${_this.finalDate}, mainGoal: ${_this.mainGoal}, intermediateGoals: ${_this.intermediateGoals}, workouts: ${_this.workouts}, workoutPlans: ${_this.workoutPlans}, activities: ${_this.activities}, trackingModules: ${_this.trackingModules}, habits: ${_this.habits})';
}


}

/// @nodoc
abstract mixin class $FitnessProgramCopyWith<$Res>  {
  factory $FitnessProgramCopyWith(FitnessProgram value, $Res Function(FitnessProgram) _then) = _$FitnessProgramCopyWithImpl;
@useResult
$Res call({
 int id, int categoryId, String name, DifficultyLevel level, ProgramStatus status, DateTime? initiationDate, DateTime? finalDate, String mainGoal, List<String> intermediateGoals, List<Workout> workouts, List<WorkoutPlan> workoutPlans, List<Activity> activities, List<TrackingModule> trackingModules, List<Habit> habits
});




}
/// @nodoc
class _$FitnessProgramCopyWithImpl<$Res>
    implements $FitnessProgramCopyWith<$Res> {
  _$FitnessProgramCopyWithImpl(this._self, this._then);

  final FitnessProgram _self;
  final $Res Function(FitnessProgram) _then;

/// Create a copy of FitnessProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? categoryId = null,Object? name = null,Object? level = null,Object? status = null,Object? initiationDate = freezed,Object? finalDate = freezed,Object? mainGoal = null,Object? intermediateGoals = null,Object? workouts = null,Object? workoutPlans = null,Object? activities = null,Object? trackingModules = null,Object? habits = null,}) {
  return _then(FitnessProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProgramStatus,initiationDate: freezed == initiationDate ? _self.initiationDate : initiationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,mainGoal: null == mainGoal ? _self.mainGoal : mainGoal // ignore: cast_nullable_to_non_nullable
as String,intermediateGoals: null == intermediateGoals ? _self.intermediateGoals : intermediateGoals // ignore: cast_nullable_to_non_nullable
as List<String>,workouts: null == workouts ? _self.workouts : workouts // ignore: cast_nullable_to_non_nullable
as List<Workout>,workoutPlans: null == workoutPlans ? _self.workoutPlans : workoutPlans // ignore: cast_nullable_to_non_nullable
as List<WorkoutPlan>,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,trackingModules: null == trackingModules ? _self.trackingModules : trackingModules // ignore: cast_nullable_to_non_nullable
as List<TrackingModule>,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,
  ));
}

}


/// Adds pattern-matching-related methods to [FitnessProgram].
extension FitnessProgramPatterns on FitnessProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _FitnessProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FitnessProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _FitnessProgram value)  $default,){
final _that = this;
switch (_that) {
case _FitnessProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _FitnessProgram value)?  $default,){
final _that = this;
switch (_that) {
case _FitnessProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int categoryId,  String name,  DifficultyLevel level,  ProgramStatus status,  DateTime? initiationDate,  DateTime? finalDate,  String mainGoal,  List<String> intermediateGoals,  List<Workout> workouts,  List<WorkoutPlan> workoutPlans,  List<Activity> activities,  List<TrackingModule> trackingModules,  List<Habit> habits)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FitnessProgram() when $default != null:
return $default(_that.id,_that.categoryId,_that.name,_that.level,_that.status,_that.initiationDate,_that.finalDate,_that.mainGoal,_that.intermediateGoals,_that.workouts,_that.workoutPlans,_that.activities,_that.trackingModules,_that.habits);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int categoryId,  String name,  DifficultyLevel level,  ProgramStatus status,  DateTime? initiationDate,  DateTime? finalDate,  String mainGoal,  List<String> intermediateGoals,  List<Workout> workouts,  List<WorkoutPlan> workoutPlans,  List<Activity> activities,  List<TrackingModule> trackingModules,  List<Habit> habits)  $default,) {final _that = this;
switch (_that) {
case _FitnessProgram():
return $default(_that.id,_that.categoryId,_that.name,_that.level,_that.status,_that.initiationDate,_that.finalDate,_that.mainGoal,_that.intermediateGoals,_that.workouts,_that.workoutPlans,_that.activities,_that.trackingModules,_that.habits);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int categoryId,  String name,  DifficultyLevel level,  ProgramStatus status,  DateTime? initiationDate,  DateTime? finalDate,  String mainGoal,  List<String> intermediateGoals,  List<Workout> workouts,  List<WorkoutPlan> workoutPlans,  List<Activity> activities,  List<TrackingModule> trackingModules,  List<Habit> habits)?  $default,) {final _that = this;
switch (_that) {
case _FitnessProgram() when $default != null:
return $default(_that.id,_that.categoryId,_that.name,_that.level,_that.status,_that.initiationDate,_that.finalDate,_that.mainGoal,_that.intermediateGoals,_that.workouts,_that.workoutPlans,_that.activities,_that.trackingModules,_that.habits);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _FitnessProgram implements FitnessProgram {
  const _FitnessProgram({required this.id, required this.categoryId, required this.name, required this.level, required this.status, this.initiationDate, this.finalDate, required this.mainGoal, required  List<String> intermediateGoals,  List<Workout> workouts = const [],  List<WorkoutPlan> workoutPlans = const [],  List<Activity> activities = const [],  List<TrackingModule> trackingModules = const [],  List<Habit> habits = const []}): _intermediateGoals = intermediateGoals,_workouts = workouts,_workoutPlans = workoutPlans,_activities = activities,_trackingModules = trackingModules,_habits = habits;
  factory _FitnessProgram.fromJson(Map<String, dynamic> json) => _$FitnessProgramFromJson(json);

@override final  int id;
@override final  int categoryId;
@override final  String name;
@override final  DifficultyLevel level;
@override final  ProgramStatus status;
@override final  DateTime? initiationDate;
@override final  DateTime? finalDate;
@override final  String mainGoal;
 final  List<String> _intermediateGoals;
@override List<String> get intermediateGoals {
  if (_intermediateGoals is EqualUnmodifiableListView) return _intermediateGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_intermediateGoals);
}

 final  List<Workout> _workouts;
@override@JsonKey() List<Workout> get workouts {
  if (_workouts is EqualUnmodifiableListView) return _workouts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workouts);
}

 final  List<WorkoutPlan> _workoutPlans;
@override@JsonKey() List<WorkoutPlan> get workoutPlans {
  if (_workoutPlans is EqualUnmodifiableListView) return _workoutPlans;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_workoutPlans);
}

 final  List<Activity> _activities;
@override@JsonKey() List<Activity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<TrackingModule> _trackingModules;
@override@JsonKey() List<TrackingModule> get trackingModules {
  if (_trackingModules is EqualUnmodifiableListView) return _trackingModules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trackingModules);
}

 final  List<Habit> _habits;
@override@JsonKey() List<Habit> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}


/// Create a copy of FitnessProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FitnessProgramCopyWith<_FitnessProgram> get copyWith => __$FitnessProgramCopyWithImpl<_FitnessProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$FitnessProgramToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _FitnessProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.level, level) || other.level == level)&&(identical(other.status, status) || other.status == status)&&(identical(other.initiationDate, initiationDate) || other.initiationDate == initiationDate)&&(identical(other.finalDate, finalDate) || other.finalDate == finalDate)&&(identical(other.mainGoal, mainGoal) || other.mainGoal == mainGoal)&&const DeepCollectionEquality().equals(other.intermediateGoals, _intermediateGoals)&&const DeepCollectionEquality().equals(other.workouts, _workouts)&&const DeepCollectionEquality().equals(other.workoutPlans, _workoutPlans)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.trackingModules, _trackingModules)&&const DeepCollectionEquality().equals(other.habits, _habits));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,categoryId,name,level,status,initiationDate,finalDate,mainGoal,const DeepCollectionEquality().hash(_intermediateGoals),const DeepCollectionEquality().hash(_workouts),const DeepCollectionEquality().hash(_workoutPlans),const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_trackingModules),const DeepCollectionEquality().hash(_habits));
}

@override
String toString() {
    return 'FitnessProgram(id: $id, categoryId: $categoryId, name: $name, level: $level, status: $status, initiationDate: $initiationDate, finalDate: $finalDate, mainGoal: $mainGoal, intermediateGoals: $intermediateGoals, workouts: $workouts, workoutPlans: $workoutPlans, activities: $activities, trackingModules: $trackingModules, habits: $habits)';
}


}

/// @nodoc
abstract mixin class _$FitnessProgramCopyWith<$Res> implements $FitnessProgramCopyWith<$Res> {
  factory _$FitnessProgramCopyWith(_FitnessProgram value, $Res Function(_FitnessProgram) _then) = __$FitnessProgramCopyWithImpl;
@override @useResult
$Res call({
 int id, int categoryId, String name, DifficultyLevel level, ProgramStatus status, DateTime? initiationDate, DateTime? finalDate, String mainGoal, List<String> intermediateGoals, List<Workout> workouts, List<WorkoutPlan> workoutPlans, List<Activity> activities, List<TrackingModule> trackingModules, List<Habit> habits
});




}
/// @nodoc
class __$FitnessProgramCopyWithImpl<$Res>
    implements _$FitnessProgramCopyWith<$Res> {
  __$FitnessProgramCopyWithImpl(this._self, this._then);

  final _FitnessProgram _self;
  final $Res Function(_FitnessProgram) _then;

/// Create a copy of FitnessProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? categoryId = null,Object? name = null,Object? level = null,Object? status = null,Object? initiationDate = freezed,Object? finalDate = freezed,Object? mainGoal = null,Object? intermediateGoals = null,Object? workouts = null,Object? workoutPlans = null,Object? activities = null,Object? trackingModules = null,Object? habits = null,}) {
  return _then(_FitnessProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as ProgramStatus,initiationDate: freezed == initiationDate ? _self.initiationDate : initiationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,mainGoal: null == mainGoal ? _self.mainGoal : mainGoal // ignore: cast_nullable_to_non_nullable
as String,intermediateGoals: null == intermediateGoals ? _self._intermediateGoals : intermediateGoals // ignore: cast_nullable_to_non_nullable
as List<String>,workouts: null == workouts ? _self._workouts : workouts // ignore: cast_nullable_to_non_nullable
as List<Workout>,workoutPlans: null == workoutPlans ? _self._workoutPlans : workoutPlans // ignore: cast_nullable_to_non_nullable
as List<WorkoutPlan>,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,trackingModules: null == trackingModules ? _self._trackingModules : trackingModules // ignore: cast_nullable_to_non_nullable
as List<TrackingModule>,habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,
  ));
}


}

// dart format on
