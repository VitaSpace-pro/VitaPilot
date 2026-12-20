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

@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt) int get id;@JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt) int get fitnessProgramId; String get dimension;@JsonKey(name: 'dimension_id', fromJson: _readInt) int get dimensionId;@JsonKey(name: 'item_type') String get itemType;@JsonKey(name: 'title', readValue: _readTitle) String get title;@JsonKey(name: 'program_name', readValue: _readTitle) String? get programName;@JsonKey(name: 'execution_status') String get executionStatus;@JsonKey(name: 'acquisition_type') String get acquisitionType;@JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson) DateTime? get startDate;@JsonKey(name: 'final_date') DateTime? get finalDate; String? get summary;@JsonKey(name: 'author_or_organization') String? get authorOrOrganization;@JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel) String? get difficultyLevel;@JsonKey(name: 'target_sex') String get targetSex;@JsonKey(name: 'age_min') int? get ageMin;@JsonKey(name: 'age_max') int? get ageMax;@JsonKey(name: 'special_populations', readValue: readStringList) List<String> get specialPopulations;@JsonKey(name: 'duration_weeks_min') int? get durationWeeksMin;@JsonKey(name: 'duration_weeks_max') int? get durationWeeksMax;@JsonKey(name: 'days_per_week_min') int? get daysPerWeekMin;@JsonKey(name: 'days_per_week_max') int? get daysPerWeekMax;@JsonKey(name: 'phases_summary') String? get phasesSummary;@JsonKey(name: 'baseline_assessment') String? get baselineAssessment;@JsonKey(name: 'progress_metrics') String? get progressMetrics;@JsonKey(name: 'expected_outcomes') String? get expectedOutcomes;@JsonKey(name: 'category_id') int? get categoryId;@JsonKey(name: 'media_url') String? get mediaUrl;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> get externalResources;@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> get primaryGoals;@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> get trainingModalities;@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment;@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> get equipmentRequired;@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> get equipmentOptional;@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> get excludedInjuriesAndPain;@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> get parqContraindications;@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> get clinicalContraindications;@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool get isPregnancySafe;@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool get isPostpartumSafe;@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool get isLowImpact;@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool get healthScreeningVerified;@JsonKey(name: 'commercial_pitch') String get commercialPitch;@JsonKey(name: 'goal_achievement_summary') String? get goalAchievementSummary;@JsonKey(name: 'level_advancement_summary') String? get levelAdvancementSummary;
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
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserFitnessProgram&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.dimension, _this.dimension) || other.dimension == _this.dimension)&&(identical(other.dimensionId, _this.dimensionId) || other.dimensionId == _this.dimensionId)&&(identical(other.itemType, _this.itemType) || other.itemType == _this.itemType)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.programName, _this.programName) || other.programName == _this.programName)&&(identical(other.executionStatus, _this.executionStatus) || other.executionStatus == _this.executionStatus)&&(identical(other.acquisitionType, _this.acquisitionType) || other.acquisitionType == _this.acquisitionType)&&(identical(other.startDate, _this.startDate) || other.startDate == _this.startDate)&&(identical(other.finalDate, _this.finalDate) || other.finalDate == _this.finalDate)&&(identical(other.summary, _this.summary) || other.summary == _this.summary)&&(identical(other.authorOrOrganization, _this.authorOrOrganization) || other.authorOrOrganization == _this.authorOrOrganization)&&(identical(other.difficultyLevel, _this.difficultyLevel) || other.difficultyLevel == _this.difficultyLevel)&&(identical(other.targetSex, _this.targetSex) || other.targetSex == _this.targetSex)&&(identical(other.ageMin, _this.ageMin) || other.ageMin == _this.ageMin)&&(identical(other.ageMax, _this.ageMax) || other.ageMax == _this.ageMax)&&const DeepCollectionEquality().equals(other.specialPopulations, _this.specialPopulations)&&(identical(other.durationWeeksMin, _this.durationWeeksMin) || other.durationWeeksMin == _this.durationWeeksMin)&&(identical(other.durationWeeksMax, _this.durationWeeksMax) || other.durationWeeksMax == _this.durationWeeksMax)&&(identical(other.daysPerWeekMin, _this.daysPerWeekMin) || other.daysPerWeekMin == _this.daysPerWeekMin)&&(identical(other.daysPerWeekMax, _this.daysPerWeekMax) || other.daysPerWeekMax == _this.daysPerWeekMax)&&(identical(other.phasesSummary, _this.phasesSummary) || other.phasesSummary == _this.phasesSummary)&&(identical(other.baselineAssessment, _this.baselineAssessment) || other.baselineAssessment == _this.baselineAssessment)&&(identical(other.progressMetrics, _this.progressMetrics) || other.progressMetrics == _this.progressMetrics)&&(identical(other.expectedOutcomes, _this.expectedOutcomes) || other.expectedOutcomes == _this.expectedOutcomes)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.mediaUrl, _this.mediaUrl) || other.mediaUrl == _this.mediaUrl)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&const DeepCollectionEquality().equals(other.externalResources, _this.externalResources)&&const DeepCollectionEquality().equals(other.primaryGoals, _this.primaryGoals)&&const DeepCollectionEquality().equals(other.trainingModalities, _this.trainingModalities)&&const DeepCollectionEquality().equals(other.environment, _this.environment)&&const DeepCollectionEquality().equals(other.equipmentRequired, _this.equipmentRequired)&&const DeepCollectionEquality().equals(other.equipmentOptional, _this.equipmentOptional)&&const DeepCollectionEquality().equals(other.excludedInjuriesAndPain, _this.excludedInjuriesAndPain)&&const DeepCollectionEquality().equals(other.parqContraindications, _this.parqContraindications)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _this.clinicalContraindications)&&(identical(other.isPregnancySafe, _this.isPregnancySafe) || other.isPregnancySafe == _this.isPregnancySafe)&&(identical(other.isPostpartumSafe, _this.isPostpartumSafe) || other.isPostpartumSafe == _this.isPostpartumSafe)&&(identical(other.isLowImpact, _this.isLowImpact) || other.isLowImpact == _this.isLowImpact)&&(identical(other.healthScreeningVerified, _this.healthScreeningVerified) || other.healthScreeningVerified == _this.healthScreeningVerified)&&(identical(other.commercialPitch, _this.commercialPitch) || other.commercialPitch == _this.commercialPitch)&&(identical(other.goalAchievementSummary, _this.goalAchievementSummary) || other.goalAchievementSummary == _this.goalAchievementSummary)&&(identical(other.levelAdvancementSummary, _this.levelAdvancementSummary) || other.levelAdvancementSummary == _this.levelAdvancementSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserFitnessProgram;
  return Object.hashAll([runtimeType,_this.id,_this.fitnessProgramId,_this.dimension,_this.dimensionId,_this.itemType,_this.title,_this.programName,_this.executionStatus,_this.acquisitionType,_this.startDate,_this.finalDate,_this.summary,_this.authorOrOrganization,_this.difficultyLevel,_this.targetSex,_this.ageMin,_this.ageMax,const DeepCollectionEquality().hash(_this.specialPopulations),_this.durationWeeksMin,_this.durationWeeksMax,_this.daysPerWeekMin,_this.daysPerWeekMax,_this.phasesSummary,_this.baselineAssessment,_this.progressMetrics,_this.expectedOutcomes,_this.categoryId,_this.mediaUrl,_this.thumbnailUrl,const DeepCollectionEquality().hash(_this.externalResources),const DeepCollectionEquality().hash(_this.primaryGoals),const DeepCollectionEquality().hash(_this.trainingModalities),const DeepCollectionEquality().hash(_this.environment),const DeepCollectionEquality().hash(_this.equipmentRequired),const DeepCollectionEquality().hash(_this.equipmentOptional),const DeepCollectionEquality().hash(_this.excludedInjuriesAndPain),const DeepCollectionEquality().hash(_this.parqContraindications),const DeepCollectionEquality().hash(_this.clinicalContraindications),_this.isPregnancySafe,_this.isPostpartumSafe,_this.isLowImpact,_this.healthScreeningVerified,_this.commercialPitch,_this.goalAchievementSummary,_this.levelAdvancementSummary]);
}

