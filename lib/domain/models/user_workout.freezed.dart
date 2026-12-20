// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_workout.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserWorkout {

@JsonKey(name: 'workout_id', readValue: _readWorkoutId) int? get workoutId;@JsonKey(name: 'training_plan_id') int? get trainingPlanId;@JsonKey(name: 'workout_name', readValue: _readWorkoutName) String? get workoutName;@JsonKey(name: 'day_label') String? get dayLabel;@JsonKey(name: 'order_in_cycle') int? get orderInCycle;@JsonKey(name: 'day_offset_in_cycle') int? get dayOffsetInCycle;@JsonKey(name: 'week_number') int? get weekNumber; String? get summary;@JsonKey(name: 'workout_type') String get workoutType;@JsonKey(name: 'duration_min_minutes') int? get durationMinMinutes;@JsonKey(name: 'duration_max_minutes') int? get durationMaxMinutes;@JsonKey(name: 'estimated_duration_minutes') int? get estimatedDurationMinutes;@JsonKey(name: 'intensity_target') String? get intensityTarget;@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment;@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> get equipmentRequired;@JsonKey(name: 'is_optional') bool get isOptional;@JsonKey(name: 'calories_burned_stated_min') double? get caloriesBurnedStatedMin;@JsonKey(name: 'calories_burned_stated_max') double? get caloriesBurnedStatedMax;@JsonKey(name: 'calories_stated_reference') String? get caloriesStatedReference;@JsonKey(name: 'calories_burned_estimate_min') double? get caloriesBurnedEstimateMin;@JsonKey(name: 'calories_burned_estimate_max') double? get caloriesBurnedEstimateMax;@JsonKey(name: 'difficulty_level') String get difficultyLevel;@JsonKey(name: 'goals', readValue: readStringList) List<String> get goals;@JsonKey(name: 'is_free_sample') bool get isFreeSample;@JsonKey(name: 'status') String get status;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'media_url') String? get mediaUrl;@JsonKey(name: 'price') double get price;@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> get equipmentOptional;@JsonKey(name: 'target_sex') String get targetSex;@JsonKey(name: 'age_min') int? get ageMin;@JsonKey(name: 'age_max') int? get ageMax;@JsonKey(name: 'special_populations', readValue: readStringList) List<String> get specialPopulations;@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> get primaryGoals;@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> get trainingModalities;@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> get excludedInjuriesAndPain;@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> get parqContraindications;@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> get clinicalContraindications;@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool get isPregnancySafe;@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool get isPostpartumSafe;@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool get isLowImpact;@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool get healthScreeningVerified;@JsonKey(name: 'match_score', includeIfNull: false) int? get matchScore; int? get fitnessProgramId; int? get offsetDays; List<Activity> get activities; List<int> get tagIds;@SupabaseTagsConverter() List<Tag>? get tags;
/// Create a copy of UserWorkout
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserWorkoutCopyWith<UserWorkout> get copyWith => _$UserWorkoutCopyWithImpl<UserWorkout>(this as UserWorkout, _$identity);

  /// Serializes this UserWorkout to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserWorkout;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserWorkout&&(identical(other.workoutId, _this.workoutId) || other.workoutId == _this.workoutId)&&(identical(other.trainingPlanId, _this.trainingPlanId) || other.trainingPlanId == _this.trainingPlanId)&&(identical(other.workoutName, _this.workoutName) || other.workoutName == _this.workoutName)&&(identical(other.dayLabel, _this.dayLabel) || other.dayLabel == _this.dayLabel)&&(identical(other.orderInCycle, _this.orderInCycle) || other.orderInCycle == _this.orderInCycle)&&(identical(other.dayOffsetInCycle, _this.dayOffsetInCycle) || other.dayOffsetInCycle == _this.dayOffsetInCycle)&&(identical(other.weekNumber, _this.weekNumber) || other.weekNumber == _this.weekNumber)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.workoutType, _this.workoutType) || other.workoutType == _this.workoutType)&&(identical(other.durationMinMinutes, _this.durationMinMinutes) || other.durationMinMinutes == _this.durationMinMinutes)&&(identical(other.durationMaxMinutes, _this.durationMaxMinutes) || other.durationMaxMinutes == _this.durationMaxMinutes)&&(identical(other.estimatedDurationMinutes, _this.estimatedDurationMinutes) || other.estimatedDurationMinutes == _this.estimatedDurationMinutes)&&(identical(other.intensityTarget, _this.intensityTarget) || other.intensityTarget == _this.intensityTarget)&&const DeepCollectionEquality().equals(other.environment, _this.environment)&&const DeepCollectionEquality().equals(other.equipmentRequired, _this.equipmentRequired)&&(identical(other.isOptional, _this.isOptional) || other.isOptional == _this.isOptional)&&(identical(other.caloriesBurnedStatedMin, _this.caloriesBurnedStatedMin) || other.caloriesBurnedStatedMin == _this.caloriesBurnedStatedMin)&&(identical(other.caloriesBurnedStatedMax, _this.caloriesBurnedStatedMax) || other.caloriesBurnedStatedMax == _this.caloriesBurnedStatedMax)&&(identical(other.caloriesStatedReference, _this.caloriesStatedReference) || other.caloriesStatedReference == _this.caloriesStatedReference)&&(identical(other.caloriesBurnedEstimateMin, _this.caloriesBurnedEstimateMin) || other.caloriesBurnedEstimateMin == _this.caloriesBurnedEstimateMin)&&(identical(other.caloriesBurnedEstimateMax, _this.caloriesBurnedEstimateMax) || other.caloriesBurnedEstimateMax == _this.caloriesBurnedEstimateMax)&&(identical(other.difficultyLevel, _this.difficultyLevel) || other.difficultyLevel == _this.difficultyLevel)&&const DeepCollectionEquality().equals(other.goals, _this.goals)&&(identical(other.isFreeSample, _this.isFreeSample) || other.isFreeSample == _this.isFreeSample)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.mediaUrl, _this.mediaUrl) || other.mediaUrl == _this.mediaUrl)&&(identical(other.price, _this.price) || other.price == _this.price)&&const DeepCollectionEquality().equals(other.equipmentOptional, _this.equipmentOptional)&&(identical(other.targetSex, _this.targetSex) || other.targetSex == _this.targetSex)&&(identical(other.ageMin, _this.ageMin) || other.ageMin == _this.ageMin)&&(identical(other.ageMax, _this.ageMax) || other.ageMax == _this.ageMax)&&const DeepCollectionEquality().equals(other.specialPopulations, _this.specialPopulations)&&const DeepCollectionEquality().equals(other.primaryGoals, _this.primaryGoals)&&const DeepCollectionEquality().equals(other.trainingModalities, _this.trainingModalities)&&const DeepCollectionEquality().equals(other.excludedInjuriesAndPain, _this.excludedInjuriesAndPain)&&const DeepCollectionEquality().equals(other.parqContraindications, _this.parqContraindications)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _this.clinicalContraindications)&&(identical(other.isPregnancySafe, _this.isPregnancySafe) || other.isPregnancySafe == _this.isPregnancySafe)&&(identical(other.isPostpartumSafe, _this.isPostpartumSafe) || other.isPostpartumSafe == _this.isPostpartumSafe)&&(identical(other.isLowImpact, _this.isLowImpact) || other.isLowImpact == _this.isLowImpact)&&(identical(other.healthScreeningVerified, _this.healthScreeningVerified) || other.healthScreeningVerified == _this.healthScreeningVerified)&&(identical(other.matchScore, _this.matchScore) || other.matchScore == _this.matchScore)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.offsetDays, _this.offsetDays) || other.offsetDays == _this.offsetDays)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserWorkout;
  return Object.hashAll([runtimeType,_this.workoutId,_this.trainingPlanId,_this.workoutName,_this.dayLabel,_this.orderInCycle,_this.dayOffsetInCycle,_this.weekNumber,_this.summary,_this.workoutType,_this.durationMinMinutes,_this.durationMaxMinutes,_this.estimatedDurationMinutes,_this.intensityTarget,const DeepCollectionEquality().hash(_this.environment),const DeepCollectionEquality().hash(_this.equipmentRequired),_this.isOptional,_this.caloriesBurnedStatedMin,_this.caloriesBurnedStatedMax,_this.caloriesStatedReference,_this.caloriesBurnedEstimateMin,_this.caloriesBurnedEstimateMax,_this.difficultyLevel,const DeepCollectionEquality().hash(_this.goals),_this.isFreeSample,_this.status,_this.thumbnailUrl,_this.mediaUrl,_this.price,const DeepCollectionEquality().hash(_this.equipmentOptional),_this.targetSex,_this.ageMin,_this.ageMax,const DeepCollectionEquality().hash(_this.specialPopulations),const DeepCollectionEquality().hash(_this.primaryGoals),const DeepCollectionEquality().hash(_this.trainingModalities),const DeepCollectionEquality().hash(_this.excludedInjuriesAndPain),const DeepCollectionEquality().hash(_this.parqContraindications),const DeepCollectionEquality().hash(_this.clinicalContraindications),_this.isPregnancySafe,_this.isPostpartumSafe,_this.isLowImpact,_this.healthScreeningVerified,_this.matchScore,_this.fitnessProgramId,_this.offsetDays,const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.tagIds),const DeepCollectionEquality().hash(_this.tags)]);
}

