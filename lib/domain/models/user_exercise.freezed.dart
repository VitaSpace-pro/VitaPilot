// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_exercise.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserExercise {

@JsonKey(name: 'exercise_id') int get exerciseId;@JsonKey(name: 'exercise_name') String get exerciseName;@JsonKey(name: 'name_aliases', readValue: readStringList) List<String> get nameAliases;@JsonKey(name: 'exercise_type') String get exerciseType; String get mechanics;@JsonKey(name: 'movement_pattern') String get movementPattern;@JsonKey(name: 'primary_muscles', readValue: readStringList) List<String> get primaryMuscles;@JsonKey(name: 'secondary_muscles', readValue: readStringList) List<String> get secondaryMuscles; String get laterality;@JsonKey(name: 'equipment', readValue: readStringList) List<String> get equipment;@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment;@JsonKey(name: 'difficulty_level') String get difficultyLevel;@JsonKey(name: 'setup_instructions') String? get setupInstructions;@JsonKey(name: 'execution_steps', readValue: readStringList) List<String> get executionSteps;@JsonKey(name: 'coaching_cues', readValue: readStringList) List<String> get coachingCues;@JsonKey(name: 'common_mistakes', readValue: readStringList) List<String> get commonMistakes;@JsonKey(name: 'regressions', readValue: readStringList) List<String> get regressions;@JsonKey(name: 'progressions', readValue: readStringList) List<String> get progressions;@JsonKey(name: 'substitutes', readValue: readStringList) List<String> get substitutes;@JsonKey(name: 'regression_ids', readValue: readIntList) List<int> get regressionIds;@JsonKey(name: 'progression_ids', readValue: readIntList) List<int> get progressionIds;@JsonKey(name: 'substitute_ids', readValue: readIntList) List<int> get substituteIds;@JsonKey(name: 'met_value') double get metValue;@JsonKey(name: 'bodyweight_percentage') double get bodyweightPercentage;@JsonKey(name: 'media_type') String? get mediaType;@JsonKey(name: 'media_url') String? get mediaUrl;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> get trainingModalities;@JsonKey(name: 'impact_level') String get impactLevel;@JsonKey(name: 'stressed_joints', readValue: readStringList) List<String> get stressedJoints;@JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse) bool get isPregnancyOk;@JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse) bool get isPostpartumOk;@JsonKey(name: 'parq_triggers', readValue: readStringList) List<String> get parqTriggers;@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> get clinicalContraindications;
/// Create a copy of UserExercise
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserExerciseCopyWith<UserExercise> get copyWith => _$UserExerciseCopyWithImpl<UserExercise>(this as UserExercise, _$identity);

  /// Serializes this UserExercise to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserExercise;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserExercise&&(identical(other.exerciseId, _this.exerciseId) || other.exerciseId == _this.exerciseId)&&(identical(other.exerciseName, _this.exerciseName) || other.exerciseName == _this.exerciseName)&&const DeepCollectionEquality().equals(other.nameAliases, _this.nameAliases)&&(identical(other.exerciseType, _this.exerciseType) || other.exerciseType == _this.exerciseType)&&(identical(other.mechanics, _this.mechanics) || other.mechanics == _this.mechanics)&&(identical(other.movementPattern, _this.movementPattern) || other.movementPattern == _this.movementPattern)&&const DeepCollectionEquality().equals(other.primaryMuscles, _this.primaryMuscles)&&const DeepCollectionEquality().equals(other.secondaryMuscles, _this.secondaryMuscles)&&(identical(other.laterality, _this.laterality) || other.laterality == _this.laterality)&&const DeepCollectionEquality().equals(other.equipment, _this.equipment)&&const DeepCollectionEquality().equals(other.environment, _this.environment)&&(identical(other.difficultyLevel, _this.difficultyLevel) || other.difficultyLevel == _this.difficultyLevel)&&(identical(other.setupInstructions, _this.setupInstructions) || other.setupInstructions == _this.setupInstructions)&&const DeepCollectionEquality().equals(other.executionSteps, _this.executionSteps)&&const DeepCollectionEquality().equals(other.coachingCues, _this.coachingCues)&&const DeepCollectionEquality().equals(other.commonMistakes, _this.commonMistakes)&&const DeepCollectionEquality().equals(other.regressions, _this.regressions)&&const DeepCollectionEquality().equals(other.progressions, _this.progressions)&&const DeepCollectionEquality().equals(other.substitutes, _this.substitutes)&&const DeepCollectionEquality().equals(other.regressionIds, _this.regressionIds)&&const DeepCollectionEquality().equals(other.progressionIds, _this.progressionIds)&&const DeepCollectionEquality().equals(other.substituteIds, _this.substituteIds)&&(identical(other.metValue, _this.metValue) || other.metValue == _this.metValue)&&(identical(other.bodyweightPercentage, _this.bodyweightPercentage) || other.bodyweightPercentage == _this.bodyweightPercentage)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.mediaUrl, _this.mediaUrl) || other.mediaUrl == _this.mediaUrl)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&const DeepCollectionEquality().equals(other.trainingModalities, _this.trainingModalities)&&(identical(other.impactLevel, _this.impactLevel) || other.impactLevel == _this.impactLevel)&&const DeepCollectionEquality().equals(other.stressedJoints, _this.stressedJoints)&&(identical(other.isPregnancyOk, _this.isPregnancyOk) || other.isPregnancyOk == _this.isPregnancyOk)&&(identical(other.isPostpartumOk, _this.isPostpartumOk) || other.isPostpartumOk == _this.isPostpartumOk)&&const DeepCollectionEquality().equals(other.parqTriggers, _this.parqTriggers)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _this.clinicalContraindications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserExercise;
  return Object.hashAll([runtimeType,_this.exerciseId,_this.exerciseName,const DeepCollectionEquality().hash(_this.nameAliases),_this.exerciseType,_this.mechanics,_this.movementPattern,const DeepCollectionEquality().hash(_this.primaryMuscles),const DeepCollectionEquality().hash(_this.secondaryMuscles),_this.laterality,const DeepCollectionEquality().hash(_this.equipment),const DeepCollectionEquality().hash(_this.environment),_this.difficultyLevel,_this.setupInstructions,const DeepCollectionEquality().hash(_this.executionSteps),const DeepCollectionEquality().hash(_this.coachingCues),const DeepCollectionEquality().hash(_this.commonMistakes),const DeepCollectionEquality().hash(_this.regressions),const DeepCollectionEquality().hash(_this.progressions),const DeepCollectionEquality().hash(_this.substitutes),const DeepCollectionEquality().hash(_this.regressionIds),const DeepCollectionEquality().hash(_this.progressionIds),const DeepCollectionEquality().hash(_this.substituteIds),_this.metValue,_this.bodyweightPercentage,_this.mediaType,_this.mediaUrl,_this.thumbnailUrl,const DeepCollectionEquality().hash(_this.trainingModalities),_this.impactLevel,const DeepCollectionEquality().hash(_this.stressedJoints),_this.isPregnancyOk,_this.isPostpartumOk,const DeepCollectionEquality().hash(_this.parqTriggers),const DeepCollectionEquality().hash(_this.clinicalContraindications)]);
}

