// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_training_plan.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserTrainingPlan {

@JsonKey(name: 'training_plan_id') int get trainingPlanId;@JsonKey(name: 'plan_name') String get planName; String get summary;@JsonKey(name: 'author_or_coach') String? get authorOrCoach;@JsonKey(name: 'difficulty_level') String get difficultyLevel;@JsonKey(name: 'target_sex') String get targetSex;@JsonKey(name: 'age_min') int? get ageMin;@JsonKey(name: 'age_max') int? get ageMax;@JsonKey(name: 'special_populations', readValue: readStringList) List<String> get specialPopulations;@JsonKey(name: 'training_focus', readValue: readStringList) List<String> get trainingFocus;@JsonKey(name: 'split_type') String get splitType;@JsonKey(name: 'strength_days_per_week_min') int? get strengthDaysPerWeekMin;@JsonKey(name: 'strength_days_per_week_max') int? get strengthDaysPerWeekMax;@JsonKey(name: 'cardio_days_per_week_min') int? get cardioDaysPerWeekMin;@JsonKey(name: 'cardio_days_per_week_max') int? get cardioDaysPerWeekMax;@JsonKey(name: 'session_duration_min_minutes') int? get sessionDurationMinMinutes;@JsonKey(name: 'session_duration_max_minutes') int? get sessionDurationMaxMinutes;@JsonKey(name: 'duration_weeks_min') int? get durationWeeksMin;@JsonKey(name: 'duration_weeks_max') int? get durationWeeksMax;@JsonKey(name: 'cycle_length_weeks') int? get cycleLengthWeeks;@JsonKey(name: 'schedule_pattern') String? get schedulePattern;@JsonKey(name: 'recommended_weekdays', readValue: readStringList) List<String> get recommendedWeekdays;@JsonKey(name: 'rest_days_rule') String? get restDaysRule;@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> get equipmentRequired;@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> get equipmentOptional;@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment;@JsonKey(name: 'intensity_method') String? get intensityMethod;@JsonKey(name: 'periodization_model') String? get periodizationModel;@JsonKey(name: 'starting_load_method') String? get startingLoadMethod;@JsonKey(name: 'warm_up_protocol') String? get warmUpProtocol;@JsonKey(name: 'cool_down_protocol') String? get coolDownProtocol;@JsonKey(name: 'next_plan_recommended') String? get nextPlanRecommended;@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> get externalResources;@JsonKey(name: 'goals', readValue: readStringList) List<String> get goals;@JsonKey(name: 'is_standalone_sale') bool get isStandaloneSale;@JsonKey(name: 'price') double get price;@JsonKey(name: 'status') String get status;@JsonKey(name: 'category_id') int? get categoryId;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'media_url') String? get mediaUrl;@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> get primaryGoals;@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> get trainingModalities;@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> get excludedInjuriesAndPain;@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> get parqContraindications;@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> get clinicalContraindications;@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool get isPregnancySafe;@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool get isPostpartumSafe;@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool get isLowImpact;@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool get healthScreeningVerified;@JsonKey(name: 'match_score', includeIfNull: false) int? get matchScore;@JsonKey(name: 'commercial_pitch') String get commercialPitch;@JsonKey(name: 'goal_achievement_summary') String? get goalAchievementSummary;@JsonKey(name: 'level_advancement_summary') String? get levelAdvancementSummary;
/// Create a copy of UserTrainingPlan
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserTrainingPlanCopyWith<UserTrainingPlan> get copyWith => _$UserTrainingPlanCopyWithImpl<UserTrainingPlan>(this as UserTrainingPlan, _$identity);

  /// Serializes this UserTrainingPlan to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserTrainingPlan;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTrainingPlan&&(identical(other.trainingPlanId, _this.trainingPlanId) || other.trainingPlanId == _this.trainingPlanId)&&(identical(other.planName, _this.planName) || other.planName == _this.planName)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.authorOrCoach, _this.authorOrCoach) || other.authorOrCoach == _this.authorOrCoach)&&(identical(other.difficultyLevel, _this.difficultyLevel) || other.difficultyLevel == _this.difficultyLevel)&&(identical(other.targetSex, _this.targetSex) || other.targetSex == _this.targetSex)&&(identical(other.ageMin, _this.ageMin) || other.ageMin == _this.ageMin)&&(identical(other.ageMax, _this.ageMax) || other.ageMax == _this.ageMax)&&const DeepCollectionEquality().equals(other.specialPopulations, _this.specialPopulations)&&const DeepCollectionEquality().equals(other.trainingFocus, _this.trainingFocus)&&(identical(other.splitType, _this.splitType) || other.splitType == _this.splitType)&&(identical(other.strengthDaysPerWeekMin, _this.strengthDaysPerWeekMin) || other.strengthDaysPerWeekMin == _this.strengthDaysPerWeekMin)&&(identical(other.strengthDaysPerWeekMax, _this.strengthDaysPerWeekMax) || other.strengthDaysPerWeekMax == _this.strengthDaysPerWeekMax)&&(identical(other.cardioDaysPerWeekMin, _this.cardioDaysPerWeekMin) || other.cardioDaysPerWeekMin == _this.cardioDaysPerWeekMin)&&(identical(other.cardioDaysPerWeekMax, _this.cardioDaysPerWeekMax) || other.cardioDaysPerWeekMax == _this.cardioDaysPerWeekMax)&&(identical(other.sessionDurationMinMinutes, _this.sessionDurationMinMinutes) || other.sessionDurationMinMinutes == _this.sessionDurationMinMinutes)&&(identical(other.sessionDurationMaxMinutes, _this.sessionDurationMaxMinutes) || other.sessionDurationMaxMinutes == _this.sessionDurationMaxMinutes)&&(identical(other.durationWeeksMin, _this.durationWeeksMin) || other.durationWeeksMin == _this.durationWeeksMin)&&(identical(other.durationWeeksMax, _this.durationWeeksMax) || other.durationWeeksMax == _this.durationWeeksMax)&&(identical(other.cycleLengthWeeks, _this.cycleLengthWeeks) || other.cycleLengthWeeks == _this.cycleLengthWeeks)&&(identical(other.schedulePattern, _this.schedulePattern) || other.schedulePattern == _this.schedulePattern)&&const DeepCollectionEquality().equals(other.recommendedWeekdays, _this.recommendedWeekdays)&&(identical(other.restDaysRule, _this.restDaysRule) || other.restDaysRule == _this.restDaysRule)&&const DeepCollectionEquality().equals(other.equipmentRequired, _this.equipmentRequired)&&const DeepCollectionEquality().equals(other.equipmentOptional, _this.equipmentOptional)&&const DeepCollectionEquality().equals(other.environment, _this.environment)&&(identical(other.intensityMethod, _this.intensityMethod) || other.intensityMethod == _this.intensityMethod)&&(identical(other.periodizationModel, _this.periodizationModel) || other.periodizationModel == _this.periodizationModel)&&(identical(other.startingLoadMethod, _this.startingLoadMethod) || other.startingLoadMethod == _this.startingLoadMethod)&&(identical(other.warmUpProtocol, _this.warmUpProtocol) || other.warmUpProtocol == _this.warmUpProtocol)&&(identical(other.coolDownProtocol, _this.coolDownProtocol) || other.coolDownProtocol == _this.coolDownProtocol)&&(identical(other.nextPlanRecommended, _this.nextPlanRecommended) || other.nextPlanRecommended == _this.nextPlanRecommended)&&const DeepCollectionEquality().equals(other.externalResources, _this.externalResources)&&const DeepCollectionEquality().equals(other.goals, _this.goals)&&(identical(other.isStandaloneSale, _this.isStandaloneSale) || other.isStandaloneSale == _this.isStandaloneSale)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.mediaUrl, _this.mediaUrl) || other.mediaUrl == _this.mediaUrl)&&const DeepCollectionEquality().equals(other.primaryGoals, _this.primaryGoals)&&const DeepCollectionEquality().equals(other.trainingModalities, _this.trainingModalities)&&const DeepCollectionEquality().equals(other.excludedInjuriesAndPain, _this.excludedInjuriesAndPain)&&const DeepCollectionEquality().equals(other.parqContraindications, _this.parqContraindications)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _this.clinicalContraindications)&&(identical(other.isPregnancySafe, _this.isPregnancySafe) || other.isPregnancySafe == _this.isPregnancySafe)&&(identical(other.isPostpartumSafe, _this.isPostpartumSafe) || other.isPostpartumSafe == _this.isPostpartumSafe)&&(identical(other.isLowImpact, _this.isLowImpact) || other.isLowImpact == _this.isLowImpact)&&(identical(other.healthScreeningVerified, _this.healthScreeningVerified) || other.healthScreeningVerified == _this.healthScreeningVerified)&&(identical(other.matchScore, _this.matchScore) || other.matchScore == _this.matchScore)&&(identical(other.commercialPitch, _this.commercialPitch) || other.commercialPitch == _this.commercialPitch)&&(identical(other.goalAchievementSummary, _this.goalAchievementSummary) || other.goalAchievementSummary == _this.goalAchievementSummary)&&(identical(other.levelAdvancementSummary, _this.levelAdvancementSummary) || other.levelAdvancementSummary == _this.levelAdvancementSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserTrainingPlan;
  return Object.hashAll([runtimeType,_this.trainingPlanId,_this.planName,_this.summary,_this.authorOrCoach,_this.difficultyLevel,_this.targetSex,_this.ageMin,_this.ageMax,const DeepCollectionEquality().hash(_this.specialPopulations),const DeepCollectionEquality().hash(_this.trainingFocus),_this.splitType,_this.strengthDaysPerWeekMin,_this.strengthDaysPerWeekMax,_this.cardioDaysPerWeekMin,_this.cardioDaysPerWeekMax,_this.sessionDurationMinMinutes,_this.sessionDurationMaxMinutes,_this.durationWeeksMin,_this.durationWeeksMax,_this.cycleLengthWeeks,_this.schedulePattern,const DeepCollectionEquality().hash(_this.recommendedWeekdays),_this.restDaysRule,const DeepCollectionEquality().hash(_this.equipmentRequired),const DeepCollectionEquality().hash(_this.equipmentOptional),const DeepCollectionEquality().hash(_this.environment),_this.intensityMethod,_this.periodizationModel,_this.startingLoadMethod,_this.warmUpProtocol,_this.coolDownProtocol,_this.nextPlanRecommended,const DeepCollectionEquality().hash(_this.externalResources),const DeepCollectionEquality().hash(_this.goals),_this.isStandaloneSale,_this.price,_this.status,_this.categoryId,_this.thumbnailUrl,_this.mediaUrl,const DeepCollectionEquality().hash(_this.primaryGoals),const DeepCollectionEquality().hash(_this.trainingModalities),const DeepCollectionEquality().hash(_this.excludedInjuriesAndPain),const DeepCollectionEquality().hash(_this.parqContraindications),const DeepCollectionEquality().hash(_this.clinicalContraindications),_this.isPregnancySafe,_this.isPostpartumSafe,_this.isLowImpact,_this.healthScreeningVerified,_this.matchScore,_this.commercialPitch,_this.goalAchievementSummary,_this.levelAdvancementSummary]);
}