@override
String toString() {
  final _this = this as UserWorkout;
  return 'UserWorkout(workoutId: ${_this.workoutId}, trainingPlanId: ${_this.trainingPlanId}, workoutName: ${_this.workoutName}, dayLabel: ${_this.dayLabel}, orderInCycle: ${_this.orderInCycle}, dayOffsetInCycle: ${_this.dayOffsetInCycle}, weekNumber: ${_this.weekNumber}, summary: ${_this.summary}, workoutType: ${_this.workoutType}, durationMinMinutes: ${_this.durationMinMinutes}, durationMaxMinutes: ${_this.durationMaxMinutes}, estimatedDurationMinutes: ${_this.estimatedDurationMinutes}, intensityTarget: ${_this.intensityTarget}, environment: ${_this.environment}, equipmentRequired: ${_this.equipmentRequired}, isOptional: ${_this.isOptional}, caloriesBurnedStatedMin: ${_this.caloriesBurnedStatedMin}, caloriesBurnedStatedMax: ${_this.caloriesBurnedStatedMax}, caloriesStatedReference: ${_this.caloriesStatedReference}, caloriesBurnedEstimateMin: ${_this.caloriesBurnedEstimateMin}, caloriesBurnedEstimateMax: ${_this.caloriesBurnedEstimateMax}, difficultyLevel: ${_this.difficultyLevel}, goals: ${_this.goals}, isFreeSample: ${_this.isFreeSample}, status: ${_this.status}, thumbnailUrl: ${_this.thumbnailUrl}, mediaUrl: ${_this.mediaUrl}, price: ${_this.price}, equipmentOptional: ${_this.equipmentOptional}, targetSex: ${_this.targetSex}, ageMin: ${_this.ageMin}, ageMax: ${_this.ageMax}, specialPopulations: ${_this.specialPopulations}, primaryGoals: ${_this.primaryGoals}, trainingModalities: ${_this.trainingModalities}, excludedInjuriesAndPain: ${_this.excludedInjuriesAndPain}, parqContraindications: ${_this.parqContraindications}, clinicalContraindications: ${_this.clinicalContraindications}, isPregnancySafe: ${_this.isPregnancySafe}, isPostpartumSafe: ${_this.isPostpartumSafe}, isLowImpact: ${_this.isLowImpact}, healthScreeningVerified: ${_this.healthScreeningVerified}, matchScore: ${_this.matchScore}, fitnessProgramId: ${_this.fitnessProgramId}, offsetDays: ${_this.offsetDays}, activities: ${_this.activities}, tagIds: ${_this.tagIds}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $UserWorkoutCopyWith<$Res>  {
  factory $UserWorkoutCopyWith(UserWorkout value, $Res Function(UserWorkout) _then) = _$UserWorkoutCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'workout_id', readValue: _readWorkoutId) int? workoutId,@JsonKey(name: 'training_plan_id') int? trainingPlanId,@JsonKey(name: 'workout_name', readValue: _readWorkoutName) String? workoutName,@JsonKey(name: 'day_label') String? dayLabel,@JsonKey(name: 'order_in_cycle') int? orderInCycle,@JsonKey(name: 'day_offset_in_cycle') int? dayOffsetInCycle,@JsonKey(name: 'week_number') int? weekNumber, String? summary,@JsonKey(name: 'workout_type') String workoutType,@JsonKey(name: 'duration_min_minutes') int? durationMinMinutes,@JsonKey(name: 'duration_max_minutes') int? durationMaxMinutes,@JsonKey(name: 'estimated_duration_minutes') int? estimatedDurationMinutes,@JsonKey(name: 'intensity_target') String? intensityTarget,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> equipmentRequired,@JsonKey(name: 'is_optional') bool isOptional,@JsonKey(name: 'calories_burned_stated_min') double? caloriesBurnedStatedMin,@JsonKey(name: 'calories_burned_stated_max') double? caloriesBurnedStatedMax,@JsonKey(name: 'calories_stated_reference') String? caloriesStatedReference,@JsonKey(name: 'calories_burned_estimate_min') double? caloriesBurnedEstimateMin,@JsonKey(name: 'calories_burned_estimate_max') double? caloriesBurnedEstimateMax,@JsonKey(name: 'difficulty_level') String difficultyLevel,@JsonKey(name: 'goals', readValue: readStringList) List<String> goals,@JsonKey(name: 'is_free_sample') bool isFreeSample,@JsonKey(name: 'status') String status,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'price') double price,@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> equipmentOptional,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'special_populations', readValue: readStringList) List<String> specialPopulations,@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> primaryGoals,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> excludedInjuriesAndPain,@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> parqContraindications,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications,@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool isPregnancySafe,@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool isPostpartumSafe,@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool isLowImpact,@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool healthScreeningVerified,@JsonKey(name: 'match_score', includeIfNull: false) int? matchScore, int? fitnessProgramId, int? offsetDays, List<Activity> activities, List<int> tagIds,@SupabaseTagsConverter() List<Tag>? tags
});




}
/// @nodoc
class _$UserWorkoutCopyWithImpl<$Res>
    implements $UserWorkoutCopyWith<$Res> {
  _$UserWorkoutCopyWithImpl(this._self, this._then);

  final UserWorkout _self;
  final $Res Function(UserWorkout) _then;

/// Create a copy of UserWorkout
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? workoutId = freezed,Object? trainingPlanId = freezed,Object? workoutName = freezed,Object? dayLabel = freezed,Object? orderInCycle = freezed,Object? dayOffsetInCycle = freezed,Object? weekNumber = freezed,Object? summary = freezed,Object? workoutType = null,Object? durationMinMinutes = freezed,Object? durationMaxMinutes = freezed,Object? estimatedDurationMinutes = freezed,Object? intensityTarget = freezed,Object? environment = null,Object? equipmentRequired = null,Object? isOptional = null,Object? caloriesBurnedStatedMin = freezed,Object? caloriesBurnedStatedMax = freezed,Object? caloriesStatedReference = freezed,Object? caloriesBurnedEstimateMin = freezed,Object? caloriesBurnedEstimateMax = freezed,Object? difficultyLevel = null,Object? goals = null,Object? isFreeSample = null,Object? status = null,Object? thumbnailUrl = freezed,Object? mediaUrl = freezed,Object? price = null,Object? equipmentOptional = null,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? specialPopulations = null,Object? primaryGoals = null,Object? trainingModalities = null,Object? excludedInjuriesAndPain = null,Object? parqContraindications = null,Object? clinicalContraindications = null,Object? isPregnancySafe = null,Object? isPostpartumSafe = null,Object? isLowImpact = null,Object? healthScreeningVerified = null,Object? matchScore = freezed,Object? fitnessProgramId = freezed,Object? offsetDays = freezed,Object? activities = null,Object? tagIds = null,Object? tags = freezed,}) {
  return _then(UserWorkout(
workoutId: freezed == workoutId ? _self.workoutId : workoutId // ignore: cast_nullable_to_non_nullable
as int?,trainingPlanId: freezed == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int?,workoutName: freezed == workoutName ? _self.workoutName : workoutName // ignore: cast_nullable_to_non_nullable
as String?,dayLabel: freezed == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String?,orderInCycle: freezed == orderInCycle ? _self.orderInCycle : orderInCycle // ignore: cast_nullable_to_non_nullable
as int?,dayOffsetInCycle: freezed == dayOffsetInCycle ? _self.dayOffsetInCycle : dayOffsetInCycle // ignore: cast_nullable_to_non_nullable
as int?,weekNumber: freezed == weekNumber ? _self.weekNumber : weekNumber // ignore: cast_nullable_to_non_nullable
as int?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,workoutType: null == workoutType ? _self.workoutType : workoutType // ignore: cast_nullable_to_non_nullable
as String,durationMinMinutes: freezed == durationMinMinutes ? _self.durationMinMinutes : durationMinMinutes // ignore: cast_nullable_to_non_nullable
as int?,durationMaxMinutes: freezed == durationMaxMinutes ? _self.durationMaxMinutes : durationMaxMinutes // ignore: cast_nullable_to_non_nullable
as int?,estimatedDurationMinutes: freezed == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,intensityTarget: freezed == intensityTarget ? _self.intensityTarget : intensityTarget // ignore: cast_nullable_to_non_nullable
as String?,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentRequired: null == equipmentRequired ? _self.equipmentRequired : equipmentRequired // ignore: cast_nullable_to_non_nullable
as List<String>,isOptional: null == isOptional ? _self.isOptional : isOptional // ignore: cast_nullable_to_non_nullable
as bool,caloriesBurnedStatedMin: freezed == caloriesBurnedStatedMin ? _self.caloriesBurnedStatedMin : caloriesBurnedStatedMin // ignore: cast_nullable_to_non_nullable
as double?,caloriesBurnedStatedMax: freezed == caloriesBurnedStatedMax ? _self.caloriesBurnedStatedMax : caloriesBurnedStatedMax // ignore: cast_nullable_to_non_nullable
as double?,caloriesStatedReference: freezed == caloriesStatedReference ? _self.caloriesStatedReference : caloriesStatedReference // ignore: cast_nullable_to_non_nullable
as String?,caloriesBurnedEstimateMin: freezed == caloriesBurnedEstimateMin ? _self.caloriesBurnedEstimateMin : caloriesBurnedEstimateMin // ignore: cast_nullable_to_non_nullable
as double?,caloriesBurnedEstimateMax: freezed == caloriesBurnedEstimateMax ? _self.caloriesBurnedEstimateMax : caloriesBurnedEstimateMax // ignore: cast_nullable_to_non_nullable
as double?,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,isFreeSample: null == isFreeSample ? _self.isFreeSample : isFreeSample // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,equipmentOptional: null == equipmentOptional ? _self.equipmentOptional : equipmentOptional // ignore: cast_nullable_to_non_nullable
as List<String>,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,specialPopulations: null == specialPopulations ? _self.specialPopulations : specialPopulations // ignore: cast_nullable_to_non_nullable
as List<String>,primaryGoals: null == primaryGoals ? _self.primaryGoals : primaryGoals // ignore: cast_nullable_to_non_nullable
as List<String>,trainingModalities: null == trainingModalities ? _self.trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,excludedInjuriesAndPain: null == excludedInjuriesAndPain ? _self.excludedInjuriesAndPain : excludedInjuriesAndPain // ignore: cast_nullable_to_non_nullable
as List<String>,parqContraindications: null == parqContraindications ? _self.parqContraindications : parqContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self.clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancySafe: null == isPregnancySafe ? _self.isPregnancySafe : isPregnancySafe // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumSafe: null == isPostpartumSafe ? _self.isPostpartumSafe : isPostpartumSafe // ignore: cast_nullable_to_non_nullable
as bool,isLowImpact: null == isLowImpact ? _self.isLowImpact : isLowImpact // ignore: cast_nullable_to_non_nullable
as bool,healthScreeningVerified: null == healthScreeningVerified ? _self.healthScreeningVerified : healthScreeningVerified // ignore: cast_nullable_to_non_nullable
as bool,matchScore: freezed == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,offsetDays: freezed == offsetDays ? _self.offsetDays : offsetDays // ignore: cast_nullable_to_non_nullable
as int?,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<int>,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserWorkout].
extension UserWorkoutPatterns on UserWorkout {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserWorkout value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserWorkout() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserWorkout value)  $default,){
final _that = this;
switch (_that) {
case _UserWorkout():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserWorkout value)?  $default,){
final _that = this;
switch (_that) {
case _UserWorkout() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'workout_id', readValue: _readWorkoutId)  int? workoutId, @JsonKey(name: 'training_plan_id')  int? trainingPlanId, @JsonKey(name: 'workout_name', readValue: _readWorkoutName)  String? workoutName, @JsonKey(name: 'day_label')  String? dayLabel, @JsonKey(name: 'order_in_cycle')  int? orderInCycle, @JsonKey(name: 'day_offset_in_cycle')  int? dayOffsetInCycle, @JsonKey(name: 'week_number')  int? weekNumber,  String? summary, @JsonKey(name: 'workout_type')  String workoutType, @JsonKey(name: 'duration_min_minutes')  int? durationMinMinutes, @JsonKey(name: 'duration_max_minutes')  int? durationMaxMinutes, @JsonKey(name: 'estimated_duration_minutes')  int? estimatedDurationMinutes, @JsonKey(name: 'intensity_target')  String? intensityTarget, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'is_optional')  bool isOptional, @JsonKey(name: 'calories_burned_stated_min')  double? caloriesBurnedStatedMin, @JsonKey(name: 'calories_burned_stated_max')  double? caloriesBurnedStatedMax, @JsonKey(name: 'calories_stated_reference')  String? caloriesStatedReference, @JsonKey(name: 'calories_burned_estimate_min')  double? caloriesBurnedEstimateMin, @JsonKey(name: 'calories_burned_estimate_max')  double? caloriesBurnedEstimateMax, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'is_free_sample')  bool isFreeSample, @JsonKey(name: 'status')  String status, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'price')  double price, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'match_score', includeIfNull: false)  int? matchScore,  int? fitnessProgramId,  int? offsetDays,  List<Activity> activities,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserWorkout() when $default != null:
return $default(_that.workoutId,_that.trainingPlanId,_that.workoutName,_that.dayLabel,_that.orderInCycle,_that.dayOffsetInCycle,_that.weekNumber,_that.summary,_that.workoutType,_that.durationMinMinutes,_that.durationMaxMinutes,_that.estimatedDurationMinutes,_that.intensityTarget,_that.environment,_that.equipmentRequired,_that.isOptional,_that.caloriesBurnedStatedMin,_that.caloriesBurnedStatedMax,_that.caloriesStatedReference,_that.caloriesBurnedEstimateMin,_that.caloriesBurnedEstimateMax,_that.difficultyLevel,_that.goals,_that.isFreeSample,_that.status,_that.thumbnailUrl,_that.mediaUrl,_that.price,_that.equipmentOptional,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.primaryGoals,_that.trainingModalities,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.matchScore,_that.fitnessProgramId,_that.offsetDays,_that.activities,_that.tagIds,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'workout_id', readValue: _readWorkoutId)  int? workoutId, @JsonKey(name: 'training_plan_id')  int? trainingPlanId, @JsonKey(name: 'workout_name', readValue: _readWorkoutName)  String? workoutName, @JsonKey(name: 'day_label')  String? dayLabel, @JsonKey(name: 'order_in_cycle')  int? orderInCycle, @JsonKey(name: 'day_offset_in_cycle')  int? dayOffsetInCycle, @JsonKey(name: 'week_number')  int? weekNumber,  String? summary, @JsonKey(name: 'workout_type')  String workoutType, @JsonKey(name: 'duration_min_minutes')  int? durationMinMinutes, @JsonKey(name: 'duration_max_minutes')  int? durationMaxMinutes, @JsonKey(name: 'estimated_duration_minutes')  int? estimatedDurationMinutes, @JsonKey(name: 'intensity_target')  String? intensityTarget, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'is_optional')  bool isOptional, @JsonKey(name: 'calories_burned_stated_min')  double? caloriesBurnedStatedMin, @JsonKey(name: 'calories_burned_stated_max')  double? caloriesBurnedStatedMax, @JsonKey(name: 'calories_stated_reference')  String? caloriesStatedReference, @JsonKey(name: 'calories_burned_estimate_min')  double? caloriesBurnedEstimateMin, @JsonKey(name: 'calories_burned_estimate_max')  double? caloriesBurnedEstimateMax, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'is_free_sample')  bool isFreeSample, @JsonKey(name: 'status')  String status, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'price')  double price, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'match_score', includeIfNull: false)  int? matchScore,  int? fitnessProgramId,  int? offsetDays,  List<Activity> activities,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)  $default,) {final _that = this;
switch (_that) {
case _UserWorkout():
return $default(_that.workoutId,_that.trainingPlanId,_that.workoutName,_that.dayLabel,_that.orderInCycle,_that.dayOffsetInCycle,_that.weekNumber,_that.summary,_that.workoutType,_that.durationMinMinutes,_that.durationMaxMinutes,_that.estimatedDurationMinutes,_that.intensityTarget,_that.environment,_that.equipmentRequired,_that.isOptional,_that.caloriesBurnedStatedMin,_that.caloriesBurnedStatedMax,_that.caloriesStatedReference,_that.caloriesBurnedEstimateMin,_that.caloriesBurnedEstimateMax,_that.difficultyLevel,_that.goals,_that.isFreeSample,_that.status,_that.thumbnailUrl,_that.mediaUrl,_that.price,_that.equipmentOptional,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.primaryGoals,_that.trainingModalities,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.matchScore,_that.fitnessProgramId,_that.offsetDays,_that.activities,_that.tagIds,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'workout_id', readValue: _readWorkoutId)  int? workoutId, @JsonKey(name: 'training_plan_id')  int? trainingPlanId, @JsonKey(name: 'workout_name', readValue: _readWorkoutName)  String? workoutName, @JsonKey(name: 'day_label')  String? dayLabel, @JsonKey(name: 'order_in_cycle')  int? orderInCycle, @JsonKey(name: 'day_offset_in_cycle')  int? dayOffsetInCycle, @JsonKey(name: 'week_number')  int? weekNumber,  String? summary, @JsonKey(name: 'workout_type')  String workoutType, @JsonKey(name: 'duration_min_minutes')  int? durationMinMinutes, @JsonKey(name: 'duration_max_minutes')  int? durationMaxMinutes, @JsonKey(name: 'estimated_duration_minutes')  int? estimatedDurationMinutes, @JsonKey(name: 'intensity_target')  String? intensityTarget, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'is_optional')  bool isOptional, @JsonKey(name: 'calories_burned_stated_min')  double? caloriesBurnedStatedMin, @JsonKey(name: 'calories_burned_stated_max')  double? caloriesBurnedStatedMax, @JsonKey(name: 'calories_stated_reference')  String? caloriesStatedReference, @JsonKey(name: 'calories_burned_estimate_min')  double? caloriesBurnedEstimateMin, @JsonKey(name: 'calories_burned_estimate_max')  double? caloriesBurnedEstimateMax, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'is_free_sample')  bool isFreeSample, @JsonKey(name: 'status')  String status, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'price')  double price, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'match_score', includeIfNull: false)  int? matchScore,  int? fitnessProgramId,  int? offsetDays,  List<Activity> activities,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)?  $default,) {final _that = this;
switch (_that) {
case _UserWorkout() when $default != null:
return $default(_that.workoutId,_that.trainingPlanId,_that.workoutName,_that.dayLabel,_that.orderInCycle,_that.dayOffsetInCycle,_that.weekNumber,_that.summary,_that.workoutType,_that.durationMinMinutes,_that.durationMaxMinutes,_that.estimatedDurationMinutes,_that.intensityTarget,_that.environment,_that.equipmentRequired,_that.isOptional,_that.caloriesBurnedStatedMin,_that.caloriesBurnedStatedMax,_that.caloriesStatedReference,_that.caloriesBurnedEstimateMin,_that.caloriesBurnedEstimateMax,_that.difficultyLevel,_that.goals,_that.isFreeSample,_that.status,_that.thumbnailUrl,_that.mediaUrl,_that.price,_that.equipmentOptional,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.primaryGoals,_that.trainingModalities,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.matchScore,_that.fitnessProgramId,_that.offsetDays,_that.activities,_that.tagIds,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserWorkout extends UserWorkout {
  const _UserWorkout({@JsonKey(name: 'workout_id', readValue: _readWorkoutId) this.workoutId, @JsonKey(name: 'training_plan_id') this.trainingPlanId, @JsonKey(name: 'workout_name', readValue: _readWorkoutName) this.workoutName, @JsonKey(name: 'day_label') this.dayLabel, @JsonKey(name: 'order_in_cycle') this.orderInCycle, @JsonKey(name: 'day_offset_in_cycle') this.dayOffsetInCycle, @JsonKey(name: 'week_number') this.weekNumber, this.summary, @JsonKey(name: 'workout_type') this.workoutType = 'strength', @JsonKey(name: 'duration_min_minutes') this.durationMinMinutes, @JsonKey(name: 'duration_max_minutes') this.durationMaxMinutes, @JsonKey(name: 'estimated_duration_minutes') this.estimatedDurationMinutes, @JsonKey(name: 'intensity_target') this.intensityTarget, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment = const [], @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired = const [], @JsonKey(name: 'is_optional') this.isOptional = false, @JsonKey(name: 'calories_burned_stated_min') this.caloriesBurnedStatedMin, @JsonKey(name: 'calories_burned_stated_max') this.caloriesBurnedStatedMax, @JsonKey(name: 'calories_stated_reference') this.caloriesStatedReference, @JsonKey(name: 'calories_burned_estimate_min') this.caloriesBurnedEstimateMin, @JsonKey(name: 'calories_burned_estimate_max') this.caloriesBurnedEstimateMax, @JsonKey(name: 'difficulty_level') this.difficultyLevel = 'beginner', @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals = const [], @JsonKey(name: 'is_free_sample') this.isFreeSample = false, @JsonKey(name: 'status') this.status = 'available', @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'media_url') this.mediaUrl, @JsonKey(name: 'price') this.price = 0.00, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional = const [], @JsonKey(name: 'target_sex') this.targetSex = 'any', @JsonKey(name: 'age_min') this.ageMin, @JsonKey(name: 'age_max') this.ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations = const [], @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals = const [], @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities = const [], @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain = const [], @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications = const [], @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications = const [], @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) this.isPregnancySafe = false, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) this.isPostpartumSafe = false, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) this.isLowImpact = false, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) this.healthScreeningVerified = false, @JsonKey(name: 'match_score', includeIfNull: false) this.matchScore, this.fitnessProgramId, this.offsetDays,  List<Activity> activities = const [],  List<int> tagIds = const [], @SupabaseTagsConverter()  List<Tag>? tags}): _environment = environment,_equipmentRequired = equipmentRequired,_goals = goals,_equipmentOptional = equipmentOptional,_specialPopulations = specialPopulations,_primaryGoals = primaryGoals,_trainingModalities = trainingModalities,_excludedInjuriesAndPain = excludedInjuriesAndPain,_parqContraindications = parqContraindications,_clinicalContraindications = clinicalContraindications,_activities = activities,_tagIds = tagIds,_tags = tags,super._();
  factory _UserWorkout.fromJson(Map<String, dynamic> json) => _$UserWorkoutFromJson(json);