@override
String toString() {
  final _this = this as UserExercise;
  return 'UserExercise(exerciseId: ${_this.exerciseId}, exerciseName: ${_this.exerciseName}, nameAliases: ${_this.nameAliases}, exerciseType: ${_this.exerciseType}, mechanics: ${_this.mechanics}, movementPattern: ${_this.movementPattern}, primaryMuscles: ${_this.primaryMuscles}, secondaryMuscles: ${_this.secondaryMuscles}, laterality: ${_this.laterality}, equipment: ${_this.equipment}, environment: ${_this.environment}, difficultyLevel: ${_this.difficultyLevel}, setupInstructions: ${_this.setupInstructions}, executionSteps: ${_this.executionSteps}, coachingCues: ${_this.coachingCues}, commonMistakes: ${_this.commonMistakes}, regressions: ${_this.regressions}, progressions: ${_this.progressions}, substitutes: ${_this.substitutes}, regressionIds: ${_this.regressionIds}, progressionIds: ${_this.progressionIds}, substituteIds: ${_this.substituteIds}, metValue: ${_this.metValue}, bodyweightPercentage: ${_this.bodyweightPercentage}, mediaType: ${_this.mediaType}, mediaUrl: ${_this.mediaUrl}, thumbnailUrl: ${_this.thumbnailUrl}, trainingModalities: ${_this.trainingModalities}, impactLevel: ${_this.impactLevel}, stressedJoints: ${_this.stressedJoints}, isPregnancyOk: ${_this.isPregnancyOk}, isPostpartumOk: ${_this.isPostpartumOk}, parqTriggers: ${_this.parqTriggers}, clinicalContraindications: ${_this.clinicalContraindications})';
}


}

