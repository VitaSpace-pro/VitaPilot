// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_goal_guideline.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserGoalGuideline {

@JsonKey(name: 'guideline_id') int get guidelineId; String get goal;@JsonKey(name: 'difficulty_level') String get difficultyLevel; String get category; String get parameter;@JsonKey(name: 'value_min') double? get valueMin;@JsonKey(name: 'value_max') double? get valueMax; String? get unit; String? get condition;@JsonKey(name: 'guideline_text') String get guidelineText;
/// Create a copy of UserGoalGuideline
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserGoalGuidelineCopyWith<UserGoalGuideline> get copyWith => _$UserGoalGuidelineCopyWithImpl<UserGoalGuideline>(this as UserGoalGuideline, _$identity);

  /// Serializes this UserGoalGuideline to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserGoalGuideline;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserGoalGuideline&&(identical(other.guidelineId, _this.guidelineId) || other.guidelineId == _this.guidelineId)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.difficultyLevel, _this.difficultyLevel) || other.difficultyLevel == _this.difficultyLevel)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.parameter, _this.parameter) || other.parameter == _this.parameter)&&(identical(other.valueMin, _this.valueMin) || other.valueMin == _this.valueMin)&&(identical(other.valueMax, _this.valueMax) || other.valueMax == _this.valueMax)&&(identical(other.unit, _this.unit) || other.unit == _this.unit)&&(identical(other.condition, _this.condition) || other.condition == _this.condition)&&(identical(other.guidelineText, _this.guidelineText) || other.guidelineText == _this.guidelineText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserGoalGuideline;
  return Object.hash(runtimeType,_this.guidelineId,_this.goal,_this.difficultyLevel,_this.category,_this.parameter,_this.valueMin,_this.valueMax,_this.unit,_this.condition,_this.guidelineText);
}

@override
String toString() {
  final _this = this as UserGoalGuideline;
  return 'UserGoalGuideline(guidelineId: ${_this.guidelineId}, goal: ${_this.goal}, difficultyLevel: ${_this.difficultyLevel}, category: ${_this.category}, parameter: ${_this.parameter}, valueMin: ${_this.valueMin}, valueMax: ${_this.valueMax}, unit: ${_this.unit}, condition: ${_this.condition}, guidelineText: ${_this.guidelineText})';
}


}

/// @nodoc
abstract mixin class $UserGoalGuidelineCopyWith<$Res>  {
  factory $UserGoalGuidelineCopyWith(UserGoalGuideline value, $Res Function(UserGoalGuideline) _then) = _$UserGoalGuidelineCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'guideline_id') int guidelineId, String goal,@JsonKey(name: 'difficulty_level') String difficultyLevel, String category, String parameter,@JsonKey(name: 'value_min') double? valueMin,@JsonKey(name: 'value_max') double? valueMax, String? unit, String? condition,@JsonKey(name: 'guideline_text') String guidelineText
});




}
/// @nodoc
class _$UserGoalGuidelineCopyWithImpl<$Res>
    implements $UserGoalGuidelineCopyWith<$Res> {
  _$UserGoalGuidelineCopyWithImpl(this._self, this._then);

  final UserGoalGuideline _self;
  final $Res Function(UserGoalGuideline) _then;

/// Create a copy of UserGoalGuideline
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? guidelineId = null,Object? goal = null,Object? difficultyLevel = null,Object? category = null,Object? parameter = null,Object? valueMin = freezed,Object? valueMax = freezed,Object? unit = freezed,Object? condition = freezed,Object? guidelineText = null,}) {
  return _then(UserGoalGuideline(
guidelineId: null == guidelineId ? _self.guidelineId : guidelineId // ignore: cast_nullable_to_non_nullable
as int,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,parameter: null == parameter ? _self.parameter : parameter // ignore: cast_nullable_to_non_nullable
as String,valueMin: freezed == valueMin ? _self.valueMin : valueMin // ignore: cast_nullable_to_non_nullable
as double?,valueMax: freezed == valueMax ? _self.valueMax : valueMax // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,guidelineText: null == guidelineText ? _self.guidelineText : guidelineText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserGoalGuideline].
extension UserGoalGuidelinePatterns on UserGoalGuideline {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserGoalGuideline value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserGoalGuideline() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserGoalGuideline value)  $default,){
final _that = this;
switch (_that) {
case _UserGoalGuideline():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserGoalGuideline value)?  $default,){
final _that = this;
switch (_that) {
case _UserGoalGuideline() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'guideline_id')  int guidelineId,  String goal, @JsonKey(name: 'difficulty_level')  String difficultyLevel,  String category,  String parameter, @JsonKey(name: 'value_min')  double? valueMin, @JsonKey(name: 'value_max')  double? valueMax,  String? unit,  String? condition, @JsonKey(name: 'guideline_text')  String guidelineText)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserGoalGuideline() when $default != null:
return $default(_that.guidelineId,_that.goal,_that.difficultyLevel,_that.category,_that.parameter,_that.valueMin,_that.valueMax,_that.unit,_that.condition,_that.guidelineText);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'guideline_id')  int guidelineId,  String goal, @JsonKey(name: 'difficulty_level')  String difficultyLevel,  String category,  String parameter, @JsonKey(name: 'value_min')  double? valueMin, @JsonKey(name: 'value_max')  double? valueMax,  String? unit,  String? condition, @JsonKey(name: 'guideline_text')  String guidelineText)  $default,) {final _that = this;
switch (_that) {
case _UserGoalGuideline():
return $default(_that.guidelineId,_that.goal,_that.difficultyLevel,_that.category,_that.parameter,_that.valueMin,_that.valueMax,_that.unit,_that.condition,_that.guidelineText);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'guideline_id')  int guidelineId,  String goal, @JsonKey(name: 'difficulty_level')  String difficultyLevel,  String category,  String parameter, @JsonKey(name: 'value_min')  double? valueMin, @JsonKey(name: 'value_max')  double? valueMax,  String? unit,  String? condition, @JsonKey(name: 'guideline_text')  String guidelineText)?  $default,) {final _that = this;
switch (_that) {
case _UserGoalGuideline() when $default != null:
return $default(_that.guidelineId,_that.goal,_that.difficultyLevel,_that.category,_that.parameter,_that.valueMin,_that.valueMax,_that.unit,_that.condition,_that.guidelineText);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserGoalGuideline implements UserGoalGuideline {
  const _UserGoalGuideline({@JsonKey(name: 'guideline_id') required this.guidelineId, required this.goal, @JsonKey(name: 'difficulty_level') required this.difficultyLevel, required this.category, required this.parameter, @JsonKey(name: 'value_min') this.valueMin, @JsonKey(name: 'value_max') this.valueMax, this.unit, this.condition, @JsonKey(name: 'guideline_text') required this.guidelineText});
  factory _UserGoalGuideline.fromJson(Map<String, dynamic> json) => _$UserGoalGuidelineFromJson(json);

@override@JsonKey(name: 'guideline_id') final  int guidelineId;
@override final  String goal;
@override@JsonKey(name: 'difficulty_level') final  String difficultyLevel;
@override final  String category;
@override final  String parameter;
@override@JsonKey(name: 'value_min') final  double? valueMin;
@override@JsonKey(name: 'value_max') final  double? valueMax;
@override final  String? unit;
@override final  String? condition;
@override@JsonKey(name: 'guideline_text') final  String guidelineText;

/// Create a copy of UserGoalGuideline
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserGoalGuidelineCopyWith<_UserGoalGuideline> get copyWith => __$UserGoalGuidelineCopyWithImpl<_UserGoalGuideline>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserGoalGuidelineToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserGoalGuideline&&(identical(other.guidelineId, guidelineId) || other.guidelineId == guidelineId)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.category, category) || other.category == category)&&(identical(other.parameter, parameter) || other.parameter == parameter)&&(identical(other.valueMin, valueMin) || other.valueMin == valueMin)&&(identical(other.valueMax, valueMax) || other.valueMax == valueMax)&&(identical(other.unit, unit) || other.unit == unit)&&(identical(other.condition, condition) || other.condition == condition)&&(identical(other.guidelineText, guidelineText) || other.guidelineText == guidelineText));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,guidelineId,goal,difficultyLevel,category,parameter,valueMin,valueMax,unit,condition,guidelineText);
}

