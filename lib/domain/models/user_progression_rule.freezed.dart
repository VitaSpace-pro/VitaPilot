// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_progression_rule.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserProgressionRule {

@JsonKey(name: 'progression_rule_id') int get progressionRuleId;@JsonKey(name: 'applies_to_type') String get appliesToType;@JsonKey(name: 'applies_to_id') int get appliesToId; String get scope;@JsonKey(name: 'scope_detail', readValue: readStringList) List<String> get scopeDetail;@JsonKey(name: 'target_body_region') String? get targetBodyRegion;@JsonKey(name: 'target_exercise_ids', readValue: readIntList) List<int> get targetExerciseIds;@JsonKey(name: 'target_set_types', readValue: readNullableStringList) List<String> get targetSetTypes;@JsonKey(name: 'application_timing') String get applicationTiming;@JsonKey(name: 'rule_kind') String get ruleKind;@JsonKey(name: 'trigger_type') String get triggerType;@JsonKey(name: 'completion_criterion') String get completionCriterion;@JsonKey(name: 'trigger_value_min') double? get triggerValueMin;@JsonKey(name: 'trigger_value_max') double? get triggerValueMax;@JsonKey(name: 'trigger_unit') String? get triggerUnit;@JsonKey(name: 'window_sessions') int get windowSessions;@JsonKey(name: 'max_rpe') double? get maxRpe;@JsonKey(name: 'min_adherence_percent') double? get minAdherencePercent;@JsonKey(name: 'min_rir') int? get minRir;@JsonKey(name: 'action_type') String get actionType;@JsonKey(name: 'load_base') String get loadBase;@JsonKey(name: 'action_value_min') double? get actionValueMin;@JsonKey(name: 'action_value_max') double? get actionValueMax;@JsonKey(name: 'action_unit') String? get actionUnit;@JsonKey(name: 'rounding_increment') double? get roundingIncrement;@JsonKey(name: 'set_volume_modifier_percent') double? get setVolumeModifierPercent;@JsonKey(name: 'target_swap_exercise_id') int? get targetSwapExerciseId;@JsonKey(name: 'macro_transition_program_id') int? get macroTransitionProgramId;@JsonKey(name: 'macro_transition_plan_id') int? get macroTransitionPlanId;@JsonKey(name: 'rule_priority') int get rulePriority;@JsonKey(name: 'rule_order') int? get ruleOrder;@JsonKey(name: 'rule_text') String get ruleText;@JsonKey(name: 'coaching_guidance') String? get coachingGuidance;
/// Create a copy of UserProgressionRule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserProgressionRuleCopyWith<UserProgressionRule> get copyWith => _$UserProgressionRuleCopyWithImpl<UserProgressionRule>(this as UserProgressionRule, _$identity);

  /// Serializes this UserProgressionRule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserProgressionRule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserProgressionRule&&(identical(other.progressionRuleId, _this.progressionRuleId) || other.progressionRuleId == _this.progressionRuleId)&&(identical(other.appliesToType, _this.appliesToType) || other.appliesToType == _this.appliesToType)&&(identical(other.appliesToId, _this.appliesToId) || other.appliesToId == _this.appliesToId)&&(identical(other.scope, _this.scope) || other.scope == _this.scope)&&const DeepCollectionEquality().equals(other.scopeDetail, _this.scopeDetail)&&(identical(other.targetBodyRegion, _this.targetBodyRegion) || other.targetBodyRegion == _this.targetBodyRegion)&&const DeepCollectionEquality().equals(other.targetExerciseIds, _this.targetExerciseIds)&&const DeepCollectionEquality().equals(other.targetSetTypes, _this.targetSetTypes)&&(identical(other.applicationTiming, _this.applicationTiming) || other.applicationTiming == _this.applicationTiming)&&(identical(other.ruleKind, _this.ruleKind) || other.ruleKind == _this.ruleKind)&&(identical(other.triggerType, _this.triggerType) || other.triggerType == _this.triggerType)&&(identical(other.completionCriterion, _this.completionCriterion) || other.completionCriterion == _this.completionCriterion)&&(identical(other.triggerValueMin, _this.triggerValueMin) || other.triggerValueMin == _this.triggerValueMin)&&(identical(other.triggerValueMax, _this.triggerValueMax) || other.triggerValueMax == _this.triggerValueMax)&&(identical(other.triggerUnit, _this.triggerUnit) || other.triggerUnit == _this.triggerUnit)&&(identical(other.windowSessions, _this.windowSessions) || other.windowSessions == _this.windowSessions)&&(identical(other.maxRpe, _this.maxRpe) || other.maxRpe == _this.maxRpe)&&(identical(other.minAdherencePercent, _this.minAdherencePercent) || other.minAdherencePercent == _this.minAdherencePercent)&&(identical(other.minRir, _this.minRir) || other.minRir == _this.minRir)&&(identical(other.actionType, _this.actionType) || other.actionType == _this.actionType)&&(identical(other.loadBase, _this.loadBase) || other.loadBase == _this.loadBase)&&(identical(other.actionValueMin, _this.actionValueMin) || other.actionValueMin == _this.actionValueMin)&&(identical(other.actionValueMax, _this.actionValueMax) || other.actionValueMax == _this.actionValueMax)&&(identical(other.actionUnit, _this.actionUnit) || other.actionUnit == _this.actionUnit)&&(identical(other.roundingIncrement, _this.roundingIncrement) || other.roundingIncrement == _this.roundingIncrement)&&(identical(other.setVolumeModifierPercent, _this.setVolumeModifierPercent) || other.setVolumeModifierPercent == _this.setVolumeModifierPercent)&&(identical(other.targetSwapExerciseId, _this.targetSwapExerciseId) || other.targetSwapExerciseId == _this.targetSwapExerciseId)&&(identical(other.macroTransitionProgramId, _this.macroTransitionProgramId) || other.macroTransitionProgramId == _this.macroTransitionProgramId)&&(identical(other.macroTransitionPlanId, _this.macroTransitionPlanId) || other.macroTransitionPlanId == _this.macroTransitionPlanId)&&(identical(other.rulePriority, _this.rulePriority) || other.rulePriority == _this.rulePriority)&&(identical(other.ruleOrder, _this.ruleOrder) || other.ruleOrder == _this.ruleOrder)&&(identical(other.ruleText, _this.ruleText) || other.ruleText == _this.ruleText)&&(identical(other.coachingGuidance, _this.coachingGuidance) || other.coachingGuidance == _this.coachingGuidance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserProgressionRule;
  return Object.hashAll([runtimeType,_this.progressionRuleId,_this.appliesToType,_this.appliesToId,_this.scope,const DeepCollectionEquality().hash(_this.scopeDetail),_this.targetBodyRegion,const DeepCollectionEquality().hash(_this.targetExerciseIds),const DeepCollectionEquality().hash(_this.targetSetTypes),_this.applicationTiming,_this.ruleKind,_this.triggerType,_this.completionCriterion,_this.triggerValueMin,_this.triggerValueMax,_this.triggerUnit,_this.windowSessions,_this.maxRpe,_this.minAdherencePercent,_this.minRir,_this.actionType,_this.loadBase,_this.actionValueMin,_this.actionValueMax,_this.actionUnit,_this.roundingIncrement,_this.setVolumeModifierPercent,_this.targetSwapExerciseId,_this.macroTransitionProgramId,_this.macroTransitionPlanId,_this.rulePriority,_this.ruleOrder,_this.ruleText,_this.coachingGuidance]);
}

