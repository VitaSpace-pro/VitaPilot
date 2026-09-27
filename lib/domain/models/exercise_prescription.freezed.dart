// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_prescription.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExercisePrescription {

 int get id; int get exerciseDefinitionId; ExerciseDefinition? get definition; int? get sets; int? get repetitions; int? get durationSeconds; int? get restSeconds; double? get distance; double? get load; String? get loadUnit; String? get tempo; double? get intensityRPE; int? get intensityRIR; int? get cadence; String? get frequency; double? get caloriesBurned; String? get resistanceType; int? get resistanceQuantity; double? get resistanceValue; String? get resistanceUnit; String? get resistanceSide; String? get resistanceEquipmentId; String? get resistanceConfiguration;
/// Create a copy of ExercisePrescription
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExercisePrescriptionCopyWith<ExercisePrescription> get copyWith => _$ExercisePrescriptionCopyWithImpl<ExercisePrescription>(this as ExercisePrescription, _$identity);

  /// Serializes this ExercisePrescription to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExercisePrescription;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExercisePrescription&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.exerciseDefinitionId, _this.exerciseDefinitionId) || other.exerciseDefinitionId == _this.exerciseDefinitionId)&&(identical(other.definition, _this.definition) || other.definition == _this.definition)&&(identical(other.sets, _this.sets) || other.sets == _this.sets)&&(identical(other.repetitions, _this.repetitions) || other.repetitions == _this.repetitions)&&(identical(other.durationSeconds, _this.durationSeconds) || other.durationSeconds == _this.durationSeconds)&&(identical(other.restSeconds, _this.restSeconds) || other.restSeconds == _this.restSeconds)&&(identical(other.distance, _this.distance) || other.distance == _this.distance)&&(identical(other.load, _this.load) || other.load == _this.load)&&(identical(other.loadUnit, _this.loadUnit) || other.loadUnit == _this.loadUnit)&&(identical(other.tempo, _this.tempo) || other.tempo == _this.tempo)&&(identical(other.intensityRPE, _this.intensityRPE) || other.intensityRPE == _this.intensityRPE)&&(identical(other.intensityRIR, _this.intensityRIR) || other.intensityRIR == _this.intensityRIR)&&(identical(other.cadence, _this.cadence) || other.cadence == _this.cadence)&&(identical(other.frequency, _this.frequency) || other.frequency == _this.frequency)&&(identical(other.caloriesBurned, _this.caloriesBurned) || other.caloriesBurned == _this.caloriesBurned)&&(identical(other.resistanceType, _this.resistanceType) || other.resistanceType == _this.resistanceType)&&(identical(other.resistanceQuantity, _this.resistanceQuantity) || other.resistanceQuantity == _this.resistanceQuantity)&&(identical(other.resistanceValue, _this.resistanceValue) || other.resistanceValue == _this.resistanceValue)&&(identical(other.resistanceUnit, _this.resistanceUnit) || other.resistanceUnit == _this.resistanceUnit)&&(identical(other.resistanceSide, _this.resistanceSide) || other.resistanceSide == _this.resistanceSide)&&(identical(other.resistanceEquipmentId, _this.resistanceEquipmentId) || other.resistanceEquipmentId == _this.resistanceEquipmentId)&&(identical(other.resistanceConfiguration, _this.resistanceConfiguration) || other.resistanceConfiguration == _this.resistanceConfiguration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExercisePrescription;
  return Object.hashAll([runtimeType,_this.id,_this.exerciseDefinitionId,_this.definition,_this.sets,_this.repetitions,_this.durationSeconds,_this.restSeconds,_this.distance,_this.load,_this.loadUnit,_this.tempo,_this.intensityRPE,_this.intensityRIR,_this.cadence,_this.frequency,_this.caloriesBurned,_this.resistanceType,_this.resistanceQuantity,_this.resistanceValue,_this.resistanceUnit,_this.resistanceSide,_this.resistanceEquipmentId,_this.resistanceConfiguration]);
}

