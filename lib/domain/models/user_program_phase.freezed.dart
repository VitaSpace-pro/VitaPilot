// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_program_phase.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProgramPhase {

@JsonKey(name: 'program_phase_id') int get programPhaseId;@JsonKey(name: 'fitness_program_id') int get fitnessProgramId;@JsonKey(name: 'training_plan_id') int get trainingPlanId;@JsonKey(name: 'phase_order') int get phaseOrder;@JsonKey(name: 'phase_name') String? get phaseName;@JsonKey(name: 'phase_focus') String? get phaseFocus;@JsonKey(name: 'phase_start_day_offset') int get phaseStartDayOffset;@JsonKey(name: 'duration_weeks_min') int? get durationWeeksMin;@JsonKey(name: 'duration_weeks_max') int? get durationWeeksMax;@JsonKey(name: 'entry_criteria') String? get entryCriteria;@JsonKey(name: 'exit_criteria') String? get exitCriteria;
/// Create a copy of UserProgramPhase
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProgramPhaseCopyWith<UserProgramPhase> get copyWith => _$UserProgramPhaseCopyWithImpl<UserProgramPhase>(this as UserProgramPhase, _$identity);

  /// Serializes this UserProgramPhase to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserProgramPhase;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProgramPhase&&(identical(other.programPhaseId, _this.programPhaseId) || other.programPhaseId == _this.programPhaseId)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.trainingPlanId, _this.trainingPlanId) || other.trainingPlanId == _this.trainingPlanId)&&(identical(other.phaseOrder, _this.phaseOrder) || other.phaseOrder == _this.phaseOrder)&&(identical(other.phaseName, _this.phaseName) || other.phaseName == _this.phaseName)&&(identical(other.phaseFocus, _this.phaseFocus) || other.phaseFocus == _this.phaseFocus)&&(identical(other.phaseStartDayOffset, _this.phaseStartDayOffset) || other.phaseStartDayOffset == _this.phaseStartDayOffset)&&(identical(other.durationWeeksMin, _this.durationWeeksMin) || other.durationWeeksMin == _this.durationWeeksMin)&&(identical(other.durationWeeksMax, _this.durationWeeksMax) || other.durationWeeksMax == _this.durationWeeksMax)&&(identical(other.entryCriteria, _this.entryCriteria) || other.entryCriteria == _this.entryCriteria)&&(identical(other.exitCriteria, _this.exitCriteria) || other.exitCriteria == _this.exitCriteria));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserProgramPhase;
  return Object.hash(runtimeType,_this.programPhaseId,_this.fitnessProgramId,_this.trainingPlanId,_this.phaseOrder,_this.phaseName,_this.phaseFocus,_this.phaseStartDayOffset,_this.durationWeeksMin,_this.durationWeeksMax,_this.entryCriteria,_this.exitCriteria);
}

@override
String toString() {
  final _this = this as UserProgramPhase;
  return 'UserProgramPhase(programPhaseId: ${_this.programPhaseId}, fitnessProgramId: ${_this.fitnessProgramId}, trainingPlanId: ${_this.trainingPlanId}, phaseOrder: ${_this.phaseOrder}, phaseName: ${_this.phaseName}, phaseFocus: ${_this.phaseFocus}, phaseStartDayOffset: ${_this.phaseStartDayOffset}, durationWeeksMin: ${_this.durationWeeksMin}, durationWeeksMax: ${_this.durationWeeksMax}, entryCriteria: ${_this.entryCriteria}, exitCriteria: ${_this.exitCriteria})';
}


}

