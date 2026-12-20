// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'discovery_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DiscoveryProfile {

/// User goals (List A.1). Empty = no filter.
@JsonKey(name: 'goals', readValue: readStringList) List<String> get goals;/// Preferred training modalities (List A.29). Empty = no filter.
@JsonKey(name: 'modalities', readValue: readStringList) List<String> get modalities;/// Accepted difficulty / experience levels. Empty = no filter.
@JsonKey(name: 'levels', readValue: readStringList) List<String> get levels;/// Venues where the user can train (List A.9). Empty = no filter.
@JsonKey(name: 'environments', readValue: readStringList) List<String> get environments;/// Equipment the user owns (List A.8 slugs).
/// `null` = no filter; `[]` = bodyweight only.
@JsonKey(name: 'equipment', readValue: readNullableStringList) List<String>? get equipment;/// User sex filter: `'female'`, `'male'`, or `null` (any).
@JsonKey(name: 'sex') String? get sex;/// User age in years, or `null` (no filter).
@JsonKey(name: 'age') int? get age;/// PAR-Q items answered YES (List A.30 slugs).
@JsonKey(name: 'parq_yes', readValue: readStringList) List<String> get parqYes;/// Declared clinical conditions (List A.31 slugs).
@JsonKey(name: 'conditions', readValue: readStringList) List<String> get conditions;/// Body-map regions with pain or injury (List A.32 slugs).
@JsonKey(name: 'injuries', readValue: readStringList) List<String> get injuries;/// Requires `is_pregnancy_safe == true`.
@JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse) bool get pregnant;/// Requires `is_postpartum_safe == true`.
@JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse) bool get postpartum;/// Requires `is_low_impact == true`.
@JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse) bool get lowImpactOnly;
/// Create a copy of DiscoveryProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DiscoveryProfileCopyWith<DiscoveryProfile> get copyWith => _$DiscoveryProfileCopyWithImpl<DiscoveryProfile>(this as DiscoveryProfile, _$identity);

  /// Serializes this DiscoveryProfile to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DiscoveryProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DiscoveryProfile&&const DeepCollectionEquality().equals(other.goals, _this.goals)&&const DeepCollectionEquality().equals(other.modalities, _this.modalities)&&const DeepCollectionEquality().equals(other.levels, _this.levels)&&const DeepCollectionEquality().equals(other.environments, _this.environments)&&const DeepCollectionEquality().equals(other.equipment, _this.equipment)&&(identical(other.sex, _this.sex) || other.sex == _this.sex)&&(identical(other.age, _this.age) || other.age == _this.age)&&const DeepCollectionEquality().equals(other.parqYes, _this.parqYes)&&const DeepCollectionEquality().equals(other.conditions, _this.conditions)&&const DeepCollectionEquality().equals(other.injuries, _this.injuries)&&(identical(other.pregnant, _this.pregnant) || other.pregnant == _this.pregnant)&&(identical(other.postpartum, _this.postpartum) || other.postpartum == _this.postpartum)&&(identical(other.lowImpactOnly, _this.lowImpactOnly) || other.lowImpactOnly == _this.lowImpactOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DiscoveryProfile;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.goals),const DeepCollectionEquality().hash(_this.modalities),const DeepCollectionEquality().hash(_this.levels),const DeepCollectionEquality().hash(_this.environments),const DeepCollectionEquality().hash(_this.equipment),_this.sex,_this.age,const DeepCollectionEquality().hash(_this.parqYes),const DeepCollectionEquality().hash(_this.conditions),const DeepCollectionEquality().hash(_this.injuries),_this.pregnant,_this.postpartum,_this.lowImpactOnly);
}

@override
String toString() {
  final _this = this as DiscoveryProfile;
  return 'DiscoveryProfile(goals: ${_this.goals}, modalities: ${_this.modalities}, levels: ${_this.levels}, environments: ${_this.environments}, equipment: ${_this.equipment}, sex: ${_this.sex}, age: ${_this.age}, parqYes: ${_this.parqYes}, conditions: ${_this.conditions}, injuries: ${_this.injuries}, pregnant: ${_this.pregnant}, postpartum: ${_this.postpartum}, lowImpactOnly: ${_this.lowImpactOnly})';
}


}