@override@JsonKey(name: 'workout_id', readValue: _readWorkoutId) final  int? workoutId;
@override@JsonKey(name: 'training_plan_id') final  int? trainingPlanId;
@override@JsonKey(name: 'workout_name', readValue: _readWorkoutName) final  String? workoutName;
@override@JsonKey(name: 'day_label') final  String? dayLabel;
@override@JsonKey(name: 'order_in_cycle') final  int? orderInCycle;
@override@JsonKey(name: 'day_offset_in_cycle') final  int? dayOffsetInCycle;
@override@JsonKey(name: 'week_number') final  int? weekNumber;
@override final  String? summary;
@override@JsonKey(name: 'workout_type') final  String workoutType;
@override@JsonKey(name: 'duration_min_minutes') final  int? durationMinMinutes;
@override@JsonKey(name: 'duration_max_minutes') final  int? durationMaxMinutes;
@override@JsonKey(name: 'estimated_duration_minutes') final  int? estimatedDurationMinutes;
@override@JsonKey(name: 'intensity_target') final  String? intensityTarget;
 final  List<String> _environment;
@override@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment {
  if (_environment is EqualUnmodifiableListView) return _environment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_environment);
}

 final  List<String> _equipmentRequired;
@override@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> get equipmentRequired {
  if (_equipmentRequired is EqualUnmodifiableListView) return _equipmentRequired;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipmentRequired);
}

