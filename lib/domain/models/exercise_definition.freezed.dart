// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'exercise_definition.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ExerciseDefinition {

 int get id; String get name; String get description; String get movementPattern; String get primaryGoal; String get instructions; String? get defaultResistanceType; MediaAttachment? get media; DateTime? get recommendedDate; DifficultyLevel get difficultyLevel; List<int> get tagIds;@SupabaseTagsConverter() List<Tag>? get tags;
/// Create a copy of ExerciseDefinition
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ExerciseDefinitionCopyWith<ExerciseDefinition> get copyWith => _$ExerciseDefinitionCopyWithImpl<ExerciseDefinition>(this as ExerciseDefinition, _$identity);

  /// Serializes this ExerciseDefinition to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ExerciseDefinition;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ExerciseDefinition&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.movementPattern, _this.movementPattern) || other.movementPattern == _this.movementPattern)&&(identical(other.primaryGoal, _this.primaryGoal) || other.primaryGoal == _this.primaryGoal)&&(identical(other.instructions, _this.instructions) || other.instructions == _this.instructions)&&(identical(other.defaultResistanceType, _this.defaultResistanceType) || other.defaultResistanceType == _this.defaultResistanceType)&&(identical(other.media, _this.media) || other.media == _this.media)&&(identical(other.recommendedDate, _this.recommendedDate) || other.recommendedDate == _this.recommendedDate)&&(identical(other.difficultyLevel, _this.difficultyLevel) || other.difficultyLevel == _this.difficultyLevel)&&const DeepCollectionEquality().equals(other.tagIds, _this.tagIds)&&const DeepCollectionEquality().equals(other.tags, _this.tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ExerciseDefinition;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.movementPattern,_this.primaryGoal,_this.instructions,_this.defaultResistanceType,_this.media,_this.recommendedDate,_this.difficultyLevel,const DeepCollectionEquality().hash(_this.tagIds),const DeepCollectionEquality().hash(_this.tags));
}

@override
String toString() {
  final _this = this as ExerciseDefinition;
  return 'ExerciseDefinition(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, movementPattern: ${_this.movementPattern}, primaryGoal: ${_this.primaryGoal}, instructions: ${_this.instructions}, defaultResistanceType: ${_this.defaultResistanceType}, media: ${_this.media}, recommendedDate: ${_this.recommendedDate}, difficultyLevel: ${_this.difficultyLevel}, tagIds: ${_this.tagIds}, tags: ${_this.tags})';
}


}

/// @nodoc
abstract mixin class $ExerciseDefinitionCopyWith<$Res>  {
  factory $ExerciseDefinitionCopyWith(ExerciseDefinition value, $Res Function(ExerciseDefinition) _then) = _$ExerciseDefinitionCopyWithImpl;
@useResult
$Res call({
 int id, String name, String description, String movementPattern, String primaryGoal, String instructions, String? defaultResistanceType, MediaAttachment? media, DateTime? recommendedDate, DifficultyLevel difficultyLevel, List<int> tagIds,@SupabaseTagsConverter() List<Tag>? tags
});


$MediaAttachmentCopyWith<$Res>? get media;

}
/// @nodoc
class _$ExerciseDefinitionCopyWithImpl<$Res>
    implements $ExerciseDefinitionCopyWith<$Res> {
  _$ExerciseDefinitionCopyWithImpl(this._self, this._then);

  final ExerciseDefinition _self;
  final $Res Function(ExerciseDefinition) _then;

/// Create a copy of ExerciseDefinition
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? movementPattern = null,Object? primaryGoal = null,Object? instructions = null,Object? defaultResistanceType = freezed,Object? media = freezed,Object? recommendedDate = freezed,Object? difficultyLevel = null,Object? tagIds = null,Object? tags = freezed,}) {
  return _then(ExerciseDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,movementPattern: null == movementPattern ? _self.movementPattern : movementPattern // ignore: cast_nullable_to_non_nullable
as String,primaryGoal: null == primaryGoal ? _self.primaryGoal : primaryGoal // ignore: cast_nullable_to_non_nullable
as String,instructions: null == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String,defaultResistanceType: freezed == defaultResistanceType ? _self.defaultResistanceType : defaultResistanceType // ignore: cast_nullable_to_non_nullable
as String?,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as MediaAttachment?,recommendedDate: freezed == recommendedDate ? _self.recommendedDate : recommendedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,tagIds: null == tagIds ? _self.tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<int>,tags: freezed == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,
  ));
}
/// Create a copy of ExerciseDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaAttachmentCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $MediaAttachmentCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}
}