/// @nodoc
abstract mixin class $DiscoveryProfileCopyWith<$Res>  {
  factory $DiscoveryProfileCopyWith(DiscoveryProfile value, $Res Function(DiscoveryProfile) _then) = _$DiscoveryProfileCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'goals', readValue: readStringList) List<String> goals,@JsonKey(name: 'modalities', readValue: readStringList) List<String> modalities,@JsonKey(name: 'levels', readValue: readStringList) List<String> levels,@JsonKey(name: 'environments', readValue: readStringList) List<String> environments,@JsonKey(name: 'equipment', readValue: readNullableStringList) List<String>? equipment,@JsonKey(name: 'sex') String? sex,@JsonKey(name: 'age') int? age,@JsonKey(name: 'parq_yes', readValue: readStringList) List<String> parqYes,@JsonKey(name: 'conditions', readValue: readStringList) List<String> conditions,@JsonKey(name: 'injuries', readValue: readStringList) List<String> injuries,@JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse) bool pregnant,@JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse) bool postpartum,@JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse) bool lowImpactOnly
});




}
/// @nodoc
class _$DiscoveryProfileCopyWithImpl<$Res>
    implements $DiscoveryProfileCopyWith<$Res> {
  _$DiscoveryProfileCopyWithImpl(this._self, this._then);

  final DiscoveryProfile _self;
  final $Res Function(DiscoveryProfile) _then;

/// Create a copy of DiscoveryProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? goals = null,Object? modalities = null,Object? levels = null,Object? environments = null,Object? equipment = freezed,Object? sex = freezed,Object? age = freezed,Object? parqYes = null,Object? conditions = null,Object? injuries = null,Object? pregnant = null,Object? postpartum = null,Object? lowImpactOnly = null,}) {
  return _then(DiscoveryProfile(
goals: null == goals ? _self.goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,modalities: null == modalities ? _self.modalities : modalities // ignore: cast_nullable_to_non_nullable
as List<String>,levels: null == levels ? _self.levels : levels // ignore: cast_nullable_to_non_nullable
as List<String>,environments: null == environments ? _self.environments : environments // ignore: cast_nullable_to_non_nullable
as List<String>,equipment: freezed == equipment ? _self.equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>?,sex: freezed == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,parqYes: null == parqYes ? _self.parqYes : parqYes // ignore: cast_nullable_to_non_nullable
as List<String>,conditions: null == conditions ? _self.conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<String>,injuries: null == injuries ? _self.injuries : injuries // ignore: cast_nullable_to_non_nullable
as List<String>,pregnant: null == pregnant ? _self.pregnant : pregnant // ignore: cast_nullable_to_non_nullable
as bool,postpartum: null == postpartum ? _self.postpartum : postpartum // ignore: cast_nullable_to_non_nullable
as bool,lowImpactOnly: null == lowImpactOnly ? _self.lowImpactOnly : lowImpactOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DiscoveryProfile].
extension DiscoveryProfilePatterns on DiscoveryProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DiscoveryProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DiscoveryProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DiscoveryProfile value)  $default,){
final _that = this;
switch (_that) {
case _DiscoveryProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DiscoveryProfile value)?  $default,){
final _that = this;
switch (_that) {
case _DiscoveryProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'modalities', readValue: readStringList)  List<String> modalities, @JsonKey(name: 'levels', readValue: readStringList)  List<String> levels, @JsonKey(name: 'environments', readValue: readStringList)  List<String> environments, @JsonKey(name: 'equipment', readValue: readNullableStringList)  List<String>? equipment, @JsonKey(name: 'sex')  String? sex, @JsonKey(name: 'age')  int? age, @JsonKey(name: 'parq_yes', readValue: readStringList)  List<String> parqYes, @JsonKey(name: 'conditions', readValue: readStringList)  List<String> conditions, @JsonKey(name: 'injuries', readValue: readStringList)  List<String> injuries, @JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse)  bool pregnant, @JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse)  bool postpartum, @JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse)  bool lowImpactOnly)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DiscoveryProfile() when $default != null:
return $default(_that.goals,_that.modalities,_that.levels,_that.environments,_that.equipment,_that.sex,_that.age,_that.parqYes,_that.conditions,_that.injuries,_that.pregnant,_that.postpartum,_that.lowImpactOnly);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'modalities', readValue: readStringList)  List<String> modalities, @JsonKey(name: 'levels', readValue: readStringList)  List<String> levels, @JsonKey(name: 'environments', readValue: readStringList)  List<String> environments, @JsonKey(name: 'equipment', readValue: readNullableStringList)  List<String>? equipment, @JsonKey(name: 'sex')  String? sex, @JsonKey(name: 'age')  int? age, @JsonKey(name: 'parq_yes', readValue: readStringList)  List<String> parqYes, @JsonKey(name: 'conditions', readValue: readStringList)  List<String> conditions, @JsonKey(name: 'injuries', readValue: readStringList)  List<String> injuries, @JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse)  bool pregnant, @JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse)  bool postpartum, @JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse)  bool lowImpactOnly)  $default,) {final _that = this;
switch (_that) {
case _DiscoveryProfile():
return $default(_that.goals,_that.modalities,_that.levels,_that.environments,_that.equipment,_that.sex,_that.age,_that.parqYes,_that.conditions,_that.injuries,_that.pregnant,_that.postpartum,_that.lowImpactOnly);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'goals', readValue: readStringList)  List<String> goals, @JsonKey(name: 'modalities', readValue: readStringList)  List<String> modalities, @JsonKey(name: 'levels', readValue: readStringList)  List<String> levels, @JsonKey(name: 'environments', readValue: readStringList)  List<String> environments, @JsonKey(name: 'equipment', readValue: readNullableStringList)  List<String>? equipment, @JsonKey(name: 'sex')  String? sex, @JsonKey(name: 'age')  int? age, @JsonKey(name: 'parq_yes', readValue: readStringList)  List<String> parqYes, @JsonKey(name: 'conditions', readValue: readStringList)  List<String> conditions, @JsonKey(name: 'injuries', readValue: readStringList)  List<String> injuries, @JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse)  bool pregnant, @JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse)  bool postpartum, @JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse)  bool lowImpactOnly)?  $default,) {final _that = this;
switch (_that) {
case _DiscoveryProfile() when $default != null:
return $default(_that.goals,_that.modalities,_that.levels,_that.environments,_that.equipment,_that.sex,_that.age,_that.parqYes,_that.conditions,_that.injuries,_that.pregnant,_that.postpartum,_that.lowImpactOnly);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DiscoveryProfile extends DiscoveryProfile {
  const _DiscoveryProfile({@JsonKey(name: 'goals', readValue: readStringList)  List<String> goals = const [], @JsonKey(name: 'modalities', readValue: readStringList)  List<String> modalities = const [], @JsonKey(name: 'levels', readValue: readStringList)  List<String> levels = const [], @JsonKey(name: 'environments', readValue: readStringList)  List<String> environments = const [], @JsonKey(name: 'equipment', readValue: readNullableStringList)  List<String>? equipment, @JsonKey(name: 'sex') this.sex, @JsonKey(name: 'age') this.age, @JsonKey(name: 'parq_yes', readValue: readStringList)  List<String> parqYes = const [], @JsonKey(name: 'conditions', readValue: readStringList)  List<String> conditions = const [], @JsonKey(name: 'injuries', readValue: readStringList)  List<String> injuries = const [], @JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse) this.pregnant = false, @JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse) this.postpartum = false, @JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse) this.lowImpactOnly = false}): _goals = goals,_modalities = modalities,_levels = levels,_environments = environments,_equipment = equipment,_parqYes = parqYes,_conditions = conditions,_injuries = injuries,super._();
  factory _DiscoveryProfile.fromJson(Map<String, dynamic> json) => _$DiscoveryProfileFromJson(json);