@override
String toString() {
  final _this = this as UserProgressionRule;
  return 'UserProgressionRule(progressionRuleId: ${_this.progressionRuleId}, appliesToType: ${_this.appliesToType}, appliesToId: ${_this.appliesToId}, scope: ${_this.scope}, scopeDetail: ${_this.scopeDetail}, targetBodyRegion: ${_this.targetBodyRegion}, targetExerciseIds: ${_this.targetExerciseIds}, targetSetTypes: ${_this.targetSetTypes}, applicationTiming: ${_this.applicationTiming}, ruleKind: ${_this.ruleKind}, triggerType: ${_this.triggerType}, completionCriterion: ${_this.completionCriterion}, triggerValueMin: ${_this.triggerValueMin}, triggerValueMax: ${_this.triggerValueMax}, triggerUnit: ${_this.triggerUnit}, windowSessions: ${_this.windowSessions}, maxRpe: ${_this.maxRpe}, minAdherencePercent: ${_this.minAdherencePercent}, minRir: ${_this.minRir}, actionType: ${_this.actionType}, loadBase: ${_this.loadBase}, actionValueMin: ${_this.actionValueMin}, actionValueMax: ${_this.actionValueMax}, actionUnit: ${_this.actionUnit}, roundingIncrement: ${_this.roundingIncrement}, setVolumeModifierPercent: ${_this.setVolumeModifierPercent}, targetSwapExerciseId: ${_this.targetSwapExerciseId}, macroTransitionProgramId: ${_this.macroTransitionProgramId}, macroTransitionPlanId: ${_this.macroTransitionPlanId}, rulePriority: ${_this.rulePriority}, ruleOrder: ${_this.ruleOrder}, ruleText: ${_this.ruleText}, coachingGuidance: ${_this.coachingGuidance})';
}


}