/// @nodoc
abstract mixin class $UserExerciseCopyWith<$Res>  {
  factory $UserExerciseCopyWith(UserExercise value, $Res Function(UserExercise) _then) = _$UserExerciseCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'exercise_id') int exerciseId,@JsonKey(name: 'exercise_name') String exerciseName,@JsonKey(name: 'name_aliases', readValue: readStringList) List<String> nameAliases,@JsonKey(name: 'exercise_type') String exerciseType, String mechanics,@JsonKey(name: 'movement_pattern') String movementPattern,@JsonKey(name: 'primary_muscles', readValue: readStringList) List<String> primaryMuscles,@JsonKey(name: 'secondary_muscles', readValue: readStringList) List<String> secondaryMuscles, String laterality,@JsonKey(name: 'equipment', readValue: readStringList) List<String> equipment,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'difficulty_level') String difficultyLevel,@JsonKey(name: 'setup_instructions') String? setupInstructions,@JsonKey(name: 'execution_steps', readValue: readStringList) List<String> executionSteps,@JsonKey(name: 'coaching_cues', readValue: readStringList) List<String> coachingCues,@JsonKey(name: 'common_mistakes', readValue: readStringList) List<String> commonMistakes,@JsonKey(name: 'regressions', readValue: readStringList) List<String> regressions,@JsonKey(name: 'progressions', readValue: readStringList) List<String> progressions,@JsonKey(name: 'substitutes', readValue: readStringList) List<String> substitutes,@JsonKey(name: 'regression_ids', readValue: readIntList) List<int> regressionIds,@JsonKey(name: 'progression_ids', readValue: readIntList) List<int> progressionIds,@JsonKey(name: 'substitute_ids', readValue: readIntList) List<int> substituteIds,@JsonKey(name: 'met_value') double metValue,@JsonKey(name: 'bodyweight_percentage') double bodyweightPercentage,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'impact_level') String impactLevel,@JsonKey(name: 'stressed_joints', readValue: readStringList) List<String> stressedJoints,@JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse) bool isPregnancyOk,@JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse) bool isPostpartumOk,@JsonKey(name: 'parq_triggers', readValue: readStringList) List<String> parqTriggers,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications
});




}
/// @nodoc
class _$UserExerciseCopyWithImpl<$Res>
    implements $UserExerciseCopyWith<$Res> {
  _$UserExerciseCopyWithImpl(this._self, this._then);

  final UserExercise _self;
  final $Res Function(UserExercise) _then;

/// Create a copy of UserExercise
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? exerciseId = null,Object? exerciseName = null,Object? nameAliases = null,Object? exerciseType = null,Object? mechanics = null,Object? movementPattern = null,Object? primaryMuscles = null,Object? secondaryMuscles = null,Object? laterality = null,Object? equipment = null,Object? environment = null,Object? difficultyLevel = null,Object? setupInstructions = freezed,Object? executionSteps = null,Object? coachingCues = null,Object? commonMistakes = null,Object? regressions = null,Object? progressions = null,Object? substitutes = null,Object? regressionIds = null,Object? progressionIds = null,Object? substituteIds = null,Object? metValue = null,Object? bodyweightPercentage = null,Object? mediaType = freezed,Object? mediaUrl = freezed,Object? thumbnailUrl = freezed,Object? trainingModalities = null,Object? impactLevel = null,Object? stressedJoints = null,Object? isPregnancyOk = null,Object? isPostpartumOk = null,Object? parqTriggers = null,Object? clinicalContraindications = null,}) {
  return _then(UserExercise(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as int,exerciseName: null == exerciseName ? _self.exerciseName : exerciseName // ignore: cast_nullable_to_non_nullable
as String,nameAliases: null == nameAliases ? _self.nameAliases : nameAliases // ignore: cast_nullable_to_non_nullable
as List<String>,exerciseType: null == exerciseType ? _self.exerciseType : exerciseType // ignore: cast_nullable_to_non_nullable
as String,mechanics: null == mechanics ? _self.mechanics : mechanics // ignore: cast_nullable_to_non_nullable
as String,movementPattern: null == movementPattern ? _self.movementPattern : movementPattern // ignore: cast_nullable_to_non_nullable
as String,primaryMuscles: null == primaryMuscles ? _self.primaryMuscles : primaryMuscles // ignore: cast_nullable_to_non_nullable
as List<String>,secondaryMuscles: null == secondaryMuscles ? _self.secondaryMuscles : secondaryMuscles // ignore: cast_nullable_to_non_nullable
as List<String>,laterality: null == laterality ? _self.laterality : laterality // ignore: cast_nullable_to_non_nullable
as String,equipment: null == equipment ? _self.equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>,environment: null == environment ? _self.environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,setupInstructions: freezed == setupInstructions ? _self.setupInstructions : setupInstructions // ignore: cast_nullable_to_non_nullable
as String?,executionSteps: null == executionSteps ? _self.executionSteps : executionSteps // ignore: cast_nullable_to_non_nullable
as List<String>,coachingCues: null == coachingCues ? _self.coachingCues : coachingCues // ignore: cast_nullable_to_non_nullable
as List<String>,commonMistakes: null == commonMistakes ? _self.commonMistakes : commonMistakes // ignore: cast_nullable_to_non_nullable
as List<String>,regressions: null == regressions ? _self.regressions : regressions // ignore: cast_nullable_to_non_nullable
as List<String>,progressions: null == progressions ? _self.progressions : progressions // ignore: cast_nullable_to_non_nullable
as List<String>,substitutes: null == substitutes ? _self.substitutes : substitutes // ignore: cast_nullable_to_non_nullable
as List<String>,regressionIds: null == regressionIds ? _self.regressionIds : regressionIds // ignore: cast_nullable_to_non_nullable
as List<int>,progressionIds: null == progressionIds ? _self.progressionIds : progressionIds // ignore: cast_nullable_to_non_nullable
as List<int>,substituteIds: null == substituteIds ? _self.substituteIds : substituteIds // ignore: cast_nullable_to_non_nullable
as List<int>,metValue: null == metValue ? _self.metValue : metValue // ignore: cast_nullable_to_non_nullable
as double,bodyweightPercentage: null == bodyweightPercentage ? _self.bodyweightPercentage : bodyweightPercentage // ignore: cast_nullable_to_non_nullable
as double,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,trainingModalities: null == trainingModalities ? _self.trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,impactLevel: null == impactLevel ? _self.impactLevel : impactLevel // ignore: cast_nullable_to_non_nullable
as String,stressedJoints: null == stressedJoints ? _self.stressedJoints : stressedJoints // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancyOk: null == isPregnancyOk ? _self.isPregnancyOk : isPregnancyOk // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumOk: null == isPostpartumOk ? _self.isPostpartumOk : isPostpartumOk // ignore: cast_nullable_to_non_nullable
as bool,parqTriggers: null == parqTriggers ? _self.parqTriggers : parqTriggers // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self.clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [UserExercise].
extension UserExercisePatterns on UserExercise {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserExercise value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserExercise() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserExercise value)  $default,){
final _that = this;
switch (_that) {
case _UserExercise():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserExercise value)?  $default,){
final _that = this;
switch (_that) {
case _UserExercise() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'exercise_id')  int exerciseId, @JsonKey(name: 'exercise_name')  String exerciseName, @JsonKey(name: 'name_aliases', readValue: readStringList)  List<String> nameAliases, @JsonKey(name: 'exercise_type')  String exerciseType,  String mechanics, @JsonKey(name: 'movement_pattern')  String movementPattern, @JsonKey(name: 'primary_muscles', readValue: readStringList)  List<String> primaryMuscles, @JsonKey(name: 'secondary_muscles', readValue: readStringList)  List<String> secondaryMuscles,  String laterality, @JsonKey(name: 'equipment', readValue: readStringList)  List<String> equipment, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'setup_instructions')  String? setupInstructions, @JsonKey(name: 'execution_steps', readValue: readStringList)  List<String> executionSteps, @JsonKey(name: 'coaching_cues', readValue: readStringList)  List<String> coachingCues, @JsonKey(name: 'common_mistakes', readValue: readStringList)  List<String> commonMistakes, @JsonKey(name: 'regressions', readValue: readStringList)  List<String> regressions, @JsonKey(name: 'progressions', readValue: readStringList)  List<String> progressions, @JsonKey(name: 'substitutes', readValue: readStringList)  List<String> substitutes, @JsonKey(name: 'regression_ids', readValue: readIntList)  List<int> regressionIds, @JsonKey(name: 'progression_ids', readValue: readIntList)  List<int> progressionIds, @JsonKey(name: 'substitute_ids', readValue: readIntList)  List<int> substituteIds, @JsonKey(name: 'met_value')  double metValue, @JsonKey(name: 'bodyweight_percentage')  double bodyweightPercentage, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'impact_level')  String impactLevel, @JsonKey(name: 'stressed_joints', readValue: readStringList)  List<String> stressedJoints, @JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse)  bool isPregnancyOk, @JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse)  bool isPostpartumOk, @JsonKey(name: 'parq_triggers', readValue: readStringList)  List<String> parqTriggers, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserExercise() when $default != null:
return $default(_that.exerciseId,_that.exerciseName,_that.nameAliases,_that.exerciseType,_that.mechanics,_that.movementPattern,_that.primaryMuscles,_that.secondaryMuscles,_that.laterality,_that.equipment,_that.environment,_that.difficultyLevel,_that.setupInstructions,_that.executionSteps,_that.coachingCues,_that.commonMistakes,_that.regressions,_that.progressions,_that.substitutes,_that.regressionIds,_that.progressionIds,_that.substituteIds,_that.metValue,_that.bodyweightPercentage,_that.mediaType,_that.mediaUrl,_that.thumbnailUrl,_that.trainingModalities,_that.impactLevel,_that.stressedJoints,_that.isPregnancyOk,_that.isPostpartumOk,_that.parqTriggers,_that.clinicalContraindications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'exercise_id')  int exerciseId, @JsonKey(name: 'exercise_name')  String exerciseName, @JsonKey(name: 'name_aliases', readValue: readStringList)  List<String> nameAliases, @JsonKey(name: 'exercise_type')  String exerciseType,  String mechanics, @JsonKey(name: 'movement_pattern')  String movementPattern, @JsonKey(name: 'primary_muscles', readValue: readStringList)  List<String> primaryMuscles, @JsonKey(name: 'secondary_muscles', readValue: readStringList)  List<String> secondaryMuscles,  String laterality, @JsonKey(name: 'equipment', readValue: readStringList)  List<String> equipment, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'setup_instructions')  String? setupInstructions, @JsonKey(name: 'execution_steps', readValue: readStringList)  List<String> executionSteps, @JsonKey(name: 'coaching_cues', readValue: readStringList)  List<String> coachingCues, @JsonKey(name: 'common_mistakes', readValue: readStringList)  List<String> commonMistakes, @JsonKey(name: 'regressions', readValue: readStringList)  List<String> regressions, @JsonKey(name: 'progressions', readValue: readStringList)  List<String> progressions, @JsonKey(name: 'substitutes', readValue: readStringList)  List<String> substitutes, @JsonKey(name: 'regression_ids', readValue: readIntList)  List<int> regressionIds, @JsonKey(name: 'progression_ids', readValue: readIntList)  List<int> progressionIds, @JsonKey(name: 'substitute_ids', readValue: readIntList)  List<int> substituteIds, @JsonKey(name: 'met_value')  double metValue, @JsonKey(name: 'bodyweight_percentage')  double bodyweightPercentage, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'impact_level')  String impactLevel, @JsonKey(name: 'stressed_joints', readValue: readStringList)  List<String> stressedJoints, @JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse)  bool isPregnancyOk, @JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse)  bool isPostpartumOk, @JsonKey(name: 'parq_triggers', readValue: readStringList)  List<String> parqTriggers, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications)  $default,) {final _that = this;
switch (_that) {
case _UserExercise():
return $default(_that.exerciseId,_that.exerciseName,_that.nameAliases,_that.exerciseType,_that.mechanics,_that.movementPattern,_that.primaryMuscles,_that.secondaryMuscles,_that.laterality,_that.equipment,_that.environment,_that.difficultyLevel,_that.setupInstructions,_that.executionSteps,_that.coachingCues,_that.commonMistakes,_that.regressions,_that.progressions,_that.substitutes,_that.regressionIds,_that.progressionIds,_that.substituteIds,_that.metValue,_that.bodyweightPercentage,_that.mediaType,_that.mediaUrl,_that.thumbnailUrl,_that.trainingModalities,_that.impactLevel,_that.stressedJoints,_that.isPregnancyOk,_that.isPostpartumOk,_that.parqTriggers,_that.clinicalContraindications);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'exercise_id')  int exerciseId, @JsonKey(name: 'exercise_name')  String exerciseName, @JsonKey(name: 'name_aliases', readValue: readStringList)  List<String> nameAliases, @JsonKey(name: 'exercise_type')  String exerciseType,  String mechanics, @JsonKey(name: 'movement_pattern')  String movementPattern, @JsonKey(name: 'primary_muscles', readValue: readStringList)  List<String> primaryMuscles, @JsonKey(name: 'secondary_muscles', readValue: readStringList)  List<String> secondaryMuscles,  String laterality, @JsonKey(name: 'equipment', readValue: readStringList)  List<String> equipment, @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment, @JsonKey(name: 'difficulty_level')  String difficultyLevel, @JsonKey(name: 'setup_instructions')  String? setupInstructions, @JsonKey(name: 'execution_steps', readValue: readStringList)  List<String> executionSteps, @JsonKey(name: 'coaching_cues', readValue: readStringList)  List<String> coachingCues, @JsonKey(name: 'common_mistakes', readValue: readStringList)  List<String> commonMistakes, @JsonKey(name: 'regressions', readValue: readStringList)  List<String> regressions, @JsonKey(name: 'progressions', readValue: readStringList)  List<String> progressions, @JsonKey(name: 'substitutes', readValue: readStringList)  List<String> substitutes, @JsonKey(name: 'regression_ids', readValue: readIntList)  List<int> regressionIds, @JsonKey(name: 'progression_ids', readValue: readIntList)  List<int> progressionIds, @JsonKey(name: 'substitute_ids', readValue: readIntList)  List<int> substituteIds, @JsonKey(name: 'met_value')  double metValue, @JsonKey(name: 'bodyweight_percentage')  double bodyweightPercentage, @JsonKey(name: 'media_type')  String? mediaType, @JsonKey(name: 'media_url')  String? mediaUrl, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities, @JsonKey(name: 'impact_level')  String impactLevel, @JsonKey(name: 'stressed_joints', readValue: readStringList)  List<String> stressedJoints, @JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse)  bool isPregnancyOk, @JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse)  bool isPostpartumOk, @JsonKey(name: 'parq_triggers', readValue: readStringList)  List<String> parqTriggers, @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications)?  $default,) {final _that = this;
switch (_that) {
case _UserExercise() when $default != null:
return $default(_that.exerciseId,_that.exerciseName,_that.nameAliases,_that.exerciseType,_that.mechanics,_that.movementPattern,_that.primaryMuscles,_that.secondaryMuscles,_that.laterality,_that.equipment,_that.environment,_that.difficultyLevel,_that.setupInstructions,_that.executionSteps,_that.coachingCues,_that.commonMistakes,_that.regressions,_that.progressions,_that.substitutes,_that.regressionIds,_that.progressionIds,_that.substituteIds,_that.metValue,_that.bodyweightPercentage,_that.mediaType,_that.mediaUrl,_that.thumbnailUrl,_that.trainingModalities,_that.impactLevel,_that.stressedJoints,_that.isPregnancyOk,_that.isPostpartumOk,_that.parqTriggers,_that.clinicalContraindications);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserExercise implements UserExercise {
  const _UserExercise({@JsonKey(name: 'exercise_id') required this.exerciseId, @JsonKey(name: 'exercise_name') required this.exerciseName, @JsonKey(name: 'name_aliases', readValue: readStringList)  List<String> nameAliases = const [], @JsonKey(name: 'exercise_type') required this.exerciseType, required this.mechanics, @JsonKey(name: 'movement_pattern') required this.movementPattern, @JsonKey(name: 'primary_muscles', readValue: readStringList)  List<String> primaryMuscles = const [], @JsonKey(name: 'secondary_muscles', readValue: readStringList)  List<String> secondaryMuscles = const [], required this.laterality, @JsonKey(name: 'equipment', readValue: readStringList)  List<String> equipment = const [], @JsonKey(name: 'environment', readValue: readStringList)  List<String> environment = const [], @JsonKey(name: 'difficulty_level') required this.difficultyLevel, @JsonKey(name: 'setup_instructions') this.setupInstructions, @JsonKey(name: 'execution_steps', readValue: readStringList)  List<String> executionSteps = const [], @JsonKey(name: 'coaching_cues', readValue: readStringList)  List<String> coachingCues = const [], @JsonKey(name: 'common_mistakes', readValue: readStringList)  List<String> commonMistakes = const [], @JsonKey(name: 'regressions', readValue: readStringList)  List<String> regressions = const [], @JsonKey(name: 'progressions', readValue: readStringList)  List<String> progressions = const [], @JsonKey(name: 'substitutes', readValue: readStringList)  List<String> substitutes = const [], @JsonKey(name: 'regression_ids', readValue: readIntList)  List<int> regressionIds = const [], @JsonKey(name: 'progression_ids', readValue: readIntList)  List<int> progressionIds = const [], @JsonKey(name: 'substitute_ids', readValue: readIntList)  List<int> substituteIds = const [], @JsonKey(name: 'met_value') this.metValue = 1.0, @JsonKey(name: 'bodyweight_percentage') this.bodyweightPercentage = 0.0, @JsonKey(name: 'media_type') this.mediaType, @JsonKey(name: 'media_url') this.mediaUrl, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'training_modalities', readValue: readStringList)  List<String> trainingModalities = const [], @JsonKey(name: 'impact_level') this.impactLevel = 'none', @JsonKey(name: 'stressed_joints', readValue: readStringList)  List<String> stressedJoints = const [], @JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse) this.isPregnancyOk = false, @JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse) this.isPostpartumOk = false, @JsonKey(name: 'parq_triggers', readValue: readStringList)  List<String> parqTriggers = const [], @JsonKey(name: 'clinical_contraindications', readValue: readStringList)  List<String> clinicalContraindications = const []}): _nameAliases = nameAliases,_primaryMuscles = primaryMuscles,_secondaryMuscles = secondaryMuscles,_equipment = equipment,_environment = environment,_executionSteps = executionSteps,_coachingCues = coachingCues,_commonMistakes = commonMistakes,_regressions = regressions,_progressions = progressions,_substitutes = substitutes,_regressionIds = regressionIds,_progressionIds = progressionIds,_substituteIds = substituteIds,_trainingModalities = trainingModalities,_stressedJoints = stressedJoints,_parqTriggers = parqTriggers,_clinicalContraindications = clinicalContraindications;
  factory _UserExercise.fromJson(Map<String, dynamic> json) => _$UserExerciseFromJson(json);