/// User goals (List A.1). Empty = no filter.
 final  List<String> _goals;
/// User goals (List A.1). Empty = no filter.
@override@JsonKey(name: 'goals', readValue: readStringList) List<String> get goals {
  if (_goals is EqualUnmodifiableListView) return _goals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_goals);
}

/// Preferred training modalities (List A.29). Empty = no filter.
 final  List<String> _modalities;
/// Preferred training modalities (List A.29). Empty = no filter.
@override@JsonKey(name: 'modalities', readValue: readStringList) List<String> get modalities {
  if (_modalities is EqualUnmodifiableListView) return _modalities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modalities);
}

/// Accepted difficulty / experience levels. Empty = no filter.
 final  List<String> _levels;
/// Accepted difficulty / experience levels. Empty = no filter.
@override@JsonKey(name: 'levels', readValue: readStringList) List<String> get levels {
  if (_levels is EqualUnmodifiableListView) return _levels;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_levels);
}

/// Venues where the user can train (List A.9). Empty = no filter.
 final  List<String> _environments;
/// Venues where the user can train (List A.9). Empty = no filter.
@override@JsonKey(name: 'environments', readValue: readStringList) List<String> get environments {
  if (_environments is EqualUnmodifiableListView) return _environments;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_environments);
}

/// Equipment the user owns (List A.8 slugs).
/// `null` = no filter; `[]` = bodyweight only.
 final  List<String>? _equipment;