@override@JsonKey(name: 'is_optional') final  bool isOptional;
@override@JsonKey(name: 'calories_burned_stated_min') final  double? caloriesBurnedStatedMin;
@override@JsonKey(name: 'calories_burned_stated_max') final  double? caloriesBurnedStatedMax;
@override@JsonKey(name: 'calories_stated_reference') final  String? caloriesStatedReference;
@override@JsonKey(name: 'calories_burned_estimate_min') final  double? caloriesBurnedEstimateMin;
@override@JsonKey(name: 'calories_burned_estimate_max') final  double? caloriesBurnedEstimateMax;
@override@JsonKey(name: 'difficulty_level') final  String difficultyLevel;
 final  List<String> _goals;
@override@JsonKey(name: 'goals', readValue: readStringList) List<String> get goals {
  if (_goals is EqualUnmodifiableListView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goals);
}

@override@JsonKey(name: 'is_free_sample') final  bool isFreeSample;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
@override@JsonKey(name: 'media_url') final  String? mediaUrl;
@override@JsonKey(name: 'price') final  double price;
 final  List<String> _equipmentOptional;
@override@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> get equipmentOptional {
  if (_equipmentOptional is EqualUnmodifiableListView) return _equipmentOptional;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipmentOptional);
}

@override@JsonKey(name: 'target_sex') final  String targetSex;
@override@JsonKey(name: 'age_min') final  int? ageMin;
@override@JsonKey(name: 'age_max') final  int? ageMax;
 final  List<String> _specialPopulations;