@override@JsonKey(name: 'exercise_id') final  int exerciseId;
@override@JsonKey(name: 'exercise_name') final  String exerciseName;
 final  List<String> _nameAliases;
@override@JsonKey(name: 'name_aliases', readValue: readStringList) List<String> get nameAliases {
  if (_nameAliases is EqualUnmodifiableListView) return _nameAliases;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_nameAliases);
}

@override@JsonKey(name: 'exercise_type') final  String exerciseType;
@override final  String mechanics;
@override@JsonKey(name: 'movement_pattern') final  String movementPattern;
 final  List<String> _primaryMuscles;
@override@JsonKey(name: 'primary_muscles', readValue: readStringList) List<String> get primaryMuscles {
  if (_primaryMuscles is EqualUnmodifiableListView) return _primaryMuscles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_primaryMuscles);
}

 final  List<String> _secondaryMuscles;
@override@JsonKey(name: 'secondary_muscles', readValue: readStringList) List<String> get secondaryMuscles {
  if (_secondaryMuscles is EqualUnmodifiableListView) return _secondaryMuscles;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_secondaryMuscles);
}

@override final  String laterality;
 final  List<String> _equipment;
@override@JsonKey(name: 'equipment', readValue: readStringList) List<String> get equipment {
  if (_equipment is EqualUnmodifiableListView) return _equipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_equipment);
}

 final  List<String> _environment;