@override
String toString() {
  final _this = this as UserFitnessProgram;
  return 'UserFitnessProgram(id: ${_this.id}, fitnessProgramId: ${_this.fitnessProgramId}, dimension: ${_this.dimension}, dimensionId: ${_this.dimensionId}, itemType: ${_this.itemType}, title: ${_this.title}, programName: ${_this.programName}, executionStatus: ${_this.executionStatus}, acquisitionType: ${_this.acquisitionType}, startDate: ${_this.startDate}, finalDate: ${_this.finalDate}, summary: ${_this.summary}, authorOrOrganization: ${_this.authorOrOrganization}, difficultyLevel: ${_this.difficultyLevel}, targetSex: ${_this.targetSex}, ageMin: ${_this.ageMin}, ageMax: ${_this.ageMax}, specialPopulations: ${_this.specialPopulations}, durationWeeksMin: ${_this.durationWeeksMin}, durationWeeksMax: ${_this.durationWeeksMax}, daysPerWeekMin: ${_this.daysPerWeekMin}, daysPerWeekMax: ${_this.daysPerWeekMax}, phasesSummary: ${_this.phasesSummary}, baselineAssessment: ${_this.baselineAssessment}, progressMetrics: ${_this.progressMetrics}, expectedOutcomes: ${_this.expectedOutcomes}, categoryId: ${_this.categoryId}, mediaUrl: ${_this.mediaUrl}, thumbnailUrl: ${_this.thumbnailUrl}, externalResources: ${_this.externalResources}, primaryGoals: ${_this.primaryGoals}, trainingModalities: ${_this.trainingModalities}, environment: ${_this.environment}, equipmentRequired: ${_this.equipmentRequired}, equipmentOptional: ${_this.equipmentOptional}, excludedInjuriesAndPain: ${_this.excludedInjuriesAndPain}, parqContraindications: ${_this.parqContraindications}, clinicalContraindications: ${_this.clinicalContraindications}, isPregnancySafe: ${_this.isPregnancySafe}, isPostpartumSafe: ${_this.isPostpartumSafe}, isLowImpact: ${_this.isLowImpact}, healthScreeningVerified: ${_this.healthScreeningVerified}, commercialPitch: ${_this.commercialPitch}, goalAchievementSummary: ${_this.goalAchievementSummary}, levelAdvancementSummary: ${_this.levelAdvancementSummary})';
}


}