@override
String toString() {
  final _this = this as UserTrainingPlan;
  return 'UserTrainingPlan(trainingPlanId: ${_this.trainingPlanId}, planName: ${_this.planName}, summary: ${_this.summary}, authorOrCoach: ${_this.authorOrCoach}, difficultyLevel: ${_this.difficultyLevel}, targetSex: ${_this.targetSex}, ageMin: ${_this.ageMin}, ageMax: ${_this.ageMax}, specialPopulations: ${_this.specialPopulations}, trainingFocus: ${_this.trainingFocus}, splitType: ${_this.splitType}, strengthDaysPerWeekMin: ${_this.strengthDaysPerWeekMin}, strengthDaysPerWeekMax: ${_this.strengthDaysPerWeekMax}, cardioDaysPerWeekMin: ${_this.cardioDaysPerWeekMin}, cardioDaysPerWeekMax: ${_this.cardioDaysPerWeekMax}, sessionDurationMinMinutes: ${_this.sessionDurationMinMinutes}, sessionDurationMaxMinutes: ${_this.sessionDurationMaxMinutes}, durationWeeksMin: ${_this.durationWeeksMin}, durationWeeksMax: ${_this.durationWeeksMax}, cycleLengthWeeks: ${_this.cycleLengthWeeks}, schedulePattern: ${_this.schedulePattern}, recommendedWeekdays: ${_this.recommendedWeekdays}, restDaysRule: ${_this.restDaysRule}, equipmentRequired: ${_this.equipmentRequired}, equipmentOptional: ${_this.equipmentOptional}, environment: ${_this.environment}, intensityMethod: ${_this.intensityMethod}, periodizationModel: ${_this.periodizationModel}, startingLoadMethod: ${_this.startingLoadMethod}, warmUpProtocol: ${_this.warmUpProtocol}, coolDownProtocol: ${_this.coolDownProtocol}, nextPlanRecommended: ${_this.nextPlanRecommended}, externalResources: ${_this.externalResources}, goals: ${_this.goals}, isStandaloneSale: ${_this.isStandaloneSale}, price: ${_this.price}, status: ${_this.status}, categoryId: ${_this.categoryId}, thumbnailUrl: ${_this.thumbnailUrl}, mediaUrl: ${_this.mediaUrl}, primaryGoals: ${_this.primaryGoals}, trainingModalities: ${_this.trainingModalities}, excludedInjuriesAndPain: ${_this.excludedInjuriesAndPain}, parqContraindications: ${_this.parqContraindications}, clinicalContraindications: ${_this.clinicalContraindications}, isPregnancySafe: ${_this.isPregnancySafe}, isPostpartumSafe: ${_this.isPostpartumSafe}, isLowImpact: ${_this.isLowImpact}, healthScreeningVerified: ${_this.healthScreeningVerified}, matchScore: ${_this.matchScore}, commercialPitch: ${_this.commercialPitch}, goalAchievementSummary: ${_this.goalAchievementSummary}, levelAdvancementSummary: ${_this.levelAdvancementSummary})';
}


}