@override@JsonKey(name: 'environment', readValue: readStringList) List<String> get environment {
  if (_environment is EqualUnmodifiableListView) return _environment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_environment);
}

@override@JsonKey(name: 'difficulty_level') final  String difficultyLevel;
@override@JsonKey(name: 'setup_instructions') final  String? setupInstructions;
 final  List<String> _executionSteps;
@override@JsonKey(name: 'execution_steps', readValue: readStringList) List<String> get executionSteps {
  if (_executionSteps is EqualUnmodifiableListView) return _executionSteps;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_executionSteps);
}

 final  List<String> _coachingCues;
@override@JsonKey(name: 'coaching_cues', readValue: readStringList) List<String> get coachingCues {
  if (_coachingCues is EqualUnmodifiableListView) return _coachingCues;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coachingCues);
}

 final  List<String> _commonMistakes;
@override@JsonKey(name: 'common_mistakes', readValue: readStringList) List<String> get commonMistakes {
  if (_commonMistakes is EqualUnmodifiableListView) return _commonMistakes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_commonMistakes);
}

 final  List<String> _regressions;
@override@JsonKey(name: 'regressions', readValue: readStringList) List<String> get regressions {
  if (_regressions is EqualUnmodifiableListView) return _regressions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_regressions);
}

 final  List<String> _progressions;