/// @nodoc
abstract mixin class $UserProgramPhaseCopyWith<$Res>  {
  factory $UserProgramPhaseCopyWith(UserProgramPhase value, $Res Function(UserProgramPhase) _then) = _$UserProgramPhaseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'program_phase_id') int programPhaseId,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'training_plan_id') int trainingPlanId,@JsonKey(name: 'phase_order') int phaseOrder,@JsonKey(name: 'phase_name') String? phaseName,@JsonKey(name: 'phase_focus') String? phaseFocus,@JsonKey(name: 'phase_start_day_offset') int phaseStartDayOffset,@JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,@JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,@JsonKey(name: 'entry_criteria') String? entryCriteria,@JsonKey(name: 'exit_criteria') String? exitCriteria
});




}
/// @nodoc
class _$UserProgramPhaseCopyWithImpl<$Res>
    implements $UserProgramPhaseCopyWith<$Res> {
  _$UserProgramPhaseCopyWithImpl(this._self, this._then);

  final UserProgramPhase _self;
  final $Res Function(UserProgramPhase) _then;

/// Create a copy of UserProgramPhase
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? programPhaseId = null,Object? fitnessProgramId = null,Object? trainingPlanId = null,Object? phaseOrder = null,Object? phaseName = freezed,Object? phaseFocus = freezed,Object? phaseStartDayOffset = null,Object? durationWeeksMin = freezed,Object? durationWeeksMax = freezed,Object? entryCriteria = freezed,Object? exitCriteria = freezed,}) {
  return _then(UserProgramPhase(
programPhaseId: null == programPhaseId ? _self.programPhaseId : programPhaseId // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,trainingPlanId: null == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int,phaseOrder: null == phaseOrder ? _self.phaseOrder : phaseOrder // ignore: cast_nullable_to_non_nullable
as int,phaseName: freezed == phaseName ? _self.phaseName : phaseName // ignore: cast_nullable_to_non_nullable
as String?,phaseFocus: freezed == phaseFocus ? _self.phaseFocus : phaseFocus // ignore: cast_nullable_to_non_nullable
as String?,phaseStartDayOffset: null == phaseStartDayOffset ? _self.phaseStartDayOffset : phaseStartDayOffset // ignore: cast_nullable_to_non_nullable
as int,durationWeeksMin: freezed == durationWeeksMin ? _self.durationWeeksMin : durationWeeksMin // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMax: freezed == durationWeeksMax ? _self.durationWeeksMax : durationWeeksMax // ignore: cast_nullable_to_non_nullable
as int?,entryCriteria: freezed == entryCriteria ? _self.entryCriteria : entryCriteria // ignore: cast_nullable_to_non_nullable
as String?,exitCriteria: freezed == exitCriteria ? _self.exitCriteria : exitCriteria // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProgramPhase].
extension UserProgramPhasePatterns on UserProgramPhase {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProgramPhase value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProgramPhase() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProgramPhase value)  $default,){
final _that = this;
switch (_that) {
case _UserProgramPhase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProgramPhase value)?  $default,){
final _that = this;
switch (_that) {
case _UserProgramPhase() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'program_phase_id')  int programPhaseId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'training_plan_id')  int trainingPlanId, @JsonKey(name: 'phase_order')  int phaseOrder, @JsonKey(name: 'phase_name')  String? phaseName, @JsonKey(name: 'phase_focus')  String? phaseFocus, @JsonKey(name: 'phase_start_day_offset')  int phaseStartDayOffset, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'entry_criteria')  String? entryCriteria, @JsonKey(name: 'exit_criteria')  String? exitCriteria)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProgramPhase() when $default != null:
return $default(_that.programPhaseId,_that.fitnessProgramId,_that.trainingPlanId,_that.phaseOrder,_that.phaseName,_that.phaseFocus,_that.phaseStartDayOffset,_that.durationWeeksMin,_that.durationWeeksMax,_that.entryCriteria,_that.exitCriteria);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'program_phase_id')  int programPhaseId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'training_plan_id')  int trainingPlanId, @JsonKey(name: 'phase_order')  int phaseOrder, @JsonKey(name: 'phase_name')  String? phaseName, @JsonKey(name: 'phase_focus')  String? phaseFocus, @JsonKey(name: 'phase_start_day_offset')  int phaseStartDayOffset, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'entry_criteria')  String? entryCriteria, @JsonKey(name: 'exit_criteria')  String? exitCriteria)  $default,) {final _that = this;
switch (_that) {
case _UserProgramPhase():
return $default(_that.programPhaseId,_that.fitnessProgramId,_that.trainingPlanId,_that.phaseOrder,_that.phaseName,_that.phaseFocus,_that.phaseStartDayOffset,_that.durationWeeksMin,_that.durationWeeksMax,_that.entryCriteria,_that.exitCriteria);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'program_phase_id')  int programPhaseId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'training_plan_id')  int trainingPlanId, @JsonKey(name: 'phase_order')  int phaseOrder, @JsonKey(name: 'phase_name')  String? phaseName, @JsonKey(name: 'phase_focus')  String? phaseFocus, @JsonKey(name: 'phase_start_day_offset')  int phaseStartDayOffset, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'entry_criteria')  String? entryCriteria, @JsonKey(name: 'exit_criteria')  String? exitCriteria)?  $default,) {final _that = this;
switch (_that) {
case _UserProgramPhase() when $default != null:
return $default(_that.programPhaseId,_that.fitnessProgramId,_that.trainingPlanId,_that.phaseOrder,_that.phaseName,_that.phaseFocus,_that.phaseStartDayOffset,_that.durationWeeksMin,_that.durationWeeksMax,_that.entryCriteria,_that.exitCriteria);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProgramPhase implements UserProgramPhase {
  const _UserProgramPhase({@JsonKey(name: 'program_phase_id') required this.programPhaseId, @JsonKey(name: 'fitness_program_id') required this.fitnessProgramId, @JsonKey(name: 'training_plan_id') required this.trainingPlanId, @JsonKey(name: 'phase_order') required this.phaseOrder, @JsonKey(name: 'phase_name') this.phaseName, @JsonKey(name: 'phase_focus') this.phaseFocus, @JsonKey(name: 'phase_start_day_offset') this.phaseStartDayOffset = 0, @JsonKey(name: 'duration_weeks_min') this.durationWeeksMin, @JsonKey(name: 'duration_weeks_max') this.durationWeeksMax, @JsonKey(name: 'entry_criteria') this.entryCriteria, @JsonKey(name: 'exit_criteria') this.exitCriteria});
  factory _UserProgramPhase.fromJson(Map<String, dynamic> json) => _$UserProgramPhaseFromJson(json);

@override@JsonKey(name: 'program_phase_id') final  int programPhaseId;
@override@JsonKey(name: 'fitness_program_id') final  int fitnessProgramId;
@override@JsonKey(name: 'training_plan_id') final  int trainingPlanId;
@override@JsonKey(name: 'phase_order') final  int phaseOrder;
@override@JsonKey(name: 'phase_name') final  String? phaseName;
@override@JsonKey(name: 'phase_focus') final  String? phaseFocus;
@override@JsonKey(name: 'phase_start_day_offset') final  int phaseStartDayOffset;
@override@JsonKey(name: 'duration_weeks_min') final  int? durationWeeksMin;
@override@JsonKey(name: 'duration_weeks_max') final  int? durationWeeksMax;
@override@JsonKey(name: 'entry_criteria') final  String? entryCriteria;
@override@JsonKey(name: 'exit_criteria') final  String? exitCriteria;

/// Create a copy of UserProgramPhase
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProgramPhaseCopyWith<_UserProgramPhase> get copyWith => __$UserProgramPhaseCopyWithImpl<_UserProgramPhase>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProgramPhaseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProgramPhase&&(identical(other.programPhaseId, programPhaseId) || other.programPhaseId == programPhaseId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.trainingPlanId, trainingPlanId) || other.trainingPlanId == trainingPlanId)&&(identical(other.phaseOrder, phaseOrder) || other.phaseOrder == phaseOrder)&&(identical(other.phaseName, phaseName) || other.phaseName == phaseName)&&(identical(other.phaseFocus, phaseFocus) || other.phaseFocus == phaseFocus)&&(identical(other.phaseStartDayOffset, phaseStartDayOffset) || other.phaseStartDayOffset == phaseStartDayOffset)&&(identical(other.durationWeeksMin, durationWeeksMin) || other.durationWeeksMin == durationWeeksMin)&&(identical(other.durationWeeksMax, durationWeeksMax) || other.durationWeeksMax == durationWeeksMax)&&(identical(other.entryCriteria, entryCriteria) || other.entryCriteria == entryCriteria)&&(identical(other.exitCriteria, exitCriteria) || other.exitCriteria == exitCriteria));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,programPhaseId,fitnessProgramId,trainingPlanId,phaseOrder,phaseName,phaseFocus,phaseStartDayOffset,durationWeeksMin,durationWeeksMax,entryCriteria,exitCriteria);
}

