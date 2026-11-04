// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_improv_program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserImprovProgram {

 int get id;@JsonKey(name: 'improv_program_id') int get improvProgramId;@JsonKey(name: 'acquisition_type') String get acquisitionType;@JsonKey(name: 'start_date') DateTime? get startDate;@JsonKey(name: 'final_date') DateTime? get finalDate;
/// Create a copy of UserImprovProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserImprovProgramCopyWith<UserImprovProgram> get copyWith => _$UserImprovProgramCopyWithImpl<UserImprovProgram>(this as UserImprovProgram, _$identity);

  /// Serializes this UserImprovProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserImprovProgram;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserImprovProgram&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.improvProgramId, _this.improvProgramId) || other.improvProgramId == _this.improvProgramId)&&(identical(other.acquisitionType, _this.acquisitionType) || other.acquisitionType == _this.acquisitionType)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.finalDate, _this.finalDate) || other.finalDate == _this.finalDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserImprovProgram;
  return Object.hash(runtimeType,_this.id,_this.improvProgramId,_this.acquisitionType,_this.startDate,_this.finalDate);
}

@override
String toString() {
  final _this = this as UserImprovProgram;
  return 'UserImprovProgram(id: ${_this.id}, improvProgramId: ${_this.improvProgramId}, acquisitionType: ${_this.acquisitionType}, startDate: ${_this.startDate}, finalDate: ${_this.finalDate})';
}


}

/// @nodoc
abstract mixin class $UserImprovProgramCopyWith<$Res>  {
  factory $UserImprovProgramCopyWith(UserImprovProgram value, $Res Function(UserImprovProgram) _then) = _$UserImprovProgramCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'improv_program_id') int improvProgramId,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate
});




}
/// @nodoc
class _$UserImprovProgramCopyWithImpl<$Res>
    implements $UserImprovProgramCopyWith<$Res> {
  _$UserImprovProgramCopyWithImpl(this._self, this._then);

  final UserImprovProgram _self;
  final $Res Function(UserImprovProgram) _then;

/// Create a copy of UserImprovProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? improvProgramId = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,}) {
  return _then(UserImprovProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvProgramId: null == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserImprovProgram].
extension UserImprovProgramPatterns on UserImprovProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserImprovProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserImprovProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserImprovProgram value)  $default,){
final _that = this;
switch (_that) {
case _UserImprovProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserImprovProgram value)?  $default,){
final _that = this;
switch (_that) {
case _UserImprovProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'improv_program_id')  int improvProgramId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserImprovProgram() when $default != null:
return $default(_that.id,_that.improvProgramId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'improv_program_id')  int improvProgramId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)  $default,) {final _that = this;
switch (_that) {
case _UserImprovProgram():
return $default(_that.id,_that.improvProgramId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'improv_program_id')  int improvProgramId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)?  $default,) {final _that = this;
switch (_that) {
case _UserImprovProgram() when $default != null:
return $default(_that.id,_that.improvProgramId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserImprovProgram implements UserImprovProgram {
  const _UserImprovProgram({required this.id, @JsonKey(name: 'improv_program_id') required this.improvProgramId, @JsonKey(name: 'acquisition_type') this.acquisitionType = 'free_download', @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'final_date') this.finalDate});
  factory _UserImprovProgram.fromJson(Map<String, dynamic> json) => _$UserImprovProgramFromJson(json);

@override final  int id;
@override@JsonKey(name: 'improv_program_id') final  int improvProgramId;
@override@JsonKey(name: 'acquisition_type') final  String acquisitionType;
@override@JsonKey(name: 'start_date') final  DateTime? startDate;
@override@JsonKey(name: 'final_date') final  DateTime? finalDate;

/// Create a copy of UserImprovProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserImprovProgramCopyWith<_UserImprovProgram> get copyWith => __$UserImprovProgramCopyWithImpl<_UserImprovProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserImprovProgramToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserImprovProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.acquisitionType, acquisitionType) || other.acquisitionType == acquisitionType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.finalDate, finalDate) || other.finalDate == finalDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvProgramId,acquisitionType,startDate,finalDate);
}

@override
String toString() {
    return 'UserImprovProgram(id: $id, improvProgramId: $improvProgramId, acquisitionType: $acquisitionType, startDate: $startDate, finalDate: $finalDate)';
}


}

/// @nodoc
abstract mixin class _$UserImprovProgramCopyWith<$Res> implements $UserImprovProgramCopyWith<$Res> {
  factory _$UserImprovProgramCopyWith(_UserImprovProgram value, $Res Function(_UserImprovProgram) _then) = __$UserImprovProgramCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'improv_program_id') int improvProgramId,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate
});




}
/// @nodoc
class __$UserImprovProgramCopyWithImpl<$Res>
    implements _$UserImprovProgramCopyWith<$Res> {
  __$UserImprovProgramCopyWithImpl(this._self, this._then);

  final _UserImprovProgram _self;
  final $Res Function(_UserImprovProgram) _then;

/// Create a copy of UserImprovProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvProgramId = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,}) {
  return _then(_UserImprovProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvProgramId: null == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