/// @nodoc
abstract mixin class $UserFitnessProgramCopyWith<$Res>  {
  factory $UserFitnessProgramCopyWith(UserFitnessProgram value, $Res Function(UserFitnessProgram) _then) = _$UserFitnessProgramCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt) int id,@JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt) int fitnessProgramId, String dimension,@JsonKey(name: 'dimension_id', fromJson: _readInt) int dimensionId,@JsonKey(name: 'item_type') String itemType,@JsonKey(name: 'title', readValue: _readTitle) String title,@JsonKey(name: 'program_name', readValue: _readTitle) String? programName,@JsonKey(name: 'execution_status') String executionStatus,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson) DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate, String? summary,@JsonKey(name: 'author_or_organization') String? authorOrOrganization,@JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel) String? difficultyLevel,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'special_populations', readValue: readStringList) List<String> specialPopulations,@JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,@JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,@JsonKey(name: 'days_per_week_min') int? daysPerWeekMin,@JsonKey(name: 'days_per_week_max') int? daysPerWeekMax,@JsonKey(name: 'phases_summary') String? phasesSummary,@JsonKey(name: 'baseline_assessment') String? baselineAssessment,@JsonKey(name: 'progress_metrics') String? progressMetrics,@JsonKey(name: 'expected_outcomes') String? expectedOutcomes,@JsonKey(name: 'category_id') int? categoryId,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> externalResources,@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> primaryGoals,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> equipmentRequired,@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> equipmentOptional,@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> excludedInjuriesAndPain,@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> parqContraindications,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications,@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool isPregnancySafe,@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool isPostpartumSafe,@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool isLowImpact,@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool healthScreeningVerified,@JsonKey(name: 'commercial_pitch') String commercialPitch,@JsonKey(name: 'goal_achievement_summary') String? goalAchievementSummary,@JsonKey(name: 'level_advancement_summary') String? levelAdvancementSummary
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
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fitnessProgramId = null,Object? dimension = null,Object? dimensionId = null,Object? itemType = null,Object? title = null,Object? programName = freezed,Object? executionStatus = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,Object? summary = freezed,Object? authorOrOrganization = freezed,Object? difficultyLevel = freezed,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? specialPopulations = null,Object? durationWeeksMin = freezed,Object? durationWeeksMax = freezed,Object? daysPerWeekMin = freezed,Object? daysPerWeekMax = freezed,Object? phasesSummary = freezed,Object? baselineAssessment = freezed,Object? progressMetrics = freezed,Object? expectedOutcomes = freezed,Object? categoryId = freezed,Object? mediaUrl = freezed,Object? thumbnailUrl = freezed,Object? externalResources = null,Object? primaryGoals = null,Object? trainingModalities = null,Object? environment = null,Object? equipmentRequired = null,Object? equipmentOptional = null,Object? excludedInjuriesAndPain = null,Object? parqContraindications = null,Object? clinicalContraindications = null,Object? isPregnancySafe = null,Object? isPostpartumSafe = null,Object? isLowImpact = null,Object? healthScreeningVerified = null,Object? commercialPitch = null,Object? goalAchievementSummary = freezed,Object? levelAdvancementSummary = freezed,}) {
  return _then(UserFitnessProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,dimension: null == dimension ? _self.dimension : dimension // ignore: cast_nullable_to_non_nullable
as String,dimensionId: null == dimensionId ? _self.dimensionId : dimensionId // ignore: cast_nullable_to_non_nullable
as int,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,programName: freezed == programName ? _self.programName : programName // ignore: cast_nullable_to_non_nullable
as String?,executionStatus: null == executionStatus ? _self.executionStatus : executionStatus // ignore: cast_nullable_to_non_nullable
as String,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,authorOrOrganization: freezed == authorOrOrganization ? _self.authorOrOrganization : authorOrOrganization // ignore: cast_nullable_to_non_nullable
as String?,difficultyLevel: freezed == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String?,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,specialPopulations: null == specialPopulations ? _self.specialPopulations : specialPopulations // ignore: cast_nullable_to_non_nullable
as List<String>,durationWeeksMin: freezed == durationWeeksMin ? _self.durationWeeksMin : durationWeeksMin // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMax: freezed == durationWeeksMax ? _self.durationWeeksMax : durationWeeksMax // ignore: cast_nullable_to_non_nullable
as int?,daysPerWeekMin: freezed == daysPerWeekMin ? _self.daysPerWeekMin : daysPerWeekMin // ignore: cast_nullable_to_non_nullable
as int?,daysPerWeekMax: freezed == daysPerWeekMax ? _self.daysPerWeekMax : daysPerWeekMax // ignore: cast_nullable_to_non_nullable
as int?,phasesSummary: freezed == phasesSummary ? _self.phasesSummary : phasesSummary // ignore: cast_nullable_to_non_nullable
as String?,baselineAssessment: freezed == baselineAssessment ? _self.baselineAssessment : baselineAssessment // ignore: cast_nullable_to_non_nullable
as String?,progressMetrics: freezed == progressMetrics ? _self.progressMetrics : progressMetrics // ignore: cast_nullable_to_non_nullable
as String?,expectedOutcomes: freezed == expectedOutcomes ? _self.expectedOutcomes : expectedOutcomes // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,externalResources: null == externalResources ? _self.externalResources : externalResources // ignore: cast_nullable_to_non_nullable
as List<dynamic>,primaryGoals: null == primaryGoals ? _self.primaryGoals : primaryGoals // ignore: cast_nullable_to_non_nullable
as List<String>,trainingModalities: null == trainingModalities ? _self.trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentRequired: null == equipmentRequired ? _self.equipmentRequired : equipmentRequired // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentOptional: null == equipmentOptional ? _self.equipmentOptional : equipmentOptional // ignore: cast_nullable_to_non_nullable
as List<String>,excludedInjuriesAndPain: null == excludedInjuriesAndPain ? _self.excludedInjuriesAndPain : excludedInjuriesAndPain // ignore: cast_nullable_to_non_nullable
as List<String>,parqContraindications: null == parqContraindications ? _self.parqContraindications : parqContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self.clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancySafe: null == isPregnancySafe ? _self.isPregnancySafe : isPregnancySafe // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumSafe: null == isPostpartumSafe ? _self.isPostpartumSafe : isPostpartumSafe // ignore: cast_nullable_to_non_nullable
as bool,isLowImpact: null == isLowImpact ? _self.isLowImpact : isLowImpact // ignore: cast_nullable_to_non_nullable
as bool,healthScreeningVerified: null == healthScreeningVerified ? _self.healthScreeningVerified : healthScreeningVerified // ignore: cast_nullable_to_non_nullable
as bool,commercialPitch: null == commercialPitch ? _self.commercialPitch : commercialPitch // ignore: cast_nullable_to_non_nullable
as String,goalAchievementSummary: freezed == goalAchievementSummary ? _self.goalAchievementSummary : goalAchievementSummary // ignore: cast_nullable_to_non_nullable
as String?,levelAdvancementSummary: freezed == levelAdvancementSummary ? _self.levelAdvancementSummary : levelAdvancementSummary // ignore: cast_nullable_to_non_nullable
as String?,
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt)  int id, @JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt)  int fitnessProgramId,  String dimension, @JsonKey(name: 'dimension_id', fromJson: _readInt)  int dimensionId, @JsonKey(name: 'item_type')  String itemType, @JsonKey(name: 'title', readValue: _readTitle)  String title, @JsonKey(name: 'program_name', readValue: _readTitle)  String? programName, @JsonKey(name: 'execution_status')  String executionStatus, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson)  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate,  String? summary, @JsonKey(name: 'author_or_organization')  String? authorOrOrganization, @JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel)  String? difficultyLevel, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'days_per_week_min')  int? daysPerWeekMin, @JsonKey(name: 'days_per_week_max')  int? daysPerWeekMax, @JsonKey(name: 'phases_summary')  String? phasesSummary, @JsonKey(name: 'baseline_assessment')  String? baselineAssessment, @JsonKey(name: 'progress_metrics')  String? progressMetrics, @JsonKey(name: 'expected_outcomes')  String? expectedOutcomes, @JsonKey(name: 'category_id')  int? categoryId, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'commercial_pitch')  String commercialPitch, @JsonKey(name: 'goal_achievement_summary')  String? goalAchievementSummary, @JsonKey(name: 'level_advancement_summary')  String? levelAdvancementSummary)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserFitnessProgram() when $default != null:
return $default(_that.id,_that.fitnessProgramId,_that.dimension,_that.dimensionId,_that.itemType,_that.title,_that.programName,_that.executionStatus,_that.acquisitionType,_that.startDate,_that.finalDate,_that.summary,_that.authorOrOrganization,_that.difficultyLevel,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.durationWeeksMin,_that.durationWeeksMax,_that.daysPerWeekMin,_that.daysPerWeekMax,_that.phasesSummary,_that.baselineAssessment,_that.progressMetrics,_that.expectedOutcomes,_that.categoryId,_that.mediaUrl,_that.thumbnailUrl,_that.externalResources,_that.primaryGoals,_that.trainingModalities,_that.environment,_that.equipmentRequired,_that.equipmentOptional,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.commercialPitch,_that.goalAchievementSummary,_that.levelAdvancementSummary);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt)  int id, @JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt)  int fitnessProgramId,  String dimension, @JsonKey(name: 'dimension_id', fromJson: _readInt)  int dimensionId, @JsonKey(name: 'item_type')  String itemType, @JsonKey(name: 'title', readValue: _readTitle)  String title, @JsonKey(name: 'program_name', readValue: _readTitle)  String? programName, @JsonKey(name: 'execution_status')  String executionStatus, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson)  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate,  String? summary, @JsonKey(name: 'author_or_organization')  String? authorOrOrganization, @JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel)  String? difficultyLevel, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'days_per_week_min')  int? daysPerWeekMin, @JsonKey(name: 'days_per_week_max')  int? daysPerWeekMax, @JsonKey(name: 'phases_summary')  String? phasesSummary, @JsonKey(name: 'baseline_assessment')  String? baselineAssessment, @JsonKey(name: 'progress_metrics')  String? progressMetrics, @JsonKey(name: 'expected_outcomes')  String? expectedOutcomes, @JsonKey(name: 'category_id')  int? categoryId, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'commercial_pitch')  String commercialPitch, @JsonKey(name: 'goal_achievement_summary')  String? goalAchievementSummary, @JsonKey(name: 'level_advancement_summary')  String? levelAdvancementSummary)  $default,) {final _that = this;
switch (_that) {
case _UserFitnessProgram():
return $default(_that.id,_that.fitnessProgramId,_that.dimension,_that.dimensionId,_that.itemType,_that.title,_that.programName,_that.executionStatus,_that.acquisitionType,_that.startDate,_that.finalDate,_that.summary,_that.authorOrOrganization,_that.difficultyLevel,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.durationWeeksMin,_that.durationWeeksMax,_that.daysPerWeekMin,_that.daysPerWeekMax,_that.phasesSummary,_that.baselineAssessment,_that.progressMetrics,_that.expectedOutcomes,_that.categoryId,_that.mediaUrl,_that.thumbnailUrl,_that.externalResources,_that.primaryGoals,_that.trainingModalities,_that.environment,_that.equipmentRequired,_that.equipmentOptional,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.commercialPitch,_that.goalAchievementSummary,_that.levelAdvancementSummary);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt)  int id, @JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt)  int fitnessProgramId,  String dimension, @JsonKey(name: 'dimension_id', fromJson: _readInt)  int dimensionId, @JsonKey(name: 'item_type')  String itemType, @JsonKey(name: 'title', readValue: _readTitle)  String title, @JsonKey(name: 'program_name', readValue: _readTitle)  String? programName, @JsonKey(name: 'execution_status')  String executionStatus, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson)  DateTime? startDate, @JsonKey(name: 'final_date')  DateTime? finalDate,  String? summary, @JsonKey(name: 'author_or_organization')  String? authorOrOrganization, @JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel)  String? difficultyLevel, @JsonKey(name: 'target_sex')  String targetSex, @JsonKey(name: 'age_min')  int? ageMin, @JsonKey(name: 'age_max')  int? ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations, @JsonKey(name: 'duration_weeks_min')  int? durationWeeksMin, @JsonKey(name: 'duration_weeks_max')  int? durationWeeksMax, @JsonKey(name: 'days_per_week_min')  int? daysPerWeekMin, @JsonKey(name: 'days_per_week_max')  int? daysPerWeekMax, @JsonKey(name: 'phases_summary')  String? phasesSummary, @JsonKey(name: 'baseline_assessment')  String? baselineAssessment, @JsonKey(name: 'progress_metrics')  String? progressMetrics, @JsonKey(name: 'expected_outcomes')  String? expectedOutcomes, @JsonKey(name: 'category_id')  int? categoryId, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources, @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired, @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional, @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain, @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications, @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse)  bool isPregnancySafe, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse)  bool isPostpartumSafe, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse)  bool isLowImpact, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse)  bool healthScreeningVerified, @JsonKey(name: 'commercial_pitch')  String commercialPitch, @JsonKey(name: 'goal_achievement_summary')  String? goalAchievementSummary, @JsonKey(name: 'level_advancement_summary')  String? levelAdvancementSummary)?  $default,) {final _that = this;
switch (_that) {
case _UserFitnessProgram() when $default != null:
return $default(_that.id,_that.fitnessProgramId,_that.dimension,_that.dimensionId,_that.itemType,_that.title,_that.programName,_that.executionStatus,_that.acquisitionType,_that.startDate,_that.finalDate,_that.summary,_that.authorOrOrganization,_that.difficultyLevel,_that.targetSex,_that.ageMin,_that.ageMax,_that.specialPopulations,_that.durationWeeksMin,_that.durationWeeksMax,_that.daysPerWeekMin,_that.daysPerWeekMax,_that.phasesSummary,_that.baselineAssessment,_that.progressMetrics,_that.expectedOutcomes,_that.categoryId,_that.mediaUrl,_that.thumbnailUrl,_that.externalResources,_that.primaryGoals,_that.trainingModalities,_that.environment,_that.equipmentRequired,_that.equipmentOptional,_that.excludedInjuriesAndPain,_that.parqContraindications,_that.clinicalContraindications,_that.isPregnancySafe,_that.isPostpartumSafe,_that.isLowImpact,_that.healthScreeningVerified,_that.commercialPitch,_that.goalAchievementSummary,_that.levelAdvancementSummary);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserFitnessProgram extends UserFitnessProgram {
  const _UserFitnessProgram({@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt) required this.id, @JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt) required this.fitnessProgramId, this.dimension = 'fitness', @JsonKey(name: 'dimension_id', fromJson: _readInt) this.dimensionId = 2, @JsonKey(name: 'item_type') this.itemType = 'catalog_fitness_programs', @JsonKey(name: 'title', readValue: _readTitle) this.title = '', @JsonKey(name: 'program_name', readValue: _readTitle) this.programName, @JsonKey(name: 'execution_status') this.executionStatus = 'Draft', @JsonKey(name: 'acquisition_type') this.acquisitionType = 'purchased', @JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson) this.startDate, @JsonKey(name: 'final_date') this.finalDate, this.summary, @JsonKey(name: 'author_or_organization') this.authorOrOrganization, @JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel) this.difficultyLevel, @JsonKey(name: 'target_sex') this.targetSex = 'any', @JsonKey(name: 'age_min') this.ageMin, @JsonKey(name: 'age_max') this.ageMax, @JsonKey(name: 'special_populations', readValue: readStringList)  List<String> specialPopulations = const [], @JsonKey(name: 'duration_weeks_min') this.durationWeeksMin, @JsonKey(name: 'duration_weeks_max') this.durationWeeksMax, @JsonKey(name: 'days_per_week_min') this.daysPerWeekMin, @JsonKey(name: 'days_per_week_max') this.daysPerWeekMax, @JsonKey(name: 'phases_summary') this.phasesSummary, @JsonKey(name: 'baseline_assessment') this.baselineAssessment, @JsonKey(name: 'progress_metrics') this.progressMetrics, @JsonKey(name: 'expected_outcomes') this.expectedOutcomes, @JsonKey(name: 'category_id') this.categoryId, @JsonKey(name: 'media_url') this.mediaUrl, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'external_resources', readValue: readDynamicList)  List<dynamic> externalResources = const [], @JsonKey(name: 'primary_goals', readValue: readStringList)  List<String> primaryGoals = const [], @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities = const [], @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment = const [], @JsonKey(name: 'equipment_required', readValue: readStringList)  List<String> equipmentRequired = const [], @JsonKey(name: 'equipment_optional', readValue: readStringList)  List<String> equipmentOptional = const [], @JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList)  List<String> excludedInjuriesAndPain = const [], @JsonKey(name: 'parq_contraindications', readValue: readStringList)  List<String> parqContraindications = const [], @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications = const [], @JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) this.isPregnancySafe = false, @JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) this.isPostpartumSafe = false, @JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) this.isLowImpact = false, @JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) this.healthScreeningVerified = false, @JsonKey(name: 'commercial_pitch') this.commercialPitch = '', @JsonKey(name: 'goal_achievement_summary') this.goalAchievementSummary, @JsonKey(name: 'level_advancement_summary') this.levelAdvancementSummary}): _specialPopulations = specialPopulations,_externalResources = externalResources,_primaryGoals = primaryGoals,_trainingModalities = trainingModalities,_environment = environment,_equipmentRequired = equipmentRequired,_equipmentOptional = equipmentOptional,_excludedInjuriesAndPain = excludedInjuriesAndPain,_parqContraindications = parqContraindications,_clinicalContraindications = clinicalContraindications,super._();
  factory _UserFitnessProgram.fromJson(Map<String, dynamic> json) => _$UserFitnessProgramFromJson(json);

