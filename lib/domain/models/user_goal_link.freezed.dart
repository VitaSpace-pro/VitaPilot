// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_goal_link.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGoalLink {

@JsonKey(name: 'goal_link_id') int get goalLinkId;@JsonKey(name: 'entity_type') String get entityType;@JsonKey(name: 'entity_id') int get entityId;@JsonKey(name: 'goal_id') int? get goalId;@JsonKey(name: 'goal_priority') String get goalPriority;@JsonKey(name: 'goal_as_stated') String? get goalAsStated; String get evidence;
/// Create a copy of UserGoalLink
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGoalLinkCopyWith<UserGoalLink> get copyWith => _$UserGoalLinkCopyWithImpl<UserGoalLink>(this as UserGoalLink, _$identity);

  /// Serializes this UserGoalLink to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserGoalLink;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGoalLink&&(identical(other.goalLinkId, _this.goalLinkId) || other.goalLinkId == _this.goalLinkId)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.goalId, _this.goalId) || other.goalId == _this.goalId)&&(identical(other.goalPriority, _this.goalPriority) || other.goalPriority == _this.goalPriority)&&(identical(other.goalAsStated, _this.goalAsStated) || other.goalAsStated == _this.goalAsStated)&&(identical(other.evidence, _this.evidence) || other.evidence == _this.evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserGoalLink;
  return Object.hash(runtimeType,_this.goalLinkId,_this.entityType,_this.entityId,_this.goalId,_this.goalPriority,_this.goalAsStated,_this.evidence);
}

@override
String toString() {
  final _this = this as UserGoalLink;
  return 'UserGoalLink(goalLinkId: ${_this.goalLinkId}, entityType: ${_this.entityType}, entityId: ${_this.entityId}, goalId: ${_this.goalId}, goalPriority: ${_this.goalPriority}, goalAsStated: ${_this.goalAsStated}, evidence: ${_this.evidence})';
}


}

/// @nodoc
abstract mixin class $UserGoalLinkCopyWith<$Res>  {
  factory $UserGoalLinkCopyWith(UserGoalLink value, $Res Function(UserGoalLink) _then) = _$UserGoalLinkCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'goal_link_id') int goalLinkId,@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'entity_id') int entityId,@JsonKey(name: 'goal_id') int? goalId,@JsonKey(name: 'goal_priority') String goalPriority,@JsonKey(name: 'goal_as_stated') String? goalAsStated, String evidence
});




}
/// @nodoc
class _$UserGoalLinkCopyWithImpl<$Res>
    implements $UserGoalLinkCopyWith<$Res> {
  _$UserGoalLinkCopyWithImpl(this._self, this._then);

  final UserGoalLink _self;
  final $Res Function(UserGoalLink) _then;

/// Create a copy of UserGoalLink
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goalLinkId = null,Object? entityType = null,Object? entityId = null,Object? goalId = freezed,Object? goalPriority = null,Object? goalAsStated = freezed,Object? evidence = null,}) {
  return _then(UserGoalLink(
goalLinkId: null == goalLinkId ? _self.goalLinkId : goalLinkId // ignore: cast_nullable_to_non_nullable
as int,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as int,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as int?,goalPriority: null == goalPriority ? _self.goalPriority : goalPriority // ignore: cast_nullable_to_non_nullable
as String,goalAsStated: freezed == goalAsStated ? _self.goalAsStated : goalAsStated // ignore: cast_nullable_to_non_nullable
as String?,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserGoalLink].
extension UserGoalLinkPatterns on UserGoalLink {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGoalLink value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGoalLink() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGoalLink value)  $default,){
final _that = this;
switch (_that) {
case _UserGoalLink():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGoalLink value)?  $default,){
final _that = this;
switch (_that) {
case _UserGoalLink() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'goal_link_id')  int goalLinkId, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  int entityId, @JsonKey(name: 'goal_id')  int? goalId, @JsonKey(name: 'goal_priority')  String goalPriority, @JsonKey(name: 'goal_as_stated')  String? goalAsStated,  String evidence)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserGoalLink() when $default != null:
return $default(_that.goalLinkId,_that.entityType,_that.entityId,_that.goalId,_that.goalPriority,_that.goalAsStated,_that.evidence);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'goal_link_id')  int goalLinkId, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  int entityId, @JsonKey(name: 'goal_id')  int? goalId, @JsonKey(name: 'goal_priority')  String goalPriority, @JsonKey(name: 'goal_as_stated')  String? goalAsStated,  String evidence)  $default,) {final _that = this;
switch (_that) {
case _UserGoalLink():
return $default(_that.goalLinkId,_that.entityType,_that.entityId,_that.goalId,_that.goalPriority,_that.goalAsStated,_that.evidence);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'goal_link_id')  int goalLinkId, @JsonKey(name: 'entity_type')  String entityType, @JsonKey(name: 'entity_id')  int entityId, @JsonKey(name: 'goal_id')  int? goalId, @JsonKey(name: 'goal_priority')  String goalPriority, @JsonKey(name: 'goal_as_stated')  String? goalAsStated,  String evidence)?  $default,) {final _that = this;
switch (_that) {
case _UserGoalLink() when $default != null:
return $default(_that.goalLinkId,_that.entityType,_that.entityId,_that.goalId,_that.goalPriority,_that.goalAsStated,_that.evidence);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserGoalLink implements UserGoalLink {
  const _UserGoalLink({@JsonKey(name: 'goal_link_id') required this.goalLinkId, @JsonKey(name: 'entity_type') required this.entityType, @JsonKey(name: 'entity_id') required this.entityId, @JsonKey(name: 'goal_id') this.goalId, @JsonKey(name: 'goal_priority') required this.goalPriority, @JsonKey(name: 'goal_as_stated') this.goalAsStated, required this.evidence});
  factory _UserGoalLink.fromJson(Map<String, dynamic> json) => _$UserGoalLinkFromJson(json);

@override@JsonKey(name: 'goal_link_id') final  int goalLinkId;
@override@JsonKey(name: 'entity_type') final  String entityType;
@override@JsonKey(name: 'entity_id') final  int entityId;
@override@JsonKey(name: 'goal_id') final  int? goalId;
@override@JsonKey(name: 'goal_priority') final  String goalPriority;
@override@JsonKey(name: 'goal_as_stated') final  String? goalAsStated;
@override final  String evidence;

/// Create a copy of UserGoalLink
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGoalLinkCopyWith<_UserGoalLink> get copyWith => __$UserGoalLinkCopyWithImpl<_UserGoalLink>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserGoalLinkToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGoalLink&&(identical(other.goalLinkId, goalLinkId) || other.goalLinkId == goalLinkId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.goalId, goalId) || other.goalId == goalId)&&(identical(other.goalPriority, goalPriority) || other.goalPriority == goalPriority)&&(identical(other.goalAsStated, goalAsStated) || other.goalAsStated == goalAsStated)&&(identical(other.evidence, evidence) || other.evidence == evidence));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,goalLinkId,entityType,entityId,goalId,goalPriority,goalAsStated,evidence);
}

