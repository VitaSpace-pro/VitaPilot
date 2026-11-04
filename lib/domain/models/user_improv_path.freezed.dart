// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_improv_path.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserImprovPath {

 int get id;@JsonKey(name: 'improv_path_id') int get improvPathId;@JsonKey(name: 'acquisition_type') String get acquisitionType;@JsonKey(name: 'start_date') DateTime? get startDate;@JsonKey(name: 'final_date') DateTime? get finalDate;
/// Create a copy of UserImprovPath
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserImprovPathCopyWith<UserImprovPath> get copyWith => _$UserImprovPathCopyWithImpl<UserImprovPath>(this as UserImprovPath, _$identity);

  /// Serializes this UserImprovPath to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserImprovPath;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserImprovPath&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.improvPathId, _this.improvPathId) || other.improvPathId == _this.improvPathId)&&(identical(other.acquisitionType, _this.acquisitionType) || other.acquisitionType == _this.acquisitionType)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.finalDate, _this.finalDate) || other.finalDate == _this.finalDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserImprovPath;
  return Object.hash(runtimeType,_this.id,_this.improvPathId,_this.acquisitionType,_this.startDate,_this.finalDate);
}

@override
String toString() {
  final _this = this as UserImprovPath;
  return 'UserImprovPath(id: ${_this.id}, improvPathId: ${_this.improvPathId}, acquisitionType: ${_this.acquisitionType}, startDate: ${_this.startDate}, finalDate: ${_this.finalDate})';
}


}

/// @nodoc
abstract mixin class $UserImprovPathCopyWith<$Res>  {
  factory $UserImprovPathCopyWith(UserImprovPath value, $Res Function(UserImprovPath) _then) = _$UserImprovPathCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'improv_path_id') int improvPathId,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate
});




}
/// @nodoc
class _$UserImprovPathCopyWithImpl<$Res>
    implements $UserImprovPathCopyWith<$Res> {
  _$UserImprovPathCopyWithImpl(this._self, this._then);

  final UserImprovPath _self;
  final $Res Function(UserImprovPath) _then;

/// Create a copy of UserImprovPath
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? improvPathId = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,}) {
  return _then(UserImprovPath(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: null == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserImprovPath].
extension UserImprovPathPatterns on UserImprovPath {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserImprovPath value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserImprovPath() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserImprovPath value)  $default,){
final _that = this;
switch (_that) {
case _UserImprovPath():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserImprovPath value)?  $default,){
final _that = this;
switch (_that) {
case _UserImprovPath() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'improv_path_id')  int improvPathId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserImprovPath() when $default != null:
return $default(_that.id,_that.improvPathId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'improv_path_id')  int improvPathId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)  $default,) {final _that = this;
switch (_that) {
case _UserImprovPath():
return $default(_that.id,_that.improvPathId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'improv_path_id')  int improvPathId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)?  $default,) {final _that = this;
switch (_that) {
case _UserImprovPath() when $default != null:
return $default(_that.id,_that.improvPathId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserImprovPath implements UserImprovPath {
  const _UserImprovPath({required this.id, @JsonKey(name: 'improv_path_id') required this.improvPathId, @JsonKey(name: 'acquisition_type') this.acquisitionType = 'free_download', @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'final_date') this.finalDate});
  factory _UserImprovPath.fromJson(Map<String, dynamic> json) => _$UserImprovPathFromJson(json);

@override final  int id;
@override@JsonKey(name: 'improv_path_id') final  int improvPathId;
@override@JsonKey(name: 'acquisition_type') final  String acquisitionType;
@override@JsonKey(name: 'start_date') final  DateTime? startDate;
@override@JsonKey(name: 'final_date') final  DateTime? finalDate;

/// Create a copy of UserImprovPath
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserImprovPathCopyWith<_UserImprovPath> get copyWith => __$UserImprovPathCopyWithImpl<_UserImprovPath>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserImprovPathToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserImprovPath&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.acquisitionType, acquisitionType) || other.acquisitionType == acquisitionType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.finalDate, finalDate) || other.finalDate == finalDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,acquisitionType,startDate,finalDate);
}

@override
String toString() {
    return 'UserImprovPath(id: $id, improvPathId: $improvPathId, acquisitionType: $acquisitionType, startDate: $startDate, finalDate: $finalDate)';
}


}

/// @nodoc
abstract mixin class _$UserImprovPathCopyWith<$Res> implements $UserImprovPathCopyWith<$Res> {
  factory _$UserImprovPathCopyWith(_UserImprovPath value, $Res Function(_UserImprovPath) _then) = __$UserImprovPathCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'improv_path_id') int improvPathId,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate
});




}
/// @nodoc
class __$UserImprovPathCopyWithImpl<$Res>
    implements _$UserImprovPathCopyWith<$Res> {
  __$UserImprovPathCopyWithImpl(this._self, this._then);

  final _UserImprovPath _self;
  final $Res Function(_UserImprovPath) _then;

/// Create a copy of UserImprovPath
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,}) {
  return _then(_UserImprovPath(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: null == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