@override
String toString() {
  final _this = this as ExercisePrescription;
  return 'ExercisePrescription(id: ${_this.id}, exerciseDefinitionId: ${_this.exerciseDefinitionId}, definition: ${_this.definition}, sets: ${_this.sets}, repetitions: ${_this.repetitions}, durationSeconds: ${_this.durationSeconds}, restSeconds: ${_this.restSeconds}, distance: ${_this.distance}, load: ${_this.load}, loadUnit: ${_this.loadUnit}, tempo: ${_this.tempo}, intensityRPE: ${_this.intensityRPE}, intensityRIR: ${_this.intensityRIR}, cadence: ${_this.cadence}, frequency: ${_this.frequency}, caloriesBurned: ${_this.caloriesBurned}, resistanceType: ${_this.resistanceType}, resistanceQuantity: ${_this.resistanceQuantity}, resistanceValue: ${_this.resistanceValue}, resistanceUnit: ${_this.resistanceUnit}, resistanceSide: ${_this.resistanceSide}, resistanceEquipmentId: ${_this.resistanceEquipmentId}, resistanceConfiguration: ${_this.resistanceConfiguration})';
}


}

/// @nodoc
abstract mixin class $ExercisePrescriptionCopyWith<$Res>  {
  factory $ExercisePrescriptionCopyWith(ExercisePrescription value, $Res Function(ExercisePrescription) _then) = _$ExercisePrescriptionCopyWithImpl;
@useResult
$Res call({
 int id, int exerciseDefinitionId, ExerciseDefinition? definition, int? sets, int? repetitions, int? durationSeconds, int? restSeconds, double? distance, double? load, String? loadUnit, String? tempo, double? intensityRPE, int? intensityRIR, int? cadence, String? frequency, double? caloriesBurned, String? resistanceType, int? resistanceQuantity, double? resistanceValue, String? resistanceUnit, String? resistanceSide, String? resistanceEquipmentId, String? resistanceConfiguration
});


$ExerciseDefinitionCopyWith<$Res>? get definition;

}
/// @nodoc
class _$ExercisePrescriptionCopyWithImpl<$Res>
    implements $ExercisePrescriptionCopyWith<$Res> {
  _$ExercisePrescriptionCopyWithImpl(this._self, this._then);

  final ExercisePrescription _self;
  final $Res Function(ExercisePrescription) _then;

/// Create a copy of ExercisePrescription
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? exerciseDefinitionId = null,Object? definition = freezed,Object? sets = freezed,Object? repetitions = freezed,Object? durationSeconds = freezed,Object? restSeconds = freezed,Object? distance = freezed,Object? load = freezed,Object? loadUnit = freezed,Object? tempo = freezed,Object? intensityRPE = freezed,Object? intensityRIR = freezed,Object? cadence = freezed,Object? frequency = freezed,Object? caloriesBurned = freezed,Object? resistanceType = freezed,Object? resistanceQuantity = freezed,Object? resistanceValue = freezed,Object? resistanceUnit = freezed,Object? resistanceSide = freezed,Object? resistanceEquipmentId = freezed,Object? resistanceConfiguration = freezed,}) {
  return _then(ExercisePrescription(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,exerciseDefinitionId: null == exerciseDefinitionId ? _self.exerciseDefinitionId : exerciseDefinitionId // ignore: cast_nullable_to_non_nullable
as int,definition: freezed == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as ExerciseDefinition?,sets: freezed == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int?,repetitions: freezed == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,restSeconds: freezed == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int?,distance: freezed == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double?,load: freezed == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as double?,loadUnit: freezed == loadUnit ? _self.loadUnit : loadUnit // ignore: cast_nullable_to_non_nullable
as String?,tempo: freezed == tempo ? _self.tempo : tempo // ignore: cast_nullable_to_non_nullable
as String?,intensityRPE: freezed == intensityRPE ? _self.intensityRPE : intensityRPE // ignore: cast_nullable_to_non_nullable
as double?,intensityRIR: freezed == intensityRIR ? _self.intensityRIR : intensityRIR // ignore: cast_nullable_to_non_nullable
as int?,cadence: freezed == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as int?,frequency: freezed == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String?,caloriesBurned: freezed == caloriesBurned ? _self.caloriesBurned : caloriesBurned // ignore: cast_nullable_to_non_nullable
as double?,resistanceType: freezed == resistanceType ? _self.resistanceType : resistanceType // ignore: cast_nullable_to_non_nullable
as String?,resistanceQuantity: freezed == resistanceQuantity ? _self.resistanceQuantity : resistanceQuantity // ignore: cast_nullable_to_non_nullable
as int?,resistanceValue: freezed == resistanceValue ? _self.resistanceValue : resistanceValue // ignore: cast_nullable_to_non_nullable
as double?,resistanceUnit: freezed == resistanceUnit ? _self.resistanceUnit : resistanceUnit // ignore: cast_nullable_to_non_nullable
as String?,resistanceSide: freezed == resistanceSide ? _self.resistanceSide : resistanceSide // ignore: cast_nullable_to_non_nullable
as String?,resistanceEquipmentId: freezed == resistanceEquipmentId ? _self.resistanceEquipmentId : resistanceEquipmentId // ignore: cast_nullable_to_non_nullable
as String?,resistanceConfiguration: freezed == resistanceConfiguration ? _self.resistanceConfiguration : resistanceConfiguration // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of ExercisePrescription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExerciseDefinitionCopyWith<$Res>? get definition {
    if (_self.definition == null) {
    return null;
  }

  return $ExerciseDefinitionCopyWith<$Res>(_self.definition!, (value) {
    return _then(_self.copyWith(definition: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExercisePrescription].
extension ExercisePrescriptionPatterns on ExercisePrescription {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExercisePrescription value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExercisePrescription() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExercisePrescription value)  $default,){
final _that = this;
switch (_that) {
case _ExercisePrescription():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExercisePrescription value)?  $default,){
final _that = this;
switch (_that) {
case _ExercisePrescription() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int exerciseDefinitionId,  ExerciseDefinition? definition,  int? sets,  int? repetitions,  int? durationSeconds,  int? restSeconds,  double? distance,  double? load,  String? loadUnit,  String? tempo,  double? intensityRPE,  int? intensityRIR,  int? cadence,  String? frequency,  double? caloriesBurned,  String? resistanceType,  int? resistanceQuantity,  double? resistanceValue,  String? resistanceUnit,  String? resistanceSide,  String? resistanceEquipmentId,  String? resistanceConfiguration)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExercisePrescription() when $default != null:
return $default(_that.id,_that.exerciseDefinitionId,_that.definition,_that.sets,_that.repetitions,_that.durationSeconds,_that.restSeconds,_that.distance,_that.load,_that.loadUnit,_that.tempo,_that.intensityRPE,_that.intensityRIR,_that.cadence,_that.frequency,_that.caloriesBurned,_that.resistanceType,_that.resistanceQuantity,_that.resistanceValue,_that.resistanceUnit,_that.resistanceSide,_that.resistanceEquipmentId,_that.resistanceConfiguration);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int exerciseDefinitionId,  ExerciseDefinition? definition,  int? sets,  int? repetitions,  int? durationSeconds,  int? restSeconds,  double? distance,  double? load,  String? loadUnit,  String? tempo,  double? intensityRPE,  int? intensityRIR,  int? cadence,  String? frequency,  double? caloriesBurned,  String? resistanceType,  int? resistanceQuantity,  double? resistanceValue,  String? resistanceUnit,  String? resistanceSide,  String? resistanceEquipmentId,  String? resistanceConfiguration)  $default,) {final _that = this;
switch (_that) {
case _ExercisePrescription():
return $default(_that.id,_that.exerciseDefinitionId,_that.definition,_that.sets,_that.repetitions,_that.durationSeconds,_that.restSeconds,_that.distance,_that.load,_that.loadUnit,_that.tempo,_that.intensityRPE,_that.intensityRIR,_that.cadence,_that.frequency,_that.caloriesBurned,_that.resistanceType,_that.resistanceQuantity,_that.resistanceValue,_that.resistanceUnit,_that.resistanceSide,_that.resistanceEquipmentId,_that.resistanceConfiguration);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int exerciseDefinitionId,  ExerciseDefinition? definition,  int? sets,  int? repetitions,  int? durationSeconds,  int? restSeconds,  double? distance,  double? load,  String? loadUnit,  String? tempo,  double? intensityRPE,  int? intensityRIR,  int? cadence,  String? frequency,  double? caloriesBurned,  String? resistanceType,  int? resistanceQuantity,  double? resistanceValue,  String? resistanceUnit,  String? resistanceSide,  String? resistanceEquipmentId,  String? resistanceConfiguration)?  $default,) {final _that = this;
switch (_that) {
case _ExercisePrescription() when $default != null:
return $default(_that.id,_that.exerciseDefinitionId,_that.definition,_that.sets,_that.repetitions,_that.durationSeconds,_that.restSeconds,_that.distance,_that.load,_that.loadUnit,_that.tempo,_that.intensityRPE,_that.intensityRIR,_that.cadence,_that.frequency,_that.caloriesBurned,_that.resistanceType,_that.resistanceQuantity,_that.resistanceValue,_that.resistanceUnit,_that.resistanceSide,_that.resistanceEquipmentId,_that.resistanceConfiguration);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExercisePrescription implements ExercisePrescription {
  const _ExercisePrescription({required this.id, required this.exerciseDefinitionId, this.definition, this.sets, this.repetitions, this.durationSeconds, this.restSeconds, this.distance, this.load, this.loadUnit, this.tempo, this.intensityRPE, this.intensityRIR, this.cadence, this.frequency, this.caloriesBurned, this.resistanceType, this.resistanceQuantity, this.resistanceValue, this.resistanceUnit, this.resistanceSide, this.resistanceEquipmentId, this.resistanceConfiguration});
  factory _ExercisePrescription.fromJson(Map<String, dynamic> json) => _$ExercisePrescriptionFromJson(json);

@override final  int id;
@override final  int exerciseDefinitionId;
@override final  ExerciseDefinition? definition;
@override final  int? sets;
@override final  int? repetitions;
@override final  int? durationSeconds;
@override final  int? restSeconds;
@override final  double? distance;
@override final  double? load;
@override final  String? loadUnit;
@override final  String? tempo;
@override final  double? intensityRPE;
@override final  int? intensityRIR;
@override final  int? cadence;
@override final  String? frequency;
@override final  double? caloriesBurned;
@override final  String? resistanceType;
@override final  int? resistanceQuantity;
@override final  double? resistanceValue;
@override final  String? resistanceUnit;
@override final  String? resistanceSide;
@override final  String? resistanceEquipmentId;
@override final  String? resistanceConfiguration;

/// Create a copy of ExercisePrescription
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExercisePrescriptionCopyWith<_ExercisePrescription> get copyWith => __$ExercisePrescriptionCopyWithImpl<_ExercisePrescription>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExercisePrescriptionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExercisePrescription&&(identical(other.id, id) || other.id == id)&&(identical(other.exerciseDefinitionId, exerciseDefinitionId) || other.exerciseDefinitionId == exerciseDefinitionId)&&(identical(other.definition, definition) || other.definition == definition)&&(identical(other.sets, sets) || other.sets == sets)&&(identical(other.repetitions, repetitions) || other.repetitions == repetitions)&&(identical(other.durationSeconds, durationSeconds) || other.durationSeconds == durationSeconds)&&(identical(other.restSeconds, restSeconds) || other.restSeconds == restSeconds)&&(identical(other.distance, distance) || other.distance == distance)&&(identical(other.load, load) || other.load == load)&&(identical(other.loadUnit, loadUnit) || other.loadUnit == loadUnit)&&(identical(other.tempo, tempo) || other.tempo == tempo)&&(identical(other.intensityRPE, intensityRPE) || other.intensityRPE == intensityRPE)&&(identical(other.intensityRIR, intensityRIR) || other.intensityRIR == intensityRIR)&&(identical(other.cadence, cadence) || other.cadence == cadence)&&(identical(other.frequency, frequency) || other.frequency == frequency)&&(identical(other.caloriesBurned, caloriesBurned) || other.caloriesBurned == caloriesBurned)&&(identical(other.resistanceType, resistanceType) || other.resistanceType == resistanceType)&&(identical(other.resistanceQuantity, resistanceQuantity) || other.resistanceQuantity == resistanceQuantity)&&(identical(other.resistanceValue, resistanceValue) || other.resistanceValue == resistanceValue)&&(identical(other.resistanceUnit, resistanceUnit) || other.resistanceUnit == resistanceUnit)&&(identical(other.resistanceSide, resistanceSide) || other.resistanceSide == resistanceSide)&&(identical(other.resistanceEquipmentId, resistanceEquipmentId) || other.resistanceEquipmentId == resistanceEquipmentId)&&(identical(other.resistanceConfiguration, resistanceConfiguration) || other.resistanceConfiguration == resistanceConfiguration));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,exerciseDefinitionId,definition,sets,repetitions,durationSeconds,restSeconds,distance,load,loadUnit,tempo,intensityRPE,intensityRIR,cadence,frequency,caloriesBurned,resistanceType,resistanceQuantity,resistanceValue,resistanceUnit,resistanceSide,resistanceEquipmentId,resistanceConfiguration]);
}

@override
String toString() {
    return 'ExercisePrescription(id: $id, exerciseDefinitionId: $exerciseDefinitionId, definition: $definition, sets: $sets, repetitions: $repetitions, durationSeconds: $durationSeconds, restSeconds: $restSeconds, distance: $distance, load: $load, loadUnit: $loadUnit, tempo: $tempo, intensityRPE: $intensityRPE, intensityRIR: $intensityRIR, cadence: $cadence, frequency: $frequency, caloriesBurned: $caloriesBurned, resistanceType: $resistanceType, resistanceQuantity: $resistanceQuantity, resistanceValue: $resistanceValue, resistanceUnit: $resistanceUnit, resistanceSide: $resistanceSide, resistanceEquipmentId: $resistanceEquipmentId, resistanceConfiguration: $resistanceConfiguration)';
}


}

/// @nodoc
abstract mixin class _$ExercisePrescriptionCopyWith<$Res> implements $ExercisePrescriptionCopyWith<$Res> {
  factory _$ExercisePrescriptionCopyWith(_ExercisePrescription value, $Res Function(_ExercisePrescription) _then) = __$ExercisePrescriptionCopyWithImpl;
@override @useResult
$Res call({
 int id, int exerciseDefinitionId, ExerciseDefinition? definition, int? sets, int? repetitions, int? durationSeconds, int? restSeconds, double? distance, double? load, String? loadUnit, String? tempo, double? intensityRPE, int? intensityRIR, int? cadence, String? frequency, double? caloriesBurned, String? resistanceType, int? resistanceQuantity, double? resistanceValue, String? resistanceUnit, String? resistanceSide, String? resistanceEquipmentId, String? resistanceConfiguration
});


@override $ExerciseDefinitionCopyWith<$Res>? get definition;

}
/// @nodoc
class __$ExercisePrescriptionCopyWithImpl<$Res>
    implements _$ExercisePrescriptionCopyWith<$Res> {
  __$ExercisePrescriptionCopyWithImpl(this._self, this._then);

  final _ExercisePrescription _self;
  final $Res Function(_ExercisePrescription) _then;

/// Create a copy of ExercisePrescription
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? exerciseDefinitionId = null,Object? definition = freezed,Object? sets = freezed,Object? repetitions = freezed,Object? durationSeconds = freezed,Object? restSeconds = freezed,Object? distance = freezed,Object? load = freezed,Object? loadUnit = freezed,Object? tempo = freezed,Object? intensityRPE = freezed,Object? intensityRIR = freezed,Object? cadence = freezed,Object? frequency = freezed,Object? caloriesBurned = freezed,Object? resistanceType = freezed,Object? resistanceQuantity = freezed,Object? resistanceValue = freezed,Object? resistanceUnit = freezed,Object? resistanceSide = freezed,Object? resistanceEquipmentId = freezed,Object? resistanceConfiguration = freezed,}) {
  return _then(_ExercisePrescription(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,exerciseDefinitionId: null == exerciseDefinitionId ? _self.exerciseDefinitionId : exerciseDefinitionId // ignore: cast_nullable_to_non_nullable
as int,definition: freezed == definition ? _self.definition : definition // ignore: cast_nullable_to_non_nullable
as ExerciseDefinition?,sets: freezed == sets ? _self.sets : sets // ignore: cast_nullable_to_non_nullable
as int?,repetitions: freezed == repetitions ? _self.repetitions : repetitions // ignore: cast_nullable_to_non_nullable
as int?,durationSeconds: freezed == durationSeconds ? _self.durationSeconds : durationSeconds // ignore: cast_nullable_to_non_nullable
as int?,restSeconds: freezed == restSeconds ? _self.restSeconds : restSeconds // ignore: cast_nullable_to_non_nullable
as int?,distance: freezed == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double?,load: freezed == load ? _self.load : load // ignore: cast_nullable_to_non_nullable
as double?,loadUnit: freezed == loadUnit ? _self.loadUnit : loadUnit // ignore: cast_nullable_to_non_nullable
as String?,tempo: freezed == tempo ? _self.tempo : tempo // ignore: cast_nullable_to_non_nullable
as String?,intensityRPE: freezed == intensityRPE ? _self.intensityRPE : intensityRPE // ignore: cast_nullable_to_non_nullable
as double?,intensityRIR: freezed == intensityRIR ? _self.intensityRIR : intensityRIR // ignore: cast_nullable_to_non_nullable
as int?,cadence: freezed == cadence ? _self.cadence : cadence // ignore: cast_nullable_to_non_nullable
as int?,frequency: freezed == frequency ? _self.frequency : frequency // ignore: cast_nullable_to_non_nullable
as String?,caloriesBurned: freezed == caloriesBurned ? _self.caloriesBurned : caloriesBurned // ignore: cast_nullable_to_non_nullable
as double?,resistanceType: freezed == resistanceType ? _self.resistanceType : resistanceType // ignore: cast_nullable_to_non_nullable
as String?,resistanceQuantity: freezed == resistanceQuantity ? _self.resistanceQuantity : resistanceQuantity // ignore: cast_nullable_to_non_nullable
as int?,resistanceValue: freezed == resistanceValue ? _self.resistanceValue : resistanceValue // ignore: cast_nullable_to_non_nullable
as double?,resistanceUnit: freezed == resistanceUnit ? _self.resistanceUnit : resistanceUnit // ignore: cast_nullable_to_non_nullable
as String?,resistanceSide: freezed == resistanceSide ? _self.resistanceSide : resistanceSide // ignore: cast_nullable_to_non_nullable
as String?,resistanceEquipmentId: freezed == resistanceEquipmentId ? _self.resistanceEquipmentId : resistanceEquipmentId // ignore: cast_nullable_to_non_nullable
as String?,resistanceConfiguration: freezed == resistanceConfiguration ? _self.resistanceConfiguration : resistanceConfiguration // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of ExercisePrescription
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$ExerciseDefinitionCopyWith<$Res>? get definition {
    if (_self.definition == null) {
    return null;
  }

  return $ExerciseDefinitionCopyWith<$Res>(_self.definition!, (value) {
    return _then(_self.copyWith(definition: value));
  });
}
}

// dart format on