@override@JsonKey(name: 'special_populations', readValue: readStringList) List<String> get specialPopulations {
  if (_specialPopulations is EqualUnmodifiableListView) return _specialPopulations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialPopulations);
}

 final  List<String> _primaryGoals;
@override@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> get primaryGoals {
  if (_primaryGoals is EqualUnmodifiableListView) return _primaryGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_primaryGoals);
}

 final  List<String> _trainingModalities;
@override@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> get trainingModalities {
  if (_trainingModalities is EqualUnmodifiableListView) return _trainingModalities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainingModalities);
}

 final  List<String> _excludedInjuriesAndPain;
@override@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> get excludedInjuriesAndPain {
  if (_excludedInjuriesAndPain is EqualUnmodifiableListView) return _excludedInjuriesAndPain;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_excludedInjuriesAndPain);
}

 final  List<String> _parqContraindications;
@override@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> get parqContraindications {
  if (_parqContraindications is EqualUnmodifiableListView) return _parqContraindications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parqContraindications);
}

 final  List<String> _clinicalContraindications;
@override@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> get clinicalContraindications {
  if (_clinicalContraindications is EqualUnmodifiableListView) return _clinicalContraindications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clinicalContraindications);
}

@override@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) final  bool isPregnancySafe;
@override@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) final  bool isPostpartumSafe;
@override@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) final  bool isLowImpact;
@override@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) final  bool healthScreeningVerified;
@override@JsonKey(name: 'match_score', includeIfNull: false) final  int? matchScore;
@override final  int? fitnessProgramId;
@override final  int? offsetDays;
 final  List<Activity> _activities;
