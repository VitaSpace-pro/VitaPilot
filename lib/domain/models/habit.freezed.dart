// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'habit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$Habit {

 int get id; int? get improvPathId; int? get improvProgramId; int? get fitnessProgramId; String get name; String get description;@JsonKey(name: 'localized_media') LocalizedMediaAttachment? get media; DateTime? get recommendedDate;
/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$HabitCopyWith<Habit> get copyWith => _$HabitCopyWithImpl<Habit>(this as Habit, _$identity);

  /// Serializes this Habit to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as Habit;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Habit&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.improvPathId, _this.improvPathId) || other.improvPathId == _this.improvPathId)&&(identical(other.improvProgramId, _this.improvProgramId) || other.improvProgramId == _this.improvProgramId)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.media, _this.media) || other.media == _this.media)&&(identical(other.recommendedDate, _this.recommendedDate) || other.recommendedDate == _this.recommendedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as Habit;
  return Object.hash(runtimeType,_this.id,_this.improvPathId,_this.improvProgramId,_this.fitnessProgramId,_this.name,_this.description,_this.media,_this.recommendedDate);
}

@override
String toString() {
  final _this = this as Habit;
  return 'Habit(id: ${_this.id}, improvPathId: ${_this.improvPathId}, improvProgramId: ${_this.improvProgramId}, fitnessProgramId: ${_this.fitnessProgramId}, name: ${_this.name}, description: ${_this.description}, media: ${_this.media}, recommendedDate: ${_this.recommendedDate})';
}


}

/// @nodoc
abstract mixin class $HabitCopyWith<$Res>  {
  factory $HabitCopyWith(Habit value, $Res Function(Habit) _then) = _$HabitCopyWithImpl;
@useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description,@JsonKey(name: 'localized_media') LocalizedMediaAttachment? media, DateTime? recommendedDate
});


$LocalizedMediaAttachmentCopyWith<$Res>? get media;

}
/// @nodoc
class _$HabitCopyWithImpl<$Res>
    implements $HabitCopyWith<$Res> {
  _$HabitCopyWithImpl(this._self, this._then);

  final Habit _self;
  final $Res Function(Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? media = freezed,Object? recommendedDate = freezed,}) {
  return _then(Habit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as LocalizedMediaAttachment?,recommendedDate: freezed == recommendedDate ? _self.recommendedDate : recommendedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}
/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedMediaAttachmentCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $LocalizedMediaAttachmentCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}
}


/// Adds pattern-matching-related methods to [Habit].
extension HabitPatterns on Habit {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Habit value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Habit value)  $default,){
final _that = this;
switch (_that) {
case _Habit():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Habit value)?  $default,){
final _that = this;
switch (_that) {
case _Habit() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description, @JsonKey(name: 'localized_media')  LocalizedMediaAttachment? media,  DateTime? recommendedDate)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.media,_that.recommendedDate);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description, @JsonKey(name: 'localized_media')  LocalizedMediaAttachment? media,  DateTime? recommendedDate)  $default,) {final _that = this;
switch (_that) {
case _Habit():
return $default(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.media,_that.recommendedDate);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description, @JsonKey(name: 'localized_media')  LocalizedMediaAttachment? media,  DateTime? recommendedDate)?  $default,) {final _that = this;
switch (_that) {
case _Habit() when $default != null:
return $default(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.media,_that.recommendedDate);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _Habit implements Habit {
  const _Habit({required this.id, this.improvPathId, this.improvProgramId, this.fitnessProgramId, required this.name, required this.description, @JsonKey(name: 'localized_media') this.media, this.recommendedDate});
  factory _Habit.fromJson(Map<String, dynamic> json) => _$HabitFromJson(json);

@override final  int id;
@override final  int? improvPathId;
@override final  int? improvProgramId;
@override final  int? fitnessProgramId;
@override final  String name;
@override final  String description;
@override@JsonKey(name: 'localized_media') final  LocalizedMediaAttachment? media;
@override final  DateTime? recommendedDate;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$HabitCopyWith<_Habit> get copyWith => __$HabitCopyWithImpl<_Habit>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$HabitToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Habit&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.media, media) || other.media == media)&&(identical(other.recommendedDate, recommendedDate) || other.recommendedDate == recommendedDate));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,improvProgramId,fitnessProgramId,name,description,media,recommendedDate);
}

@override
String toString() {
    return 'Habit(id: $id, improvPathId: $improvPathId, improvProgramId: $improvProgramId, fitnessProgramId: $fitnessProgramId, name: $name, description: $description, media: $media, recommendedDate: $recommendedDate)';
}


}

/// @nodoc
abstract mixin class _$HabitCopyWith<$Res> implements $HabitCopyWith<$Res> {
  factory _$HabitCopyWith(_Habit value, $Res Function(_Habit) _then) = __$HabitCopyWithImpl;
@override @useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description,@JsonKey(name: 'localized_media') LocalizedMediaAttachment? media, DateTime? recommendedDate
});


@override $LocalizedMediaAttachmentCopyWith<$Res>? get media;

}
/// @nodoc
class __$HabitCopyWithImpl<$Res>
    implements _$HabitCopyWith<$Res> {
  __$HabitCopyWithImpl(this._self, this._then);

  final _Habit _self;
  final $Res Function(_Habit) _then;

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? media = freezed,Object? recommendedDate = freezed,}) {
  return _then(_Habit(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as LocalizedMediaAttachment?,recommendedDate: freezed == recommendedDate ? _self.recommendedDate : recommendedDate // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

/// Create a copy of Habit
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LocalizedMediaAttachmentCopyWith<$Res>? get media {
    if (_self.media == null) {
    return null;
  }

  return $LocalizedMediaAttachmentCopyWith<$Res>(_self.media!, (value) {
    return _then(_self.copyWith(media: value));
  });
}
}

// dart format on
