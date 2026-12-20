// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_safety_note.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserSafetyNote {

@JsonKey(name: 'safety_note_id') int get safetyNoteId;@JsonKey(name: 'entity_type', readValue: _readEntityType) String get entityType;@JsonKey(name: 'entity_id') int? get entityId; String? get goal;@JsonKey(name: 'safety_type') String get safetyType;@JsonKey(name: 'applies_to_conditions', readValue: readStringList) List<String> get appliesToConditions; String get severity;@JsonKey(name: 'recommended_action') String get recommendedAction;@JsonKey(name: 'display_moment') String get displayMoment;@JsonKey(name: 'statement_text') String get statementText;@JsonKey(name: 'statement_summary') String get statementSummary;@JsonKey(name: 'additional_notes') String? get additionalNotes;
/// Create a copy of UserSafetyNote
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserSafetyNoteCopyWith<UserSafetyNote> get copyWith => _$UserSafetyNoteCopyWithImpl<UserSafetyNote>(this as UserSafetyNote, _$identity);

  /// Serializes this UserSafetyNote to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserSafetyNote;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserSafetyNote&&(identical(other.safetyNoteId, _this.safetyNoteId) || other.safetyNoteId == _this.safetyNoteId)&&(identical(other.entityType, _this.entityType) || other.entityType == _this.entityType)&&(identical(other.entityId, _this.entityId) || other.entityId == _this.entityId)&&(identical(other.goal, _this.goal) || other.goal == _this.goal)&&(identical(other.safetyType, _this.safetyType) || other.safetyType == _this.safetyType)&&const DeepCollectionEquality().equals(other.appliesToConditions, _this.appliesToConditions)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.recommendedAction, _this.recommendedAction) || other.recommendedAction == _this.recommendedAction)&&(identical(other.displayMoment, _this.displayMoment) || other.displayMoment == _this.displayMoment)&&(identical(other.statementText, _this.statementText) || other.statementText == _this.statementText)&&(identical(other.statementSummary, _this.statementSummary) || other.statementSummary == _this.statementSummary)&&(identical(other.additionalNotes, _this.additionalNotes) || other.additionalNotes == _this.additionalNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserSafetyNote;
  return Object.hash(runtimeType,_this.safetyNoteId,_this.entityType,_this.entityId,_this.goal,_this.safetyType,const DeepCollectionEquality().hash(_this.appliesToConditions),_this.severity,_this.recommendedAction,_this.displayMoment,_this.statementText,_this.statementSummary,_this.additionalNotes);
}

@override
String toString() {
  final _this = this as UserSafetyNote;
  return 'UserSafetyNote(safetyNoteId: ${_this.safetyNoteId}, entityType: ${_this.entityType}, entityId: ${_this.entityId}, goal: ${_this.goal}, safetyType: ${_this.safetyType}, appliesToConditions: ${_this.appliesToConditions}, severity: ${_this.severity}, recommendedAction: ${_this.recommendedAction}, displayMoment: ${_this.displayMoment}, statementText: ${_this.statementText}, statementSummary: ${_this.statementSummary}, additionalNotes: ${_this.additionalNotes})';
}


}

