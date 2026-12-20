// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_holistic_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserHolisticProfile {

@JsonKey(name: 'holistic_profile_id') int get holisticProfileId;@JsonKey(name: 'fitness_program_id') int get fitnessProgramId;@JsonKey(name: 'persona_code') String get personaCode;@JsonKey(name: 'prototype_id') int? get prototypeId;@JsonKey(name: 'persona_name') String get personaName;@JsonKey(name: 'persona_description') String get personaDescription;@JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse) bool get isDefaultFallback;@JsonKey(name: 'match_priority') int get matchPriority;@JsonKey(name: 'target_sex') String get targetSex;@JsonKey(name: 'age_min') int? get ageMin;@JsonKey(name: 'age_max') int? get ageMax;@JsonKey(name: 'lifestyle_activity_level') String get lifestyleActivityLevel;@JsonKey(name: 'bmi_band') String get bmiBand;@JsonKey(name: 'life_stage_tag') String get lifeStageTag;@JsonKey(name: 'caloric_strategy') String get caloricStrategy;@JsonKey(name: 'caloric_delta_kcal_min') int get caloricDeltaKcalMin;@JsonKey(name: 'caloric_delta_kcal_max') int get caloricDeltaKcalMax;@JsonKey(name: 'protein_g_per_kg_min') double get proteinGPerKgMin;@JsonKey(name: 'protein_g_per_kg_max') double get proteinGPerKgMax;@JsonKey(name: 'protein_scaling_basis') String get proteinScalingBasis;@JsonKey(name: 'carbs_g_per_kg_min') double get carbsGPerKgMin;@JsonKey(name: 'carbs_g_per_kg_max') double get carbsGPerKgMax;@JsonKey(name: 'fat_g_per_kg_min') double get fatGPerKgMin;@JsonKey(name: 'fat_g_per_kg_max') double get fatGPerKgMax;@JsonKey(name: 'meal_frequency_per_day_min') int get mealFrequencyPerDayMin;@JsonKey(name: 'meal_frequency_per_day_max') int get mealFrequencyPerDayMax;@JsonKey(name: 'hydration_ml_per_kg_min') int get hydrationMlPerKgMin;@JsonKey(name: 'hydration_ml_per_kg_max') int get hydrationMlPerKgMax;@JsonKey(name: 'peri_workout_nutrition') String get periWorkoutNutrition;@JsonKey(name: 'sleep_hours_min') double get sleepHoursMin;@JsonKey(name: 'sleep_hours_max') double get sleepHoursMax;@JsonKey(name: 'daily_steps_min') int get dailyStepsMin;@JsonKey(name: 'daily_steps_max') int get dailyStepsMax;@JsonKey(name: 'rest_day_modalities', readValue: readStringList) List<String> get restDayModalities;@JsonKey(name: 'stress_and_cns_recovery_guidance') String get stressAndCnsRecoveryGuidance;@JsonKey(name: 'nutrition_summary') String get nutritionSummary;@JsonKey(name: 'recovery_sleep_guidance') String get recoverySleepGuidance;@JsonKey(name: 'habit_behavior_guidance') String get habitBehaviorGuidance;
/// Create a copy of UserHolisticProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserHolisticProfileCopyWith<UserHolisticProfile> get copyWith => _$UserHolisticProfileCopyWithImpl<UserHolisticProfile>(this as UserHolisticProfile, _$identity);

  /// Serializes this UserHolisticProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserHolisticProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserHolisticProfile&&(identical(other.holisticProfileId, _this.holisticProfileId) || other.holisticProfileId == _this.holisticProfileId)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.personaCode, _this.personaCode) || other.personaCode == _this.personaCode)&&(identical(other.prototypeId, _this.prototypeId) || other.prototypeId == _this.prototypeId)&&(identical(other.personaName, _this.personaName) || other.personaName == _this.personaName)&&(identical(other.personaDescription, _this.personaDescription) || other.personaDescription == _this.personaDescription)&&(identical(other.isDefaultFallback, _this.isDefaultFallback) || other.isDefaultFallback == _this.isDefaultFallback)&&(identical(other.matchPriority, _this.matchPriority) || other.matchPriority == _this.matchPriority)&&(identical(other.targetSex, _this.targetSex) || other.targetSex == _this.targetSex)&&(identical(other.ageMin, _this.ageMin) || other.ageMin == _this.ageMin)&&(identical(other.ageMax, _this.ageMax) || other.ageMax == _this.ageMax)&&(identical(other.lifestyleActivityLevel, _this.lifestyleActivityLevel) || other.lifestyleActivityLevel == _this.lifestyleActivityLevel)&&(identical(other.bmiBand, _this.bmiBand) || other.bmiBand == _this.bmiBand)&&(identical(other.lifeStageTag, _this.lifeStageTag) || other.lifeStageTag == _this.lifeStageTag)&&(identical(other.caloricStrategy, _this.caloricStrategy) || other.caloricStrategy == _this.caloricStrategy)&&(identical(other.caloricDeltaKcalMin, _this.caloricDeltaKcalMin) || other.caloricDeltaKcalMin == _this.caloricDeltaKcalMin)&&(identical(other.caloricDeltaKcalMax, _this.caloricDeltaKcalMax) || other.caloricDeltaKcalMax == _this.caloricDeltaKcalMax)&&(identical(other.proteinGPerKgMin, _this.proteinGPerKgMin) || other.proteinGPerKgMin == _this.proteinGPerKgMin)&&(identical(other.proteinGPerKgMax, _this.proteinGPerKgMax) || other.proteinGPerKgMax == _this.proteinGPerKgMax)&&(identical(other.proteinScalingBasis, _this.proteinScalingBasis) || other.proteinScalingBasis == _this.proteinScalingBasis)&&(identical(other.carbsGPerKgMin, _this.carbsGPerKgMin) || other.carbsGPerKgMin == _this.carbsGPerKgMin)&&(identical(other.carbsGPerKgMax, _this.carbsGPerKgMax) || other.carbsGPerKgMax == _this.carbsGPerKgMax)&&(identical(other.fatGPerKgMin, _this.fatGPerKgMin) || other.fatGPerKgMin == _this.fatGPerKgMin)&&(identical(other.fatGPerKgMax, _this.fatGPerKgMax) || other.fatGPerKgMax == _this.fatGPerKgMax)&&(identical(other.mealFrequencyPerDayMin, _this.mealFrequencyPerDayMin) || other.mealFrequencyPerDayMin == _this.mealFrequencyPerDayMin)&&(identical(other.mealFrequencyPerDayMax, _this.mealFrequencyPerDayMax) || other.mealFrequencyPerDayMax == _this.mealFrequencyPerDayMax)&&(identical(other.hydrationMlPerKgMin, _this.hydrationMlPerKgMin) || other.hydrationMlPerKgMin == _this.hydrationMlPerKgMin)&&(identical(other.hydrationMlPerKgMax, _this.hydrationMlPerKgMax) || other.hydrationMlPerKgMax == _this.hydrationMlPerKgMax)&&(identical(other.periWorkoutNutrition, _this.periWorkoutNutrition) || other.periWorkoutNutrition == _this.periWorkoutNutrition)&&(identical(other.sleepHoursMin, _this.sleepHoursMin) || other.sleepHoursMin == _this.sleepHoursMin)&&(identical(other.sleepHoursMax, _this.sleepHoursMax) || other.sleepHoursMax == _this.sleepHoursMax)&&(identical(other.dailyStepsMin, _this.dailyStepsMin) || other.dailyStepsMin == _this.dailyStepsMin)&&(identical(other.dailyStepsMax, _this.dailyStepsMax) || other.dailyStepsMax == _this.dailyStepsMax)&&const DeepCollectionEquality().equals(other.restDayModalities, _this.restDayModalities)&&(identical(other.stressAndCnsRecoveryGuidance, _this.stressAndCnsRecoveryGuidance) || other.stressAndCnsRecoveryGuidance == _this.stressAndCnsRecoveryGuidance)&&(identical(other.nutritionSummary, _this.nutritionSummary) || other.nutritionSummary == _this.nutritionSummary)&&(identical(other.recoverySleepGuidance, _this.recoverySleepGuidance) || other.recoverySleepGuidance == _this.recoverySleepGuidance)&&(identical(other.habitBehaviorGuidance, _this.habitBehaviorGuidance) || other.habitBehaviorGuidance == _this.habitBehaviorGuidance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserHolisticProfile;
  return Object.hashAll([runtimeType,_this.holisticProfileId,_this.fitnessProgramId,_this.personaCode,_this.prototypeId,_this.personaName,_this.personaDescription,_this.isDefaultFallback,_this.matchPriority,_this.targetSex,_this.ageMin,_this.ageMax,_this.lifestyleActivityLevel,_this.bmiBand,_this.lifeStageTag,_this.caloricStrategy,_this.caloricDeltaKcalMin,_this.caloricDeltaKcalMax,_this.proteinGPerKgMin,_this.proteinGPerKgMax,_this.proteinScalingBasis,_this.carbsGPerKgMin,_this.carbsGPerKgMax,_this.fatGPerKgMin,_this.fatGPerKgMax,_this.mealFrequencyPerDayMin,_this.mealFrequencyPerDayMax,_this.hydrationMlPerKgMin,_this.hydrationMlPerKgMax,_this.periWorkoutNutrition,_this.sleepHoursMin,_this.sleepHoursMax,_this.dailyStepsMin,_this.dailyStepsMax,const DeepCollectionEquality().hash(_this.restDayModalities),_this.stressAndCnsRecoveryGuidance,_this.nutritionSummary,_this.recoverySleepGuidance,_this.habitBehaviorGuidance]);
}

