// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'workout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Workout {

 int get id; String get name; int? get workoutPlanId; int? get fitnessProgramId; int? get offsetDays; List<ExercisePrescription> get exercises; List<Activity> get activities; List<int> get tagIds;@SupabaseTagsConverter() List<Tag>? get tags;
/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WorkoutCopyWith<Workout> get copyWith => _$WorkoutCopyWithImpl<Workout>(this as Workout, _$identity);

  /// Serializes this Workout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Workout;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Workout&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.workoutPlanId, _this.workoutPlanId) || other.workoutPlanId == _this.workoutPlanId)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.offsetDays, _this.offsetDays) || other.offsetDays == _this.offsetDays)&&const DeepCollectionEquality().equals(other.exercises, _this.exercises)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Workout;
  return Object.hash(runtimeType,_this.id,_this.name,_this.workoutPlanId,_this.fitnessProgramId,_this.offsetDays,const DeepCollectionEquality().hash(_this.exercises),const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.tagIds),const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as Workout;
  return 'Workout(id: ${_this.id}, name: ${_this.name}, workoutPlanId: ${_this.workoutPlanId}, fitnessProgramId: ${_this.fitnessProgramId}, offsetDays: ${_this.offsetDays}, exercises: ${_this.exercises}, activities: ${_this.activities}, tagIds: ${_this.tagIds}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $WorkoutCopyWith<$Res>  {
  factory $WorkoutCopyWith(Workout value, $Res Function(Workout) _then) = _$WorkoutCopyWithImpl;
@useResult
$Res call({
 int id, String name, int? workoutPlanId, int? fitnessProgramId, int? offsetDays, List<ExercisePrescription> exercises, List<Activity> activities, List<int> tagIds,@SupabaseTagsConverter() List<Tag>? tags
});




}
/// @nodoc
class _$WorkoutCopyWithImpl<$Res>
    implements $WorkoutCopyWith<$Res> {
  _$WorkoutCopyWithImpl(this._self, this._then);

  final Workout _self;
  final $Res Function(Workout) _then;

/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? workoutPlanId = freezed,Object? fitnessProgramId = freezed,Object? offsetDays = freezed,Object? exercises = null,Object? activities = null,Object? tagIds = null,Object? tags = freezed,}) {
  return _then(Workout(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,workoutPlanId: freezed == workoutPlanId ? _self.workoutPlanId : workoutPlanId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,offsetDays: freezed == offsetDays ? _self.offsetDays : offsetDays // ignore: cast_nullable_to_non_nullable
as int?,exercises: null == exercises ? _self.exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<ExercisePrescription>,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<int>,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,
  ));
}

}


/// Adds pattern-matching-related methods to [Workout].
extension WorkoutPatterns on Workout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Workout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Workout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Workout value)  $default,){
final _that = this;
switch (_that) {
case _Workout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Workout value)?  $default,){
final _that = this;
switch (_that) {
case _Workout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  int? workoutPlanId,  int? fitnessProgramId,  int? offsetDays,  List<ExercisePrescription> exercises,  List<Activity> activities,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Workout() when $default != null:
return $default(_that.id,_that.name,_that.workoutPlanId,_that.fitnessProgramId,_that.offsetDays,_that.exercises,_that.activities,_that.tagIds,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  int? workoutPlanId,  int? fitnessProgramId,  int? offsetDays,  List<ExercisePrescription> exercises,  List<Activity> activities,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)  $default,) {final _that = this;
switch (_that) {
case _Workout():
return $default(_that.id,_that.name,_that.workoutPlanId,_that.fitnessProgramId,_that.offsetDays,_that.exercises,_that.activities,_that.tagIds,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  int? workoutPlanId,  int? fitnessProgramId,  int? offsetDays,  List<ExercisePrescription> exercises,  List<Activity> activities,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)?  $default,) {final _that = this;
switch (_that) {
case _Workout() when $default != null:
return $default(_that.id,_that.name,_that.workoutPlanId,_that.fitnessProgramId,_that.offsetDays,_that.exercises,_that.activities,_that.tagIds,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Workout extends Workout {
  const _Workout({required this.id, required this.name, this.workoutPlanId, this.fitnessProgramId, this.offsetDays,  List<ExercisePrescription> exercises = const [],  List<Activity> activities = const [],  List<int> tagIds = const [], @SupabaseTagsConverter()  List<Tag>? tags}): _exercises = exercises,_activities = activities,_tagIds = tagIds,_tags = tags,super._();
  factory _Workout.fromJson(Map<String, dynamic> json) => _$WorkoutFromJson(json);

@override final  int id;
@override final  String name;
@override final  int? workoutPlanId;
@override final  int? fitnessProgramId;
@override final  int? offsetDays;
 final  List<ExercisePrescription> _exercises;
@override@JsonKey() List<ExercisePrescription> get exercises {
  if (_exercises is EqualUnmodifiableListView) return _exercises;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_exercises);
}

 final  List<Activity> _activities;
@override@JsonKey() List<Activity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<int> _tagIds;
@override@JsonKey() List<int> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

 final  List<Tag>? _tags;
@override@SupabaseTagsConverter() List<Tag>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WorkoutCopyWith<_Workout> get copyWith => __$WorkoutCopyWithImpl<_Workout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WorkoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Workout&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.workoutPlanId, workoutPlanId) || other.workoutPlanId == workoutPlanId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.offsetDays, offsetDays) || other.offsetDays == offsetDays)&&const DeepCollectionEquality().equals(other.exercises, _exercises)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,workoutPlanId,fitnessProgramId,offsetDays,const DeepCollectionEquality().hash(_exercises),const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'Workout(id: $id, name: $name, workoutPlanId: $workoutPlanId, fitnessProgramId: $fitnessProgramId, offsetDays: $offsetDays, exercises: $exercises, activities: $activities, tagIds: $tagIds, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$WorkoutCopyWith<$Res> implements $WorkoutCopyWith<$Res> {
  factory _$WorkoutCopyWith(_Workout value, $Res Function(_Workout) _then) = __$WorkoutCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, int? workoutPlanId, int? fitnessProgramId, int? offsetDays, List<ExercisePrescription> exercises, List<Activity> activities, List<int> tagIds,@SupabaseTagsConverter() List<Tag>? tags
});




}
/// @nodoc
class __$WorkoutCopyWithImpl<$Res>
    implements _$WorkoutCopyWith<$Res> {
  __$WorkoutCopyWithImpl(this._self, this._then);

  final _Workout _self;
  final $Res Function(_Workout) _then;

/// Create a copy of Workout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? workoutPlanId = freezed,Object? fitnessProgramId = freezed,Object? offsetDays = freezed,Object? exercises = null,Object? activities = null,Object? tagIds = null,Object? tags = freezed,}) {
  return _then(_Workout(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,workoutPlanId: freezed == workoutPlanId ? _self.workoutPlanId : workoutPlanId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,offsetDays: freezed == offsetDays ? _self.offsetDays : offsetDays // ignore: cast_nullable_to_non_nullable
as int?,exercises: null == exercises ? _self._exercises : exercises // ignore: cast_nullable_to_non_nullable
as List<ExercisePrescription>,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<int>,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,
  ));
}


}

// dart format on