/// @nodoc
abstract mixin class $UserProgressionRuleCopyWith<$Res>  {
  factory $UserProgressionRuleCopyWith(UserProgressionRule value, $Res Function(UserProgressionRule) _then) = _$UserProgressionRuleCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'progression_rule_id') int progressionRuleId,@JsonKey(name: 'applies_to_type') String appliesToType,@JsonKey(name: 'applies_to_id') int appliesToId, String scope,@JsonKey(name: 'scope_detail', readValue: readStringList) List<String> scopeDetail,@JsonKey(name: 'target_body_region') String? targetBodyRegion,@JsonKey(name: 'target_exercise_ids', readValue: readIntList) List<int> targetExerciseIds,@JsonKey(name: 'target_set_types', readValue: readNullableStringList) List<String> targetSetTypes,@JsonKey(name: 'application_timing') String applicationTiming,@JsonKey(name: 'rule_kind') String ruleKind,@JsonKey(name: 'trigger_type') String triggerType,@JsonKey(name: 'completion_criterion') String completionCriterion,@JsonKey(name: 'trigger_value_min') double? triggerValueMin,@JsonKey(name: 'trigger_value_max') double? triggerValueMax,@JsonKey(name: 'trigger_unit') String? triggerUnit,@JsonKey(name: 'window_sessions') int windowSessions,@JsonKey(name: 'max_rpe') double? maxRpe,@JsonKey(name: 'min_adherence_percent') double? minAdherencePercent,@JsonKey(name: 'min_rir') int? minRir,@JsonKey(name: 'action_type') String actionType,@JsonKey(name: 'load_base') String loadBase,@JsonKey(name: 'action_value_min') double? actionValueMin,@JsonKey(name: 'action_value_max') double? actionValueMax,@JsonKey(name: 'action_unit') String? actionUnit,@JsonKey(name: 'rounding_increment') double? roundingIncrement,@JsonKey(name: 'set_volume_modifier_percent') double? setVolumeModifierPercent,@JsonKey(name: 'target_swap_exercise_id') int? targetSwapExerciseId,@JsonKey(name: 'macro_transition_program_id') int? macroTransitionProgramId,@JsonKey(name: 'macro_transition_plan_id') int? macroTransitionPlanId,@JsonKey(name: 'rule_priority') int rulePriority,@JsonKey(name: 'rule_order') int? ruleOrder,@JsonKey(name: 'rule_text') String ruleText,@JsonKey(name: 'coaching_guidance') String? coachingGuidance
});




}
/// @nodoc
class _$UserProgressionRuleCopyWithImpl<$Res>
    implements $UserProgressionRuleCopyWith<$Res> {
  _$UserProgressionRuleCopyWithImpl(this._self, this._then);

  final UserProgressionRule _self;
  final $Res Function(UserProgressionRule) _then;

/// Create a copy of UserProgressionRule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? progressionRuleId = null,Object? appliesToType = null,Object? appliesToId = null,Object? scope = null,Object? scopeDetail = null,Object? targetBodyRegion = freezed,Object? targetExerciseIds = null,Object? targetSetTypes = null,Object? applicationTiming = null,Object? ruleKind = null,Object? triggerType = null,Object? completionCriterion = null,Object? triggerValueMin = freezed,Object? triggerValueMax = freezed,Object? triggerUnit = freezed,Object? windowSessions = null,Object? maxRpe = freezed,Object? minAdherencePercent = freezed,Object? minRir = freezed,Object? actionType = null,Object? loadBase = null,Object? actionValueMin = freezed,Object? actionValueMax = freezed,Object? actionUnit = freezed,Object? roundingIncrement = freezed,Object? setVolumeModifierPercent = freezed,Object? targetSwapExerciseId = freezed,Object? macroTransitionProgramId = freezed,Object? macroTransitionPlanId = freezed,Object? rulePriority = null,Object? ruleOrder = freezed,Object? ruleText = null,Object? coachingGuidance = freezed,}) {
  return _then(UserProgressionRule(
progressionRuleId: null == progressionRuleId ? _self.progressionRuleId : progressionRuleId // ignore: cast_nullable_to_non_nullable
as int,appliesToType: null == appliesToType ? _self.appliesToType : appliesToType // ignore: cast_nullable_to_non_nullable
as String,appliesToId: null == appliesToId ? _self.appliesToId : appliesToId // ignore: cast_nullable_to_non_nullable
as int,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,scopeDetail: null == scopeDetail ? _self.scopeDetail : scopeDetail // ignore: cast_nullable_to_non_nullable
as List<String>,targetBodyRegion: freezed == targetBodyRegion ? _self.targetBodyRegion : targetBodyRegion // ignore: cast_nullable_to_non_nullable
as String?,targetExerciseIds: null == targetExerciseIds ? _self.targetExerciseIds : targetExerciseIds // ignore: cast_nullable_to_non_nullable
as List<int>,targetSetTypes: null == targetSetTypes ? _self.targetSetTypes : targetSetTypes // ignore: cast_nullable_to_non_nullable
as List<String>,applicationTiming: null == applicationTiming ? _self.applicationTiming : applicationTiming // ignore: cast_nullable_to_non_nullable
as String,ruleKind: null == ruleKind ? _self.ruleKind : ruleKind // ignore: cast_nullable_to_non_nullable
as String,triggerType: null == triggerType ? _self.triggerType : triggerType // ignore: cast_nullable_to_non_nullable
as String,completionCriterion: null == completionCriterion ? _self.completionCriterion : completionCriterion // ignore: cast_nullable_to_non_nullable
as String,triggerValueMin: freezed == triggerValueMin ? _self.triggerValueMin : triggerValueMin // ignore: cast_nullable_to_non_nullable
as double?,triggerValueMax: freezed == triggerValueMax ? _self.triggerValueMax : triggerValueMax // ignore: cast_nullable_to_non_nullable
as double?,triggerUnit: freezed == triggerUnit ? _self.triggerUnit : triggerUnit // ignore: cast_nullable_to_non_nullable
as String?,windowSessions: null == windowSessions ? _self.windowSessions : windowSessions // ignore: cast_nullable_to_non_nullable
as int,maxRpe: freezed == maxRpe ? _self.maxRpe : maxRpe // ignore: cast_nullable_to_non_nullable
as double?,minAdherencePercent: freezed == minAdherencePercent ? _self.minAdherencePercent : minAdherencePercent // ignore: cast_nullable_to_non_nullable
as double?,minRir: freezed == minRir ? _self.minRir : minRir // ignore: cast_nullable_to_non_nullable
as int?,actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String,loadBase: null == loadBase ? _self.loadBase : loadBase // ignore: cast_nullable_to_non_nullable
as String,actionValueMin: freezed == actionValueMin ? _self.actionValueMin : actionValueMin // ignore: cast_nullable_to_non_nullable
as double?,actionValueMax: freezed == actionValueMax ? _self.actionValueMax : actionValueMax // ignore: cast_nullable_to_non_nullable
as double?,actionUnit: freezed == actionUnit ? _self.actionUnit : actionUnit // ignore: cast_nullable_to_non_nullable
as String?,roundingIncrement: freezed == roundingIncrement ? _self.roundingIncrement : roundingIncrement // ignore: cast_nullable_to_non_nullable
as double?,setVolumeModifierPercent: freezed == setVolumeModifierPercent ? _self.setVolumeModifierPercent : setVolumeModifierPercent // ignore: cast_nullable_to_non_nullable
as double?,targetSwapExerciseId: freezed == targetSwapExerciseId ? _self.targetSwapExerciseId : targetSwapExerciseId // ignore: cast_nullable_to_non_nullable
as int?,macroTransitionProgramId: freezed == macroTransitionProgramId ? _self.macroTransitionProgramId : macroTransitionProgramId // ignore: cast_nullable_to_non_nullable
as int?,macroTransitionPlanId: freezed == macroTransitionPlanId ? _self.macroTransitionPlanId : macroTransitionPlanId // ignore: cast_nullable_to_non_nullable
as int?,rulePriority: null == rulePriority ? _self.rulePriority : rulePriority // ignore: cast_nullable_to_non_nullable
as int,ruleOrder: freezed == ruleOrder ? _self.ruleOrder : ruleOrder // ignore: cast_nullable_to_non_nullable
as int?,ruleText: null == ruleText ? _self.ruleText : ruleText // ignore: cast_nullable_to_non_nullable
as String,coachingGuidance: freezed == coachingGuidance ? _self.coachingGuidance : coachingGuidance // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserProgressionRule].
extension UserProgressionRulePatterns on UserProgressionRule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserProgressionRule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserProgressionRule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserProgressionRule value)  $default,){
final _that = this;
switch (_that) {
case _UserProgressionRule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserProgressionRule value)?  $default,){
final _that = this;
switch (_that) {
case _UserProgressionRule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'progression_rule_id')  int progressionRuleId, @JsonKey(name: 'applies_to_type')  String appliesToType, @JsonKey(name: 'applies_to_id')  int appliesToId,  String scope, @JsonKey(name: 'scope_detail', readValue: readStringList)  List<String> scopeDetail, @JsonKey(name: 'target_body_region')  String? targetBodyRegion, @JsonKey(name: 'target_exercise_ids', readValue: readIntList)  List<int> targetExerciseIds, @JsonKey(name: 'target_set_types', readValue: readNullableStringList)  List<String> targetSetTypes, @JsonKey(name: 'application_timing')  String applicationTiming, @JsonKey(name: 'rule_kind')  String ruleKind, @JsonKey(name: 'trigger_type')  String triggerType, @JsonKey(name: 'completion_criterion')  String completionCriterion, @JsonKey(name: 'trigger_value_min')  double? triggerValueMin, @JsonKey(name: 'trigger_value_max')  double? triggerValueMax, @JsonKey(name: 'trigger_unit')  String? triggerUnit, @JsonKey(name: 'window_sessions')  int windowSessions, @JsonKey(name: 'max_rpe')  double? maxRpe, @JsonKey(name: 'min_adherence_percent')  double? minAdherencePercent, @JsonKey(name: 'min_rir')  int? minRir, @JsonKey(name: 'action_type')  String actionType, @JsonKey(name: 'load_base')  String loadBase, @JsonKey(name: 'action_value_min')  double? actionValueMin, @JsonKey(name: 'action_value_max')  double? actionValueMax, @JsonKey(name: 'action_unit')  String? actionUnit, @JsonKey(name: 'rounding_increment')  double? roundingIncrement, @JsonKey(name: 'set_volume_modifier_percent')  double? setVolumeModifierPercent, @JsonKey(name: 'target_swap_exercise_id')  int? targetSwapExerciseId, @JsonKey(name: 'macro_transition_program_id')  int? macroTransitionProgramId, @JsonKey(name: 'macro_transition_plan_id')  int? macroTransitionPlanId, @JsonKey(name: 'rule_priority')  int rulePriority, @JsonKey(name: 'rule_order')  int? ruleOrder, @JsonKey(name: 'rule_text')  String ruleText, @JsonKey(name: 'coaching_guidance')  String? coachingGuidance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserProgressionRule() when $default != null:
return $default(_that.progressionRuleId,_that.appliesToType,_that.appliesToId,_that.scope,_that.scopeDetail,_that.targetBodyRegion,_that.targetExerciseIds,_that.targetSetTypes,_that.applicationTiming,_that.ruleKind,_that.triggerType,_that.completionCriterion,_that.triggerValueMin,_that.triggerValueMax,_that.triggerUnit,_that.windowSessions,_that.maxRpe,_that.minAdherencePercent,_that.minRir,_that.actionType,_that.loadBase,_that.actionValueMin,_that.actionValueMax,_that.actionUnit,_that.roundingIncrement,_that.setVolumeModifierPercent,_that.targetSwapExerciseId,_that.macroTransitionProgramId,_that.macroTransitionPlanId,_that.rulePriority,_that.ruleOrder,_that.ruleText,_that.coachingGuidance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'progression_rule_id')  int progressionRuleId, @JsonKey(name: 'applies_to_type')  String appliesToType, @JsonKey(name: 'applies_to_id')  int appliesToId,  String scope, @JsonKey(name: 'scope_detail', readValue: readStringList)  List<String> scopeDetail, @JsonKey(name: 'target_body_region')  String? targetBodyRegion, @JsonKey(name: 'target_exercise_ids', readValue: readIntList)  List<int> targetExerciseIds, @JsonKey(name: 'target_set_types', readValue: readNullableStringList)  List<String> targetSetTypes, @JsonKey(name: 'application_timing')  String applicationTiming, @JsonKey(name: 'rule_kind')  String ruleKind, @JsonKey(name: 'trigger_type')  String triggerType, @JsonKey(name: 'completion_criterion')  String completionCriterion, @JsonKey(name: 'trigger_value_min')  double? triggerValueMin, @JsonKey(name: 'trigger_value_max')  double? triggerValueMax, @JsonKey(name: 'trigger_unit')  String? triggerUnit, @JsonKey(name: 'window_sessions')  int windowSessions, @JsonKey(name: 'max_rpe')  double? maxRpe, @JsonKey(name: 'min_adherence_percent')  double? minAdherencePercent, @JsonKey(name: 'min_rir')  int? minRir, @JsonKey(name: 'action_type')  String actionType, @JsonKey(name: 'load_base')  String loadBase, @JsonKey(name: 'action_value_min')  double? actionValueMin, @JsonKey(name: 'action_value_max')  double? actionValueMax, @JsonKey(name: 'action_unit')  String? actionUnit, @JsonKey(name: 'rounding_increment')  double? roundingIncrement, @JsonKey(name: 'set_volume_modifier_percent')  double? setVolumeModifierPercent, @JsonKey(name: 'target_swap_exercise_id')  int? targetSwapExerciseId, @JsonKey(name: 'macro_transition_program_id')  int? macroTransitionProgramId, @JsonKey(name: 'macro_transition_plan_id')  int? macroTransitionPlanId, @JsonKey(name: 'rule_priority')  int rulePriority, @JsonKey(name: 'rule_order')  int? ruleOrder, @JsonKey(name: 'rule_text')  String ruleText, @JsonKey(name: 'coaching_guidance')  String? coachingGuidance)  $default,) {final _that = this;
switch (_that) {
case _UserProgressionRule():
return $default(_that.progressionRuleId,_that.appliesToType,_that.appliesToId,_that.scope,_that.scopeDetail,_that.targetBodyRegion,_that.targetExerciseIds,_that.targetSetTypes,_that.applicationTiming,_that.ruleKind,_that.triggerType,_that.completionCriterion,_that.triggerValueMin,_that.triggerValueMax,_that.triggerUnit,_that.windowSessions,_that.maxRpe,_that.minAdherencePercent,_that.minRir,_that.actionType,_that.loadBase,_that.actionValueMin,_that.actionValueMax,_that.actionUnit,_that.roundingIncrement,_that.setVolumeModifierPercent,_that.targetSwapExerciseId,_that.macroTransitionProgramId,_that.macroTransitionPlanId,_that.rulePriority,_that.ruleOrder,_that.ruleText,_that.coachingGuidance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'progression_rule_id')  int progressionRuleId, @JsonKey(name: 'applies_to_type')  String appliesToType, @JsonKey(name: 'applies_to_id')  int appliesToId,  String scope, @JsonKey(name: 'scope_detail', readValue: readStringList)  List<String> scopeDetail, @JsonKey(name: 'target_body_region')  String? targetBodyRegion, @JsonKey(name: 'target_exercise_ids', readValue: readIntList)  List<int> targetExerciseIds, @JsonKey(name: 'target_set_types', readValue: readNullableStringList)  List<String> targetSetTypes, @JsonKey(name: 'application_timing')  String applicationTiming, @JsonKey(name: 'rule_kind')  String ruleKind, @JsonKey(name: 'trigger_type')  String triggerType, @JsonKey(name: 'completion_criterion')  String completionCriterion, @JsonKey(name: 'trigger_value_min')  double? triggerValueMin, @JsonKey(name: 'trigger_value_max')  double? triggerValueMax, @JsonKey(name: 'trigger_unit')  String? triggerUnit, @JsonKey(name: 'window_sessions')  int windowSessions, @JsonKey(name: 'max_rpe')  double? maxRpe, @JsonKey(name: 'min_adherence_percent')  double? minAdherencePercent, @JsonKey(name: 'min_rir')  int? minRir, @JsonKey(name: 'action_type')  String actionType, @JsonKey(name: 'load_base')  String loadBase, @JsonKey(name: 'action_value_min')  double? actionValueMin, @JsonKey(name: 'action_value_max')  double? actionValueMax, @JsonKey(name: 'action_unit')  String? actionUnit, @JsonKey(name: 'rounding_increment')  double? roundingIncrement, @JsonKey(name: 'set_volume_modifier_percent')  double? setVolumeModifierPercent, @JsonKey(name: 'target_swap_exercise_id')  int? targetSwapExerciseId, @JsonKey(name: 'macro_transition_program_id')  int? macroTransitionProgramId, @JsonKey(name: 'macro_transition_plan_id')  int? macroTransitionPlanId, @JsonKey(name: 'rule_priority')  int rulePriority, @JsonKey(name: 'rule_order')  int? ruleOrder, @JsonKey(name: 'rule_text')  String ruleText, @JsonKey(name: 'coaching_guidance')  String? coachingGuidance)?  $default,) {final _that = this;
switch (_that) {
case _UserProgressionRule() when $default != null:
return $default(_that.progressionRuleId,_that.appliesToType,_that.appliesToId,_that.scope,_that.scopeDetail,_that.targetBodyRegion,_that.targetExerciseIds,_that.targetSetTypes,_that.applicationTiming,_that.ruleKind,_that.triggerType,_that.completionCriterion,_that.triggerValueMin,_that.triggerValueMax,_that.triggerUnit,_that.windowSessions,_that.maxRpe,_that.minAdherencePercent,_that.minRir,_that.actionType,_that.loadBase,_that.actionValueMin,_that.actionValueMax,_that.actionUnit,_that.roundingIncrement,_that.setVolumeModifierPercent,_that.targetSwapExerciseId,_that.macroTransitionProgramId,_that.macroTransitionPlanId,_that.rulePriority,_that.ruleOrder,_that.ruleText,_that.coachingGuidance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserProgressionRule implements UserProgressionRule {
  const _UserProgressionRule({@JsonKey(name: 'progression_rule_id') required this.progressionRuleId, @JsonKey(name: 'applies_to_type') required this.appliesToType, @JsonKey(name: 'applies_to_id') required this.appliesToId, required this.scope, @JsonKey(name: 'scope_detail', readValue: readStringList)  List<String> scopeDetail = const [], @JsonKey(name: 'target_body_region') this.targetBodyRegion, @JsonKey(name: 'target_exercise_ids', readValue: readIntList)  List<int> targetExerciseIds = const [], @JsonKey(name: 'target_set_types', readValue: readNullableStringList)  List<String> targetSetTypes = const ['working'], @JsonKey(name: 'application_timing') this.applicationTiming = 'next_session', @JsonKey(name: 'rule_kind') required this.ruleKind, @JsonKey(name: 'trigger_type') required this.triggerType, @JsonKey(name: 'completion_criterion') this.completionCriterion = 'all_sets_reach_reps_min', @JsonKey(name: 'trigger_value_min') this.triggerValueMin, @JsonKey(name: 'trigger_value_max') this.triggerValueMax, @JsonKey(name: 'trigger_unit') this.triggerUnit, @JsonKey(name: 'window_sessions') this.windowSessions = 1, @JsonKey(name: 'max_rpe') this.maxRpe, @JsonKey(name: 'min_adherence_percent') this.minAdherencePercent, @JsonKey(name: 'min_rir') this.minRir, @JsonKey(name: 'action_type') required this.actionType, @JsonKey(name: 'load_base') this.loadBase = 'working_weight', @JsonKey(name: 'action_value_min') this.actionValueMin, @JsonKey(name: 'action_value_max') this.actionValueMax, @JsonKey(name: 'action_unit') this.actionUnit, @JsonKey(name: 'rounding_increment') this.roundingIncrement, @JsonKey(name: 'set_volume_modifier_percent') this.setVolumeModifierPercent, @JsonKey(name: 'target_swap_exercise_id') this.targetSwapExerciseId, @JsonKey(name: 'macro_transition_program_id') this.macroTransitionProgramId, @JsonKey(name: 'macro_transition_plan_id') this.macroTransitionPlanId, @JsonKey(name: 'rule_priority') this.rulePriority = 60, @JsonKey(name: 'rule_order') this.ruleOrder, @JsonKey(name: 'rule_text') required this.ruleText, @JsonKey(name: 'coaching_guidance') this.coachingGuidance}): _scopeDetail = scopeDetail,_targetExerciseIds = targetExerciseIds,_targetSetTypes = targetSetTypes;
  factory _UserProgressionRule.fromJson(Map<String, dynamic> json) => _$UserProgressionRuleFromJson(json);

@override@JsonKey(name: 'progression_rule_id') final  int progressionRuleId;
@override@JsonKey(name: 'applies_to_type') final  String appliesToType;
@override@JsonKey(name: 'applies_to_id') final  int appliesToId;
@override final  String scope;
 final  List<String> _scopeDetail;
@override@JsonKey(name: 'scope_detail', readValue: readStringList) List<String> get scopeDetail {
  if (_scopeDetail is EqualUnmodifiableListView) return _scopeDetail;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_scopeDetail);
}

@override@JsonKey(name: 'target_body_region') final  String? targetBodyRegion;
 final  List<int> _targetExerciseIds;
@override@JsonKey(name: 'target_exercise_ids', readValue: readIntList) List<int> get targetExerciseIds {
  if (_targetExerciseIds is EqualUnmodifiableListView) return _targetExerciseIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetExerciseIds);
}

 final  List<String> _targetSetTypes;
@override@JsonKey(name: 'target_set_types', readValue: readNullableStringList) List<String> get targetSetTypes {
  if (_targetSetTypes is EqualUnmodifiableListView) return _targetSetTypes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_targetSetTypes);
}

@override@JsonKey(name: 'application_timing') final  String applicationTiming;
@override@JsonKey(name: 'rule_kind') final  String ruleKind;
@override@JsonKey(name: 'trigger_type') final  String triggerType;
@override@JsonKey(name: 'completion_criterion') final  String completionCriterion;
@override@JsonKey(name: 'trigger_value_min') final  double? triggerValueMin;
@override@JsonKey(name: 'trigger_value_max') final  double? triggerValueMax;
@override@JsonKey(name: 'trigger_unit') final  String? triggerUnit;
@override@JsonKey(name: 'window_sessions') final  int windowSessions;
@override@JsonKey(name: 'max_rpe') final  double? maxRpe;
@override@JsonKey(name: 'min_adherence_percent') final  double? minAdherencePercent;
@override@JsonKey(name: 'min_rir') final  int? minRir;
@override@JsonKey(name: 'action_type') final  String actionType;
@override@JsonKey(name: 'load_base') final  String loadBase;
@override@JsonKey(name: 'action_value_min') final  double? actionValueMin;
@override@JsonKey(name: 'action_value_max') final  double? actionValueMax;
@override@JsonKey(name: 'action_unit') final  String? actionUnit;
@override@JsonKey(name: 'rounding_increment') final  double? roundingIncrement;
@override@JsonKey(name: 'set_volume_modifier_percent') final  double? setVolumeModifierPercent;
@override@JsonKey(name: 'target_swap_exercise_id') final  int? targetSwapExerciseId;
@override@JsonKey(name: 'macro_transition_program_id') final  int? macroTransitionProgramId;
@override@JsonKey(name: 'macro_transition_plan_id') final  int? macroTransitionPlanId;
@override@JsonKey(name: 'rule_priority') final  int rulePriority;
@override@JsonKey(name: 'rule_order') final  int? ruleOrder;
@override@JsonKey(name: 'rule_text') final  String ruleText;
@override@JsonKey(name: 'coaching_guidance') final  String? coachingGuidance;

/// Create a copy of UserProgressionRule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserProgressionRuleCopyWith<_UserProgressionRule> get copyWith => __$UserProgressionRuleCopyWithImpl<_UserProgressionRule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserProgressionRuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserProgressionRule&&(identical(other.progressionRuleId, progressionRuleId) || other.progressionRuleId == progressionRuleId)&&(identical(other.appliesToType, appliesToType) || other.appliesToType == appliesToType)&&(identical(other.appliesToId, appliesToId) || other.appliesToId == appliesToId)&&(identical(other.scope, scope) || other.scope == scope)&&const DeepCollectionEquality().equals(other.scopeDetail, _scopeDetail)&&(identical(other.targetBodyRegion, targetBodyRegion) || other.targetBodyRegion == targetBodyRegion)&&const DeepCollectionEquality().equals(other.targetExerciseIds, _targetExerciseIds)&&const DeepCollectionEquality().equals(other.targetSetTypes, _targetSetTypes)&&(identical(other.applicationTiming, applicationTiming) || other.applicationTiming == applicationTiming)&&(identical(other.ruleKind, ruleKind) || other.ruleKind == ruleKind)&&(identical(other.triggerType, triggerType) || other.triggerType == triggerType)&&(identical(other.completionCriterion, completionCriterion) || other.completionCriterion == completionCriterion)&&(identical(other.triggerValueMin, triggerValueMin) || other.triggerValueMin == triggerValueMin)&&(identical(other.triggerValueMax, triggerValueMax) || other.triggerValueMax == triggerValueMax)&&(identical(other.triggerUnit, triggerUnit) || other.triggerUnit == triggerUnit)&&(identical(other.windowSessions, windowSessions) || other.windowSessions == windowSessions)&&(identical(other.maxRpe, maxRpe) || other.maxRpe == maxRpe)&&(identical(other.minAdherencePercent, minAdherencePercent) || other.minAdherencePercent == minAdherencePercent)&&(identical(other.minRir, minRir) || other.minRir == minRir)&&(identical(other.actionType, actionType) || other.actionType == actionType)&&(identical(other.loadBase, loadBase) || other.loadBase == loadBase)&&(identical(other.actionValueMin, actionValueMin) || other.actionValueMin == actionValueMin)&&(identical(other.actionValueMax, actionValueMax) || other.actionValueMax == actionValueMax)&&(identical(other.actionUnit, actionUnit) || other.actionUnit == actionUnit)&&(identical(other.roundingIncrement, roundingIncrement) || other.roundingIncrement == roundingIncrement)&&(identical(other.setVolumeModifierPercent, setVolumeModifierPercent) || other.setVolumeModifierPercent == setVolumeModifierPercent)&&(identical(other.targetSwapExerciseId, targetSwapExerciseId) || other.targetSwapExerciseId == targetSwapExerciseId)&&(identical(other.macroTransitionProgramId, macroTransitionProgramId) || other.macroTransitionProgramId == macroTransitionProgramId)&&(identical(other.macroTransitionPlanId, macroTransitionPlanId) || other.macroTransitionPlanId == macroTransitionPlanId)&&(identical(other.rulePriority, rulePriority) || other.rulePriority == rulePriority)&&(identical(other.ruleOrder, ruleOrder) || other.ruleOrder == ruleOrder)&&(identical(other.ruleText, ruleText) || other.ruleText == ruleText)&&(identical(other.coachingGuidance, coachingGuidance) || other.coachingGuidance == coachingGuidance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,progressionRuleId,appliesToType,appliesToId,scope,const DeepCollectionEquality().hash(_scopeDetail),targetBodyRegion,const DeepCollectionEquality().hash(_targetExerciseIds),const DeepCollectionEquality().hash(_targetSetTypes),applicationTiming,ruleKind,triggerType,completionCriterion,triggerValueMin,triggerValueMax,triggerUnit,windowSessions,maxRpe,minAdherencePercent,minRir,actionType,loadBase,actionValueMin,actionValueMax,actionUnit,roundingIncrement,setVolumeModifierPercent,targetSwapExerciseId,macroTransitionProgramId,macroTransitionPlanId,rulePriority,ruleOrder,ruleText,coachingGuidance]);
}