@override
String toString() {
  final _this = this as UserHolisticProfile;
  return 'UserHolisticProfile(holisticProfileId: ${_this.holisticProfileId}, fitnessProgramId: ${_this.fitnessProgramId}, personaCode: ${_this.personaCode}, prototypeId: ${_this.prototypeId}, personaName: ${_this.personaName}, personaDescription: ${_this.personaDescription}, isDefaultFallback: ${_this.isDefaultFallback}, matchPriority: ${_this.matchPriority}, targetSex: ${_this.targetSex}, ageMin: ${_this.ageMin}, ageMax: ${_this.ageMax}, lifestyleActivityLevel: ${_this.lifestyleActivityLevel}, bmiBand: ${_this.bmiBand}, lifeStageTag: ${_this.lifeStageTag}, caloricStrategy: ${_this.caloricStrategy}, caloricDeltaKcalMin: ${_this.caloricDeltaKcalMin}, caloricDeltaKcalMax: ${_this.caloricDeltaKcalMax}, proteinGPerKgMin: ${_this.proteinGPerKgMin}, proteinGPerKgMax: ${_this.proteinGPerKgMax}, proteinScalingBasis: ${_this.proteinScalingBasis}, carbsGPerKgMin: ${_this.carbsGPerKgMin}, carbsGPerKgMax: ${_this.carbsGPerKgMax}, fatGPerKgMin: ${_this.fatGPerKgMin}, fatGPerKgMax: ${_this.fatGPerKgMax}, mealFrequencyPerDayMin: ${_this.mealFrequencyPerDayMin}, mealFrequencyPerDayMax: ${_this.mealFrequencyPerDayMax}, hydrationMlPerKgMin: ${_this.hydrationMlPerKgMin}, hydrationMlPerKgMax: ${_this.hydrationMlPerKgMax}, periWorkoutNutrition: ${_this.periWorkoutNutrition}, sleepHoursMin: ${_this.sleepHoursMin}, sleepHoursMax: ${_this.sleepHoursMax}, dailyStepsMin: ${_this.dailyStepsMin}, dailyStepsMax: ${_this.dailyStepsMax}, restDayModalities: ${_this.restDayModalities}, stressAndCnsRecoveryGuidance: ${_this.stressAndCnsRecoveryGuidance}, nutritionSummary: ${_this.nutritionSummary}, recoverySleepGuidance: ${_this.recoverySleepGuidance}, habitBehaviorGuidance: ${_this.habitBehaviorGuidance})';
}


}