@override@JsonKey() List<Activity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<int> _tagIds;
@override@JsonKey() List<int> get tagIds {
  if (_tagIds is EqualUnmodifiableListView) return _tagIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tagIds);
}

 final  List<Tag>? _tags;
@override@SupabaseTagsConverter() List<Tag>? get tags {
  final value = _tags;
  if (value == null) return null;
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}


/// Create a copy of UserWorkout
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserWorkoutCopyWith<_UserWorkout> get copyWith => __$UserWorkoutCopyWithImpl<_UserWorkout>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserWorkoutToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserWorkout&&(identical(other.workoutId, workoutId) || other.workoutId == workoutId)&&(identical(other.trainingPlanId, trainingPlanId) || other.trainingPlanId == trainingPlanId)&&(identical(other.workoutName, workoutName) || other.workoutName == workoutName)&&(identical(other.dayLabel, dayLabel) || other.dayLabel == dayLabel)&&(identical(other.orderInCycle, orderInCycle) || other.orderInCycle == orderInCycle)&&(identical(other.dayOffsetInCycle, dayOffsetInCycle) || other.dayOffsetInCycle == dayOffsetInCycle)&&(identical(other.weekNumber, weekNumber) || other.weekNumber == weekNumber)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.workoutType, workoutType) || other.workoutType == workoutType)&&(identical(other.durationMinMinutes, durationMinMinutes) || other.durationMinMinutes == durationMinMinutes)&&(identical(other.durationMaxMinutes, durationMaxMinutes) || other.durationMaxMinutes == durationMaxMinutes)&&(identical(other.estimatedDurationMinutes, estimatedDurationMinutes) || other.estimatedDurationMinutes == estimatedDurationMinutes)&&(identical(other.intensityTarget, intensityTarget) || other.intensityTarget == intensityTarget)&&const DeepCollectionEquality().equals(other.environment, _environment)&&const DeepCollectionEquality().equals(other.equipmentRequired, _equipmentRequired)&&(identical(other.isOptional, isOptional) || other.isOptional == isOptional)&&(identical(other.caloriesBurnedStatedMin, caloriesBurnedStatedMin) || other.caloriesBurnedStatedMin == caloriesBurnedStatedMin)&&(identical(other.caloriesBurnedStatedMax, caloriesBurnedStatedMax) || other.caloriesBurnedStatedMax == caloriesBurnedStatedMax)&&(identical(other.caloriesStatedReference, caloriesStatedReference) || other.caloriesStatedReference == caloriesStatedReference)&&(identical(other.caloriesBurnedEstimateMin, caloriesBurnedEstimateMin) || other.caloriesBurnedEstimateMin == caloriesBurnedEstimateMin)&&(identical(other.caloriesBurnedEstimateMax, caloriesBurnedEstimateMax) || other.caloriesBurnedEstimateMax == caloriesBurnedEstimateMax)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&const DeepCollectionEquality().equals(other.goals, _goals)&&(identical(other.isFreeSample, isFreeSample) || other.isFreeSample == isFreeSample)&&(identical(other.status, status) || other.status == status)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.price, price) || other.price == price)&&const DeepCollectionEquality().equals(other.equipmentOptional, _equipmentOptional)&&(identical(other.targetSex, targetSex) || other.targetSex == targetSex)&&(identical(other.ageMin, ageMin) || other.ageMin == ageMin)&&(identical(other.ageMax, ageMax) || other.ageMax == ageMax)&&const DeepCollectionEquality().equals(other.specialPopulations, _specialPopulations)&&const DeepCollectionEquality().equals(other.primaryGoals, _primaryGoals)&&const DeepCollectionEquality().equals(other.trainingModalities, _trainingModalities)&&const DeepCollectionEquality().equals(other.excludedInjuriesAndPain, _excludedInjuriesAndPain)&&const DeepCollectionEquality().equals(other.parqContraindications, _parqContraindications)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _clinicalContraindications)&&(identical(other.isPregnancySafe, isPregnancySafe) || other.isPregnancySafe == isPregnancySafe)&&(identical(other.isPostpartumSafe, isPostpartumSafe) || other.isPostpartumSafe == isPostpartumSafe)&&(identical(other.isLowImpact, isLowImpact) || other.isLowImpact == isLowImpact)&&(identical(other.healthScreeningVerified, healthScreeningVerified) || other.healthScreeningVerified == healthScreeningVerified)&&(identical(other.matchScore, matchScore) || other.matchScore == matchScore)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.offsetDays, offsetDays) || other.offsetDays == offsetDays)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,workoutId,trainingPlanId,workoutName,dayLabel,orderInCycle,dayOffsetInCycle,weekNumber,summary,workoutType,durationMinMinutes,durationMaxMinutes,estimatedDurationMinutes,intensityTarget,const DeepCollectionEquality().hash(_environment),const DeepCollectionEquality().hash(_equipmentRequired),isOptional,caloriesBurnedStatedMin,caloriesBurnedStatedMax,caloriesStatedReference,caloriesBurnedEstimateMin,caloriesBurnedEstimateMax,difficultyLevel,const DeepCollectionEquality().hash(_goals),isFreeSample,status,thumbnailUrl,mediaUrl,price,const DeepCollectionEquality().hash(_equipmentOptional),targetSex,ageMin,ageMax,const DeepCollectionEquality().hash(_specialPopulations),const DeepCollectionEquality().hash(_primaryGoals),const DeepCollectionEquality().hash(_trainingModalities),const DeepCollectionEquality().hash(_excludedInjuriesAndPain),const DeepCollectionEquality().hash(_parqContraindications),const DeepCollectionEquality().hash(_clinicalContraindications),isPregnancySafe,isPostpartumSafe,isLowImpact,healthScreeningVerified,matchScore,fitnessProgramId,offsetDays,const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_tags)]);
}