@override@JsonKey(name: 'progressions', readValue: readStringList) List<String> get progressions {
  if (_progressions is EqualUnmodifiableListView) return _progressions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_progressions);
}

 final  List<String> _substitutes;
@override@JsonKey(name: 'substitutes', readValue: readStringList) List<String> get substitutes {
  if (_substitutes is EqualUnmodifiableListView) return _substitutes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_substitutes);
}

 final  List<int> _regressionIds;
@override@JsonKey(name: 'regression_ids', readValue: readIntList) List<int> get regressionIds {
  if (_regressionIds is EqualUnmodifiableListView) return _regressionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_regressionIds);
}

 final  List<int> _progressionIds;
@override@JsonKey(name: 'progression_ids', readValue: readIntList) List<int> get progressionIds {
  if (_progressionIds is EqualUnmodifiableListView) return _progressionIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_progressionIds);
}

 final  List<int> _substituteIds;
@override@JsonKey(name: 'substitute_ids', readValue: readIntList) List<int> get substituteIds {
  if (_substituteIds is EqualUnmodifiableListView) return _substituteIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_substituteIds);
}

@override@JsonKey(name: 'met_value') final  double metValue;
@override@JsonKey(name: 'bodyweight_percentage') final  double bodyweightPercentage;
@override@JsonKey(name: 'media_type') final  String? mediaType;
@override@JsonKey(name: 'media_url') final  String? mediaUrl;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
 final  List<String> _trainingModalities;
@override@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> get trainingModalities {
  if (_trainingModalities is EqualUnmodifiableListView) return _trainingModalities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trainingModalities);
}

@override@JsonKey(name: 'impact_level') final  String impactLevel;
 final  List<String> _stressedJoints;
@override@JsonKey(name: 'stressed_joints', readValue: readStringList) List<String> get stressedJoints {
  if (_stressedJoints is EqualUnmodifiableListView) return _stressedJoints;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_stressedJoints);
}

@override@JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse) final  bool isPregnancyOk;
@override@JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse) final  bool isPostpartumOk;
 final  List<String> _parqTriggers;
@override@JsonKey(name: 'parq_triggers', readValue: readStringList) List<String> get parqTriggers {
  if (_parqTriggers is EqualUnmodifiableListView) return _parqTriggers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parqTriggers);
}

 final  List<String> _clinicalContraindications;
@override@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> get clinicalContraindications {
  if (_clinicalContraindications is EqualUnmodifiableListView) return _clinicalContraindications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_clinicalContraindications);
}