/// @nodoc
abstract mixin class $UserHolisticProfileCopyWith<$Res>  {
  factory $UserHolisticProfileCopyWith(UserHolisticProfile value, $Res Function(UserHolisticProfile) _then) = _$UserHolisticProfileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'holistic_profile_id') int holisticProfileId,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'persona_code') String personaCode,@JsonKey(name: 'prototype_id') int? prototypeId,@JsonKey(name: 'persona_name') String personaName,@JsonKey(name: 'persona_description') String personaDescription,@JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse) bool isDefaultFallback,@JsonKey(name: 'match_priority') int matchPriority,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'lifestyle_activity_level') String lifestyleActivityLevel,@JsonKey(name: 'bmi_band') String bmiBand,@JsonKey(name: 'life_stage_tag') String lifeStageTag,@JsonKey(name: 'caloric_strategy') String caloricStrategy,@JsonKey(name: 'caloric_delta_kcal_min') int caloricDeltaKcalMin,@JsonKey(name: 'caloric_delta_kcal_max') int caloricDeltaKcalMax,@JsonKey(name: 'protein_g_per_kg_min') double proteinGPerKgMin,@JsonKey(name: 'protein_g_per_kg_max') double proteinGPerKgMax,@JsonKey(name: 'protein_scaling_basis') String proteinScalingBasis,@JsonKey(name: 'carbs_g_per_kg_min') double carbsGPerKgMin,@JsonKey(name: 'carbs_g_per_kg_max') double carbsGPerKgMax,@JsonKey(name: 'fat_g_per_kg_min') double fatGPerKgMin,@JsonKey(name: 'fat_g_per_kg_max') double fatGPerKgMax,@JsonKey(name: 'meal_frequency_per_day_min') int mealFrequencyPerDayMin,@JsonKey(name: 'meal_frequency_per_day_max') int mealFrequencyPerDayMax,@JsonKey(name: 'hydration_ml_per_kg_min') int hydrationMlPerKgMin,@JsonKey(name: 'hydration_ml_per_kg_max') int hydrationMlPerKgMax,@JsonKey(name: 'peri_workout_nutrition') String periWorkoutNutrition,@JsonKey(name: 'sleep_hours_min') double sleepHoursMin,@JsonKey(name: 'sleep_hours_max') double sleepHoursMax,@JsonKey(name: 'daily_steps_min') int dailyStepsMin,@JsonKey(name: 'daily_steps_max') int dailyStepsMax,@JsonKey(name: 'rest_day_modalities', readValue: readStringList) List<String> restDayModalities,@JsonKey(name: 'stress_and_cns_recovery_guidance') String stressAndCnsRecoveryGuidance,@JsonKey(name: 'nutrition_summary') String nutritionSummary,@JsonKey(name: 'recovery_sleep_guidance') String recoverySleepGuidance,@JsonKey(name: 'habit_behavior_guidance') String habitBehaviorGuidance
});




}
/// @nodoc
class _$UserHolisticProfileCopyWithImpl<$Res>
    implements $UserHolisticProfileCopyWith<$Res> {
  _$UserHolisticProfileCopyWithImpl(this._self, this._then);

  final UserHolisticProfile _self;
  final $Res Function(UserHolisticProfile) _then;

/// Create a copy of UserHolisticProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? holisticProfileId = null,Object? fitnessProgramId = null,Object? personaCode = null,Object? prototypeId = freezed,Object? personaName = null,Object? personaDescription = null,Object? isDefaultFallback = null,Object? matchPriority = null,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? lifestyleActivityLevel = null,Object? bmiBand = null,Object? lifeStageTag = null,Object? caloricStrategy = null,Object? caloricDeltaKcalMin = null,Object? caloricDeltaKcalMax = null,Object? proteinGPerKgMin = null,Object? proteinGPerKgMax = null,Object? proteinScalingBasis = null,Object? carbsGPerKgMin = null,Object? carbsGPerKgMax = null,Object? fatGPerKgMin = null,Object? fatGPerKgMax = null,Object? mealFrequencyPerDayMin = null,Object? mealFrequencyPerDayMax = null,Object? hydrationMlPerKgMin = null,Object? hydrationMlPerKgMax = null,Object? periWorkoutNutrition = null,Object? sleepHoursMin = null,Object? sleepHoursMax = null,Object? dailyStepsMin = null,Object? dailyStepsMax = null,Object? restDayModalities = null,Object? stressAndCnsRecoveryGuidance = null,Object? nutritionSummary = null,Object? recoverySleepGuidance = null,Object? habitBehaviorGuidance = null,}) {
  return _then(UserHolisticProfile(
holisticProfileId: null == holisticProfileId ? _self.holisticProfileId : holisticProfileId // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,personaCode: null == personaCode ? _self.personaCode : personaCode // ignore: cast_nullable_to_non_nullable
as String,prototypeId: freezed == prototypeId ? _self.prototypeId : prototypeId // ignore: cast_nullable_to_non_nullable
as int?,personaName: null == personaName ? _self.personaName : personaName // ignore: cast_nullable_to_non_nullable
as String,personaDescription: null == personaDescription ? _self.personaDescription : personaDescription // ignore: cast_nullable_to_non_nullable
as String,isDefaultFallback: null == isDefaultFallback ? _self.isDefaultFallback : isDefaultFallback // ignore: cast_nullable_to_non_nullable
as bool,matchPriority: null == matchPriority ? _self.matchPriority : matchPriority // ignore: cast_nullable_to_non_nullable
as int,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,lifestyleActivityLevel: null == lifestyleActivityLevel ? _self.lifestyleActivityLevel : lifestyleActivityLevel // ignore: cast_nullable_to_non_nullable
as String,bmiBand: null == bmiBand ? _self.bmiBand : bmiBand // ignore: cast_nullable_to_non_nullable
as String,lifeStageTag: null == lifeStageTag ? _self.lifeStageTag : lifeStageTag // ignore: cast_nullable_to_non_nullable
as String,caloricStrategy: null == caloricStrategy ? _self.caloricStrategy : caloricStrategy // ignore: cast_nullable_to_non_nullable
as String,caloricDeltaKcalMin: null == caloricDeltaKcalMin ? _self.caloricDeltaKcalMin : caloricDeltaKcalMin // ignore: cast_nullable_to_non_nullable
as int,caloricDeltaKcalMax: null == caloricDeltaKcalMax ? _self.caloricDeltaKcalMax : caloricDeltaKcalMax // ignore: cast_nullable_to_non_nullable
as int,proteinGPerKgMin: null == proteinGPerKgMin ? _self.proteinGPerKgMin : proteinGPerKgMin // ignore: cast_nullable_to_non_nullable
as double,proteinGPerKgMax: null == proteinGPerKgMax ? _self.proteinGPerKgMax : proteinGPerKgMax // ignore: cast_nullable_to_non_nullable
as double,proteinScalingBasis: null == proteinScalingBasis ? _self.proteinScalingBasis : proteinScalingBasis // ignore: cast_nullable_to_non_nullable
as String,carbsGPerKgMin: null == carbsGPerKgMin ? _self.carbsGPerKgMin : carbsGPerKgMin // ignore: cast_nullable_to_non_nullable
as double,carbsGPerKgMax: null == carbsGPerKgMax ? _self.carbsGPerKgMax : carbsGPerKgMax // ignore: cast_nullable_to_non_nullable
as double,fatGPerKgMin: null == fatGPerKgMin ? _self.fatGPerKgMin : fatGPerKgMin // ignore: cast_nullable_to_non_nullable
as double,fatGPerKgMax: null == fatGPerKgMax ? _self.fatGPerKgMax : fatGPerKgMax // ignore: cast_nullable_to_non_nullable
as double,mealFrequencyPerDayMin: null == mealFrequencyPerDayMin ? _self.mealFrequencyPerDayMin : mealFrequencyPerDayMin // ignore: cast_nullable_to_non_nullable
as int,mealFrequencyPerDayMax: null == mealFrequencyPerDayMax ? _self.mealFrequencyPerDayMax : mealFrequencyPerDayMax // ignore: cast_nullable_to_non_nullable
as int,hydrationMlPerKgMin: null == hydrationMlPerKgMin ? _self.hydrationMlPerKgMin : hydrationMlPerKgMin // ignore: cast_nullable_to_non_nullable
as int,hydrationMlPerKgMax: null == hydrationMlPerKgMax ? _self.hydrationMlPerKgMax : hydrationMlPerKgMax // ignore: cast_nullable_to_non_nullable
as int,periWorkoutNutrition: null == periWorkoutNutrition ? _self.periWorkoutNutrition : periWorkoutNutrition // ignore: cast_nullable_to_non_nullable
as String,sleepHoursMin: null == sleepHoursMin ? _self.sleepHoursMin : sleepHoursMin // ignore: cast_nullable_to_non_nullable
as double,sleepHoursMax: null == sleepHoursMax ? _self.sleepHoursMax : sleepHoursMax // ignore: cast_nullable_to_non_nullable
as double,dailyStepsMin: null == dailyStepsMin ? _self.dailyStepsMin : dailyStepsMin // ignore: cast_nullable_to_non_nullable
as int,dailyStepsMax: null == dailyStepsMax ? _self.dailyStepsMax : dailyStepsMax // ignore: cast_nullable_to_non_nullable
as int,restDayModalities: null == restDayModalities ? _self.restDayModalities : restDayModalities // ignore: cast_nullable_to_non_nullable
as List<String>,stressAndCnsRecoveryGuidance: null == stressAndCnsRecoveryGuidance ? _self.stressAndCnsRecoveryGuidance : stressAndCnsRecoveryGuidance // ignore: cast_nullable_to_non_nullable
as String,nutritionSummary: null == nutritionSummary ? _self.nutritionSummary : nutritionSummary // ignore: cast_nullable_to_non_nullable
as String,recoverySleepGuidance: null == recoverySleepGuidance ? _self.recoverySleepGuidance : recoverySleepGuidance // ignore: cast_nullable_to_non_nullable
as String,habitBehaviorGuidance: null == habitBehaviorGuidance ? _self.habitBehaviorGuidance : habitBehaviorGuidance // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [UserHolisticProfile].
extension UserHolisticProfilePatterns on UserHolisticProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserHolisticProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserHolisticProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserHolisticProfile value)  $default,){
final _that = this;
switch (_that) {
case _UserHolisticProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserHolisticProfile value)?  $default,){
final _that = this;
switch (_that) {
case _UserHolisticProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'holistic_profile_id')  int holisticProfileId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'persona_code')  String personaCode, @JsonKey(name: 'prototype_id')  int? prototypeId, @JsonKey(name: 'persona_name')  String personaName, @JsonKey(name: 'persona_description')  String personaDescription, @JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse)  bool isDefaultFallback, @JsonKey(name: 'match_priority')  int matchPriority, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'lifestyle_activity_level')  String lifestyleActivityLevel, @JsonKey(name: 'bmi_band')  String bmiBand, @JsonKey(name: 'life_stage_tag')  String lifeStageTag, @JsonKey(name: 'caloric_strategy')  String caloricStrategy, @JsonKey(name: 'caloric_delta_kcal_min')  int caloricDeltaKcalMin, @JsonKey(name: 'caloric_delta_kcal_max')  int caloricDeltaKcalMax, @JsonKey(name: 'protein_g_per_kg_min')  double proteinGPerKgMin, @JsonKey(name: 'protein_g_per_kg_max')  double proteinGPerKgMax, @JsonKey(name: 'protein_scaling_basis')  String proteinScalingBasis, @JsonKey(name: 'carbs_g_per_kg_min')  double carbsGPerKgMin, @JsonKey(name: 'carbs_g_per_kg_max')  double carbsGPerKgMax, @JsonKey(name: 'fat_g_per_kg_min')  double fatGPerKgMin, @JsonKey(name: 'fat_g_per_kg_max')  double fatGPerKgMax, @JsonKey(name: 'meal_frequency_per_day_min')  int mealFrequencyPerDayMin, @JsonKey(name: 'meal_frequency_per_day_max')  int mealFrequencyPerDayMax, @JsonKey(name: 'hydration_ml_per_kg_min')  int hydrationMlPerKgMin, @JsonKey(name: 'hydration_ml_per_kg_max')  int hydrationMlPerKgMax, @JsonKey(name: 'peri_workout_nutrition')  String periWorkoutNutrition, @JsonKey(name: 'sleep_hours_min')  double sleepHoursMin, @JsonKey(name: 'sleep_hours_max')  double sleepHoursMax, @JsonKey(name: 'daily_steps_min')  int dailyStepsMin, @JsonKey(name: 'daily_steps_max')  int dailyStepsMax, @JsonKey(name: 'rest_day_modalities', readValue: readStringList)  List<String> restDayModalities, @JsonKey(name: 'stress_and_cns_recovery_guidance')  String stressAndCnsRecoveryGuidance, @JsonKey(name: 'nutrition_summary')  String nutritionSummary, @JsonKey(name: 'recovery_sleep_guidance')  String recoverySleepGuidance, @JsonKey(name: 'habit_behavior_guidance')  String habitBehaviorGuidance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserHolisticProfile() when $default != null:
return $default(_that.holisticProfileId,_that.fitnessProgramId,_that.personaCode,_that.prototypeId,_that.personaName,_that.personaDescription,_that.isDefaultFallback,_that.matchPriority,_that.targetSex,_that.ageMin,_that.ageMax,_that.lifestyleActivityLevel,_that.bmiBand,_that.lifeStageTag,_that.caloricStrategy,_that.caloricDeltaKcalMin,_that.caloricDeltaKcalMax,_that.proteinGPerKgMin,_that.proteinGPerKgMax,_that.proteinScalingBasis,_that.carbsGPerKgMin,_that.carbsGPerKgMax,_that.fatGPerKgMin,_that.fatGPerKgMax,_that.mealFrequencyPerDayMin,_that.mealFrequencyPerDayMax,_that.hydrationMlPerKgMin,_that.hydrationMlPerKgMax,_that.periWorkoutNutrition,_that.sleepHoursMin,_that.sleepHoursMax,_that.dailyStepsMin,_that.dailyStepsMax,_that.restDayModalities,_that.stressAndCnsRecoveryGuidance,_that.nutritionSummary,_that.recoverySleepGuidance,_that.habitBehaviorGuidance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'holistic_profile_id')  int holisticProfileId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'persona_code')  String personaCode, @JsonKey(name: 'prototype_id')  int? prototypeId, @JsonKey(name: 'persona_name')  String personaName, @JsonKey(name: 'persona_description')  String personaDescription, @JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse)  bool isDefaultFallback, @JsonKey(name: 'match_priority')  int matchPriority, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'lifestyle_activity_level')  String lifestyleActivityLevel, @JsonKey(name: 'bmi_band')  String bmiBand, @JsonKey(name: 'life_stage_tag')  String lifeStageTag, @JsonKey(name: 'caloric_strategy')  String caloricStrategy, @JsonKey(name: 'caloric_delta_kcal_min')  int caloricDeltaKcalMin, @JsonKey(name: 'caloric_delta_kcal_max')  int caloricDeltaKcalMax, @JsonKey(name: 'protein_g_per_kg_min')  double proteinGPerKgMin, @JsonKey(name: 'protein_g_per_kg_max')  double proteinGPerKgMax, @JsonKey(name: 'protein_scaling_basis')  String proteinScalingBasis, @JsonKey(name: 'carbs_g_per_kg_min')  double carbsGPerKgMin, @JsonKey(name: 'carbs_g_per_kg_max')  double carbsGPerKgMax, @JsonKey(name: 'fat_g_per_kg_min')  double fatGPerKgMin, @JsonKey(name: 'fat_g_per_kg_max')  double fatGPerKgMax, @JsonKey(name: 'meal_frequency_per_day_min')  int mealFrequencyPerDayMin, @JsonKey(name: 'meal_frequency_per_day_max')  int mealFrequencyPerDayMax, @JsonKey(name: 'hydration_ml_per_kg_min')  int hydrationMlPerKgMin, @JsonKey(name: 'hydration_ml_per_kg_max')  int hydrationMlPerKgMax, @JsonKey(name: 'peri_workout_nutrition')  String periWorkoutNutrition, @JsonKey(name: 'sleep_hours_min')  double sleepHoursMin, @JsonKey(name: 'sleep_hours_max')  double sleepHoursMax, @JsonKey(name: 'daily_steps_min')  int dailyStepsMin, @JsonKey(name: 'daily_steps_max')  int dailyStepsMax, @JsonKey(name: 'rest_day_modalities', readValue: readStringList)  List<String> restDayModalities, @JsonKey(name: 'stress_and_cns_recovery_guidance')  String stressAndCnsRecoveryGuidance, @JsonKey(name: 'nutrition_summary')  String nutritionSummary, @JsonKey(name: 'recovery_sleep_guidance')  String recoverySleepGuidance, @JsonKey(name: 'habit_behavior_guidance')  String habitBehaviorGuidance)  $default,) {final _that = this;
switch (_that) {
case _UserHolisticProfile():
return $default(_that.holisticProfileId,_that.fitnessProgramId,_that.personaCode,_that.prototypeId,_that.personaName,_that.personaDescription,_that.isDefaultFallback,_that.matchPriority,_that.targetSex,_that.ageMin,_that.ageMax,_that.lifestyleActivityLevel,_that.bmiBand,_that.lifeStageTag,_that.caloricStrategy,_that.caloricDeltaKcalMin,_that.caloricDeltaKcalMax,_that.proteinGPerKgMin,_that.proteinGPerKgMax,_that.proteinScalingBasis,_that.carbsGPerKgMin,_that.carbsGPerKgMax,_that.fatGPerKgMin,_that.fatGPerKgMax,_that.mealFrequencyPerDayMin,_that.mealFrequencyPerDayMax,_that.hydrationMlPerKgMin,_that.hydrationMlPerKgMax,_that.periWorkoutNutrition,_that.sleepHoursMin,_that.sleepHoursMax,_that.dailyStepsMin,_that.dailyStepsMax,_that.restDayModalities,_that.stressAndCnsRecoveryGuidance,_that.nutritionSummary,_that.recoverySleepGuidance,_that.habitBehaviorGuidance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'holistic_profile_id')  int holisticProfileId, @JsonKey(name: 'fitness_program_id')  int fitnessProgramId, @JsonKey(name: 'persona_code')  String personaCode, @JsonKey(name: 'prototype_id')  int? prototypeId, @JsonKey(name: 'persona_name')  String personaName, @JsonKey(name: 'persona_description')  String personaDescription, @JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse)  bool isDefaultFallback, @JsonKey(name: 'match_priority')  int matchPriority, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'lifestyle_activity_level')  String lifestyleActivityLevel, @JsonKey(name: 'bmi_band')  String bmiBand, @JsonKey(name: 'life_stage_tag')  String lifeStageTag, @JsonKey(name: 'caloric_strategy')  String caloricStrategy, @JsonKey(name: 'caloric_delta_kcal_min')  int caloricDeltaKcalMin, @JsonKey(name: 'caloric_delta_kcal_max')  int caloricDeltaKcalMax, @JsonKey(name: 'protein_g_per_kg_min')  double proteinGPerKgMin, @JsonKey(name: 'protein_g_per_kg_max')  double proteinGPerKgMax, @JsonKey(name: 'protein_scaling_basis')  String proteinScalingBasis, @JsonKey(name: 'carbs_g_per_kg_min')  double carbsGPerKgMin, @JsonKey(name: 'carbs_g_per_kg_max')  double carbsGPerKgMax, @JsonKey(name: 'fat_g_per_kg_min')  double fatGPerKgMin, @JsonKey(name: 'fat_g_per_kg_max')  double fatGPerKgMax, @JsonKey(name: 'meal_frequency_per_day_min')  int mealFrequencyPerDayMin, @JsonKey(name: 'meal_frequency_per_day_max')  int mealFrequencyPerDayMax, @JsonKey(name: 'hydration_ml_per_kg_min')  int hydrationMlPerKgMin, @JsonKey(name: 'hydration_ml_per_kg_max')  int hydrationMlPerKgMax, @JsonKey(name: 'peri_workout_nutrition')  String periWorkoutNutrition, @JsonKey(name: 'sleep_hours_min')  double sleepHoursMin, @JsonKey(name: 'sleep_hours_max')  double sleepHoursMax, @JsonKey(name: 'daily_steps_min')  int dailyStepsMin, @JsonKey(name: 'daily_steps_max')  int dailyStepsMax, @JsonKey(name: 'rest_day_modalities', readValue: readStringList)  List<String> restDayModalities, @JsonKey(name: 'stress_and_cns_recovery_guidance')  String stressAndCnsRecoveryGuidance, @JsonKey(name: 'nutrition_summary')  String nutritionSummary, @JsonKey(name: 'recovery_sleep_guidance')  String recoverySleepGuidance, @JsonKey(name: 'habit_behavior_guidance')  String habitBehaviorGuidance)?  $default,) {final _that = this;
switch (_that) {
case _UserHolisticProfile() when $default != null:
return $default(_that.holisticProfileId,_that.fitnessProgramId,_that.personaCode,_that.prototypeId,_that.personaName,_that.personaDescription,_that.isDefaultFallback,_that.matchPriority,_that.targetSex,_that.ageMin,_that.ageMax,_that.lifestyleActivityLevel,_that.bmiBand,_that.lifeStageTag,_that.caloricStrategy,_that.caloricDeltaKcalMin,_that.caloricDeltaKcalMax,_that.proteinGPerKgMin,_that.proteinGPerKgMax,_that.proteinScalingBasis,_that.carbsGPerKgMin,_that.carbsGPerKgMax,_that.fatGPerKgMin,_that.fatGPerKgMax,_that.mealFrequencyPerDayMin,_that.mealFrequencyPerDayMax,_that.hydrationMlPerKgMin,_that.hydrationMlPerKgMax,_that.periWorkoutNutrition,_that.sleepHoursMin,_that.sleepHoursMax,_that.dailyStepsMin,_that.dailyStepsMax,_that.restDayModalities,_that.stressAndCnsRecoveryGuidance,_that.nutritionSummary,_that.recoverySleepGuidance,_that.habitBehaviorGuidance);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserHolisticProfile implements UserHolisticProfile {
  const _UserHolisticProfile({@JsonKey(name: 'holistic_profile_id') required this.holisticProfileId, @JsonKey(name: 'fitness_program_id') required this.fitnessProgramId, @JsonKey(name: 'persona_code') required this.personaCode, @JsonKey(name: 'prototype_id') this.prototypeId, @JsonKey(name: 'persona_name') required this.personaName, @JsonKey(name: 'persona_description') required this.personaDescription, @JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse) this.isDefaultFallback = false, @JsonKey(name: 'match_priority') required this.matchPriority, @JsonKey(name: 'target_sex') this.targetSex = 'any', @JsonKey(name: 'age_min') this.ageMin, @JsonKey(name: 'age_max') this.ageMax, @JsonKey(name: 'lifestyle_activity_level') this.lifestyleActivityLevel = 'any', @JsonKey(name: 'bmi_band') this.bmiBand = 'any', @JsonKey(name: 'life_stage_tag') this.lifeStageTag = 'any', @JsonKey(name: 'caloric_strategy') required this.caloricStrategy, @JsonKey(name: 'caloric_delta_kcal_min') required this.caloricDeltaKcalMin, @JsonKey(name: 'caloric_delta_kcal_max') required this.caloricDeltaKcalMax, @JsonKey(name: 'protein_g_per_kg_min') required this.proteinGPerKgMin, @JsonKey(name: 'protein_g_per_kg_max') required this.proteinGPerKgMax, @JsonKey(name: 'protein_scaling_basis') this.proteinScalingBasis = 'total_bodyweight', @JsonKey(name: 'carbs_g_per_kg_min') required this.carbsGPerKgMin, @JsonKey(name: 'carbs_g_per_kg_max') required this.carbsGPerKgMax, @JsonKey(name: 'fat_g_per_kg_min') required this.fatGPerKgMin, @JsonKey(name: 'fat_g_per_kg_max') required this.fatGPerKgMax, @JsonKey(name: 'meal_frequency_per_day_min') required this.mealFrequencyPerDayMin, @JsonKey(name: 'meal_frequency_per_day_max') required this.mealFrequencyPerDayMax, @JsonKey(name: 'hydration_ml_per_kg_min') required this.hydrationMlPerKgMin, @JsonKey(name: 'hydration_ml_per_kg_max') required this.hydrationMlPerKgMax, @JsonKey(name: 'peri_workout_nutrition') required this.periWorkoutNutrition, @JsonKey(name: 'sleep_hours_min') required this.sleepHoursMin, @JsonKey(name: 'sleep_hours_max') required this.sleepHoursMax, @JsonKey(name: 'daily_steps_min') required this.dailyStepsMin, @JsonKey(name: 'daily_steps_max') required this.dailyStepsMax, @JsonKey(name: 'rest_day_modalities', readValue: readStringList)  List<String> restDayModalities = const [], @JsonKey(name: 'stress_and_cns_recovery_guidance') required this.stressAndCnsRecoveryGuidance, @JsonKey(name: 'nutrition_summary') required this.nutritionSummary, @JsonKey(name: 'recovery_sleep_guidance') required this.recoverySleepGuidance, @JsonKey(name: 'habit_behavior_guidance') required this.habitBehaviorGuidance}): _restDayModalities = restDayModalities;
  factory _UserHolisticProfile.fromJson(Map<String, dynamic> json) => _$UserHolisticProfileFromJson(json);

@override@JsonKey(name: 'holistic_profile_id') final  int holisticProfileId;
@override@JsonKey(name: 'fitness_program_id') final  int fitnessProgramId;
@override@JsonKey(name: 'persona_code') final  String personaCode;
@override@JsonKey(name: 'prototype_id') final  int? prototypeId;
@override@JsonKey(name: 'persona_name') final  String personaName;
@override@JsonKey(name: 'persona_description') final  String personaDescription;
@override@JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse) final  bool isDefaultFallback;
@override@JsonKey(name: 'match_priority') final  int matchPriority;
@override@JsonKey(name: 'target_sex') final  String targetSex;
@override@JsonKey(name: 'age_min') final  int? ageMin;
@override@JsonKey(name: 'age_max') final  int? ageMax;
@override@JsonKey(name: 'lifestyle_activity_level') final  String lifestyleActivityLevel;
@override@JsonKey(name: 'bmi_band') final  String bmiBand;
@override@JsonKey(name: 'life_stage_tag') final  String lifeStageTag;
@override@JsonKey(name: 'caloric_strategy') final  String caloricStrategy;
@override@JsonKey(name: 'caloric_delta_kcal_min') final  int caloricDeltaKcalMin;
@override@JsonKey(name: 'caloric_delta_kcal_max') final  int caloricDeltaKcalMax;
@override@JsonKey(name: 'protein_g_per_kg_min') final  double proteinGPerKgMin;
@override@JsonKey(name: 'protein_g_per_kg_max') final  double proteinGPerKgMax;
@override@JsonKey(name: 'protein_scaling_basis') final  String proteinScalingBasis;
@override@JsonKey(name: 'carbs_g_per_kg_min') final  double carbsGPerKgMin;
@override@JsonKey(name: 'carbs_g_per_kg_max') final  double carbsGPerKgMax;
@override@JsonKey(name: 'fat_g_per_kg_min') final  double fatGPerKgMin;
@override@JsonKey(name: 'fat_g_per_kg_max') final  double fatGPerKgMax;
@override@JsonKey(name: 'meal_frequency_per_day_min') final  int mealFrequencyPerDayMin;
@override@JsonKey(name: 'meal_frequency_per_day_max') final  int mealFrequencyPerDayMax;
@override@JsonKey(name: 'hydration_ml_per_kg_min') final  int hydrationMlPerKgMin;
@override@JsonKey(name: 'hydration_ml_per_kg_max') final  int hydrationMlPerKgMax;
@override@JsonKey(name: 'peri_workout_nutrition') final  String periWorkoutNutrition;
@override@JsonKey(name: 'sleep_hours_min') final  double sleepHoursMin;
@override@JsonKey(name: 'sleep_hours_max') final  double sleepHoursMax;
@override@JsonKey(name: 'daily_steps_min') final  int dailyStepsMin;
@override@JsonKey(name: 'daily_steps_max') final  int dailyStepsMax;
 final  List<String> _restDayModalities;
@override@JsonKey(name: 'rest_day_modalities', readValue: readStringList) List<String> get restDayModalities {
  if (_restDayModalities is EqualUnmodifiableListView) return _restDayModalities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_restDayModalities);
}