@override
String toString() {
    return 'UserProgressionRule(progressionRuleId: $progressionRuleId, appliesToType: $appliesToType, appliesToId: $appliesToId, scope: $scope, scopeDetail: $scopeDetail, targetBodyRegion: $targetBodyRegion, targetExerciseIds: $targetExerciseIds, targetSetTypes: $targetSetTypes, applicationTiming: $applicationTiming, ruleKind: $ruleKind, triggerType: $triggerType, completionCriterion: $completionCriterion, triggerValueMin: $triggerValueMin, triggerValueMax: $triggerValueMax, triggerUnit: $triggerUnit, windowSessions: $windowSessions, maxRpe: $maxRpe, minAdherencePercent: $minAdherencePercent, minRir: $minRir, actionType: $actionType, loadBase: $loadBase, actionValueMin: $actionValueMin, actionValueMax: $actionValueMax, actionUnit: $actionUnit, roundingIncrement: $roundingIncrement, setVolumeModifierPercent: $setVolumeModifierPercent, targetSwapExerciseId: $targetSwapExerciseId, macroTransitionProgramId: $macroTransitionProgramId, macroTransitionPlanId: $macroTransitionPlanId, rulePriority: $rulePriority, ruleOrder: $ruleOrder, ruleText: $ruleText, coachingGuidance: $coachingGuidance)';
}


}