/// @nodoc
abstract mixin class $UserSafetyNoteCopyWith<$Res>  {
  factory $UserSafetyNoteCopyWith(UserSafetyNote value, $Res Function(UserSafetyNote) _then) = _$UserSafetyNoteCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'safety_note_id') int safetyNoteId,@JsonKey(name: 'entity_type', readValue: _readEntityType) String entityType,@JsonKey(name: 'entity_id') int? entityId, String? goal,@JsonKey(name: 'safety_type') String safetyType,@JsonKey(name: 'applies_to_conditions', readValue: readStringList) List<String> appliesToConditions, String severity,@JsonKey(name: 'recommended_action') String recommendedAction,@JsonKey(name: 'display_moment') String displayMoment,@JsonKey(name: 'statement_text') String statementText,@JsonKey(name: 'statement_summary') String statementSummary,@JsonKey(name: 'additional_notes') String? additionalNotes
});




}
/// @nodoc
class _$UserSafetyNoteCopyWithImpl<$Res>
    implements $UserSafetyNoteCopyWith<$Res> {
  _$UserSafetyNoteCopyWithImpl(this._self, this._then);

  final UserSafetyNote _self;
  final $Res Function(UserSafetyNote) _then;

/// Create a copy of UserSafetyNote
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? safetyNoteId = null,Object? entityType = null,Object? entityId = freezed,Object? goal = freezed,Object? safetyType = null,Object? appliesToConditions = null,Object? severity = null,Object? recommendedAction = null,Object? displayMoment = null,Object? statementText = null,Object? statementSummary = null,Object? additionalNotes = freezed,}) {
  return _then(UserSafetyNote(
safetyNoteId: null == safetyNoteId ? _self.safetyNoteId : safetyNoteId // ignore: cast_nullable_to_non_nullable
as int,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as int?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String?,safetyType: null == safetyType ? _self.safetyType : safetyType // ignore: cast_nullable_to_non_nullable
as String,appliesToConditions: null == appliesToConditions ? _self.appliesToConditions : appliesToConditions // ignore: cast_nullable_to_non_nullable
as List<String>,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,recommendedAction: null == recommendedAction ? _self.recommendedAction : recommendedAction // ignore: cast_nullable_to_non_nullable
as String,displayMoment: null == displayMoment ? _self.displayMoment : displayMoment // ignore: cast_nullable_to_non_nullable
as String,statementText: null == statementText ? _self.statementText : statementText // ignore: cast_nullable_to_non_nullable
as String,statementSummary: null == statementSummary ? _self.statementSummary : statementSummary // ignore: cast_nullable_to_non_nullable
as String,additionalNotes: freezed == additionalNotes ? _self.additionalNotes : additionalNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserSafetyNote].
extension UserSafetyNotePatterns on UserSafetyNote {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserSafetyNote value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserSafetyNote() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserSafetyNote value)  $default,){
final _that = this;
switch (_that) {
case _UserSafetyNote():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserSafetyNote value)?  $default,){
final _that = this;
switch (_that) {
case _UserSafetyNote() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'safety_note_id')  int safetyNoteId, @JsonKey(name: 'entity_type', readValue: _readEntityType)  String entityType, @JsonKey(name: 'entity_id')  int? entityId,  String? goal, @JsonKey(name: 'safety_type')  String safetyType, @JsonKey(name: 'applies_to_conditions', readValue: readStringList)  List<String> appliesToConditions,  String severity, @JsonKey(name: 'recommended_action')  String recommendedAction, @JsonKey(name: 'display_moment')  String displayMoment, @JsonKey(name: 'statement_text')  String statementText, @JsonKey(name: 'statement_summary')  String statementSummary, @JsonKey(name: 'additional_notes')  String? additionalNotes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserSafetyNote() when $default != null:
return $default(_that.safetyNoteId,_that.entityType,_that.entityId,_that.goal,_that.safetyType,_that.appliesToConditions,_that.severity,_that.recommendedAction,_that.displayMoment,_that.statementText,_that.statementSummary,_that.additionalNotes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'safety_note_id')  int safetyNoteId, @JsonKey(name: 'entity_type', readValue: _readEntityType)  String entityType, @JsonKey(name: 'entity_id')  int? entityId,  String? goal, @JsonKey(name: 'safety_type')  String safetyType, @JsonKey(name: 'applies_to_conditions', readValue: readStringList)  List<String> appliesToConditions,  String severity, @JsonKey(name: 'recommended_action')  String recommendedAction, @JsonKey(name: 'display_moment')  String displayMoment, @JsonKey(name: 'statement_text')  String statementText, @JsonKey(name: 'statement_summary')  String statementSummary, @JsonKey(name: 'additional_notes')  String? additionalNotes)  $default,) {final _that = this;
switch (_that) {
case _UserSafetyNote():
return $default(_that.safetyNoteId,_that.entityType,_that.entityId,_that.goal,_that.safetyType,_that.appliesToConditions,_that.severity,_that.recommendedAction,_that.displayMoment,_that.statementText,_that.statementSummary,_that.additionalNotes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'safety_note_id')  int safetyNoteId, @JsonKey(name: 'entity_type', readValue: _readEntityType)  String entityType, @JsonKey(name: 'entity_id')  int? entityId,  String? goal, @JsonKey(name: 'safety_type')  String safetyType, @JsonKey(name: 'applies_to_conditions', readValue: readStringList)  List<String> appliesToConditions,  String severity, @JsonKey(name: 'recommended_action')  String recommendedAction, @JsonKey(name: 'display_moment')  String displayMoment, @JsonKey(name: 'statement_text')  String statementText, @JsonKey(name: 'statement_summary')  String statementSummary, @JsonKey(name: 'additional_notes')  String? additionalNotes)?  $default,) {final _that = this;
switch (_that) {
case _UserSafetyNote() when $default != null:
return $default(_that.safetyNoteId,_that.entityType,_that.entityId,_that.goal,_that.safetyType,_that.appliesToConditions,_that.severity,_that.recommendedAction,_that.displayMoment,_that.statementText,_that.statementSummary,_that.additionalNotes);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserSafetyNote implements UserSafetyNote {
  const _UserSafetyNote({@JsonKey(name: 'safety_note_id') required this.safetyNoteId, @JsonKey(name: 'entity_type', readValue: _readEntityType) required this.entityType, @JsonKey(name: 'entity_id') this.entityId, this.goal, @JsonKey(name: 'safety_type') required this.safetyType, @JsonKey(name: 'applies_to_conditions', readValue: readStringList)  List<String> appliesToConditions = const [], required this.severity, @JsonKey(name: 'recommended_action') required this.recommendedAction, @JsonKey(name: 'display_moment') required this.displayMoment, @JsonKey(name: 'statement_text') required this.statementText, @JsonKey(name: 'statement_summary') required this.statementSummary, @JsonKey(name: 'additional_notes') this.additionalNotes}): _appliesToConditions = appliesToConditions;
  factory _UserSafetyNote.fromJson(Map<String, dynamic> json) => _$UserSafetyNoteFromJson(json);

@override@JsonKey(name: 'safety_note_id') final  int safetyNoteId;
@override@JsonKey(name: 'entity_type', readValue: _readEntityType) final  String entityType;
@override@JsonKey(name: 'entity_id') final  int? entityId;
@override final  String? goal;
@override@JsonKey(name: 'safety_type') final  String safetyType;
 final  List<String> _appliesToConditions;
@override@JsonKey(name: 'applies_to_conditions', readValue: readStringList) List<String> get appliesToConditions {
  if (_appliesToConditions is EqualUnmodifiableListView) return _appliesToConditions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_appliesToConditions);
}

@override final  String severity;
@override@JsonKey(name: 'recommended_action') final  String recommendedAction;
@override@JsonKey(name: 'display_moment') final  String displayMoment;
@override@JsonKey(name: 'statement_text') final  String statementText;
@override@JsonKey(name: 'statement_summary') final  String statementSummary;
@override@JsonKey(name: 'additional_notes') final  String? additionalNotes;

/// Create a copy of UserSafetyNote
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserSafetyNoteCopyWith<_UserSafetyNote> get copyWith => __$UserSafetyNoteCopyWithImpl<_UserSafetyNote>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserSafetyNoteToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserSafetyNote&&(identical(other.safetyNoteId, safetyNoteId) || other.safetyNoteId == safetyNoteId)&&(identical(other.entityType, entityType) || other.entityType == entityType)&&(identical(other.entityId, entityId) || other.entityId == entityId)&&(identical(other.goal, goal) || other.goal == goal)&&(identical(other.safetyType, safetyType) || other.safetyType == safetyType)&&const DeepCollectionEquality().equals(other.appliesToConditions, _appliesToConditions)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.recommendedAction, recommendedAction) || other.recommendedAction == recommendedAction)&&(identical(other.displayMoment, displayMoment) || other.displayMoment == displayMoment)&&(identical(other.statementText, statementText) || other.statementText == statementText)&&(identical(other.statementSummary, statementSummary) || other.statementSummary == statementSummary)&&(identical(other.additionalNotes, additionalNotes) || other.additionalNotes == additionalNotes));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,safetyNoteId,entityType,entityId,goal,safetyType,const DeepCollectionEquality().hash(_appliesToConditions),severity,recommendedAction,displayMoment,statementText,statementSummary,additionalNotes);
}