/// @nodoc
abstract mixin class $UserTrainingPlanCopyWith<$Res>  {
  factory $UserTrainingPlanCopyWith(UserTrainingPlan value, $Res Function(UserTrainingPlan) _then) = _$UserTrainingPlanCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'training_plan_id') int trainingPlanId,@JsonKey(name: 'plan_name') String planName, String summary,@JsonKey(name: 'author_or_coach') String? authorOrCoach,@JsonKey(name: 'difficulty_level') String difficultyLevel,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'special_populations', readValue: readStringList) List<String> specialPopulations,@JsonKey(name: 'training_focus', readValue: readStringList) List<String> trainingFocus,@JsonKey(name: 'split_type') String splitType,@JsonKey(name: 'strength_days_per_week_min') int? strengthDaysPerWeekMin,@JsonKey(name: 'strength_days_per_week_max') int? strengthDaysPerWeekMax,@JsonKey(name: 'cardio_days_per_week_min') int? cardioDaysPerWeekMin,@JsonKey(name: 'cardio_days_per_week_max') int? cardioDaysPerWeekMax,@JsonKey(name: 'session_duration_min_minutes') int? sessionDurationMinMinutes,@JsonKey(name: 'session_duration_max_minutes') int? sessionDurationMaxMinutes,@JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,@JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,@JsonKey(name: 'cycle_length_weeks') int? cycleLengthWeeks,@JsonKey(name: 'schedule_pattern') String? schedulePattern,@JsonKey(name: 'recommended_weekdays', readValue: readStringList) List<String> recommendedWeekdays,@JsonKey(name: 'rest_days_rule') String? restDaysRule,@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> equipmentRequired,@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> equipmentOptional,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'intensity_method') String? intensityMethod,@JsonKey(name: 'periodization_model') String? periodizationModel,@JsonKey(name: 'starting_load_method') String? startingLoadMethod,@JsonKey(name: 'warm_up_protocol') String? warmUpProtocol,@JsonKey(name: 'cool_down_protocol') String? coolDownProtocol,@JsonKey(name: 'next_plan_recommended') String? nextPlanRecommended,@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> externalResources,@JsonKey(name: 'goals', readValue: readStringList) List<String> goals,@JsonKey(name: 'is_standalone_sale') bool isStandaloneSale,@JsonKey(name: 'price') double price,@JsonKey(name: 'status') String status,@JsonKey(name: 'category_id') int? categoryId,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> primaryGoals,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> excludedInjuriesAndPain,@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> parqContraindications,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications,@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool isPregnancySafe,@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool isPostpartumSafe,@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool isLowImpact,@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool healthScreeningVerified,@JsonKey(name: 'match_score', includeIfNull: false) int? matchScore,@JsonKey(name: 'commercial_pitch') String commercialPitch,@JsonKey(name: 'goal_achievement_summary') String? goalAchievementSummary,@JsonKey(name: 'level_advancement_summary') String? levelAdvancementSummary
});




}
/// @nodoc
class _$UserTrainingPlanCopyWithImpl<$Res>
    implements $UserTrainingPlanCopyWith<$Res> {
  _$UserTrainingPlanCopyWithImpl(this._self, this._then);

  final UserTrainingPlan _self;
  final $Res Function(UserTrainingPlan) _then;

/// Create a copy of UserTrainingPlan
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trainingPlanId = null,Object? planName = null,Object? summary = null,Object? authorOrCoach = freezed,Object? difficultyLevel = null,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? specialPopulations = null,Object? trainingFocus = null,Object? splitType = null,Object? strengthDaysPerWeekMin = freezed,Object? strengthDaysPerWeekMax = freezed,Object? cardioDaysPerWeekMin = freezed,Object? cardioDaysPerWeekMax = freezed,Object? sessionDurationMinMinutes = freezed,Object? sessionDurationMaxMinutes = freezed,Object? durationWeeksMin = freezed,Object? durationWeeksMax = freezed,Object? cycleLengthWeeks = freezed,Object? schedulePattern = freezed,Object? recommendedWeekdays = null,Object? restDaysRule = freezed,Object? equipmentRequired = null,Object? equipmentOptional = null,Object? environment = null,Object? intensityMethod = freezed,Object? periodizationModel = freezed,Object? startingLoadMethod = freezed,Object? warmUpProtocol = freezed,Object? coolDownProtocol = freezed,Object? nextPlanRecommended = freezed,Object? externalResources = null,Object? goals = null,Object? isStandaloneSale = null,Object? price = null,Object? status = null,Object? categoryId = freezed,Object? thumbnailUrl = freezed,Object? mediaUrl = freezed,Object? primaryGoals = null,Object? trainingModalities = null,Object? excludedInjuriesAndPain = null,Object? parqContraindications = null,Object? clinicalContraindications = null,Object? isPregnancySafe = null,Object? isPostpartumSafe = null,Object? isLowImpact = null,Object? healthScreeningVerified = null,Object? matchScore = freezed,Object? commercialPitch = null,Object? goalAchievementSummary = freezed,Object? levelAdvancementSummary = freezed,}) {
  return _then(UserTrainingPlan(
trainingPlanId: null == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,authorOrCoach: freezed == authorOrCoach ? _self.authorOrCoach : authorOrCoach // ignore: cast_nullable_to_non_nullable
as String?,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,specialPopulations: null == specialPopulations ? _self.specialPopulations : specialPopulations // ignore: cast_nullable_to_non_nullable
as List<String>,trainingFocus: null == trainingFocus ? _self.trainingFocus : trainingFocus // ignore: cast_nullable_to_non_nullable
as List<String>,splitType: null == splitType ? _self.splitType : splitType // ignore: cast_nullable_to_non_nullable
as String,strengthDaysPerWeekMin: freezed == strengthDaysPerWeekMin ? _self.strengthDaysPerWeekMin : strengthDaysPerWeekMin // ignore: cast_nullable_to_non_nullable
as int?,strengthDaysPerWeekMax: freezed == strengthDaysPerWeekMax ? _self.strengthDaysPerWeekMax : strengthDaysPerWeekMax // ignore: cast_nullable_to_non_nullable
as int?,cardioDaysPerWeekMin: freezed == cardioDaysPerWeekMin ? _self.cardioDaysPerWeekMin : cardioDaysPerWeekMin // ignore: cast_nullable_to_non_nullable
as int?,cardioDaysPerWeekMax: freezed == cardioDaysPerWeekMax ? _self.cardioDaysPerWeekMax : cardioDaysPerWeekMax // ignore: cast_nullable_to_non_nullable
as int?,sessionDurationMinMinutes: freezed == sessionDurationMinMinutes ? _self.sessionDurationMinMinutes : sessionDurationMinMinutes // ignore: cast_nullable_to_non_nullable
as int?,sessionDurationMaxMinutes: freezed == sessionDurationMaxMinutes ? _self.sessionDurationMaxMinutes : sessionDurationMaxMinutes // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMin: freezed == durationWeeksMin ? _self.durationWeeksMin : durationWeeksMin // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMax: freezed == durationWeeksMax ? _self.durationWeeksMax : durationWeeksMax // ignore: cast_nullable_to_non_nullable
as int?,cycleLengthWeeks: freezed == cycleLengthWeeks ? _self.cycleLengthWeeks : cycleLengthWeeks // ignore: cast_nullable_to_non_nullable
as int?,schedulePattern: freezed == schedulePattern ? _self.schedulePattern : schedulePattern // ignore: cast_nullable_to_non_nullable
as String?,recommendedWeekdays: null == recommendedWeekdays ? _self.recommendedWeekdays : recommendedWeekdays // ignore: cast_nullable_to_non_nullable
as List<String>,restDaysRule: freezed == restDaysRule ? _self.restDaysRule : restDaysRule // ignore: cast_nullable_to_non_nullable
as String?,equipmentRequired: null == equipmentRequired ? _self.equipmentRequired : equipmentRequired // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentOptional: null == equipmentOptional ? _self.equipmentOptional : equipmentOptional // ignore: cast_nullable_to_non_nullable
as List<String>,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,intensityMethod: freezed == intensityMethod ? _self.intensityMethod : intensityMethod // ignore: cast_nullable_to_non_nullable
as String?,periodizationModel: freezed == periodizationModel ? _self.periodizationModel : periodizationModel // ignore: cast_nullable_to_non_nullable
as String?,startingLoadMethod: freezed == startingLoadMethod ? _self.startingLoadMethod : startingLoadMethod // ignore: cast_nullable_to_non_nullable
as String?,warmUpProtocol: freezed == warmUpProtocol ? _self.warmUpProtocol : warmUpProtocol // ignore: cast_nullable_to_non_nullable
as String?,coolDownProtocol: freezed == coolDownProtocol ? _self.coolDownProtocol : coolDownProtocol // ignore: cast_nullable_to_non_nullable
as String?,nextPlanRecommended: freezed == nextPlanRecommended ? _self.nextPlanRecommended : nextPlanRecommended // ignore: cast_nullable_to_non_nullable
as String?,externalResources: null == externalResources ? _self.externalResources : externalResources // ignore: cast_nullable_to_non_nullable
as List<dynamic>,goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,isStandaloneSale: null == isStandaloneSale ? _self.isStandaloneSale : isStandaloneSale // ignore: cast_nullable_to_non_nullable
as bool,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,primaryGoals: null == primaryGoals ? _self.primaryGoals : primaryGoals // ignore: cast_nullable_to_non_nullable
as List<String>,trainingModalities: null == trainingModalities ? _self.trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,excludedInjuriesAndPain: null == excludedInjuriesAndPain ? _self.excludedInjuriesAndPain : excludedInjuriesAndPain // ignore: cast_nullable_to_non_nullable
as List<String>,parqContraindications: null == parqContraindications ? _self.parqContraindications : parqContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self.clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancySafe: null == isPregnancySafe ? _self.isPregnancySafe : isPregnancySafe // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumSafe: null == isPostpartumSafe ? _self.isPostpartumSafe : isPostpartumSafe // ignore: cast_nullable_to_non_nullable
as bool,isLowImpact: null == isLowImpact ? _self.isLowImpact : isLowImpact // ignore: cast_nullable_to_non_nullable
as bool,healthScreeningVerified: null == healthScreeningVerified ? _self.healthScreeningVerified : healthScreeningVerified // ignore: cast_nullable_to_non_nullable
as bool,matchScore: freezed == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as int?,commercialPitch: null == commercialPitch ? _self.commercialPitch : commercialPitch // ignore: cast_nullable_to_non_nullable
as String,goalAchievementSummary: freezed == goalAchievementSummary ? _self.goalAchievementSummary : goalAchievementSummary // ignore: cast_nullable_to_non_nullable
as String?,levelAdvancementSummary: freezed == levelAdvancementSummary ? _self.levelAdvancementSummary : levelAdvancementSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserTrainingPlan].
extension UserTrainingPlanPatterns on UserTrainingPlan {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserTrainingPlan value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserTrainingPlan() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserTrainingPlan value)  $default,){
final _that = this;
switch (_that) {
case _UserTrainingPlan():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserTrainingPlan value)?  $default,){
final _that = this;
switch (_that) {
case _UserTrainingPlan() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'training_plan_id')  int trainingPlanId, @JsonKey(name: 'plan_name')  String planName,  String summary, @JsonKey(name: 'author_or_coach')  String? authorOrCoach, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'training_focus', readValue: readStringList)  List<String> trainingFocus, @JsonKey(name: 'split_type')  String splitType, @JsonKey(name: 'strength_days_per_week_min')  int? strengthDaysPerWeekMin, @JsonKey(name: 'strength_days_per_week_max')  int? strengthDaysPerWeekMax, @JsonKey(name: 'cardio_days_per_week_min')  int? cardioDaysPerWeekMin, @JsonKey(name: 'cardio_days_per_week_max')  int? cardioDaysPerWeekMax, @JsonKey(name: 'session_duration_min_minutes')  int? sessionDurationMinMinutes, @JsonKey(name: 'session_duration_max_minutes')  int? sessionDurationMaxMinutes, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'cycle_length_weeks')  int? cycleLengthWeeks, @JsonKey(name: 'schedule_pattern')  String? schedulePattern, @JsonKey(name: 'recommended_weekdays', readValue: readStringList)  List<String> recommendedWeekdays, @JsonKey(name: 'rest_days_rule')  String? restDaysRule, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'intensity_method')  String? intensityMethod, @JsonKey(name: 'periodization_model')  String? periodizationModel, @JsonKey(name: 'starting_load_method')  String? startingLoadMethod, @JsonKey(name: 'warm_up_protocol')  String? warmUpProtocol, @JsonKey(name: 'cool_down_protocol')  String? coolDownProtocol, @JsonKey(name: 'next_plan_recommended')  String? nextPlanRecommended, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources, @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'is_standalone_sale')  bool isStandaloneSale, @JsonKey(name: 'price')  double price, @JsonKey(name: 'status')  String status, @JsonKey(name: 'category_id')  int? categoryId, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'match_score', includeIfNull: false)  int? matchScore, @JsonKey(name: 'commercial_pitch')  String commercialPitch, @JsonKey(name: 'goal_achievement_summary')  String? goalAchievementSummary, @JsonKey(name: 'level_advancement_summary')  String? levelAdvancementSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserTrainingPlan() when $default != null:
return $default(_that.trainingPlanId,_that.planName,_that.summary,_that.authorOrCoach,_that.difficultyLevel,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.trainingFocus,_that.splitType,_that.strengthDaysPerWeekMin,_that.strengthDaysPerWeekMax,_that.cardioDaysPerWeekMin,_that.cardioDaysPerWeekMax,_that.sessionDurationMinMinutes,_that.sessionDurationMaxMinutes,_that.durationWeeksMin,_that.durationWeeksMax,_that.cycleLengthWeeks,_that.schedulePattern,_that.recommendedWeekdays,_that.restDaysRule,_that.equipmentRequired,_that.equipmentOptional,_that.environment,_that.intensityMethod,_that.periodizationModel,_that.startingLoadMethod,_that.warmUpProtocol,_that.coolDownProtocol,_that.nextPlanRecommended,_that.externalResources,_that.goals,_that.isStandaloneSale,_that.price,_that.status,_that.categoryId,_that.thumbnailUrl,_that.mediaUrl,_that.primaryGoals,_that.trainingModalities,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.matchScore,_that.commercialPitch,_that.goalAchievementSummary,_that.levelAdvancementSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'training_plan_id')  int trainingPlanId, @JsonKey(name: 'plan_name')  String planName,  String summary, @JsonKey(name: 'author_or_coach')  String? authorOrCoach, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'training_focus', readValue: readStringList)  List<String> trainingFocus, @JsonKey(name: 'split_type')  String splitType, @JsonKey(name: 'strength_days_per_week_min')  int? strengthDaysPerWeekMin, @JsonKey(name: 'strength_days_per_week_max')  int? strengthDaysPerWeekMax, @JsonKey(name: 'cardio_days_per_week_min')  int? cardioDaysPerWeekMin, @JsonKey(name: 'cardio_days_per_week_max')  int? cardioDaysPerWeekMax, @JsonKey(name: 'session_duration_min_minutes')  int? sessionDurationMinMinutes, @JsonKey(name: 'session_duration_max_minutes')  int? sessionDurationMaxMinutes, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'cycle_length_weeks')  int? cycleLengthWeeks, @JsonKey(name: 'schedule_pattern')  String? schedulePattern, @JsonKey(name: 'recommended_weekdays', readValue: readStringList)  List<String> recommendedWeekdays, @JsonKey(name: 'rest_days_rule')  String? restDaysRule, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'intensity_method')  String? intensityMethod, @JsonKey(name: 'periodization_model')  String? periodizationModel, @JsonKey(name: 'starting_load_method')  String? startingLoadMethod, @JsonKey(name: 'warm_up_protocol')  String? warmUpProtocol, @JsonKey(name: 'cool_down_protocol')  String? coolDownProtocol, @JsonKey(name: 'next_plan_recommended')  String? nextPlanRecommended, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources, @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'is_standalone_sale')  bool isStandaloneSale, @JsonKey(name: 'price')  double price, @JsonKey(name: 'status')  String status, @JsonKey(name: 'category_id')  int? categoryId, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'match_score', includeIfNull: false)  int? matchScore, @JsonKey(name: 'commercial_pitch')  String commercialPitch, @JsonKey(name: 'goal_achievement_summary')  String? goalAchievementSummary, @JsonKey(name: 'level_advancement_summary')  String? levelAdvancementSummary)  $default,) {final _that = this;
switch (_that) {
case _UserTrainingPlan():
return $default(_that.trainingPlanId,_that.planName,_that.summary,_that.authorOrCoach,_that.difficultyLevel,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.trainingFocus,_that.splitType,_that.strengthDaysPerWeekMin,_that.strengthDaysPerWeekMax,_that.cardioDaysPerWeekMin,_that.cardioDaysPerWeekMax,_that.sessionDurationMinMinutes,_that.sessionDurationMaxMinutes,_that.durationWeeksMin,_that.durationWeeksMax,_that.cycleLengthWeeks,_that.schedulePattern,_that.recommendedWeekdays,_that.restDaysRule,_that.equipmentRequired,_that.equipmentOptional,_that.environment,_that.intensityMethod,_that.periodizationModel,_that.startingLoadMethod,_that.warmUpProtocol,_that.coolDownProtocol,_that.nextPlanRecommended,_that.externalResources,_that.goals,_that.isStandaloneSale,_that.price,_that.status,_that.categoryId,_that.thumbnailUrl,_that.mediaUrl,_that.primaryGoals,_that.trainingModalities,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.matchScore,_that.commercialPitch,_that.goalAchievementSummary,_that.levelAdvancementSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'training_plan_id')  int trainingPlanId, @JsonKey(name: 'plan_name')  String planName,  String summary, @JsonKey(name: 'author_or_coach')  String? authorOrCoach, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'training_focus', readValue: readStringList)  List<String> trainingFocus, @JsonKey(name: 'split_type')  String splitType, @JsonKey(name: 'strength_days_per_week_min')  int? strengthDaysPerWeekMin, @JsonKey(name: 'strength_days_per_week_max')  int? strengthDaysPerWeekMax, @JsonKey(name: 'cardio_days_per_week_min')  int? cardioDaysPerWeekMin, @JsonKey(name: 'cardio_days_per_week_max')  int? cardioDaysPerWeekMax, @JsonKey(name: 'session_duration_min_minutes')  int? sessionDurationMinMinutes, @JsonKey(name: 'session_duration_max_minutes')  int? sessionDurationMaxMinutes, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'cycle_length_weeks')  int? cycleLengthWeeks, @JsonKey(name: 'schedule_pattern')  String? schedulePattern, @JsonKey(name: 'recommended_weekdays', readValue: readStringList)  List<String> recommendedWeekdays, @JsonKey(name: 'rest_days_rule')  String? restDaysRule, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'intensity_method')  String? intensityMethod, @JsonKey(name: 'periodization_model')  String? periodizationModel, @JsonKey(name: 'starting_load_method')  String? startingLoadMethod, @JsonKey(name: 'warm_up_protocol')  String? warmUpProtocol, @JsonKey(name: 'cool_down_protocol')  String? coolDownProtocol, @JsonKey(name: 'next_plan_recommended')  String? nextPlanRecommended, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources, @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'is_standalone_sale')  bool isStandaloneSale, @JsonKey(name: 'price')  double price, @JsonKey(name: 'status')  String status, @JsonKey(name: 'category_id')  int? categoryId, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'match_score', includeIfNull: false)  int? matchScore, @JsonKey(name: 'commercial_pitch')  String commercialPitch, @JsonKey(name: 'goal_achievement_summary')  String? goalAchievementSummary, @JsonKey(name: 'level_advancement_summary')  String? levelAdvancementSummary)?  $default,) {final _that = this;
switch (_that) {
case _UserTrainingPlan() when $default != null:
return $default(_that.trainingPlanId,_that.planName,_that.summary,_that.authorOrCoach,_that.difficultyLevel,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.trainingFocus,_that.splitType,_that.strengthDaysPerWeekMin,_that.strengthDaysPerWeekMax,_that.cardioDaysPerWeekMin,_that.cardioDaysPerWeekMax,_that.sessionDurationMinMinutes,_that.sessionDurationMaxMinutes,_that.durationWeeksMin,_that.durationWeeksMax,_that.cycleLengthWeeks,_that.schedulePattern,_that.recommendedWeekdays,_that.restDaysRule,_that.equipmentRequired,_that.equipmentOptional,_that.environment,_that.intensityMethod,_that.periodizationModel,_that.startingLoadMethod,_that.warmUpProtocol,_that.coolDownProtocol,_that.nextPlanRecommended,_that.externalResources,_that.goals,_that.isStandaloneSale,_that.price,_that.status,_that.categoryId,_that.thumbnailUrl,_that.mediaUrl,_that.primaryGoals,_that.trainingModalities,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.matchScore,_that.commercialPitch,_that.goalAchievementSummary,_that.levelAdvancementSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserTrainingPlan implements UserTrainingPlan {
  const _UserTrainingPlan({@JsonKey(name: 'training_plan_id') required this.trainingPlanId, @JsonKey(name: 'plan_name') required this.planName, required this.summary, @JsonKey(name: 'author_or_coach') this.authorOrCoach, @JsonKey(name: 'difficulty_level') required this.difficultyLevel, @JsonKey(name: 'target_sex') this.targetSex = 'any', @JsonKey(name: 'age_min') this.ageMin, @JsonKey(name: 'age_max') this.ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations = const [], @JsonKey(name: 'training_focus', readValue: readStringList)  List<String> trainingFocus = const [], @JsonKey(name: 'split_type') required this.splitType, @JsonKey(name: 'strength_days_per_week_min') this.strengthDaysPerWeekMin, @JsonKey(name: 'strength_days_per_week_max') this.strengthDaysPerWeekMax, @JsonKey(name: 'cardio_days_per_week_min') this.cardioDaysPerWeekMin, @JsonKey(name: 'cardio_days_per_week_max') this.cardioDaysPerWeekMax, @JsonKey(name: 'session_duration_min_minutes') this.sessionDurationMinMinutes, @JsonKey(name: 'session_duration_max_minutes') this.sessionDurationMaxMinutes, @JsonKey(name: 'duration_weeks_min') this.durationWeeksMin, @JsonKey(name: 'duration_weeks_max') this.durationWeeksMax, @JsonKey(name: 'cycle_length_weeks') this.cycleLengthWeeks, @JsonKey(name: 'schedule_pattern') this.schedulePattern, @JsonKey(name: 'recommended_weekdays', readValue: readStringList)  List<String> recommendedWeekdays = const [], @JsonKey(name: 'rest_days_rule') this.restDaysRule, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired = const [], @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional = const [], @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment = const [], @JsonKey(name: 'intensity_method') this.intensityMethod, @JsonKey(name: 'periodization_model') this.periodizationModel, @JsonKey(name: 'starting_load_method') this.startingLoadMethod, @JsonKey(name: 'warm_up_protocol') this.warmUpProtocol, @JsonKey(name: 'cool_down_protocol') this.coolDownProtocol, @JsonKey(name: 'next_plan_recommended') this.nextPlanRecommended, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources = const [], @JsonKey(name: 'goals', readValue: readStringList)  List<String> goals = const [], @JsonKey(name: 'is_standalone_sale') this.isStandaloneSale = true, @JsonKey(name: 'price') this.price = 0.00, @JsonKey(name: 'status') this.status = 'available', @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'media_url') this.mediaUrl, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals = const [], @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities = const [], @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain = const [], @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications = const [], @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications = const [], @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) this.isPregnancySafe = false, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) this.isPostpartumSafe = false, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) this.isLowImpact = false, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) this.healthScreeningVerified = false, @JsonKey(name: 'match_score', includeIfNull: false) this.matchScore, @JsonKey(name: 'commercial_pitch') this.commercialPitch = '', @JsonKey(name: 'goal_achievement_summary') this.goalAchievementSummary, @JsonKey(name: 'level_advancement_summary') this.levelAdvancementSummary}): _specialPopulations = specialPopulations,_trainingFocus = trainingFocus,_recommendedWeekdays = recommendedWeekdays,_equipmentRequired = equipmentRequired,_equipmentOptional = equipmentOptional,_environment = environment,_externalResources = externalResources,_goals = goals,_primaryGoals = primaryGoals,_trainingModalities = trainingModalities,_excludedInjuriesAndPain = excludedInjuriesAndPain,_parqContraindications = parqContraindications,_clinicalContraindications = clinicalContraindications;
  factory _UserTrainingPlan.fromJson(Map<String, dynamic> json) => _$UserTrainingPlanFromJson(json);