@override@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt) final  int id;
@override@JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt) final  int fitnessProgramId;
@override@JsonKey() final  String dimension;
@override@JsonKey(name: 'dimension_id', fromJson: _readInt) final  int dimensionId;
@override@JsonKey(name: 'item_type') final  String itemType;
@override@JsonKey(name: 'title', readValue: _readTitle) final  String title;
@override@JsonKey(name: 'program_name', readValue: _readTitle) final  String? programName;
@override@JsonKey(name: 'execution_status') final  String executionStatus;
@override@JsonKey(name: 'acquisition_type') final  String acquisitionType;
@override@JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson) final  DateTime? startDate;
@override@JsonKey(name: 'final_date') final  DateTime? finalDate;
@override final  String? summary;
@override@JsonKey(name: 'author_or_organization') final  String? authorOrOrganization;
@override@JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel) final  String? difficultyLevel;
@override@JsonKey(name: 'target_sex') final  String targetSex;
@override@JsonKey(name: 'age_min') final  int? ageMin;
@override@JsonKey(name: 'age_max') final  int? ageMax;
 final  List<String> _specialPopulations;
@override@JsonKey(name: 'special_populations', readValue: readStringList) List<String> get specialPopulations {
  if (_specialPopulations is EqualUnmodifiableListView) return _specialPopulations;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_specialPopulations);
}