@override
String toString() {
    return 'UserGoalLink(goalLinkId: $goalLinkId, entityType: $entityType, entityId: $entityId, goalId: $goalId, goalPriority: $goalPriority, goalAsStated: $goalAsStated, evidence: $evidence)';
}


}

/// @nodoc
abstract mixin class _$UserGoalLinkCopyWith<$Res> implements $UserGoalLinkCopyWith<$Res> {
  factory _$UserGoalLinkCopyWith(_UserGoalLink value, $Res Function(_UserGoalLink) _then) = __$UserGoalLinkCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'goal_link_id') int goalLinkId,@JsonKey(name: 'entity_type') String entityType,@JsonKey(name: 'entity_id') int entityId,@JsonKey(name: 'goal_id') int? goalId,@JsonKey(name: 'goal_priority') String goalPriority,@JsonKey(name: 'goal_as_stated') String? goalAsStated, String evidence
});




}
/// @nodoc
class __$UserGoalLinkCopyWithImpl<$Res>
    implements _$UserGoalLinkCopyWith<$Res> {
  __$UserGoalLinkCopyWithImpl(this._self, this._then);

  final _UserGoalLink _self;
  final $Res Function(_UserGoalLink) _then;

/// Create a copy of UserGoalLink
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goalLinkId = null,Object? entityType = null,Object? entityId = null,Object? goalId = freezed,Object? goalPriority = null,Object? goalAsStated = freezed,Object? evidence = null,}) {
  return _then(_UserGoalLink(
goalLinkId: null == goalLinkId ? _self.goalLinkId : goalLinkId // ignore: cast_nullable_to_non_nullable
as int,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: null == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as int,goalId: freezed == goalId ? _self.goalId : goalId // ignore: cast_nullable_to_non_nullable
as int?,goalPriority: null == goalPriority ? _self.goalPriority : goalPriority // ignore: cast_nullable_to_non_nullable
as String,goalAsStated: freezed == goalAsStated ? _self.goalAsStated : goalAsStated // ignore: cast_nullable_to_non_nullable
as String?,evidence: null == evidence ? _self.evidence : evidence // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