@override@JsonKey(name: 'training_plan_id') final  int trainingPlanId;
@override@JsonKey(name: 'plan_name') final  String planName;
@override final  String summary;
@override@JsonKey(name: 'author_or_coach') final  String? authorOrCoach;
@override@JsonKey(name: 'difficulty_level') final  String difficultyLevel;
@override@JsonKey(name: 'target_sex') final  String targetSex;
@override@JsonKey(name: 'age_min') final  int? ageMin;
@override@JsonKey(name: 'age_max') final  int? ageMax;
 final  List<String> _specialPopulations;
@override@JsonKey(name: 'special_populations', readValue: readStringList) List<String> get specialPopulations {
  if (_specialPopulations is EqualUnmodifiableListView) return _specialPopulations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialPopulations);
}

 final  List<String> _trainingFocus;
@override@JsonKey(name: 'training_focus', readValue: readStringList) List<String> get trainingFocus {
  if (_trainingFocus is EqualUnmodifiableListView) return _trainingFocus;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainingFocus);
}

@override@JsonKey(name: 'split_type') final  String splitType;
@override@JsonKey(name: 'strength_days_per_week_min') final  int? strengthDaysPerWeekMin;
@override@JsonKey(name: 'strength_days_per_week_max') final  int? strengthDaysPerWeekMax;
@override@JsonKey(name: 'cardio_days_per_week_min') final  int? cardioDaysPerWeekMin;
@override@JsonKey(name: 'cardio_days_per_week_max') final  int? cardioDaysPerWeekMax;
@override@JsonKey(name: 'session_duration_min_minutes') final  int? sessionDurationMinMinutes;
@override@JsonKey(name: 'session_duration_max_minutes') final  int? sessionDurationMaxMinutes;
@override@JsonKey(name: 'duration_weeks_min') final  int? durationWeeksMin;
@override@JsonKey(name: 'duration_weeks_max') final  int? durationWeeksMax;
@override@JsonKey(name: 'cycle_length_weeks') final  int? cycleLengthWeeks;
@override@JsonKey(name: 'schedule_pattern') final  String? schedulePattern;
 final  List<String> _recommendedWeekdays;