@override@JsonKey(name: 'stress_and_cns_recovery_guidance') final  String stressAndCnsRecoveryGuidance;
@override@JsonKey(name: 'nutrition_summary') final  String nutritionSummary;
@override@JsonKey(name: 'recovery_sleep_guidance') final  String recoverySleepGuidance;
@override@JsonKey(name: 'habit_behavior_guidance') final  String habitBehaviorGuidance;

/// Create a copy of UserHolisticProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserHolisticProfileCopyWith<_UserHolisticProfile> get copyWith => __$UserHolisticProfileCopyWithImpl<_UserHolisticProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserHolisticProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserHolisticProfile&&(identical(other.holisticProfileId, holisticProfileId) || other.holisticProfileId == holisticProfileId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.personaCode, personaCode) || other.personaCode == personaCode)&&(identical(other.prototypeId, prototypeId) || other.prototypeId == prototypeId)&&(identical(other.personaName, personaName) || other.personaName == personaName)&&(identical(other.personaDescription, personaDescription) || other.personaDescription == personaDescription)&&(identical(other.isDefaultFallback, isDefaultFallback) || other.isDefaultFallback == isDefaultFallback)&&(identical(other.matchPriority, matchPriority) || other.matchPriority == matchPriority)&&(identical(other.targetSex, targetSex) || other.targetSex == targetSex)&&(identical(other.ageMin, ageMin) || other.ageMin == ageMin)&&(identical(other.ageMax, ageMax) || other.ageMax == ageMax)&&(identical(other.lifestyleActivityLevel, lifestyleActivityLevel) || other.lifestyleActivityLevel == lifestyleActivityLevel)&&(identical(other.bmiBand, bmiBand) || other.bmiBand == bmiBand)&&(identical(other.lifeStageTag, lifeStageTag) || other.lifeStageTag == lifeStageTag)&&(identical(other.caloricStrategy, caloricStrategy) || other.caloricStrategy == caloricStrategy)&&(identical(other.caloricDeltaKcalMin, caloricDeltaKcalMin) || other.caloricDeltaKcalMin == caloricDeltaKcalMin)&&(identical(other.caloricDeltaKcalMax, caloricDeltaKcalMax) || other.caloricDeltaKcalMax == caloricDeltaKcalMax)&&(identical(other.proteinGPerKgMin, proteinGPerKgMin) || other.proteinGPerKgMin == proteinGPerKgMin)&&(identical(other.proteinGPerKgMax, proteinGPerKgMax) || other.proteinGPerKgMax == proteinGPerKgMax)&&(identical(other.proteinScalingBasis, proteinScalingBasis) || other.proteinScalingBasis == proteinScalingBasis)&&(identical(other.carbsGPerKgMin, carbsGPerKgMin) || other.carbsGPerKgMin == carbsGPerKgMin)&&(identical(other.carbsGPerKgMax, carbsGPerKgMax) || other.carbsGPerKgMax == carbsGPerKgMax)&&(identical(other.fatGPerKgMin, fatGPerKgMin) || other.fatGPerKgMin == fatGPerKgMin)&&(identical(other.fatGPerKgMax, fatGPerKgMax) || other.fatGPerKgMax == fatGPerKgMax)&&(identical(other.mealFrequencyPerDayMin, mealFrequencyPerDayMin) || other.mealFrequencyPerDayMin == mealFrequencyPerDayMin)&&(identical(other.mealFrequencyPerDayMax, mealFrequencyPerDayMax) || other.mealFrequencyPerDayMax == mealFrequencyPerDayMax)&&(identical(other.hydrationMlPerKgMin, hydrationMlPerKgMin) || other.hydrationMlPerKgMin == hydrationMlPerKgMin)&&(identical(other.hydrationMlPerKgMax, hydrationMlPerKgMax) || other.hydrationMlPerKgMax == hydrationMlPerKgMax)&&(identical(other.periWorkoutNutrition, periWorkoutNutrition) || other.periWorkoutNutrition == periWorkoutNutrition)&&(identical(other.sleepHoursMin, sleepHoursMin) || other.sleepHoursMin == sleepHoursMin)&&(identical(other.sleepHoursMax, sleepHoursMax) || other.sleepHoursMax == sleepHoursMax)&&(identical(other.dailyStepsMin, dailyStepsMin) || other.dailyStepsMin == dailyStepsMin)&&(identical(other.dailyStepsMax, dailyStepsMax) || other.dailyStepsMax == dailyStepsMax)&&const DeepCollectionEquality().equals(other.restDayModalities, _restDayModalities)&&(identical(other.stressAndCnsRecoveryGuidance, stressAndCnsRecoveryGuidance) || other.stressAndCnsRecoveryGuidance == stressAndCnsRecoveryGuidance)&&(identical(other.nutritionSummary, nutritionSummary) || other.nutritionSummary == nutritionSummary)&&(identical(other.recoverySleepGuidance, recoverySleepGuidance) || other.recoverySleepGuidance == recoverySleepGuidance)&&(identical(other.habitBehaviorGuidance, habitBehaviorGuidance) || other.habitBehaviorGuidance == habitBehaviorGuidance));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,holisticProfileId,fitnessProgramId,personaCode,prototypeId,personaName,personaDescription,isDefaultFallback,matchPriority,targetSex,ageMin,ageMax,lifestyleActivityLevel,bmiBand,lifeStageTag,caloricStrategy,caloricDeltaKcalMin,caloricDeltaKcalMax,proteinGPerKgMin,proteinGPerKgMax,proteinScalingBasis,carbsGPerKgMin,carbsGPerKgMax,fatGPerKgMin,fatGPerKgMax,mealFrequencyPerDayMin,mealFrequencyPerDayMax,hydrationMlPerKgMin,hydrationMlPerKgMax,periWorkoutNutrition,sleepHoursMin,sleepHoursMax,dailyStepsMin,dailyStepsMax,const DeepCollectionEquality().hash(_restDayModalities),stressAndCnsRecoveryGuidance,nutritionSummary,recoverySleepGuidance,habitBehaviorGuidance]);
}