@override@JsonKey(name: 'duration_weeks_min') final  int? durationWeeksMin;
@override@JsonKey(name: 'duration_weeks_max') final  int? durationWeeksMax;
@override@JsonKey(name: 'days_per_week_min') final  int? daysPerWeekMin;
@override@JsonKey(name: 'days_per_week_max') final  int? daysPerWeekMax;
@override@JsonKey(name: 'phases_summary') final  String? phasesSummary;
@override@JsonKey(name: 'baseline_assessment') final  String? baselineAssessment;
@override@JsonKey(name: 'progress_metrics') final  String? progressMetrics;
@override@JsonKey(name: 'expected_outcomes') final  String? expectedOutcomes;
@override@JsonKey(name: 'category_id') final  int? categoryId;
@override@JsonKey(name: 'media_url') final  String? mediaUrl;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
 final  List<dynamic> _externalResources;
@override@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> get externalResources {
  if (_externalResources is EqualUnmodifiableListView) return _externalResources;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_externalResources);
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

 final  List<String> _equipmentOptional;
@override@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> get equipmentOptional {
  if (_equipmentOptional is EqualUnmodifiableListView) return _equipmentOptional;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipmentOptional);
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
@override@JsonKey(name: 'commercial_pitch') final  String commercialPitch;
@override@JsonKey(name: 'goal_achievement_summary') final  String? goalAchievementSummary;
@override@JsonKey(name: 'level_advancement_summary') final  String? levelAdvancementSummary;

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
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserFitnessProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.dimension, dimension) || other.dimension == dimension)&&(identical(other.dimensionId, dimensionId) || other.dimensionId == dimensionId)&&(identical(other.itemType, itemType) || other.itemType == itemType)&&(identical(other.title, title) || other.title == title)&&(identical(other.programName, programName) || other.programName == programName)&&(identical(other.executionStatus, executionStatus) || other.executionStatus == executionStatus)&&(identical(other.acquisitionType, acquisitionType) || other.acquisitionType == acquisitionType)&&(identical(other.startDate, startDate) || other.startDate == startDate)&&(identical(other.finalDate, finalDate) || other.finalDate == finalDate)&&(identical(other.summary, summary) || other.summary == summary)&&(identical(other.authorOrOrganization, authorOrOrganization) || other.authorOrOrganization == authorOrOrganization)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.targetSex, targetSex) || other.targetSex == targetSex)&&(identical(other.ageMin, ageMin) || other.ageMin == ageMin)&&(identical(other.ageMax, ageMax) || other.ageMax == ageMax)&&const DeepCollectionEquality().equals(other.specialPopulations, _specialPopulations)&&(identical(other.durationWeeksMin, durationWeeksMin) || other.durationWeeksMin == durationWeeksMin)&&(identical(other.durationWeeksMax, durationWeeksMax) || other.durationWeeksMax == durationWeeksMax)&&(identical(other.daysPerWeekMin, daysPerWeekMin) || other.daysPerWeekMin == daysPerWeekMin)&&(identical(other.daysPerWeekMax, daysPerWeekMax) || other.daysPerWeekMax == daysPerWeekMax)&&(identical(other.phasesSummary, phasesSummary) || other.phasesSummary == phasesSummary)&&(identical(other.baselineAssessment, baselineAssessment) || other.baselineAssessment == baselineAssessment)&&(identical(other.progressMetrics, progressMetrics) || other.progressMetrics == progressMetrics)&&(identical(other.expectedOutcomes, expectedOutcomes) || other.expectedOutcomes == expectedOutcomes)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other.externalResources, _externalResources)&&const DeepCollectionEquality().equals(other.primaryGoals, _primaryGoals)&&const DeepCollectionEquality().equals(other.trainingModalities, _trainingModalities)&&const DeepCollectionEquality().equals(other.environment, _environment)&&const DeepCollectionEquality().equals(other.equipmentRequired, _equipmentRequired)&&const DeepCollectionEquality().equals(other.equipmentOptional, _equipmentOptional)&&const DeepCollectionEquality().equals(other.excludedInjuriesAndPain, _excludedInjuriesAndPain)&&const DeepCollectionEquality().equals(other.parqContraindications, _parqContraindications)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _clinicalContraindications)&&(identical(other.isPregnancySafe, isPregnancySafe) || other.isPregnancySafe == isPregnancySafe)&&(identical(other.isPostpartumSafe, isPostpartumSafe) || other.isPostpartumSafe == isPostpartumSafe)&&(identical(other.isLowImpact, isLowImpact) || other.isLowImpact == isLowImpact)&&(identical(other.healthScreeningVerified, healthScreeningVerified) || other.healthScreeningVerified == healthScreeningVerified)&&(identical(other.commercialPitch, commercialPitch) || other.commercialPitch == commercialPitch)&&(identical(other.goalAchievementSummary, goalAchievementSummary) || other.goalAchievementSummary == goalAchievementSummary)&&(identical(other.levelAdvancementSummary, levelAdvancementSummary) || other.levelAdvancementSummary == levelAdvancementSummary));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,fitnessProgramId,dimension,dimensionId,itemType,title,programName,executionStatus,acquisitionType,startDate,finalDate,summary,authorOrOrganization,difficultyLevel,targetSex,ageMin,ageMax,const DeepCollectionEquality().hash(_specialPopulations),durationWeeksMin,durationWeeksMax,daysPerWeekMin,daysPerWeekMax,phasesSummary,baselineAssessment,progressMetrics,expectedOutcomes,categoryId,mediaUrl,thumbnailUrl,const DeepCollectionEquality().hash(_externalResources),const DeepCollectionEquality().hash(_primaryGoals),const DeepCollectionEquality().hash(_trainingModalities),const DeepCollectionEquality().hash(_environment),const DeepCollectionEquality().hash(_equipmentRequired),const DeepCollectionEquality().hash(_equipmentOptional),const DeepCollectionEquality().hash(_excludedInjuriesAndPain),const DeepCollectionEquality().hash(_parqContraindications),const DeepCollectionEquality().hash(_clinicalContraindications),isPregnancySafe,isPostpartumSafe,isLowImpact,healthScreeningVerified,commercialPitch,goalAchievementSummary,levelAdvancementSummary]);
}