@override
String toString() {
    return 'UserProgramPhase(programPhaseId: $programPhaseId, fitnessProgramId: $fitnessProgramId, trainingPlanId: $trainingPlanId, phaseOrder: $phaseOrder, phaseName: $phaseName, phaseFocus: $phaseFocus, phaseStartDayOffset: $phaseStartDayOffset, durationWeeksMin: $durationWeeksMin, durationWeeksMax: $durationWeeksMax, entryCriteria: $entryCriteria, exitCriteria: $exitCriteria)';
}


}

/// @nodoc
abstract mixin class _$UserProgramPhaseCopyWith<$Res> implements $UserProgramPhaseCopyWith<$Res> {
  factory _$UserProgramPhaseCopyWith(_UserProgramPhase value, $Res Function(_UserProgramPhase) _then) = __$UserProgramPhaseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'program_phase_id') int programPhaseId,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'training_plan_id') int trainingPlanId,@JsonKey(name: 'phase_order') int phaseOrder,@JsonKey(name: 'phase_name') String? phaseName,@JsonKey(name: 'phase_focus') String? phaseFocus,@JsonKey(name: 'phase_start_day_offset') int phaseStartDayOffset,@JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,@JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,@JsonKey(name: 'entry_criteria') String? entryCriteria,@JsonKey(name: 'exit_criteria') String? exitCriteria
});




}
/// @nodoc
class __$UserProgramPhaseCopyWithImpl<$Res>
    implements _$UserProgramPhaseCopyWith<$Res> {
  __$UserProgramPhaseCopyWithImpl(this._self, this._then);

  final _UserProgramPhase _self;
  final $Res Function(_UserProgramPhase) _then;

/// Create a copy of UserProgramPhase
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? programPhaseId = null,Object? fitnessProgramId = null,Object? trainingPlanId = null,Object? phaseOrder = null,Object? phaseName = freezed,Object? phaseFocus = freezed,Object? phaseStartDayOffset = null,Object? durationWeeksMin = freezed,Object? durationWeeksMax = freezed,Object? entryCriteria = freezed,Object? exitCriteria = freezed,}) {
  return _then(_UserProgramPhase(
programPhaseId: null == programPhaseId ? _self.programPhaseId : programPhaseId // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,trainingPlanId: null == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int,phaseOrder: null == phaseOrder ? _self.phaseOrder : phaseOrder // ignore: cast_nullable_to_non_nullable
as int,phaseName: freezed == phaseName ? _self.phaseName : phaseName // ignore: cast_nullable_to_non_nullable
as String?,phaseFocus: freezed == phaseFocus ? _self.phaseFocus : phaseFocus // ignore: cast_nullable_to_non_nullable
as String?,phaseStartDayOffset: null == phaseStartDayOffset ? _self.phaseStartDayOffset : phaseStartDayOffset // ignore: cast_nullable_to_non_nullable
as int,durationWeeksMin: freezed == durationWeeksMin ? _self.durationWeeksMin : durationWeeksMin // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMax: freezed == durationWeeksMax ? _self.durationWeeksMax : durationWeeksMax // ignore: cast_nullable_to_non_nullable
as int?,entryCriteria: freezed == entryCriteria ? _self.entryCriteria : entryCriteria // ignore: cast_nullable_to_non_nullable
as String?,exitCriteria: freezed == exitCriteria ? _self.exitCriteria : exitCriteria // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