@override
String toString() {
    return 'UserGoalGuideline(guidelineId: $guidelineId, goal: $goal, difficultyLevel: $difficultyLevel, category: $category, parameter: $parameter, valueMin: $valueMin, valueMax: $valueMax, unit: $unit, condition: $condition, guidelineText: $guidelineText)';
}


}

/// @nodoc
abstract mixin class _$UserGoalGuidelineCopyWith<$Res> implements $UserGoalGuidelineCopyWith<$Res> {
  factory _$UserGoalGuidelineCopyWith(_UserGoalGuideline value, $Res Function(_UserGoalGuideline) _then) = __$UserGoalGuidelineCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'guideline_id') int guidelineId, String goal,@JsonKey(name: 'difficulty_level') String difficultyLevel, String category, String parameter,@JsonKey(name: 'value_min') double? valueMin,@JsonKey(name: 'value_max') double? valueMax, String? unit, String? condition,@JsonKey(name: 'guideline_text') String guidelineText
});




}
/// @nodoc
class __$UserGoalGuidelineCopyWithImpl<$Res>
    implements _$UserGoalGuidelineCopyWith<$Res> {
  __$UserGoalGuidelineCopyWithImpl(this._self, this._then);

  final _UserGoalGuideline _self;
  final $Res Function(_UserGoalGuideline) _then;

/// Create a copy of UserGoalGuideline
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? guidelineId = null,Object? goal = null,Object? difficultyLevel = null,Object? category = null,Object? parameter = null,Object? valueMin = freezed,Object? valueMax = freezed,Object? unit = freezed,Object? condition = freezed,Object? guidelineText = null,}) {
  return _then(_UserGoalGuideline(
guidelineId: null == guidelineId ? _self.guidelineId : guidelineId // ignore: cast_nullable_to_non_nullable
as int,goal: null == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,parameter: null == parameter ? _self.parameter : parameter // ignore: cast_nullable_to_non_nullable
as String,valueMin: freezed == valueMin ? _self.valueMin : valueMin // ignore: cast_nullable_to_non_nullable
as double?,valueMax: freezed == valueMax ? _self.valueMax : valueMax // ignore: cast_nullable_to_non_nullable
as double?,unit: freezed == unit ? _self.unit : unit // ignore: cast_nullable_to_non_nullable
as String?,condition: freezed == condition ? _self.condition : condition // ignore: cast_nullable_to_non_nullable
as String?,guidelineText: null == guidelineText ? _self.guidelineText : guidelineText // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