@override
String toString() {
    return 'UserFitnessProgram(id: $id, fitnessProgramId: $fitnessProgramId, dimension: $dimension, dimensionId: $dimensionId, itemType: $itemType, title: $title, programName: $programName, executionStatus: $executionStatus, acquisitionType: $acquisitionType, startDate: $startDate, finalDate: $finalDate, summary: $summary, authorOrOrganization: $authorOrOrganization, difficultyLevel: $difficultyLevel, targetSex: $targetSex, ageMin: $ageMin, ageMax: $ageMax, specialPopulations: $specialPopulations, durationWeeksMin: $durationWeeksMin, durationWeeksMax: $durationWeeksMax, daysPerWeekMin: $daysPerWeekMin, daysPerWeekMax: $daysPerWeekMax, phasesSummary: $phasesSummary, baselineAssessment: $baselineAssessment, progressMetrics: $progressMetrics, expectedOutcomes: $expectedOutcomes, categoryId: $categoryId, mediaUrl: $mediaUrl, thumbnailUrl: $thumbnailUrl, externalResources: $externalResources, primaryGoals: $primaryGoals, trainingModalities: $trainingModalities, environment: $environment, equipmentRequired: $equipmentRequired, equipmentOptional: $equipmentOptional, excludedInjuriesAndPain: $excludedInjuriesAndPain, parqContraindications: $parqContraindications, clinicalContraindications: $clinicalContraindications, isPregnancySafe: $isPregnancySafe, isPostpartumSafe: $isPostpartumSafe, isLowImpact: $isLowImpact, healthScreeningVerified: $healthScreeningVerified, commercialPitch: $commercialPitch, goalAchievementSummary: $goalAchievementSummary, levelAdvancementSummary: $levelAdvancementSummary)';
}


}