/// Equipment the user owns (List A.8 slugs).
/// `null` = no filter; `[]` = bodyweight only.
@override@JsonKey(name: 'equipment', readValue: readNullableStringList) List<String>? get equipment {
  final value = _equipment;
  if (value == null) return null;
  if (_equipment is EqualUnmodifiableListView) return _equipment;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// User sex filter: `'female'`, `'male'`, or `null` (any).
@override@JsonKey(name: 'sex') final  String? sex;
/// User age in years, or `null` (no filter).
@override@JsonKey(name: 'age') final  int? age;
/// PAR-Q items answered YES (List A.30 slugs).
 final  List<String> _parqYes;
/// PAR-Q items answered YES (List A.30 slugs).
@override@JsonKey(name: 'parq_yes', readValue: readStringList) List<String> get parqYes {
  if (_parqYes is EqualUnmodifiableListView) return _parqYes;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_parqYes);
}

/// Declared clinical conditions (List A.31 slugs).
 final  List<String> _conditions;
/// Declared clinical conditions (List A.31 slugs).
@override@JsonKey(name: 'conditions', readValue: readStringList) List<String> get conditions {
  if (_conditions is EqualUnmodifiableListView) return _conditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_conditions);
}

/// Body-map regions with pain or injury (List A.32 slugs).
 final  List<String> _injuries;
/// Body-map regions with pain or injury (List A.32 slugs).
@override@JsonKey(name: 'injuries', readValue: readStringList) List<String> get injuries {
  if (_injuries is EqualUnmodifiableListView) return _injuries;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_injuries);
}

/// Requires `is_pregnancy_safe == true`.
@override@JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse) final  bool pregnant;
/// Requires `is_postpartum_safe == true`.
@override@JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse) final  bool postpartum;
/// Requires `is_low_impact == true`.
@override@JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse) final  bool lowImpactOnly;

/// Create a copy of DiscoveryProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DiscoveryProfileCopyWith<_DiscoveryProfile> get copyWith => __$DiscoveryProfileCopyWithImpl<_DiscoveryProfile>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DiscoveryProfileToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DiscoveryProfile&&const DeepCollectionEquality().equals(other.goals, _goals)&&const DeepCollectionEquality().equals(other.modalities, _modalities)&&const DeepCollectionEquality().equals(other.levels, _levels)&&const DeepCollectionEquality().equals(other.environments, _environments)&&const DeepCollectionEquality().equals(other.equipment, _equipment)&&(identical(other.sex, sex) || other.sex == sex)&&(identical(other.age, age) || other.age == age)&&const DeepCollectionEquality().equals(other.parqYes, _parqYes)&&const DeepCollectionEquality().equals(other.conditions, _conditions)&&const DeepCollectionEquality().equals(other.injuries, _injuries)&&(identical(other.pregnant, pregnant) || other.pregnant == pregnant)&&(identical(other.postpartum, postpartum) || other.postpartum == postpartum)&&(identical(other.lowImpactOnly, lowImpactOnly) || other.lowImpactOnly == lowImpactOnly));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_goals),const DeepCollectionEquality().hash(_modalities),const DeepCollectionEquality().hash(_levels),const DeepCollectionEquality().hash(_environments),const DeepCollectionEquality().hash(_equipment),sex,age,const DeepCollectionEquality().hash(_parqYes),const DeepCollectionEquality().hash(_conditions),const DeepCollectionEquality().hash(_injuries),pregnant,postpartum,lowImpactOnly);
}