@override
String toString() {
    return 'UserSafetyNote(safetyNoteId: $safetyNoteId, entityType: $entityType, entityId: $entityId, goal: $goal, safetyType: $safetyType, appliesToConditions: $appliesToConditions, severity: $severity, recommendedAction: $recommendedAction, displayMoment: $displayMoment, statementText: $statementText, statementSummary: $statementSummary, additionalNotes: $additionalNotes)';
}


}

/// @nodoc
abstract mixin class _$UserSafetyNoteCopyWith<$Res> implements $UserSafetyNoteCopyWith<$Res> {
  factory _$UserSafetyNoteCopyWith(_UserSafetyNote value, $Res Function(_UserSafetyNote) _then) = __$UserSafetyNoteCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'safety_note_id') int safetyNoteId,@JsonKey(name: 'entity_type', readValue: _readEntityType) String entityType,@JsonKey(name: 'entity_id') int? entityId, String? goal,@JsonKey(name: 'safety_type') String safetyType,@JsonKey(name: 'applies_to_conditions', readValue: readStringList) List<String> appliesToConditions, String severity,@JsonKey(name: 'recommended_action') String recommendedAction,@JsonKey(name: 'display_moment') String displayMoment,@JsonKey(name: 'statement_text') String statementText,@JsonKey(name: 'statement_summary') String statementSummary,@JsonKey(name: 'additional_notes') String? additionalNotes
});




}
/// @nodoc
class __$UserSafetyNoteCopyWithImpl<$Res>
    implements _$UserSafetyNoteCopyWith<$Res> {
  __$UserSafetyNoteCopyWithImpl(this._self, this._then);

  final _UserSafetyNote _self;
  final $Res Function(_UserSafetyNote) _then;

/// Create a copy of UserSafetyNote
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? safetyNoteId = null,Object? entityType = null,Object? entityId = freezed,Object? goal = freezed,Object? safetyType = null,Object? appliesToConditions = null,Object? severity = null,Object? recommendedAction = null,Object? displayMoment = null,Object? statementText = null,Object? statementSummary = null,Object? additionalNotes = freezed,}) {
  return _then(_UserSafetyNote(
safetyNoteId: null == safetyNoteId ? _self.safetyNoteId : safetyNoteId // ignore: cast_nullable_to_non_nullable
as int,entityType: null == entityType ? _self.entityType : entityType // ignore: cast_nullable_to_non_nullable
as String,entityId: freezed == entityId ? _self.entityId : entityId // ignore: cast_nullable_to_non_nullable
as int?,goal: freezed == goal ? _self.goal : goal // ignore: cast_nullable_to_non_nullable
as String?,safetyType: null == safetyType ? _self.safetyType : safetyType // ignore: cast_nullable_to_non_nullable
as String,appliesToConditions: null == appliesToConditions ? _self._appliesToConditions : appliesToConditions // ignore: cast_nullable_to_non_nullable
as List<String>,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as String,recommendedAction: null == recommendedAction ? _self.recommendedAction : recommendedAction // ignore: cast_nullable_to_non_nullable
as String,displayMoment: null == displayMoment ? _self.displayMoment : displayMoment // ignore: cast_nullable_to_non_nullable
as String,statementText: null == statementText ? _self.statementText : statementText // ignore: cast_nullable_to_non_nullable
as String,statementSummary: null == statementSummary ? _self.statementSummary : statementSummary // ignore: cast_nullable_to_non_nullable
as String,additionalNotes: freezed == additionalNotes ? _self.additionalNotes : additionalNotes // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
