// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_measurement.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TrackingMeasurement {

 int get id; int get trackingModuleId; DateTime get date; double get value; String? get notes;
/// Create a copy of TrackingMeasurement
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackingMeasurementCopyWith<TrackingMeasurement> get copyWith => _$TrackingMeasurementCopyWithImpl<TrackingMeasurement>(this as TrackingMeasurement, _$identity);

  /// Serializes this TrackingMeasurement to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackingMeasurement;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackingMeasurement&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.trackingModuleId, _this.trackingModuleId) || other.trackingModuleId == _this.trackingModuleId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.value, _this.value) || other.value == _this.value)&&(identical(other.notes, _this.notes) || other.notes == _this.notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackingMeasurement;
  return Object.hash(runtimeType,_this.id,_this.trackingModuleId,_this.date,_this.value,_this.notes);
}

@override
String toString() {
  final _this = this as TrackingMeasurement;
  return 'TrackingMeasurement(id: ${_this.id}, trackingModuleId: ${_this.trackingModuleId}, date: ${_this.date}, value: ${_this.value}, notes: ${_this.notes})';
}


}

/// @nodoc
abstract mixin class $TrackingMeasurementCopyWith<$Res>  {
  factory $TrackingMeasurementCopyWith(TrackingMeasurement value, $Res Function(TrackingMeasurement) _then) = _$TrackingMeasurementCopyWithImpl;
@useResult
$Res call({
 int id, int trackingModuleId, DateTime date, double value, String? notes
});




}
/// @nodoc
class _$TrackingMeasurementCopyWithImpl<$Res>
    implements $TrackingMeasurementCopyWith<$Res> {
  _$TrackingMeasurementCopyWithImpl(this._self, this._then);

  final TrackingMeasurement _self;
  final $Res Function(TrackingMeasurement) _then;

/// Create a copy of TrackingMeasurement
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? trackingModuleId = null,Object? date = null,Object? value = null,Object? notes = freezed,}) {
  return _then(TrackingMeasurement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackingModuleId: null == trackingModuleId ? _self.trackingModuleId : trackingModuleId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackingMeasurement].
extension TrackingMeasurementPatterns on TrackingMeasurement {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TrackingMeasurement value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TrackingMeasurement() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TrackingMeasurement value)  $default,){
final _that = this;
switch (_that) {
case _TrackingMeasurement():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TrackingMeasurement value)?  $default,){
final _that = this;
switch (_that) {
case _TrackingMeasurement() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int trackingModuleId,  DateTime date,  double value,  String? notes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TrackingMeasurement() when $default != null:
return $default(_that.id,_that.trackingModuleId,_that.date,_that.value,_that.notes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int trackingModuleId,  DateTime date,  double value,  String? notes)  $default,) {final _that = this;
switch (_that) {
case _TrackingMeasurement():
return $default(_that.id,_that.trackingModuleId,_that.date,_that.value,_that.notes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int trackingModuleId,  DateTime date,  double value,  String? notes)?  $default,) {final _that = this;
switch (_that) {
case _TrackingMeasurement() when $default != null:
return $default(_that.id,_that.trackingModuleId,_that.date,_that.value,_that.notes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TrackingMeasurement implements TrackingMeasurement {
  const _TrackingMeasurement({required this.id, required this.trackingModuleId, required this.date, required this.value, this.notes});
  factory _TrackingMeasurement.fromJson(Map<String, dynamic> json) => _$TrackingMeasurementFromJson(json);

@override final  int id;
@override final  int trackingModuleId;
@override final  DateTime date;
@override final  double value;
@override final  String? notes;

/// Create a copy of TrackingMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TrackingMeasurementCopyWith<_TrackingMeasurement> get copyWith => __$TrackingMeasurementCopyWithImpl<_TrackingMeasurement>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TrackingMeasurementToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TrackingMeasurement&&(identical(other.id, id) || other.id == id)&&(identical(other.trackingModuleId, trackingModuleId) || other.trackingModuleId == trackingModuleId)&&(identical(other.date, date) || other.date == date)&&(identical(other.value, value) || other.value == value)&&(identical(other.notes, notes) || other.notes == notes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,trackingModuleId,date,value,notes);
}

@override
String toString() {
    return 'TrackingMeasurement(id: $id, trackingModuleId: $trackingModuleId, date: $date, value: $value, notes: $notes)';
}


}

/// @nodoc
abstract mixin class _$TrackingMeasurementCopyWith<$Res> implements $TrackingMeasurementCopyWith<$Res> {
  factory _$TrackingMeasurementCopyWith(_TrackingMeasurement value, $Res Function(_TrackingMeasurement) _then) = __$TrackingMeasurementCopyWithImpl;
@override @useResult
$Res call({
 int id, int trackingModuleId, DateTime date, double value, String? notes
});




}
/// @nodoc
class __$TrackingMeasurementCopyWithImpl<$Res>
    implements _$TrackingMeasurementCopyWith<$Res> {
  __$TrackingMeasurementCopyWithImpl(this._self, this._then);

  final _TrackingMeasurement _self;
  final $Res Function(_TrackingMeasurement) _then;

/// Create a copy of TrackingMeasurement
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? trackingModuleId = null,Object? date = null,Object? value = null,Object? notes = freezed,}) {
  return _then(_TrackingMeasurement(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,trackingModuleId: null == trackingModuleId ? _self.trackingModuleId : trackingModuleId // ignore: cast_nullable_to_non_nullable
as int,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,value: null == value ? _self.value : value // ignore: cast_nullable_to_non_nullable
as double,notes: freezed == notes ? _self.notes : notes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