@override
String toString() {
    return 'DiscoveryProfile(goals: $goals, modalities: $modalities, levels: $levels, environments: $environments, equipment: $equipment, sex: $sex, age: $age, parqYes: $parqYes, conditions: $conditions, injuries: $injuries, pregnant: $pregnant, postpartum: $postpartum, lowImpactOnly: $lowImpactOnly)';
}


}

/// @nodoc
abstract mixin class _$DiscoveryProfileCopyWith<$Res> implements $DiscoveryProfileCopyWith<$Res> {
  factory _$DiscoveryProfileCopyWith(_DiscoveryProfile value, $Res Function(_DiscoveryProfile) _then) = __$DiscoveryProfileCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'goals', readValue: readStringList) List<String> goals,@JsonKey(name: 'modalities', readValue: readStringList) List<String> modalities,@JsonKey(name: 'levels', readValue: readStringList) List<String> levels,@JsonKey(name: 'environments', readValue: readStringList) List<String> environments,@JsonKey(name: 'equipment', readValue: readNullableStringList) List<String>? equipment,@JsonKey(name: 'sex') String? sex,@JsonKey(name: 'age') int? age,@JsonKey(name: 'parq_yes', readValue: readStringList) List<String> parqYes,@JsonKey(name: 'conditions', readValue: readStringList) List<String> conditions,@JsonKey(name: 'injuries', readValue: readStringList) List<String> injuries,@JsonKey(name: 'pregnant', readValue: readBoolDefaultFalse) bool pregnant,@JsonKey(name: 'postpartum', readValue: readBoolDefaultFalse) bool postpartum,@JsonKey(name: 'low_impact_only', readValue: readBoolDefaultFalse) bool lowImpactOnly
});




}
/// @nodoc
class __$DiscoveryProfileCopyWithImpl<$Res>
    implements _$DiscoveryProfileCopyWith<$Res> {
  __$DiscoveryProfileCopyWithImpl(this._self, this._then);

  final _DiscoveryProfile _self;
  final $Res Function(_DiscoveryProfile) _then;

/// Create a copy of DiscoveryProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? goals = null,Object? modalities = null,Object? levels = null,Object? environments = null,Object? equipment = freezed,Object? sex = freezed,Object? age = freezed,Object? parqYes = null,Object? conditions = null,Object? injuries = null,Object? pregnant = null,Object? postpartum = null,Object? lowImpactOnly = null,}) {
  return _then(_DiscoveryProfile(
goals: null == goals ? _self._goals : goals // ignore: cast_nullable_to_non_nullable
as List<String>,modalities: null == modalities ? _self._modalities : modalities // ignore: cast_nullable_to_non_nullable
as List<String>,levels: null == levels ? _self._levels : levels // ignore: cast_nullable_to_non_nullable
as List<String>,environments: null == environments ? _self._environments : environments // ignore: cast_nullable_to_non_nullable
as List<String>,equipment: freezed == equipment ? _self._equipment : equipment // ignore: cast_nullable_to_non_nullable
as List<String>?,sex: freezed == sex ? _self.sex : sex // ignore: cast_nullable_to_non_nullable
as String?,age: freezed == age ? _self.age : age // ignore: cast_nullable_to_non_nullable
as int?,parqYes: null == parqYes ? _self._parqYes : parqYes // ignore: cast_nullable_to_non_nullable
as List<String>,conditions: null == conditions ? _self._conditions : conditions // ignore: cast_nullable_to_non_nullable
as List<String>,injuries: null == injuries ? _self._injuries : injuries // ignore: cast_nullable_to_non_nullable
as List<String>,pregnant: null == pregnant ? _self.pregnant : pregnant // ignore: cast_nullable_to_non_nullable
as bool,postpartum: null == postpartum ? _self.postpartum : postpartum // ignore: cast_nullable_to_non_nullable
as bool,lowImpactOnly: null == lowImpactOnly ? _self.lowImpactOnly : lowImpactOnly // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
