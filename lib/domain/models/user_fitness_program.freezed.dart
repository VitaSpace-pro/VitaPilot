// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_fitness_program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserFitnessProgram {

 int get id;@JsonKey(name: 'fitness_program_id') int get fitnessProgramId;@JsonKey(name: 'acquisition_type') String get acquisitionType;@JsonKey(name: 'start_date') DateTime? get startDate;@JsonKey(name: 'final_date') DateTime? get finalDate;
/// Create a copy of UserFitnessProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserFitnessProgramCopyWith<UserFitnessProgram> get copyWith => _$UserFitnessProgramCopyWithImpl<UserFitnessProgram>(this as UserFitnessProgram, _$identity);

  /// Serializes this UserFitnessProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserFitnessProgram;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserFitnessProgram&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.acquisitionType, _this.acquisitionType) || other.acquisitionType == _this.acquisitionType)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.finalDate, _this.finalDate) || other.finalDate == _this.finalDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserFitnessProgram;
  return Object.hash(runtimeType,_this.id,_this.fitnessProgramId,_this.acquisitionType,_this.startDate,_this.finalDate);
}

@override
String toString() {
  final _this = this as UserFitnessProgram;
  return 'UserFitnessProgram(id: ${_this.id}, fitnessProgramId: ${_this.fitnessProgramId}, acquisitionType: ${_this.acquisitionType}, startDate: ${_this.startDate}, finalDate: ${_this.finalDate})';
}


}

/// @nodoc
abstract mixin class $UserFitnessProgramCopyWith<$Res>  {
  factory $UserFitnessProgramCopyWith(UserFitnessProgram value, $Res Function(UserFitnessProgram) _then) = _$UserFitnessProgramCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate
});




}
/// @nodoc
class _$UserFitnessProgramCopyWithImpl<$Res>
    implements $UserFitnessProgramCopyWith<$Res> {
  _$UserFitnessProgramCopyWithImpl(this._self, this._then);

  final UserFitnessProgram _self;
  final $Res Function(UserFitnessProgram) _then;

/// Create a copy of UserFitnessProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fitnessProgramId = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,}) {
  return _then(UserFitnessProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserFitnessProgram].
extension UserFitnessProgramPatterns on UserFitnessProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserFitnessProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserFitnessProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserFitnessProgram value)  $default,){
final _that = this;
switch (_that) {
case _UserFitnessProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserFitnessProgram value)?  $default,){
final _that = this;
switch (_that) {
case _UserFitnessProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserFitnessProgram() when $default != null:
return $default(_that.id,_that.fitnessProgramId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)  $default,) {final _that = this;
switch (_that) {
case _UserFitnessProgram():
return $default(_that.id,_that.fitnessProgramId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date')  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate)?  $default,) {final _that = this;
switch (_that) {
case _UserFitnessProgram() when $default != null:
return $default(_that.id,_that.fitnessProgramId,_that.acquisitionType,_that.startDate,_that.finalDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserFitnessProgram implements UserFitnessProgram {
  const _UserFitnessProgram({required this.id, @JsonKey(name: 'fitness_program_id') required this.fitnessProgramId, @JsonKey(name: 'acquisition_type') this.acquisitionType = 'free_download', @JsonKey(name: 'start_date') this.startDate, @JsonKey(name: 'final_date') this.finalDate});
  factory _UserFitnessProgram.fromJson(Map<String, dynamic> json) => _$UserFitnessProgramFromJson(json);

@override final  int id;
@override@JsonKey(name: 'fitness_program_id') final  int fitnessProgramId;
@override@JsonKey(name: 'acquisition_type') final  String acquisitionType;
@override@JsonKey(name: 'start_date') final  DateTime? startDate;
@override@JsonKey(name: 'final_date') final  DateTime? finalDate;

/// Create a copy of UserFitnessProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserFitnessProgramCopyWith<_UserFitnessProgram> get copyWith => __$UserFitnessProgramCopyWithImpl<_UserFitnessProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserFitnessProgramToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserFitnessProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.acquisitionType, acquisitionType) || other.acquisitionType == acquisitionType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.finalDate, finalDate) || other.finalDate == finalDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,fitnessProgramId,acquisitionType,startDate,finalDate);
}

@override
String toString() {
    return 'UserFitnessProgram(id: $id, fitnessProgramId: $fitnessProgramId, acquisitionType: $acquisitionType, startDate: $startDate, finalDate: $finalDate)';
}


}

/// @nodoc
abstract mixin class _$UserFitnessProgramCopyWith<$Res> implements $UserFitnessProgramCopyWith<$Res> {
  factory _$UserFitnessProgramCopyWith(_UserFitnessProgram value, $Res Function(_UserFitnessProgram) _then) = __$UserFitnessProgramCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date') DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate
});




}
/// @nodoc
class __$UserFitnessProgramCopyWithImpl<$Res>
    implements _$UserFitnessProgramCopyWith<$Res> {
  __$UserFitnessProgramCopyWithImpl(this._self, this._then);

  final _UserFitnessProgram _self;
  final $Res Function(_UserFitnessProgram) _then;

/// Create a copy of UserFitnessProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fitnessProgramId = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,}) {
  return _then(_UserFitnessProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