@override
String toString() {
    return 'UserWorkout(workoutId: $workoutId, trainingPlanId: $trainingPlanId, workoutName: $workoutName, dayLabel: $dayLabel, orderInCycle: $orderInCycle, dayOffsetInCycle: $dayOffsetInCycle, weekNumber: $weekNumber, summary: $summary, workoutType: $workoutType, durationMinMinutes: $durationMinMinutes, durationMaxMinutes: $durationMaxMinutes, estimatedDurationMinutes: $estimatedDurationMinutes, intensityTarget: $intensityTarget, environment: $environment, equipmentRequired: $equipmentRequired, isOptional: $isOptional, caloriesBurnedStatedMin: $caloriesBurnedStatedMin, caloriesBurnedStatedMax: $caloriesBurnedStatedMax, caloriesStatedReference: $caloriesStatedReference, caloriesBurnedEstimateMin: $caloriesBurnedEstimateMin, caloriesBurnedEstimateMax: $caloriesBurnedEstimateMax, difficultyLevel: $difficultyLevel, goals: $goals, isFreeSample: $isFreeSample, status: $status, thumbnailUrl: $thumbnailUrl, mediaUrl: $mediaUrl, price: $price, equipmentOptional: $equipmentOptional, targetSex: $targetSex, ageMin: $ageMin, ageMax: $ageMax, specialPopulations: $specialPopulations, primaryGoals: $primaryGoals, trainingModalities: $trainingModalities, excludedInjuriesAndPain: $excludedInjuriesAndPain, parqContraindications: $parqContraindications, clinicalContraindications: $clinicalContraindications, isPregnancySafe: $isPregnancySafe, isPostpartumSafe: $isPostpartumSafe, isLowImpact: $isLowImpact, healthScreeningVerified: $healthScreeningVerified, matchScore: $matchScore, fitnessProgramId: $fitnessProgramId, offsetDays: $offsetDays, activities: $activities, tagIds: $tagIds, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$UserWorkoutCopyWith<$Res> implements $UserWorkoutCopyWith<$Res> {
  factory _$UserWorkoutCopyWith(_UserWorkout value, $Res Function(_UserWorkout) _then) = __$UserWorkoutCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'workout_id', readValue: _readWorkoutId) int? workoutId,@JsonKey(name: 'training_plan_id') int? trainingPlanId,@JsonKey(name: 'workout_name', readValue: _readWorkoutName) String? workoutName,@JsonKey(name: 'day_label') String? dayLabel,@JsonKey(name: 'order_in_cycle') int? orderInCycle,@JsonKey(name: 'day_offset_in_cycle') int? dayOffsetInCycle,@JsonKey(name: 'week_number') int? weekNumber, String? summary,@JsonKey(name: 'workout_type') String workoutType,@JsonKey(name: 'duration_min_minutes') int? durationMinMinutes,@JsonKey(name: 'duration_max_minutes') int? durationMaxMinutes,@JsonKey(name: 'estimated_duration_minutes') int? estimatedDurationMinutes,@JsonKey(name: 'intensity_target') String? intensityTarget,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> equipmentRequired,@JsonKey(name: 'is_optional') bool isOptional,@JsonKey(name: 'calories_burned_stated_min') double? caloriesBurnedStatedMin,@JsonKey(name: 'calories_burned_stated_max') double? caloriesBurnedStatedMax,@JsonKey(name: 'calories_stated_reference') String? caloriesStatedReference,@JsonKey(name: 'calories_burned_estimate_min') double? caloriesBurnedEstimateMin,@JsonKey(name: 'calories_burned_estimate_max') double? caloriesBurnedEstimateMax,@JsonKey(name: 'difficulty_level') String difficultyLevel,@JsonKey(name: 'goals', readValue: readStringList) List<String> goals,@JsonKey(name: 'is_free_sample') bool isFreeSample,@JsonKey(name: 'status') String status,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'price') double price,@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> equipmentOptional,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'special_populations', readValue: readStringList) List<String> specialPopulations,@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> primaryGoals,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> excludedInjuriesAndPain,@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> parqContraindications,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications,@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool isPregnancySafe,@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool isPostpartumSafe,@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool isLowImpact,@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool healthScreeningVerified,@JsonKey(name: 'match_score', includeIfNull: false) int? matchScore, int? fitnessProgramId, int? offsetDays, List<Activity> activities, List<int> tagIds,@SupabaseTagsConverter() List<Tag>? tags
});




}
/// @nodoc
class __$UserWorkoutCopyWithImpl<$Res>
    implements _$UserWorkoutCopyWith<$Res> {
  __$UserWorkoutCopyWithImpl(this._self, this._then);

  final _UserWorkout _self;
  final $Res Function(_UserWorkout) _then;

/// Create a copy of UserWorkout
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? workoutId = freezed,Object? trainingPlanId = freezed,Object? workoutName = freezed,Object? dayLabel = freezed,Object? orderInCycle = freezed,Object? dayOffsetInCycle = freezed,Object? weekNumber = freezed,Object? summary = freezed,Object? workoutType = null,Object? durationMinMinutes = freezed,Object? durationMaxMinutes = freezed,Object? estimatedDurationMinutes = freezed,Object? intensityTarget = freezed,Object? environment = null,Object? equipmentRequired = null,Object? isOptional = null,Object? caloriesBurnedStatedMin = freezed,Object? caloriesBurnedStatedMax = freezed,Object? caloriesStatedReference = freezed,Object? caloriesBurnedEstimateMin = freezed,Object? caloriesBurnedEstimateMax = freezed,Object? difficultyLevel = null,Object? goals = null,Object? isFreeSample = null,Object? status = null,Object? thumbnailUrl = freezed,Object? mediaUrl = freezed,Object? price = null,Object? equipmentOptional = null,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? specialPopulations = null,Object? primaryGoals = null,Object? trainingModalities = null,Object? excludedInjuriesAndPain = null,Object? parqContraindications = null,Object? clinicalContraindications = null,Object? isPregnancySafe = null,Object? isPostpartumSafe = null,Object? isLowImpact = null,Object? healthScreeningVerified = null,Object? matchScore = freezed,Object? fitnessProgramId = freezed,Object? offsetDays = freezed,Object? activities = null,Object? tagIds = null,Object? tags = freezed,}) {
  return _then(_UserWorkout(
workoutId: freezed == workoutId ? _self.workoutId : workoutId // ignore: cast_nullable_to_non_nullable
as int?,trainingPlanId: freezed == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int?,workoutName: freezed == workoutName ? _self.workoutName : workoutName // ignore: cast_nullable_to_non_nullable
as String?,dayLabel: freezed == dayLabel ? _self.dayLabel : dayLabel // ignore: cast_nullable_to_non_nullable
as String?,orderInCycle: freezed == orderInCycle ? _self.orderInCycle : orderInCycle // ignore: cast_nullable_to_non_nullable
as int?,dayOffsetInCycle: freezed == dayOffsetInCycle ? _self.dayOffsetInCycle : dayOffsetInCycle // ignore: cast_nullable_to_non_nullable
as int?,weekNumber: freezed == weekNumber ? _self.weekNumber : weekNumber // ignore: cast_nullable_to_non_nullable
as int?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,workoutType: null == workoutType ? _self.workoutType : workoutType // ignore: cast_nullable_to_non_nullable
as String,durationMinMinutes: freezed == durationMinMinutes ? _self.durationMinMinutes : durationMinMinutes // ignore: cast_nullable_to_non_nullable
as int?,durationMaxMinutes: freezed == durationMaxMinutes ? _self.durationMaxMinutes : durationMaxMinutes // ignore: cast_nullable_to_non_nullable
as int?,estimatedDurationMinutes: freezed == estimatedDurationMinutes ? _self.estimatedDurationMinutes : estimatedDurationMinutes // ignore: cast_nullable_to_non_nullable
as int?,intensityTarget: freezed == intensityTarget ? _self.intensityTarget : intensityTarget // ignore: cast_nullable_to_non_nullable
as String?,environment: null == environment ? _self._environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentRequired: null == equipmentRequired ? _self._equipmentRequired : equipmentRequired // ignore: cast_nullable_to_non_nullable
as List<String>,isOptional: null == isOptional ? _self.isOptional : isOptional // ignore: cast_nullable_to_non_nullable
as bool,caloriesBurnedStatedMin: freezed == caloriesBurnedStatedMin ? _self.caloriesBurnedStatedMin : caloriesBurnedStatedMin // ignore: cast_nullable_to_non_nullable
as double?,caloriesBurnedStatedMax: freezed == caloriesBurnedStatedMax ? _self.caloriesBurnedStatedMax : caloriesBurnedStatedMax // ignore: cast_nullable_to_non_nullable
as double?,caloriesStatedReference: freezed == caloriesStatedReference ? _self.caloriesStatedReference : caloriesStatedReference // ignore: cast_nullable_to_non_nullable
as String?,caloriesBurnedEstimateMin: freezed == caloriesBurnedEstimateMin ? _self.caloriesBurnedEstimateMin : caloriesBurnedEstimateMin // ignore: cast_nullable_to_non_nullable
as double?,caloriesBurnedEstimateMax: freezed == caloriesBurnedEstimateMax ? _self.caloriesBurnedEstimateMax : caloriesBurnedEstimateMax // ignore: cast_nullable_to_non_nullable
as double?,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,isFreeSample: null == isFreeSample ? _self.isFreeSample : isFreeSample // ignore: cast_nullable_to_non_nullable
as bool,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,equipmentOptional: null == equipmentOptional ? _self._equipmentOptional : equipmentOptional // ignore: cast_nullable_to_non_nullable
as List<String>,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,specialPopulations: null == specialPopulations ? _self._specialPopulations : specialPopulations // ignore: cast_nullable_to_non_nullable
as List<String>,primaryGoals: null == primaryGoals ? _self._primaryGoals : primaryGoals // ignore: cast_nullable_to_non_nullable
as List<String>,trainingModalities: null == trainingModalities ? _self._trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,excludedInjuriesAndPain: null == excludedInjuriesAndPain ? _self._excludedInjuriesAndPain : excludedInjuriesAndPain // ignore: cast_nullable_to_non_nullable
as List<String>,parqContraindications: null == parqContraindications ? _self._parqContraindications : parqContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self._clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancySafe: null == isPregnancySafe ? _self.isPregnancySafe : isPregnancySafe // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumSafe: null == isPostpartumSafe ? _self.isPostpartumSafe : isPostpartumSafe // ignore: cast_nullable_to_non_nullable
as bool,isLowImpact: null == isLowImpact ? _self.isLowImpact : isLowImpact // ignore: cast_nullable_to_non_nullable
as bool,healthScreeningVerified: null == healthScreeningVerified ? _self.healthScreeningVerified : healthScreeningVerified // ignore: cast_nullable_to_non_nullable
as bool,matchScore: freezed == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,offsetDays: freezed == offsetDays ? _self.offsetDays : offsetDays // ignore: cast_nullable_to_non_nullable
as int?,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<int>,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,
  ));
}


}

// dart format on