/// Create a copy of UserExercise
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserExerciseCopyWith<_UserExercise> get copyWith => __$UserExerciseCopyWithImpl<_UserExercise>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserExerciseToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserExercise&&(identical(other.exerciseId, exerciseId) || other.exerciseId == exerciseId)&&(identical(other.exerciseName, exerciseName) || other.exerciseName == exerciseName)&&const DeepCollectionEquality().equals(other.nameAliases, _nameAliases)&&(identical(other.exerciseType, exerciseType) || other.exerciseType == exerciseType)&&(identical(other.mechanics, mechanics) || other.mechanics == mechanics)&&(identical(other.movementPattern, movementPattern) || other.movementPattern == movementPattern)&&const DeepCollectionEquality().equals(other.primaryMuscles, _primaryMuscles)&&const DeepCollectionEquality().equals(other.secondaryMuscles, _secondaryMuscles)&&(identical(other.laterality, laterality) || other.laterality == laterality)&&const DeepCollectionEquality().equals(other.equipment, _equipment)&&const DeepCollectionEquality().equals(other.environment, _environment)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&(identical(other.setupInstructions, setupInstructions) || other.setupInstructions == setupInstructions)&&const DeepCollectionEquality().equals(other.executionSteps, _executionSteps)&&const DeepCollectionEquality().equals(other.coachingCues, _coachingCues)&&const DeepCollectionEquality().equals(other.commonMistakes, _commonMistakes)&&const DeepCollectionEquality().equals(other.regressions, _regressions)&&const DeepCollectionEquality().equals(other.progressions, _progressions)&&const DeepCollectionEquality().equals(other.substitutes, _substitutes)&&const DeepCollectionEquality().equals(other.regressionIds, _regressionIds)&&const DeepCollectionEquality().equals(other.progressionIds, _progressionIds)&&const DeepCollectionEquality().equals(other.substituteIds, _substituteIds)&&(identical(other.metValue, metValue) || other.metValue == metValue)&&(identical(other.bodyweightPercentage, bodyweightPercentage) || other.bodyweightPercentage == bodyweightPercentage)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.mediaUrl, mediaUrl) || other.mediaUrl == mediaUrl)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&const DeepCollectionEquality().equals(other.trainingModalities, _trainingModalities)&&(identical(other.impactLevel, impactLevel) || other.impactLevel == impactLevel)&&const DeepCollectionEquality().equals(other.stressedJoints, _stressedJoints)&&(identical(other.isPregnancyOk, isPregnancyOk) || other.isPregnancyOk == isPregnancyOk)&&(identical(other.isPostpartumOk, isPostpartumOk) || other.isPostpartumOk == isPostpartumOk)&&const DeepCollectionEquality().equals(other.parqTriggers, _parqTriggers)&&const DeepCollectionEquality().equals(other.clinicalContraindications, _clinicalContraindications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,exerciseId,exerciseName,const DeepCollectionEquality().hash(_nameAliases),exerciseType,mechanics,movementPattern,const DeepCollectionEquality().hash(_primaryMuscles),const DeepCollectionEquality().hash(_secondaryMuscles),laterality,const DeepCollectionEquality().hash(_equipment),const DeepCollectionEquality().hash(_environment),difficultyLevel,setupInstructions,const DeepCollectionEquality().hash(_executionSteps),const DeepCollectionEquality().hash(_coachingCues),const DeepCollectionEquality().hash(_commonMistakes),const DeepCollectionEquality().hash(_regressions),const DeepCollectionEquality().hash(_progressions),const DeepCollectionEquality().hash(_substitutes),const DeepCollectionEquality().hash(_regressionIds),const DeepCollectionEquality().hash(_progressionIds),const DeepCollectionEquality().hash(_substituteIds),metValue,bodyweightPercentage,mediaType,mediaUrl,thumbnailUrl,const DeepCollectionEquality().hash(_trainingModalities),impactLevel,const DeepCollectionEquality().hash(_stressedJoints),isPregnancyOk,isPostpartumOk,const DeepCollectionEquality().hash(_parqTriggers),const DeepCollectionEquality().hash(_clinicalContraindications)]);
}

@override
String toString() {
    return 'UserExercise(exerciseId: $exerciseId, exerciseName: $exerciseName, nameAliases: $nameAliases, exerciseType: $exerciseType, mechanics: $mechanics, movementPattern: $movementPattern, primaryMuscles: $primaryMuscles, secondaryMuscles: $secondaryMuscles, laterality: $laterality, equipment: $equipment, environment: $environment, difficultyLevel: $difficultyLevel, setupInstructions: $setupInstructions, executionSteps: $executionSteps, coachingCues: $coachingCues, commonMistakes: $commonMistakes, regressions: $regressions, progressions: $progressions, substitutes: $substitutes, regressionIds: $regressionIds, progressionIds: $progressionIds, substituteIds: $substituteIds, metValue: $metValue, bodyweightPercentage: $bodyweightPercentage, mediaType: $mediaType, mediaUrl: $mediaUrl, thumbnailUrl: $thumbnailUrl, trainingModalities: $trainingModalities, impactLevel: $impactLevel, stressedJoints: $stressedJoints, isPregnancyOk: $isPregnancyOk, isPostpartumOk: $isPostpartumOk, parqTriggers: $parqTriggers, clinicalContraindications: $clinicalContraindications)';
}


}

