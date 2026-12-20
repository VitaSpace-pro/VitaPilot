// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_goal.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGoal {

@JsonKey(name: 'goal_id') int get goalId;@JsonKey(name: 'goal_name') String get goalName; String? get category; String? get description;@JsonKey(name: 'icon_key') String? get iconKey;
/// Create a copy of UserGoal
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGoalCopyWith<UserGoal> get copyWith => _$UserGoalCopyWithImpl<UserGoal>(this as UserGoal, _$identity);

  /// Serializes this UserGoal to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserGoal;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGoal&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.goalName, _this.goalName) || other.goalName == _this.goalName)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.iconKey, _this.iconKey) || other.iconKey == _this.iconKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserGoal;
  return Object.hash(runtimeType,_this.goalId,_this.goalName,_this.category,_this.description,_this.iconKey);
}

@override
String toString() {
  final _this = this as UserGoal;
  return 'UserGoal(goalId: ${_this.goalId}, goalName: ${_this.goalName}, category: ${_this.category}, description: ${_this.description}, iconKey: ${_this.iconKey})';
}


}

/// @nodoc
abstract mixin class $UserGoalCopyWith<$Res>  {
  factory $UserGoalCopyWith(UserGoal value, $Res Function(UserGoal) _then) = _$UserGoalCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'goal_id') int goalId,@JsonKey(name: 'goal_name') String goalName, String? category, String? description,@JsonKey(name: 'icon_key') String? iconKey
});




}
/// @nodoc
class _$UserGoalCopyWithImpl<$Res>
    implements $UserGoalCopyWith<$Res> {
  _$UserGoalCopyWithImpl(this._self, this._then);

  final UserGoal _self;
  final $Res Function(UserGoal) _then;

/// Create a copy of UserGoal
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goalId = null,Object? goalName = null,Object? category = freezed,Object? description = freezed,Object? iconKey = freezed,}) {
  return _then(UserGoal(
goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as int,goalName: null == goalName ? _self.goalName : goalName // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserGoal].
extension UserGoalPatterns on UserGoal {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGoal value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGoal() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGoal value)  $default,){
final _that = this;
switch (_that) {
case _UserGoal():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGoal value)?  $default,){
final _that = this;
switch (_that) {
case _UserGoal() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'goal_id')  int goalId, @JsonKey(name: 'goal_name')  String goalName,  String? category,  String? description, @JsonKey(name: 'icon_key')  String? iconKey)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserGoal() when $default != null:
return $default(_that.goalId,_that.goalName,_that.category,_that.description,_that.iconKey);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'goal_id')  int goalId, @JsonKey(name: 'goal_name')  String goalName,  String? category,  String? description, @JsonKey(name: 'icon_key')  String? iconKey)  $default,) {final _that = this;
switch (_that) {
case _UserGoal():
return $default(_that.goalId,_that.goalName,_that.category,_that.description,_that.iconKey);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'goal_id')  int goalId, @JsonKey(name: 'goal_name')  String goalName,  String? category,  String? description, @JsonKey(name: 'icon_key')  String? iconKey)?  $default,) {final _that = this;
switch (_that) {
case _UserGoal() when $default != null:
return $default(_that.goalId,_that.goalName,_that.category,_that.description,_that.iconKey);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserGoal implements UserGoal {
  const _UserGoal({@JsonKey(name: 'goal_id') required this.goalId, @JsonKey(name: 'goal_name') required this.goalName, this.category, this.description, @JsonKey(name: 'icon_key') this.iconKey});
  factory _UserGoal.fromJson(Map<String, dynamic> json) => _$UserGoalFromJson(json);

@override@JsonKey(name: 'goal_id') final  int goalId;
@override@JsonKey(name: 'goal_name') final  String goalName;
@override final  String? category;
@override final  String? description;
@override@JsonKey(name: 'icon_key') final  String? iconKey;

/// Create a copy of UserGoal
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGoalCopyWith<_UserGoal> get copyWith => __$UserGoalCopyWithImpl<_UserGoal>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserGoalToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGoal&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.goalName, goalName) || other.goalName == goalName)&&(identical(other.category, category) || other.category == category)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconKey, iconKey) || other.iconKey == iconKey));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,goalId,goalName,category,description,iconKey);
}

@override
String toString() {
    return 'UserGoal(goalId: $goalId, goalName: $goalName, category: $category, description: $description, iconKey: $iconKey)';
}


}

/// @nodoc
abstract mixin class _$UserGoalCopyWith<$Res> implements $UserGoalCopyWith<$Res> {
  factory _$UserGoalCopyWith(_UserGoal value, $Res Function(_UserGoal) _then) = __$UserGoalCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'goal_id') int goalId,@JsonKey(name: 'goal_name') String goalName, String? category, String? description,@JsonKey(name: 'icon_key') String? iconKey
});




}
/// @nodoc
class __$UserGoalCopyWithImpl<$Res>
    implements _$UserGoalCopyWith<$Res> {
  __$UserGoalCopyWithImpl(this._self, this._then);

  final _UserGoal _self;
  final $Res Function(_UserGoal) _then;

/// Create a copy of UserGoal
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goalId = null,Object? goalName = null,Object? category = freezed,Object? description = freezed,Object? iconKey = freezed,}) {
  return _then(_UserGoal(
goalId: null == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as int,goalName: null == goalName ? _self.goalName : goalName // ignore: cast_nullable_to_non_nullable
as String,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String?,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,iconKey: freezed == iconKey ? _self.iconKey : iconKey // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