@override
String toString() {
    return 'UserHolisticProfile(holisticProfileId: $holisticProfileId, fitnessProgramId: $fitnessProgramId, personaCode: $personaCode, prototypeId: $prototypeId, personaName: $personaName, personaDescription: $personaDescription, isDefaultFallback: $isDefaultFallback, matchPriority: $matchPriority, targetSex: $targetSex, ageMin: $ageMin, ageMax: $ageMax, lifestyleActivityLevel: $lifestyleActivityLevel, bmiBand: $bmiBand, lifeStageTag: $lifeStageTag, caloricStrategy: $caloricStrategy, caloricDeltaKcalMin: $caloricDeltaKcalMin, caloricDeltaKcalMax: $caloricDeltaKcalMax, proteinGPerKgMin: $proteinGPerKgMin, proteinGPerKgMax: $proteinGPerKgMax, proteinScalingBasis: $proteinScalingBasis, carbsGPerKgMin: $carbsGPerKgMin, carbsGPerKgMax: $carbsGPerKgMax, fatGPerKgMin: $fatGPerKgMin, fatGPerKgMax: $fatGPerKgMax, mealFrequencyPerDayMin: $mealFrequencyPerDayMin, mealFrequencyPerDayMax: $mealFrequencyPerDayMax, hydrationMlPerKgMin: $hydrationMlPerKgMin, hydrationMlPerKgMax: $hydrationMlPerKgMax, periWorkoutNutrition: $periWorkoutNutrition, sleepHoursMin: $sleepHoursMin, sleepHoursMax: $sleepHoursMax, dailyStepsMin: $dailyStepsMin, dailyStepsMax: $dailyStepsMax, restDayModalities: $restDayModalities, stressAndCnsRecoveryGuidance: $stressAndCnsRecoveryGuidance, nutritionSummary: $nutritionSummary, recoverySleepGuidance: $recoverySleepGuidance, habitBehaviorGuidance: $habitBehaviorGuidance)';
}


}