/// Adds pattern-matching-related methods to [ExerciseDefinition].
extension ExerciseDefinitionPatterns on ExerciseDefinition {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ExerciseDefinition value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ExerciseDefinition() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ExerciseDefinition value)  $default,){
final _that = this;
switch (_that) {
case _ExerciseDefinition():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ExerciseDefinition value)?  $default,){
final _that = this;
switch (_that) {
case _ExerciseDefinition() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String movementPattern,  String primaryGoal,  String instructions,  String? defaultResistanceType,  MediaAttachment? media,  DateTime? recommendedDate,  DifficultyLevel difficultyLevel,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ExerciseDefinition() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.movementPattern,_that.primaryGoal,_that.instructions,_that.defaultResistanceType,_that.media,_that.recommendedDate,_that.difficultyLevel,_that.tagIds,_that.tags);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String name,  String description,  String movementPattern,  String primaryGoal,  String instructions,  String? defaultResistanceType,  MediaAttachment? media,  DateTime? recommendedDate,  DifficultyLevel difficultyLevel,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)  $default,) {final _that = this;
switch (_that) {
case _ExerciseDefinition():
return $default(_that.id,_that.name,_that.description,_that.movementPattern,_that.primaryGoal,_that.instructions,_that.defaultResistanceType,_that.media,_that.recommendedDate,_that.difficultyLevel,_that.tagIds,_that.tags);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String name,  String description,  String movementPattern,  String primaryGoal,  String instructions,  String? defaultResistanceType,  MediaAttachment? media,  DateTime? recommendedDate,  DifficultyLevel difficultyLevel,  List<int> tagIds, @SupabaseTagsConverter()  List<Tag>? tags)?  $default,) {final _that = this;
switch (_that) {
case _ExerciseDefinition() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.movementPattern,_that.primaryGoal,_that.instructions,_that.defaultResistanceType,_that.media,_that.recommendedDate,_that.difficultyLevel,_that.tagIds,_that.tags);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ExerciseDefinition implements ExerciseDefinition {
  const _ExerciseDefinition({required this.id, required this.name, required this.description, required this.movementPattern, required this.primaryGoal, required this.instructions, this.defaultResistanceType, this.media, this.recommendedDate, required this.difficultyLevel,  List<int> tagIds = const [], @SupabaseTagsConverter()  List<Tag>? tags}): _tagIds = tagIds,_tags = tags;
  factory _ExerciseDefinition.fromJson(Map<String, dynamic> json) => _$ExerciseDefinitionFromJson(json);

@override final  int id;
@override final  String name;
@override final  String description;
@override final  String movementPattern;
@override final  String primaryGoal;
@override final  String instructions;
@override final  String? defaultResistanceType;
@override final  MediaAttachment? media;
@override final  DateTime? recommendedDate;
@override final  DifficultyLevel difficultyLevel;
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


/// Create a copy of ExerciseDefinition
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ExerciseDefinitionCopyWith<_ExerciseDefinition> get copyWith => __$ExerciseDefinitionCopyWithImpl<_ExerciseDefinition>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ExerciseDefinitionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ExerciseDefinition&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.movementPattern, movementPattern) || other.movementPattern == movementPattern)&&(identical(other.primaryGoal, primaryGoal) || other.primaryGoal == primaryGoal)&&(identical(other.instructions, instructions) || other.instructions == instructions)&&(identical(other.defaultResistanceType, defaultResistanceType) || other.defaultResistanceType == defaultResistanceType)&&(identical(other.media, media) || other.media == media)&&(identical(other.recommendedDate, recommendedDate) || other.recommendedDate == recommendedDate)&&(identical(other.difficultyLevel, difficultyLevel) || other.difficultyLevel == difficultyLevel)&&const DeepCollectionEquality().equals(other.tagIds, _tagIds)&&const DeepCollectionEquality().equals(other.tags, _tags));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,movementPattern,primaryGoal,instructions,defaultResistanceType,media,recommendedDate,difficultyLevel,const DeepCollectionEquality().hash(_tagIds),const DeepCollectionEquality().hash(_tags));
}