@override@JsonKey(name: 'recommended_weekdays', readValue: readStringList) List<String> get recommendedWeekdays {
  if (_recommendedWeekdays is EqualUnmodifiableListView) return _recommendedWeekdays;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_recommendedWeekdays);
}

@override@JsonKey(name: 'rest_days_rule') final  String? restDaysRule;
 final  List<String> _equipmentRequired;
@override@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> get equipmentRequired {
  if (_equipmentRequired is EqualUnmodifiableListView) return _equipmentRequired;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipmentRequired);
}

 final  List<String> _equipmentOptional;
@override@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> get equipmentOptional {
  if (_equipmentOptional is EqualUnmodifiableListView) return _equipmentOptional;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipmentOptional);
}

 final  List<String> _environment;
@override@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment {
  if (_environment is EqualUnmodifiableListView) return _environment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_environment);
}

@override@JsonKey(name: 'intensity_method') final  String? intensityMethod;
@override@JsonKey(name: 'periodization_model') final  String? periodizationModel;
@override@JsonKey(name: 'starting_load_method') final  String? startingLoadMethod;
@override@JsonKey(name: 'warm_up_protocol') final  String? warmUpProtocol;
@override@JsonKey(name: 'cool_down_protocol') final  String? coolDownProtocol;
@override@JsonKey(name: 'next_plan_recommended') final  String? nextPlanRecommended;
 final  List<dynamic> _externalResources;