/// @nodoc
abstract mixin class _$UserProgressionRuleCopyWith<$Res> implements $UserProgressionRuleCopyWith<$Res> {
  factory _$UserProgressionRuleCopyWith(_UserProgressionRule value, $Res Function(_UserProgressionRule) _then) = __$UserProgressionRuleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'progression_rule_id') int progressionRuleId,@JsonKey(name: 'applies_to_type') String appliesToType,@JsonKey(name: 'applies_to_id') int appliesToId, String scope,@JsonKey(name: 'scope_detail', readValue: readStringList) List<String> scopeDetail,@JsonKey(name: 'target_body_region') String? targetBodyRegion,@JsonKey(name: 'target_exercise_ids', readValue: readIntList) List<int> targetExerciseIds,@JsonKey(name: 'target_set_types', readValue: readNullableStringList) List<String> targetSetTypes,@JsonKey(name: 'application_timing') String applicationTiming,@JsonKey(name: 'rule_kind') String ruleKind,@JsonKey(name: 'trigger_type') String triggerType,@JsonKey(name: 'completion_criterion') String completionCriterion,@JsonKey(name: 'trigger_value_min') double? triggerValueMin,@JsonKey(name: 'trigger_value_max') double? triggerValueMax,@JsonKey(name: 'trigger_unit') String? triggerUnit,@JsonKey(name: 'window_sessions') int windowSessions,@JsonKey(name: 'max_rpe') double? maxRpe,@JsonKey(name: 'min_adherence_percent') double? minAdherencePercent,@JsonKey(name: 'min_rir') int? minRir,@JsonKey(name: 'action_type') String actionType,@JsonKey(name: 'load_base') String loadBase,@JsonKey(name: 'action_value_min') double? actionValueMin,@JsonKey(name: 'action_value_max') double? actionValueMax,@JsonKey(name: 'action_unit') String? actionUnit,@JsonKey(name: 'rounding_increment') double? roundingIncrement,@JsonKey(name: 'set_volume_modifier_percent') double? setVolumeModifierPercent,@JsonKey(name: 'target_swap_exercise_id') int? targetSwapExerciseId,@JsonKey(name: 'macro_transition_program_id') int? macroTransitionProgramId,@JsonKey(name: 'macro_transition_plan_id') int? macroTransitionPlanId,@JsonKey(name: 'rule_priority') int rulePriority,@JsonKey(name: 'rule_order') int? ruleOrder,@JsonKey(name: 'rule_text') String ruleText,@JsonKey(name: 'coaching_guidance') String? coachingGuidance
});




}
/// @nodoc
class __$UserProgressionRuleCopyWithImpl<$Res>
    implements _$UserProgressionRuleCopyWith<$Res> {
  __$UserProgressionRuleCopyWithImpl(this._self, this._then);

  final _UserProgressionRule _self;
  final $Res Function(_UserProgressionRule) _then;

/// Create a copy of UserProgressionRule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? progressionRuleId = null,Object? appliesToType = null,Object? appliesToId = null,Object? scope = null,Object? scopeDetail = null,Object? targetBodyRegion = freezed,Object? targetExerciseIds = null,Object? targetSetTypes = null,Object? applicationTiming = null,Object? ruleKind = null,Object? triggerType = null,Object? completionCriterion = null,Object? triggerValueMin = freezed,Object? triggerValueMax = freezed,Object? triggerUnit = freezed,Object? windowSessions = null,Object? maxRpe = freezed,Object? minAdherencePercent = freezed,Object? minRir = freezed,Object? actionType = null,Object? loadBase = null,Object? actionValueMin = freezed,Object? actionValueMax = freezed,Object? actionUnit = freezed,Object? roundingIncrement = freezed,Object? setVolumeModifierPercent = freezed,Object? targetSwapExerciseId = freezed,Object? macroTransitionProgramId = freezed,Object? macroTransitionPlanId = freezed,Object? rulePriority = null,Object? ruleOrder = freezed,Object? ruleText = null,Object? coachingGuidance = freezed,}) {
  return _then(_UserProgressionRule(
progressionRuleId: null == progressionRuleId ? _self.progressionRuleId : progressionRuleId // ignore: cast_nullable_to_non_nullable
as int,appliesToType: null == appliesToType ? _self.appliesToType : appliesToType // ignore: cast_nullable_to_non_nullable
as String,appliesToId: null == appliesToId ? _self.appliesToId : appliesToId // ignore: cast_nullable_to_non_nullable
as int,scope: null == scope ? _self.scope : scope // ignore: cast_nullable_to_non_nullable
as String,scopeDetail: null == scopeDetail ? _self._scopeDetail : scopeDetail // ignore: cast_nullable_to_non_nullable
as List<String>,targetBodyRegion: freezed == targetBodyRegion ? _self.targetBodyRegion : targetBodyRegion // ignore: cast_nullable_to_non_nullable
as String?,targetExerciseIds: null == targetExerciseIds ? _self._targetExerciseIds : targetExerciseIds // ignore: cast_nullable_to_non_nullable
as List<int>,targetSetTypes: null == targetSetTypes ? _self._targetSetTypes : targetSetTypes // ignore: cast_nullable_to_non_nullable
as List<String>,applicationTiming: null == applicationTiming ? _self.applicationTiming : applicationTiming // ignore: cast_nullable_to_non_nullable
as String,ruleKind: null == ruleKind ? _self.ruleKind : ruleKind // ignore: cast_nullable_to_non_nullable
as String,triggerType: null == triggerType ? _self.triggerType : triggerType // ignore: cast_nullable_to_non_nullable
as String,completionCriterion: null == completionCriterion ? _self.completionCriterion : completionCriterion // ignore: cast_nullable_to_non_nullable
as String,triggerValueMin: freezed == triggerValueMin ? _self.triggerValueMin : triggerValueMin // ignore: cast_nullable_to_non_nullable
as double?,triggerValueMax: freezed == triggerValueMax ? _self.triggerValueMax : triggerValueMax // ignore: cast_nullable_to_non_nullable
as double?,triggerUnit: freezed == triggerUnit ? _self.triggerUnit : triggerUnit // ignore: cast_nullable_to_non_nullable
as String?,windowSessions: null == windowSessions ? _self.windowSessions : windowSessions // ignore: cast_nullable_to_non_nullable
as int,maxRpe: freezed == maxRpe ? _self.maxRpe : maxRpe // ignore: cast_nullable_to_non_nullable
as double?,minAdherencePercent: freezed == minAdherencePercent ? _self.minAdherencePercent : minAdherencePercent // ignore: cast_nullable_to_non_nullable
as double?,minRir: freezed == minRir ? _self.minRir : minRir // ignore: cast_nullable_to_non_nullable
as int?,actionType: null == actionType ? _self.actionType : actionType // ignore: cast_nullable_to_non_nullable
as String,loadBase: null == loadBase ? _self.loadBase : loadBase // ignore: cast_nullable_to_non_nullable
as String,actionValueMin: freezed == actionValueMin ? _self.actionValueMin : actionValueMin // ignore: cast_nullable_to_non_nullable
as double?,actionValueMax: freezed == actionValueMax ? _self.actionValueMax : actionValueMax // ignore: cast_nullable_to_non_nullable
as double?,actionUnit: freezed == actionUnit ? _self.actionUnit : actionUnit // ignore: cast_nullable_to_non_nullable
as String?,roundingIncrement: freezed == roundingIncrement ? _self.roundingIncrement : roundingIncrement // ignore: cast_nullable_to_non_nullable
as double?,setVolumeModifierPercent: freezed == setVolumeModifierPercent ? _self.setVolumeModifierPercent : setVolumeModifierPercent // ignore: cast_nullable_to_non_nullable
as double?,targetSwapExerciseId: freezed == targetSwapExerciseId ? _self.targetSwapExerciseId : targetSwapExerciseId // ignore: cast_nullable_to_non_nullable
as int?,macroTransitionProgramId: freezed == macroTransitionProgramId ? _self.macroTransitionProgramId : macroTransitionProgramId // ignore: cast_nullable_to_non_nullable
as int?,macroTransitionPlanId: freezed == macroTransitionPlanId ? _self.macroTransitionPlanId : macroTransitionPlanId // ignore: cast_nullable_to_non_nullable
as int?,rulePriority: null == rulePriority ? _self.rulePriority : rulePriority // ignore: cast_nullable_to_non_nullable
as int,ruleOrder: freezed == ruleOrder ? _self.ruleOrder : ruleOrder // ignore: cast_nullable_to_non_nullable
as int?,ruleText: null == ruleText ? _self.ruleText : ruleText // ignore: cast_nullable_to_non_nullable
as String,coachingGuidance: freezed == coachingGuidance ? _self.coachingGuidance : coachingGuidance // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