/// @nodoc
abstract mixin class _$UserHolisticProfileCopyWith<$Res> implements $UserHolisticProfileCopyWith<$Res> {
  factory _$UserHolisticProfileCopyWith(_UserHolisticProfile value, $Res Function(_UserHolisticProfile) _then) = __$UserHolisticProfileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'holistic_profile_id') int holisticProfileId,@JsonKey(name: 'fitness_program_id') int fitnessProgramId,@JsonKey(name: 'persona_code') String personaCode,@JsonKey(name: 'prototype_id') int? prototypeId,@JsonKey(name: 'persona_name') String personaName,@JsonKey(name: 'persona_description') String personaDescription,@JsonKey(name: 'is_default_fallback', readValue: readBoolDefaultFalse) bool isDefaultFallback,@JsonKey(name: 'match_priority') int matchPriority,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'lifestyle_activity_level') String lifestyleActivityLevel,@JsonKey(name: 'bmi_band') String bmiBand,@JsonKey(name: 'life_stage_tag') String lifeStageTag,@JsonKey(name: 'caloric_strategy') String caloricStrategy,@JsonKey(name: 'caloric_delta_kcal_min') int caloricDeltaKcalMin,@JsonKey(name: 'caloric_delta_kcal_max') int caloricDeltaKcalMax,@JsonKey(name: 'protein_g_per_kg_min') double proteinGPerKgMin,@JsonKey(name: 'protein_g_per_kg_max') double proteinGPerKgMax,@JsonKey(name: 'protein_scaling_basis') String proteinScalingBasis,@JsonKey(name: 'carbs_g_per_kg_min') double carbsGPerKgMin,@JsonKey(name: 'carbs_g_per_kg_max') double carbsGPerKgMax,@JsonKey(name: 'fat_g_per_kg_min') double fatGPerKgMin,@JsonKey(name: 'fat_g_per_kg_max') double fatGPerKgMax,@JsonKey(name: 'meal_frequency_per_day_min') int mealFrequencyPerDayMin,@JsonKey(name: 'meal_frequency_per_day_max') int mealFrequencyPerDayMax,@JsonKey(name: 'hydration_ml_per_kg_min') int hydrationMlPerKgMin,@JsonKey(name: 'hydration_ml_per_kg_max') int hydrationMlPerKgMax,@JsonKey(name: 'peri_workout_nutrition') String periWorkoutNutrition,@JsonKey(name: 'sleep_hours_min') double sleepHoursMin,@JsonKey(name: 'sleep_hours_max') double sleepHoursMax,@JsonKey(name: 'daily_steps_min') int dailyStepsMin,@JsonKey(name: 'daily_steps_max') int dailyStepsMax,@JsonKey(name: 'rest_day_modalities', readValue: readStringList) List<String> restDayModalities,@JsonKey(name: 'stress_and_cns_recovery_guidance') String stressAndCnsRecoveryGuidance,@JsonKey(name: 'nutrition_summary') String nutritionSummary,@JsonKey(name: 'recovery_sleep_guidance') String recoverySleepGuidance,@JsonKey(name: 'habit_behavior_guidance') String habitBehaviorGuidance
});




}
/// @nodoc
class __$UserHolisticProfileCopyWithImpl<$Res>
    implements _$UserHolisticProfileCopyWith<$Res> {
  __$UserHolisticProfileCopyWithImpl(this._self, this._then);

  final _UserHolisticProfile _self;
  final $Res Function(_UserHolisticProfile) _then;

/// Create a copy of UserHolisticProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? holisticProfileId = null,Object? fitnessProgramId = null,Object? personaCode = null,Object? prototypeId = freezed,Object? personaName = null,Object? personaDescription = null,Object? isDefaultFallback = null,Object? matchPriority = null,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? lifestyleActivityLevel = null,Object? bmiBand = null,Object? lifeStageTag = null,Object? caloricStrategy = null,Object? caloricDeltaKcalMin = null,Object? caloricDeltaKcalMax = null,Object? proteinGPerKgMin = null,Object? proteinGPerKgMax = null,Object? proteinScalingBasis = null,Object? carbsGPerKgMin = null,Object? carbsGPerKgMax = null,Object? fatGPerKgMin = null,Object? fatGPerKgMax = null,Object? mealFrequencyPerDayMin = null,Object? mealFrequencyPerDayMax = null,Object? hydrationMlPerKgMin = null,Object? hydrationMlPerKgMax = null,Object? periWorkoutNutrition = null,Object? sleepHoursMin = null,Object? sleepHoursMax = null,Object? dailyStepsMin = null,Object? dailyStepsMax = null,Object? restDayModalities = null,Object? stressAndCnsRecoveryGuidance = null,Object? nutritionSummary = null,Object? recoverySleepGuidance = null,Object? habitBehaviorGuidance = null,}) {
  return _then(_UserHolisticProfile(
holisticProfileId: null == holisticProfileId ? _self.holisticProfileId : holisticProfileId // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,personaCode: null == personaCode ? _self.personaCode : personaCode // ignore: cast_nullable_to_non_nullable
as String,prototypeId: freezed == prototypeId ? _self.prototypeId : prototypeId // ignore: cast_nullable_to_non_nullable
as int?,personaName: null == personaName ? _self.personaName : personaName // ignore: cast_nullable_to_non_nullable
as String,personaDescription: null == personaDescription ? _self.personaDescription : personaDescription // ignore: cast_nullable_to_non_nullable
as String,isDefaultFallback: null == isDefaultFallback ? _self.isDefaultFallback : isDefaultFallback // ignore: cast_nullable_to_non_nullable
as bool,matchPriority: null == matchPriority ? _self.matchPriority : matchPriority // ignore: cast_nullable_to_non_nullable
as int,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,lifestyleActivityLevel: null == lifestyleActivityLevel ? _self.lifestyleActivityLevel : lifestyleActivityLevel // ignore: cast_nullable_to_non_nullable
as String,bmiBand: null == bmiBand ? _self.bmiBand : bmiBand // ignore: cast_nullable_to_non_nullable
as String,lifeStageTag: null == lifeStageTag ? _self.lifeStageTag : lifeStageTag // ignore: cast_nullable_to_non_nullable
as String,caloricStrategy: null == caloricStrategy ? _self.caloricStrategy : caloricStrategy // ignore: cast_nullable_to_non_nullable
as String,caloricDeltaKcalMin: null == caloricDeltaKcalMin ? _self.caloricDeltaKcalMin : caloricDeltaKcalMin // ignore: cast_nullable_to_non_nullable
as int,caloricDeltaKcalMax: null == caloricDeltaKcalMax ? _self.caloricDeltaKcalMax : caloricDeltaKcalMax // ignore: cast_nullable_to_non_nullable
as int,proteinGPerKgMin: null == proteinGPerKgMin ? _self.proteinGPerKgMin : proteinGPerKgMin // ignore: cast_nullable_to_non_nullable
as double,proteinGPerKgMax: null == proteinGPerKgMax ? _self.proteinGPerKgMax : proteinGPerKgMax // ignore: cast_nullable_to_non_nullable
as double,proteinScalingBasis: null == proteinScalingBasis ? _self.proteinScalingBasis : proteinScalingBasis // ignore: cast_nullable_to_non_nullable
as String,carbsGPerKgMin: null == carbsGPerKgMin ? _self.carbsGPerKgMin : carbsGPerKgMin // ignore: cast_nullable_to_non_nullable
as double,carbsGPerKgMax: null == carbsGPerKgMax ? _self.carbsGPerKgMax : carbsGPerKgMax // ignore: cast_nullable_to_non_nullable
as double,fatGPerKgMin: null == fatGPerKgMin ? _self.fatGPerKgMin : fatGPerKgMin // ignore: cast_nullable_to_non_nullable
as double,fatGPerKgMax: null == fatGPerKgMax ? _self.fatGPerKgMax : fatGPerKgMax // ignore: cast_nullable_to_non_nullable
as double,mealFrequencyPerDayMin: null == mealFrequencyPerDayMin ? _self.mealFrequencyPerDayMin : mealFrequencyPerDayMin // ignore: cast_nullable_to_non_nullable
as int,mealFrequencyPerDayMax: null == mealFrequencyPerDayMax ? _self.mealFrequencyPerDayMax : mealFrequencyPerDayMax // ignore: cast_nullable_to_non_nullable
as int,hydrationMlPerKgMin: null == hydrationMlPerKgMin ? _self.hydrationMlPerKgMin : hydrationMlPerKgMin // ignore: cast_nullable_to_non_nullable
as int,hydrationMlPerKgMax: null == hydrationMlPerKgMax ? _self.hydrationMlPerKgMax : hydrationMlPerKgMax // ignore: cast_nullable_to_non_nullable
as int,periWorkoutNutrition: null == periWorkoutNutrition ? _self.periWorkoutNutrition : periWorkoutNutrition // ignore: cast_nullable_to_non_nullable
as String,sleepHoursMin: null == sleepHoursMin ? _self.sleepHoursMin : sleepHoursMin // ignore: cast_nullable_to_non_nullable
as double,sleepHoursMax: null == sleepHoursMax ? _self.sleepHoursMax : sleepHoursMax // ignore: cast_nullable_to_non_nullable
as double,dailyStepsMin: null == dailyStepsMin ? _self.dailyStepsMin : dailyStepsMin // ignore: cast_nullable_to_non_nullable
as int,dailyStepsMax: null == dailyStepsMax ? _self.dailyStepsMax : dailyStepsMax // ignore: cast_nullable_to_non_nullable
as int,restDayModalities: null == restDayModalities ? _self._restDayModalities : restDayModalities // ignore: cast_nullable_to_non_nullable
as List<String>,stressAndCnsRecoveryGuidance: null == stressAndCnsRecoveryGuidance ? _self.stressAndCnsRecoveryGuidance : stressAndCnsRecoveryGuidance // ignore: cast_nullable_to_non_nullable
as String,nutritionSummary: null == nutritionSummary ? _self.nutritionSummary : nutritionSummary // ignore: cast_nullable_to_non_nullable
as String,recoverySleepGuidance: null == recoverySleepGuidance ? _self.recoverySleepGuidance : recoverySleepGuidance // ignore: cast_nullable_to_non_nullable
as String,habitBehaviorGuidance: null == habitBehaviorGuidance ? _self.habitBehaviorGuidance : habitBehaviorGuidance // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