@override@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> get externalResources {
  if (_externalResources is EqualUnmodifiableListView) return _externalResources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_externalResources);
}

 final  List<String> _goals;
@override@JsonKey(name: 'goals', readValue: readStringList) List<String> get goals {
  if (_goals is EqualUnmodifiableListView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goals);
}

@override@JsonKey(name: 'is_standalone_sale') final  bool isStandaloneSale;
@override@JsonKey(name: 'price') final  double price;
@override@JsonKey(name: 'status') final  String status;
@override@JsonKey(name: 'category_id') final  int? categoryId;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
@override@JsonKey(name: 'media_url') final  String? mediaUrl;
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
@override@JsonKey(name: 'commercial_pitch') final  String commercialPitch;
@override@JsonKey(name: 'goal_achievement_summary') final  String? goalAchievementSummary;
@override@JsonKey(name: 'level_advancement_summary') final  String? levelAdvancementSummary;

/// Create a copy of UserTrainingPlan
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserTrainingPlanCopyWith<_UserTrainingPlan> get copyWith => __$UserTrainingPlanCopyWithImpl<_UserTrainingPlan>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserTrainingPlanToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserTrainingPlan&&(identical(other.trainingPlanId, trainingPlanId) || other.trainingPlanId == trainingPlanId)&&(identical(other.planName, planName) || other.planName == planName)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.authorOrCoach, authorOrCoach) || other.authorOrCoach == authorOrCoach)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.targetSex, targetSex) || other.targetSex == targetSex)&&(identical(other.ageMin, ageMin) || other.ageMin == ageMin)&&(identical(other.ageMax, ageMax) || other.ageMax == ageMax)&&const DeepCollectionEquality().equals(other.specialPopulations, _specialPopulations)&&const DeepCollectionEquality().equals(other.trainingFocus, _trainingFocus)&&(identical(other.splitType, splitType) || other.splitType == splitType)&&(identical(other.strengthDaysPerWeekMin, strengthDaysPerWeekMin) || other.strengthDaysPerWeekMin == strengthDaysPerWeekMin)&&(identical(other.strengthDaysPerWeekMax, strengthDaysPerWeekMax) || other.strengthDaysPerWeekMax == strengthDaysPerWeekMax)&&(identical(other.cardioDaysPerWeekMin, cardioDaysPerWeekMin) || other.cardioDaysPerWeekMin == cardioDaysPerWeekMin)&&(identical(other.cardioDaysPerWeekMax, cardioDaysPerWeekMax) || other.cardioDaysPerWeekMax == cardioDaysPerWeekMax)&&(identical(other.sessionDurationMinMinutes, sessionDurationMinMinutes) || other.sessionDurationMinMinutes == sessionDurationMinMinutes)&&(identical(other.sessionDurationMaxMinutes, sessionDurationMaxMinutes) || other.sessionDurationMaxMinutes == sessionDurationMaxMinutes)&&(identical(other.durationWeeksMin, durationWeeksMin) || other.durationWeeksMin == durationWeeksMin)&&(identical(other.durationWeeksMax, durationWeeksMax) || other.durationWeeksMax == durationWeeksMax)&&(identical(other.cycleLengthWeeks, cycleLengthWeeks) || other.cycleLengthWeeks == cycleLengthWeeks)&&(identical(other.schedulePattern, schedulePattern) || other.schedulePattern == schedulePattern)&&const DeepCollectionEquality().equals(other.recommendedWeekdays, _recommendedWeekdays)&&(identical(other.restDaysRule, restDaysRule) || other.restDaysRule == restDaysRule)&&const DeepCollectionEquality().equals(other.equipmentRequired, _equipmentRequired)&&const DeepCollectionEquality().equals(other.equipmentOptional, _equipmentOptional)&&const DeepCollectionEquality().equals(other.environment, _environment)&&(identical(other.intensityMethod, intensityMethod) || other.intensityMethod == intensityMethod)&&(identical(other.periodizationModel, periodizationModel) || other.periodizationModel == periodizationModel)&&(identical(other.startingLoadMethod, startingLoadMethod) || other.startingLoadMethod == startingLoadMethod)&&(identical(other.warmUpProtocol, warmUpProtocol) || other.warmUpProtocol == warmUpProtocol)&&(identical(other.coolDownProtocol, coolDownProtocol) || other.coolDownProtocol == coolDownProtocol)&&(identical(other.nextPlanRecommended, nextPlanRecommended) || other.nextPlanRecommended == nextPlanRecommended)&&const DeepCollectionEquality().equals(other.externalResources, _externalResources)&&const DeepCollectionEquality().equals(other.goals, _goals)&&(identical(other.isStandaloneSale, isStandaloneSale) || other.isStandaloneSale == isStandaloneSale)&&(identical(other.price, price) || other.price == price)&&(identical(other.status, status) || other.status == status)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&const DeepCollectionEquality().equals(other.primaryGoals, _primaryGoals)&&const DeepCollectionEquality().equals(other.trainingModalities, _trainingModalities)&&const DeepCollectionEquality().equals(other.excludedInjuriesAndPain, _excludedInjuriesAndPain)&&const DeepCollectionEquality().equals(other.parqContraindications, _parqContraindications)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _clinicalContraindications)&&(identical(other.isPregnancySafe, isPregnancySafe) || other.isPregnancySafe == isPregnancySafe)&&(identical(other.isPostpartumSafe, isPostpartumSafe) || other.isPostpartumSafe == isPostpartumSafe)&&(identical(other.isLowImpact, isLowImpact) || other.isLowImpact == isLowImpact)&&(identical(other.healthScreeningVerified, healthScreeningVerified) || other.healthScreeningVerified == healthScreeningVerified)&&(identical(other.matchScore, matchScore) || other.matchScore == matchScore)&&(identical(other.commercialPitch, commercialPitch) || other.commercialPitch == commercialPitch)&&(identical(other.goalAchievementSummary, goalAchievementSummary) || other.goalAchievementSummary == goalAchievementSummary)&&(identical(other.levelAdvancementSummary, levelAdvancementSummary) || other.levelAdvancementSummary == levelAdvancementSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,trainingPlanId,planName,summary,authorOrCoach,difficultyLevel,targetSex,ageMin,ageMax,const DeepCollectionEquality().hash(_specialPopulations),const DeepCollectionEquality().hash(_trainingFocus),splitType,strengthDaysPerWeekMin,strengthDaysPerWeekMax,cardioDaysPerWeekMin,cardioDaysPerWeekMax,sessionDurationMinMinutes,sessionDurationMaxMinutes,durationWeeksMin,durationWeeksMax,cycleLengthWeeks,schedulePattern,const DeepCollectionEquality().hash(_recommendedWeekdays),restDaysRule,const DeepCollectionEquality().hash(_equipmentRequired),const DeepCollectionEquality().hash(_equipmentOptional),const DeepCollectionEquality().hash(_environment),intensityMethod,periodizationModel,startingLoadMethod,warmUpProtocol,coolDownProtocol,nextPlanRecommended,const DeepCollectionEquality().hash(_externalResources),const DeepCollectionEquality().hash(_goals),isStandaloneSale,price,status,categoryId,thumbnailUrl,mediaUrl,const DeepCollectionEquality().hash(_primaryGoals),const DeepCollectionEquality().hash(_trainingModalities),const DeepCollectionEquality().hash(_excludedInjuriesAndPain),const DeepCollectionEquality().hash(_parqContraindications),const DeepCollectionEquality().hash(_clinicalContraindications),isPregnancySafe,isPostpartumSafe,isLowImpact,healthScreeningVerified,matchScore,commercialPitch,goalAchievementSummary,levelAdvancementSummary]);
}