/// @nodoc
abstract mixin class _$UserFitnessProgramCopyWith<$Res> implements $UserFitnessProgramCopyWith<$Res> {
  factory _$UserFitnessProgramCopyWith(_UserFitnessProgram value, $Res Function(_UserFitnessProgram) _then) = __$UserFitnessProgramCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'id', readValue: _readId, fromJson: _readInt) int id,@JsonKey(name: 'fitness_program_id', readValue: _readFitnessProgramId, fromJson: _readInt) int fitnessProgramId, String dimension,@JsonKey(name: 'dimension_id', fromJson: _readInt) int dimensionId,@JsonKey(name: 'item_type') String itemType,@JsonKey(name: 'title', readValue: _readTitle) String title,@JsonKey(name: 'program_name', readValue: _readTitle) String? programName,@JsonKey(name: 'execution_status') String executionStatus,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'start_date', fromJson: dateOnlyFromJson, toJson: dateOnlyToJson) DateTime? startDate,@JsonKey(name: 'final_date') DateTime? finalDate, String? summary,@JsonKey(name: 'author_or_organization') String? authorOrOrganization,@JsonKey(name: 'difficulty_level', readValue: _readDifficultyLevel) String? difficultyLevel,@JsonKey(name: 'target_sex') String targetSex,@JsonKey(name: 'age_min') int? ageMin,@JsonKey(name: 'age_max') int? ageMax,@JsonKey(name: 'special_populations', readValue: readStringList) List<String> specialPopulations,@JsonKey(name: 'duration_weeks_min') int? durationWeeksMin,@JsonKey(name: 'duration_weeks_max') int? durationWeeksMax,@JsonKey(name: 'days_per_week_min') int? daysPerWeekMin,@JsonKey(name: 'days_per_week_max') int? daysPerWeekMax,@JsonKey(name: 'phases_summary') String? phasesSummary,@JsonKey(name: 'baseline_assessment') String? baselineAssessment,@JsonKey(name: 'progress_metrics') String? progressMetrics,@JsonKey(name: 'expected_outcomes') String? expectedOutcomes,@JsonKey(name: 'category_id') int? categoryId,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'external_resources', readValue: readDynamicList) List<dynamic> externalResources,@JsonKey(name: 'primary_goals', readValue: readStringList) List<String> primaryGoals,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'equipment_required', readValue: readStringList) List<String> equipmentRequired,@JsonKey(name: 'equipment_optional', readValue: readStringList) List<String> equipmentOptional,@JsonKey(name: 'excluded_injuries_and_pain', readValue: readStringList) List<String> excludedInjuriesAndPain,@JsonKey(name: 'parq_contraindications', readValue: readStringList) List<String> parqContraindications,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications,@JsonKey(name: 'is_pregnancy_safe', readValue: readBoolDefaultFalse) bool isPregnancySafe,@JsonKey(name: 'is_postpartum_safe', readValue: readBoolDefaultFalse) bool isPostpartumSafe,@JsonKey(name: 'is_low_impact', readValue: readBoolDefaultFalse) bool isLowImpact,@JsonKey(name: 'health_screening_verified', readValue: readBoolDefaultFalse) bool healthScreeningVerified,@JsonKey(name: 'commercial_pitch') String commercialPitch,@JsonKey(name: 'goal_achievement_summary') String? goalAchievementSummary,@JsonKey(name: 'level_advancement_summary') String? levelAdvancementSummary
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
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fitnessProgramId = null,Object? dimension = null,Object? dimensionId = null,Object? itemType = null,Object? title = null,Object? programName = freezed,Object? executionStatus = null,Object? acquisitionType = null,Object? startDate = freezed,Object? finalDate = freezed,Object? summary = freezed,Object? authorOrOrganization = freezed,Object? difficultyLevel = freezed,Object? targetSex = null,Object? ageMin = freezed,Object? ageMax = freezed,Object? specialPopulations = null,Object? durationWeeksMin = freezed,Object? durationWeeksMax = freezed,Object? daysPerWeekMin = freezed,Object? daysPerWeekMax = freezed,Object? phasesSummary = freezed,Object? baselineAssessment = freezed,Object? progressMetrics = freezed,Object? expectedOutcomes = freezed,Object? categoryId = freezed,Object? mediaUrl = freezed,Object? thumbnailUrl = freezed,Object? externalResources = null,Object? primaryGoals = null,Object? trainingModalities = null,Object? environment = null,Object? equipmentRequired = null,Object? equipmentOptional = null,Object? excludedInjuriesAndPain = null,Object? parqContraindications = null,Object? clinicalContraindications = null,Object? isPregnancySafe = null,Object? isPostpartumSafe = null,Object? isLowImpact = null,Object? healthScreeningVerified = null,Object? commercialPitch = null,Object? goalAchievementSummary = freezed,Object? levelAdvancementSummary = freezed,}) {
  return _then(_UserFitnessProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fitnessProgramId: null == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int,dimension: null == dimension ? _self.dimension : dimension // ignore: cast_nullable_to_non_nullable
as String,dimensionId: null == dimensionId ? _self.dimensionId : dimensionId // ignore: cast_nullable_to_non_nullable
as int,itemType: null == itemType ? _self.itemType : itemType // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,programName: freezed == programName ? _self.programName : programName // ignore: cast_nullable_to_non_nullable
as String?,executionStatus: null == executionStatus ? _self.executionStatus : executionStatus // ignore: cast_nullable_to_non_nullable
as String,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,startDate: freezed == startDate ? _self.startDate : startDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,summary: freezed == summary ? _self.summary : summary // ignore: cast_nullable_to_non_nullable
as String?,authorOrOrganization: freezed == authorOrOrganization ? _self.authorOrOrganization : authorOrOrganization // ignore: cast_nullable_to_non_nullable
as String?,difficultyLevel: freezed == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String?,targetSex: null == targetSex ? _self.targetSex : targetSex // ignore: cast_nullable_to_non_nullable
as String,ageMin: freezed == ageMin ? _self.ageMin : ageMin // ignore: cast_nullable_to_non_nullable
as int?,ageMax: freezed == ageMax ? _self.ageMax : ageMax // ignore: cast_nullable_to_non_nullable
as int?,specialPopulations: null == specialPopulations ? _self._specialPopulations : specialPopulations // ignore: cast_nullable_to_non_nullable
as List<String>,durationWeeksMin: freezed == durationWeeksMin ? _self.durationWeeksMin : durationWeeksMin // ignore: cast_nullable_to_non_nullable
as int?,durationWeeksMax: freezed == durationWeeksMax ? _self.durationWeeksMax : durationWeeksMax // ignore: cast_nullable_to_non_nullable
as int?,daysPerWeekMin: freezed == daysPerWeekMin ? _self.daysPerWeekMin : daysPerWeekMin // ignore: cast_nullable_to_non_nullable
as int?,daysPerWeekMax: freezed == daysPerWeekMax ? _self.daysPerWeekMax : daysPerWeekMax // ignore: cast_nullable_to_non_nullable
as int?,phasesSummary: freezed == phasesSummary ? _self.phasesSummary : phasesSummary // ignore: cast_nullable_to_non_nullable
as String?,baselineAssessment: freezed == baselineAssessment ? _self.baselineAssessment : baselineAssessment // ignore: cast_nullable_to_non_nullable
as String?,progressMetrics: freezed == progressMetrics ? _self.progressMetrics : progressMetrics // ignore: cast_nullable_to_non_nullable
as String?,expectedOutcomes: freezed == expectedOutcomes ? _self.expectedOutcomes : expectedOutcomes // ignore: cast_nullable_to_non_nullable
as String?,categoryId: freezed == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,externalResources: null == externalResources ? _self._externalResources : externalResources // ignore: cast_nullable_to_non_nullable
as List<dynamic>,primaryGoals: null == primaryGoals ? _self._primaryGoals : primaryGoals // ignore: cast_nullable_to_non_nullable
as List<String>,trainingModalities: null == trainingModalities ? _self._trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,environment: null == environment ? _self._environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentRequired: null == equipmentRequired ? _self._equipmentRequired : equipmentRequired // ignore: cast_nullable_to_non_nullable
as List<String>,equipmentOptional: null == equipmentOptional ? _self._equipmentOptional : equipmentOptional // ignore: cast_nullable_to_non_nullable
as List<String>,excludedInjuriesAndPain: null == excludedInjuriesAndPain ? _self._excludedInjuriesAndPain : excludedInjuriesAndPain // ignore: cast_nullable_to_non_nullable
as List<String>,parqContraindications: null == parqContraindications ? _self._parqContraindications : parqContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self._clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancySafe: null == isPregnancySafe ? _self.isPregnancySafe : isPregnancySafe // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumSafe: null == isPostpartumSafe ? _self.isPostpartumSafe : isPostpartumSafe // ignore: cast_nullable_to_non_nullable
as bool,isLowImpact: null == isLowImpact ? _self.isLowImpact : isLowImpact // ignore: cast_nullable_to_non_nullable
as bool,healthScreeningVerified: null == healthScreeningVerified ? _self.healthScreeningVerified : healthScreeningVerified // ignore: cast_nullable_to_non_nullable
as bool,commercialPitch: null == commercialPitch ? _self.commercialPitch : commercialPitch // ignore: cast_nullable_to_non_nullable
as String,goalAchievementSummary: freezed == goalAchievementSummary ? _self.goalAchievementSummary : goalAchievementSummary // ignore: cast_nullable_to_non_nullable
as String?,levelAdvancementSummary: freezed == levelAdvancementSummary ? _self.levelAdvancementSummary : levelAdvancementSummary // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