@override
String toString() {
    return 'ExerciseDefinition(id: $id, name: $name, description: $description, movementPattern: $movementPattern, primaryGoal: $primaryGoal, instructions: $instructions, defaultResistanceType: $defaultResistanceType, media: $media, recommendedDate: $recommendedDate, difficultyLevel: $difficultyLevel, tagIds: $tagIds, tags: $tags)';
}


}

/// @nodoc
abstract mixin class _$ExerciseDefinitionCopyWith<$Res> implements $ExerciseDefinitionCopyWith<$Res> {
  factory _$ExerciseDefinitionCopyWith(_ExerciseDefinition value, $Res Function(_ExerciseDefinition) _then) = __$ExerciseDefinitionCopyWithImpl;
@override @useResult
$Res call({
 int id, String name, String description, String movementPattern, String primaryGoal, String instructions, String? defaultResistanceType, MediaAttachment? media, DateTime? recommendedDate, DifficultyLevel difficultyLevel, List<int> tagIds,@SupabaseTagsConverter() List<Tag>? tags
});


@override $MediaAttachmentCopyWith<$Res>? get media;

}
/// @nodoc
class __$ExerciseDefinitionCopyWithImpl<$Res>
    implements _$ExerciseDefinitionCopyWith<$Res> {
  __$ExerciseDefinitionCopyWithImpl(this._self, this._then);

  final _ExerciseDefinition _self;
  final $Res Function(_ExerciseDefinition) _then;

/// Create a copy of ExerciseDefinition
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? movementPattern = null,Object? primaryGoal = null,Object? instructions = null,Object? defaultResistanceType = freezed,Object? media = freezed,Object? recommendedDate = freezed,Object? difficultyLevel = null,Object? tagIds = null,Object? tags = freezed,}) {
  return _then(_ExerciseDefinition(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,movementPattern: null == movementPattern ? _self.movementPattern : movementPattern // ignore: cast_nullable_to_non_nullable
as String,primaryGoal: null == primaryGoal ? _self.primaryGoal : primaryGoal // ignore: cast_nullable_to_non_nullable
as String,instructions: null == instructions ? _self.instructions : instructions // ignore: cast_nullable_to_non_nullable
as String,defaultResistanceType: freezed == defaultResistanceType ? _self.defaultResistanceType : defaultResistanceType // ignore: cast_nullable_to_non_nullable
as String?,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as MediaAttachment?,recommendedDate: freezed == recommendedDate ? _self.recommendedDate : recommendedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,difficultyLevel: null == difficultyLevel ? _self.difficultyLevel : difficultyLevel // ignore: cast_nullable_to_non_nullable
as DifficultyLevel,tagIds: null == tagIds ? _self._tagIds : tagIds // ignore: cast_nullable_to_non_nullable
as List<int>,tags: freezed == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<Tag>?,
  ));
}

/// Create a copy of ExerciseDefinition
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$MediaAttachmentCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $MediaAttachmentCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}
}

// dart format on