@override
String toString() {
    return 'UserTrainingPlan(trainingPlanId: $trainingPlanId, planName: $planName, summary: $summary, authorOrCoach: $authorOrCoach, difficultyLevel: $difficultyLevel, targetSex: $targetSex, ageMin: $ageMin, ageMax: $ageMax, specialPopulations: $specialPopulations, trainingFocus: $trainingFocus, splitType: $splitType, strengthDaysPerWeekMin: $strengthDaysPerWeekMin, strengthDaysPerWeekMax: $strengthDaysPerWeekMax, cardioDaysPerWeekMin: $cardioDaysPerWeekMin, cardioDaysPerWeekMax: $cardioDaysPerWeekMax, sessionDurationMinMinutes: $sessionDurationMinMinutes, sessionDurationMaxMinutes: $sessionDurationMaxMinutes, durationWeeksMin: $durationWeeksMin, durationWeeksMax: $durationWeeksMax, cycleLengthWeeks: $cycleLengthWeeks, schedulePattern: $schedulePattern, recommendedWeekdays: $recommendedWeekdays, restDaysRule: $restDaysRule, equipmentRequired: $equipmentRequired, equipmentOptional: $equipmentOptional, environment: $environment, intensityMethod: $intensityMethod, periodizationModel: $periodizationModel, startingLoadMethod: $startingLoadMethod, warmUpProtocol: $warmUpProtocol, coolDownProtocol: $coolDownProtocol, nextPlanRecommended: $nextPlanRecommended, externalResources: $externalResources, goals: $goals, isStandaloneSale: $isStandaloneSale, price: $price, status: $status, categoryId: $categoryId, thumbnailUrl: $thumbnailUrl, mediaUrl: $mediaUrl, primaryGoals: $primaryGoals, trainingModalities: $trainingModalities, excludedInjuriesAndPain: $excludedInjuriesAndPain, parqContraindications: $parqContraindications, clinicalContraindications: $clinicalContraindications, isPregnancySafe: $isPregnancySafe, isPostpartumSafe: $isPostpartumSafe, isLowImpact: $isLowImpact, healthScreeningVerified: $healthScreeningVerified, matchScore: $matchScore, commercialPitch: $commercialPitch, goalAchievementSummary: $goalAchievementSummary, levelAdvancementSummary: $levelAdvancementSummary)';
}


}