/// @nodoc
abstract mixin class _$UserExerciseCopyWith<$Res> implements $UserExerciseCopyWith<$Res> {
  factory _$UserExerciseCopyWith(_UserExercise value, $Res Function(_UserExercise) _then) = __$UserExerciseCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'exercise_id') int exerciseId,@JsonKey(name: 'exercise_name') String exerciseName,@JsonKey(name: 'name_aliases', readValue: readStringList) List<String> nameAliases,@JsonKey(name: 'exercise_type') String exerciseType, String mechanics,@JsonKey(name: 'movement_pattern') String movementPattern,@JsonKey(name: 'primary_muscles', readValue: readStringList) List<String> primaryMuscles,@JsonKey(name: 'secondary_muscles', readValue: readStringList) List<String> secondaryMuscles, String laterality,@JsonKey(name: 'equipment', readValue: readStringList) List<String> equipment,@JsonKey(name: 'environment', readValue: readStringList) List<String> environment,@JsonKey(name: 'difficulty_level') String difficultyLevel,@JsonKey(name: 'setup_instructions') String? setupInstructions,@JsonKey(name: 'execution_steps', readValue: readStringList) List<String> executionSteps,@JsonKey(name: 'coaching_cues', readValue: readStringList) List<String> coachingCues,@JsonKey(name: 'common_mistakes', readValue: readStringList) List<String> commonMistakes,@JsonKey(name: 'regressions', readValue: readStringList) List<String> regressions,@JsonKey(name: 'progressions', readValue: readStringList) List<String> progressions,@JsonKey(name: 'substitutes', readValue: readStringList) List<String> substitutes,@JsonKey(name: 'regression_ids', readValue: readIntList) List<int> regressionIds,@JsonKey(name: 'progression_ids', readValue: readIntList) List<int> progressionIds,@JsonKey(name: 'substitute_ids', readValue: readIntList) List<int> substituteIds,@JsonKey(name: 'met_value') double metValue,@JsonKey(name: 'bodyweight_percentage') double bodyweightPercentage,@JsonKey(name: 'media_type') String? mediaType,@JsonKey(name: 'media_url') String? mediaUrl,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'training_modalities', readValue: readStringList) List<String> trainingModalities,@JsonKey(name: 'impact_level') String impactLevel,@JsonKey(name: 'stressed_joints', readValue: readStringList) List<String> stressedJoints,@JsonKey(name: 'is_pregnancy_ok', readValue: readBoolDefaultFalse) bool isPregnancyOk,@JsonKey(name: 'is_postpartum_ok', readValue: readBoolDefaultFalse) bool isPostpartumOk,@JsonKey(name: 'parq_triggers', readValue: readStringList) List<String> parqTriggers,@JsonKey(name: 'clinical_contraindications', readValue: readStringList) List<String> clinicalContraindications
});




}
/// @nodoc
class __$UserExerciseCopyWithImpl<$Res>
    implements _$UserExerciseCopyWith<$Res> {
  __$UserExerciseCopyWithImpl(this._self, this._then);

  final _UserExercise _self;
  final $Res Function(_UserExercise) _then;

/// Create a copy of UserExercise
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? exerciseId = null,Object? exerciseName = null,Object? nameAliases = null,Object? exerciseType = null,Object? mechanics = null,Object? movementPattern = null,Object? primaryMuscles = null,Object? secondaryMuscles = null,Object? laterality = null,Object? equipment = null,Object? environment = null,Object? difficultyLevel = null,Object? setupInstructions = freezed,Object? executionSteps = null,Object? coachingCues = null,Object? commonMistakes = null,Object? regressions = null,Object? progressions = null,Object? substitutes = null,Object? regressionIds = null,Object? progressionIds = null,Object? substituteIds = null,Object? metValue = null,Object? bodyweightPercentage = null,Object? mediaType = freezed,Object? mediaUrl = freezed,Object? thumbnailUrl = freezed,Object? trainingModalities = null,Object? impactLevel = null,Object? stressedJoints = null,Object? isPregnancyOk = null,Object? isPostpartumOk = null,Object? parqTriggers = null,Object? clinicalContraindications = null,}) {
  return _then(_UserExercise(
exerciseId: null == exerciseId ? _self.exerciseId : exerciseId // ignore: cast_nullable_to_non_nullable
as int,exerciseName: null == exerciseName ? _self.exerciseName : exerciseName // ignore: cast_nullable_to_non_nullable
as String,nameAliases: null == nameAliases ? _self._nameAliases : nameAliases // ignore: cast_nullable_to_non_nullable
as List<String>,exerciseType: null == exerciseType ? _self.exerciseType : exerciseType // ignore: cast_nullable_to_non_nullable
as String,mechanics: null == mechanics ? _self.mechanics : mechanics // ignore: cast_nullable_to_non_nullable
as String,movementPattern: null == movementPattern ? _self.movementPattern : movementPattern // ignore: cast_nullable_to_non_nullable
as String,primaryMuscles: null == primaryMuscles ? _self._primaryMuscles : primaryMuscles // ignore: cast_nullable_to_non_nullable
as List<String>,secondaryMuscles: null == secondaryMuscles ? _self._secondaryMuscles : secondaryMuscles // ignore: cast_nullable_to_non_nullable
as List<String>,laterality: null == laterality ? _self.laterality : laterality // ignore: cast_nullable_to_non_nullable
as String,equipment: null == equipment ? _self._equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>,environment: null == environment ? _self._environment : environment // ignore: cast_nullable_to_non_nullable
as List<String>,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as String,setupInstructions: freezed == setupInstructions ? _self.setupInstructions : setupInstructions // ignore: cast_nullable_to_non_nullable
as String?,executionSteps: null == executionSteps ? _self._executionSteps : executionSteps // ignore: cast_nullable_to_non_nullable
as List<String>,coachingCues: null == coachingCues ? _self._coachingCues : coachingCues // ignore: cast_nullable_to_non_nullable
as List<String>,commonMistakes: null == commonMistakes ? _self._commonMistakes : commonMistakes // ignore: cast_nullable_to_non_nullable
as List<String>,regressions: null == regressions ? _self._regressions : regressions // ignore: cast_nullable_to_non_nullable
as List<String>,progressions: null == progressions ? _self._progressions : progressions // ignore: cast_nullable_to_non_nullable
as List<String>,substitutes: null == substitutes ? _self._substitutes : substitutes // ignore: cast_nullable_to_non_nullable
as List<String>,regressionIds: null == regressionIds ? _self._regressionIds : regressionIds // ignore: cast_nullable_to_non_nullable
as List<int>,progressionIds: null == progressionIds ? _self._progressionIds : progressionIds // ignore: cast_nullable_to_non_nullable
as List<int>,substituteIds: null == substituteIds ? _self._substituteIds : substituteIds // ignore: cast_nullable_to_non_nullable
as List<int>,metValue: null == metValue ? _self.metValue : metValue // ignore: cast_nullable_to_non_nullable
as double,bodyweightPercentage: null == bodyweightPercentage ? _self.bodyweightPercentage : bodyweightPercentage // ignore: cast_nullable_to_non_nullable
as double,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,mediaUrl: freezed == mediaUrl ? _self.mediaUrl : mediaUrl // ignore: cast_nullable_to_non_nullable
as String?,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,trainingModalities: null == trainingModalities ? _self._trainingModalities : trainingModalities // ignore: cast_nullable_to_non_nullable
as List<String>,impactLevel: null == impactLevel ? _self.impactLevel : impactLevel // ignore: cast_nullable_to_non_nullable
as String,stressedJoints: null == stressedJoints ? _self._stressedJoints : stressedJoints // ignore: cast_nullable_to_non_nullable
as List<String>,isPregnancyOk: null == isPregnancyOk ? _self.isPregnancyOk : isPregnancyOk // ignore: cast_nullable_to_non_nullable
as bool,isPostpartumOk: null == isPostpartumOk ? _self.isPostpartumOk : isPostpartumOk // ignore: cast_nullable_to_non_nullable
as bool,parqTriggers: null == parqTriggers ? _self._parqTriggers : parqTriggers // ignore: cast_nullable_to_non_nullable
as List<String>,clinicalContraindications: null == clinicalContraindications ? _self._clinicalContraindications : clinicalContraindications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