/// @nodoc
abstract mixin class _$UserTrainingPlanCopyWith<$Res> implements $UserTrainingPlanCopyWith<$Res> {
  factory _$UserTrainingPlanCopyWith(_UserTrainingPlan value, $Res Function(_UserTrainingPlan) _then) = __$UserTrainingPlanCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'training_plan_id') int trainingPlanId,@JsonKey(name: 'plan_name') String planName, String summary,@JsonKey(name: 'author_or_coach') String? authorOrCoach,@JsonKey(name: 'difficulty_level') String difficultyLevel,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'special_populations', readValue: readStringList) List<String> specialPopulations,@JsonKey(name: 'training_focus', readValue: readStringList) List<String> trainingFocus,@JsonKey(name: 'split_type') String splitType,@JsonKey(name: 'strength_days_per_week_min') int? strengthDaysPerWeekMin,@JsonKey(name: 'strength_days_per_week_max') int? strengthDaysPerWeekMax,@JsonKey(name: 'cardio_days_per_week_min') int? cardioDaysPerWeekMin,@JsonKey(name: 'cardio_days_per_week_max') int? cardioDaysPerWeekMax,@JsonKey(name: 'session_duration_min_minutes') int? sessionDurationMinMinutes,@JsonKey(name: 'session_duration_max_minutes') int? sessionDurationMaxMinutes,@JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,@JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,@JsonKey(name: 'cycle_length_weeks') int? cycleLengthWeeks,@JsonKey(name: 'schedule_pattern') String? schedulePattern,@JsonKey(name: 'recommended_weekdays', readValue: readStringList) List<String> recommendedWeekdays,@JsonKey(name: 'rest_days_rule') String? restDaysRule,@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> equipmentRequired,@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> equipmentOptional,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'intensity_method') String? intensityMethod,@JsonKey(name: 'periodization_model') String? periodizationModel,@JsonKey(name: 'starting_load_method') String? startingLoadMethod,@JsonKey(name: 'warm_up_protocol') String? warmUpProtocol,@JsonKey(name: 'cool_down_protocol') String? coolDownProtocol,@JsonKey(name: 'next_plan_recommended') String? nextPlanRecommended,@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> externalResources,@JsonKey(name: 'goals', readValue: readStringList) List<String> goals,@JsonKey(name: 'is_standalone_sale') bool isStandaloneSale,@JsonKey(name: 'price') double price,@JsonKey(name: 'status') String status,@JsonKey(name: 'category_id') int? categoryId,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> primaryGoals,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> excludedInjuriesAndPain,@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> parqContraindications,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications,@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool isPregnancySafe,@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool isPostpartumSafe,@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool isLowImpact,@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool healthScreeningVerified,@JsonKey(name: 'match_score', includeIfNull: false) int? matchScore,@JsonKey(name: 'commercial_pitch') String commercialPitch,@JsonKey(name: 'goal_achievement_summary') String? goalAchievementSummary,@JsonKey(name: 'level_advancement_summary') String? levelAdvancementSummary
});




}
/// @nodoc
class __$UserTrainingPlanCopyWithImpl<$Res>
    implements _$UserTrainingPlanCopyWith<$Res> {
  __$UserTrainingPlanCopyWithImpl(this._self, this._then);

  final _UserTrainingPlan _self;
  final $Res Function(_UserTrainingPlan) _then;

/// Create a copy of UserTrainingPlan
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trainingPlanId = null,Object? planName = null,Object? summary = null,Object? authorOrCoach = freezed,Object? difficultyLevel = null,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? specialPopulations = null,Object? trainingFocus = null,Object? splitType = null,Object? strengthDaysPerWeekMin = freezed,Object? strengthDaysPerWeekMax = freezed,Object? cardioDaysPerWeekMin = freezed,Object? cardioDaysPerWeekMax = freezed,Object? sessionDurationMinMinutes = freezed,Object? sessionDurationMaxMinutes = freezed,Object? durationWeeksMin = freezed,Object? durationWeeksMax = freezed,Object? cycleLengthWeeks = freezed,Object? schedulePattern = freezed,Object? recommendedWeekdays = null,Object? restDaysRule = freezed,Object? equipmentRequired = null,Object? equipmentOptional = null,Object? environment = null,Object? intensityMethod = freezed,Object? periodizationModel = freezed,Object? startingLoadMethod = freezed,Object? warmUpProtocol = freezed,Object? coolDownProtocol = freezed,Object? nextPlanRecommended = freezed,Object? externalResources = null,Object? goals = null,Object? isStandaloneSale = null,Object? price = null,Object? status = null,Object? categoryId = freezed,Object? thumbnailUrl = freezed,Object? mediaUrl = freezed,Object? primaryGoals = null,Object? trainingModalities = null,Object? excludedInjuriesAndPain = null,Object? parqContraindications = null,Object? clinicalContraindications = null,Object? isPregnancySafe = null,Object? isPostpartumSafe = null,Object? isLowImpact = null,Object? healthScreeningVerified = null,Object? matchScore = freezed,Object? commercialPitch = null,Object? goalAchievementSummary = freezed,Object? levelAdvancementSummary = freezed,}) {
  return _then(_UserTrainingPlan(
trainingPlanId: null == trainingPlanId ? _self.trainingPlanId : trainingPlanId // ignore: cast_nullable_to_non_nullable
as int,planName: null == planName ? _self.planName : planName // ignore: cast_nullable_to_non_nullable
as String,summary: null == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String,authorOrCoach: freezed == authorOrCoach ? _self.authorOrCoach : authorOrCoach // ignore: cast_nullable_to_non_nullable
as String?,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,specialPopulations: null == specialPopulations ? _self._specialPopulations : specialPopulations // ignore: cast_nullable_to_non_nullable
as List<String>,trainingFocus: null == trainingFocus ? _self._trainingFocus : trainingFocus // ignore: cast_nullable_to_non_nullable
as List<String>,splitType: null == splitType ? _self.splitType : splitType // ignore: cast_nullable_to_non_nullable
as String,strengthDaysPerWeekMin: freezed == strengthDaysPerWeekMin ? _self.strengthDaysPerWeekMin : strengthDaysPerWeekMin // ignore: cast_nullable_to_non_nullable
as int?,strengthDaysPerWeekMax: freezed == strengthDaysPerWeekMax ? _self.strengthDaysPerWeekMax : strengthDaysPerWeekMax // ignore: cast_nullable_to_non_nullable
as int?,cardioDaysPerWeekMin: freezed == cardioDaysPerWeekMin ? _self.cardioDaysPerWeekMin : cardioDaysPerWeekMin // ignore: cast_nullable_to_non_nullable
as int?,cardioDaysPerWeekMax: freezed == cardioDaysPerWeekMax ? _self.cardioDaysPerWeekMax : cardioDaysPerWeekMax // ignore: cast_nullable_to_non_nullable
as int?,sessionDurationMinMinutes: freezed == sessionDurationMinMinutes ? _self.sessionDurationMinMinutes : sessionDurationMinMinutes // ignore: cast_nullable_to_non_nullable
as int?,sessionDurationMaxMinutes: freezed == sessionDurationMaxMinutes ? _self.sessionDurationMaxMinutes : sessionDurationMaxMinutes // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMin: freezed == durationWeeksMin ? _self.durationWeeksMin : durationWeeksMin // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMax: freezed == durationWeeksMax ? _self.durationWeeksMax : durationWeeksMax // ignore: cast_nullable_to_non_nullable
as int?,cycleLengthWeeks: freezed == cycleLengthWeeks ? _self.cycleLengthWeeks : cycleLengthWeeks // ignore: cast_nullable_to_non_nullable
as int?,schedulePattern: freezed == schedulePattern ? _self.schedulePattern : schedulePattern // ignore: cast_nullable_to_non_nullable
as String?,recommendedWeekdays: null == recommendedWeekdays ? _self._recommendedWeekdays : recommendedWeekdays // ignore: cast_nullable_to_non_nullable
as List<String>,restDaysRule: freezed == restDaysRule ? _self.restDaysRule : restDaysRule // ignore: cast_nullable_to_non_nullable
as String?,equipmentRequired: null == equipmentRequired ? _self._equipmentRequired : equipmentRequired // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentOptional: null == equipmentOptional ? _self._equipmentOptional : equipmentOptional // ignore: cast_nullable_to_non_nullable
as List<String>,environment: null == environment ? _self._environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,intensityMethod: freezed == intensityMethod ? _self.intensityMethod : intensityMethod // ignore: cast_nullable_to_non_nullable
as String?,periodizationModel: freezed == periodizationModel ? _self.periodizationModel : periodizationModel // ignore: cast_nullable_to_non_nullable
as String?,startingLoadMethod: freezed == startingLoadMethod ? _self.startingLoadMethod : startingLoadMethod // ignore: cast_nullable_to_non_nullable
as String?,warmUpProtocol: freezed == warmUpProtocol ? _self.warmUpProtocol : warmUpProtocol // ignore: cast_nullable_to_non_nullable
as String?,coolDownProtocol: freezed == coolDownProtocol ? _self.coolDownProtocol : coolDownProtocol // ignore: cast_nullable_to_non_nullable
as String?,nextPlanRecommended: freezed == nextPlanRecommended ? _self.nextPlanRecommended : nextPlanRecommended // ignore: cast_nullable_to_non_nullable
as String?,externalResources: null == externalResources ? _self._externalResources : externalResources // ignore: cast_nullable_to_non_nullable
as List<dynamic>,goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,isStandaloneSale: null == isStandaloneSale ? _self.isStandaloneSale : isStandaloneSale // ignore: cast_nullable_to_non_nullable
as bool,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,primaryGoals: null == primaryGoals ? _self._primaryGoals : primaryGoals // ignore: cast_nullable_to_non_nullable
as List<String>,trainingModalities: null == trainingModalities ? _self._trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,excludedInjuriesAndPain: null == excludedInjuriesAndPain ? _self._excludedInjuriesAndPain : excludedInjuriesAndPain // ignore: cast_nullable_to_non_nullable
as List<String>,parqContraindications: null == parqContraindications ? _self._parqContraindications : parqContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self._clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancySafe: null == isPregnancySafe ? _self.isPregnancySafe : isPregnancySafe // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumSafe: null == isPostpartumSafe ? _self.isPostpartumSafe : isPostpartumSafe // ignore: cast_nullable_to_non_nullable
as bool,isLowImpact: null == isLowImpact ? _self.isLowImpact : isLowImpact // ignore: cast_nullable_to_non_nullable
as bool,healthScreeningVerified: null == healthScreeningVerified ? _self.healthScreeningVerified : healthScreeningVerified // ignore: cast_nullable_to_non_nullable
as bool,matchScore: freezed == matchScore ? _self.matchScore : matchScore // ignore: cast_nullable_to_non_nullable
as int?,commercialPitch: null == commercialPitch ? _self.commercialPitch : commercialPitch // ignore: cast_nullable_to_non_nullable
as String,goalAchievementSummary: freezed == goalAchievementSummary ? _self.goalAchievementSummary : goalAchievementSummary // ignore: cast_nullable_to_non_nullable
as String?,levelAdvancementSummary: freezed == levelAdvancementSummary ? _self.levelAdvancementSummary : levelAdvancementSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
