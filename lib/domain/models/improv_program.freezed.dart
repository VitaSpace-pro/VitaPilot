// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'improv_program.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$ImprovProgram {

 int get id; double get price; int get categoryId; String get name; String get level;@JsonKey(name: 'status') CatalogStatus get catalogStatus;@JsonKey(name: 'execution_status') ExecutionStatus? get executionStatus; DateTime? get initiationDate; DateTime? get finalDate; String get mainGoal; List<String> get intermediateGoals; MediaAttachment? get media; List<Activity> get activities; List<Habit> get habits; List<UserTrackingModule> get trackingModules;
/// Create a copy of ImprovProgram
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ImprovProgramCopyWith<ImprovProgram> get copyWith => _$ImprovProgramCopyWithImpl<ImprovProgram>(this as ImprovProgram, _$identity);

  /// Serializes this ImprovProgram to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as ImprovProgram;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ImprovProgram&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.categoryId, _this.categoryId) || other.categoryId == _this.categoryId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.catalogStatus, _this.catalogStatus) || other.catalogStatus == _this.catalogStatus)&&(identical(other.executionStatus, _this.executionStatus) || other.executionStatus == _this.executionStatus)&&(identical(other.initiationDate, _this.initiationDate) || other.initiationDate == _this.initiationDate)&&(identical(other.finalDate, _this.finalDate) || other.finalDate == _this.finalDate)&&(identical(other.mainGoal, _this.mainGoal) || other.mainGoal == _this.mainGoal)&&const DeepCollectionEquality().equals(other.intermediateGoals, _this.intermediateGoals)&&(identical(other.media, _this.media) || other.media == _this.media)&&const DeepCollectionEquality().equals(other.activities, _this.activities)&&const DeepCollectionEquality().equals(other.habits, _this.habits)&&const DeepCollectionEquality().equals(other.trackingModules, _this.trackingModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as ImprovProgram;
  return Object.hash(runtimeType,_this.id,_this.price,_this.categoryId,_this.name,_this.level,_this.catalogStatus,_this.executionStatus,_this.initiationDate,_this.finalDate,_this.mainGoal,const DeepCollectionEquality().hash(_this.intermediateGoals),_this.media,const DeepCollectionEquality().hash(_this.activities),const DeepCollectionEquality().hash(_this.habits),const DeepCollectionEquality().hash(_this.trackingModules));
}

@override
String toString() {
  final _this = this as ImprovProgram;
  return 'ImprovProgram(id: ${_this.id}, price: ${_this.price}, categoryId: ${_this.categoryId}, name: ${_this.name}, level: ${_this.level}, catalogStatus: ${_this.catalogStatus}, executionStatus: ${_this.executionStatus}, initiationDate: ${_this.initiationDate}, finalDate: ${_this.finalDate}, mainGoal: ${_this.mainGoal}, intermediateGoals: ${_this.intermediateGoals}, media: ${_this.media}, activities: ${_this.activities}, habits: ${_this.habits}, trackingModules: ${_this.trackingModules})';
}


}

/// @nodoc
abstract mixin class $ImprovProgramCopyWith<$Res>  {
  factory $ImprovProgramCopyWith(ImprovProgram value, $Res Function(ImprovProgram) _then) = _$ImprovProgramCopyWithImpl;
@useResult
$Res call({
 int id, double price, int categoryId, String name, String level,@JsonKey(name: 'status') CatalogStatus catalogStatus,@JsonKey(name: 'execution_status') ExecutionStatus? executionStatus, DateTime? initiationDate, DateTime? finalDate, String mainGoal, List<String> intermediateGoals, MediaAttachment? media, List<Activity> activities, List<Habit> habits, List<UserTrackingModule> trackingModules
});


$MediaAttachmentCopyWith<$Res>? get media;

}
/// @nodoc
class _$ImprovProgramCopyWithImpl<$Res>
    implements $ImprovProgramCopyWith<$Res> {
  _$ImprovProgramCopyWithImpl(this._self, this._then);

  final ImprovProgram _self;
  final $Res Function(ImprovProgram) _then;

/// Create a copy of ImprovProgram
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? price = null,Object? categoryId = null,Object? name = null,Object? level = null,Object? catalogStatus = null,Object? executionStatus = freezed,Object? initiationDate = freezed,Object? finalDate = freezed,Object? mainGoal = null,Object? intermediateGoals = null,Object? media = freezed,Object? activities = null,Object? habits = null,Object? trackingModules = null,}) {
  return _then(ImprovProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,catalogStatus: null == catalogStatus ? _self.catalogStatus : catalogStatus // ignore: cast_nullable_to_non_nullable
as CatalogStatus,executionStatus: freezed == executionStatus ? _self.executionStatus : executionStatus // ignore: cast_nullable_to_non_nullable
as ExecutionStatus?,initiationDate: freezed == initiationDate ? _self.initiationDate : initiationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,mainGoal: null == mainGoal ? _self.mainGoal : mainGoal // ignore: cast_nullable_to_non_nullable
as String,intermediateGoals: null == intermediateGoals ? _self.intermediateGoals : intermediateGoals // ignore: cast_nullable_to_non_nullable
as List<String>,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as MediaAttachment?,activities: null == activities ? _self.activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,habits: null == habits ? _self.habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,trackingModules: null == trackingModules ? _self.trackingModules : trackingModules // ignore: cast_nullable_to_non_nullable
as List<UserTrackingModule>,
  ));
}
/// Create a copy of ImprovProgram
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


/// Adds pattern-matching-related methods to [ImprovProgram].
extension ImprovProgramPatterns on ImprovProgram {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ImprovProgram value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ImprovProgram() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ImprovProgram value)  $default,){
final _that = this;
switch (_that) {
case _ImprovProgram():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ImprovProgram value)?  $default,){
final _that = this;
switch (_that) {
case _ImprovProgram() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  double price,  int categoryId,  String name,  String level, @JsonKey(name: 'status')  CatalogStatus catalogStatus, @JsonKey(name: 'execution_status')  ExecutionStatus? executionStatus,  DateTime? initiationDate,  DateTime? finalDate,  String mainGoal,  List<String> intermediateGoals,  MediaAttachment? media,  List<Activity> activities,  List<Habit> habits,  List<UserTrackingModule> trackingModules)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ImprovProgram() when $default != null:
return $default(_that.id,_that.price,_that.categoryId,_that.name,_that.level,_that.catalogStatus,_that.executionStatus,_that.initiationDate,_that.finalDate,_that.mainGoal,_that.intermediateGoals,_that.media,_that.activities,_that.habits,_that.trackingModules);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  double price,  int categoryId,  String name,  String level, @JsonKey(name: 'status')  CatalogStatus catalogStatus, @JsonKey(name: 'execution_status')  ExecutionStatus? executionStatus,  DateTime? initiationDate,  DateTime? finalDate,  String mainGoal,  List<String> intermediateGoals,  MediaAttachment? media,  List<Activity> activities,  List<Habit> habits,  List<UserTrackingModule> trackingModules)  $default,) {final _that = this;
switch (_that) {
case _ImprovProgram():
return $default(_that.id,_that.price,_that.categoryId,_that.name,_that.level,_that.catalogStatus,_that.executionStatus,_that.initiationDate,_that.finalDate,_that.mainGoal,_that.intermediateGoals,_that.media,_that.activities,_that.habits,_that.trackingModules);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  double price,  int categoryId,  String name,  String level, @JsonKey(name: 'status')  CatalogStatus catalogStatus, @JsonKey(name: 'execution_status')  ExecutionStatus? executionStatus,  DateTime? initiationDate,  DateTime? finalDate,  String mainGoal,  List<String> intermediateGoals,  MediaAttachment? media,  List<Activity> activities,  List<Habit> habits,  List<UserTrackingModule> trackingModules)?  $default,) {final _that = this;
switch (_that) {
case _ImprovProgram() when $default != null:
return $default(_that.id,_that.price,_that.categoryId,_that.name,_that.level,_that.catalogStatus,_that.executionStatus,_that.initiationDate,_that.finalDate,_that.mainGoal,_that.intermediateGoals,_that.media,_that.activities,_that.habits,_that.trackingModules);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _ImprovProgram extends ImprovProgram {
  const _ImprovProgram({required this.id, this.price = 0.0, required this.categoryId, required this.name, required this.level, @JsonKey(name: 'status') required this.catalogStatus, @JsonKey(name: 'execution_status') this.executionStatus, this.initiationDate, this.finalDate, required this.mainGoal, required  List<String> intermediateGoals, this.media,  List<Activity> activities = const [],  List<Habit> habits = const [],  List<UserTrackingModule> trackingModules = const []}): _intermediateGoals = intermediateGoals,_activities = activities,_habits = habits,_trackingModules = trackingModules,super._();
  factory _ImprovProgram.fromJson(Map<String, dynamic> json) => _$ImprovProgramFromJson(json);

@override final  int id;
@override@JsonKey() final  double price;
@override final  int categoryId;
@override final  String name;
@override final  String level;
@override@JsonKey(name: 'status') final  CatalogStatus catalogStatus;
@override@JsonKey(name: 'execution_status') final  ExecutionStatus? executionStatus;
@override final  DateTime? initiationDate;
@override final  DateTime? finalDate;
@override final  String mainGoal;
 final  List<String> _intermediateGoals;
@override List<String> get intermediateGoals {
  if (_intermediateGoals is EqualUnmodifiableListView) return _intermediateGoals;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_intermediateGoals);
}

@override final  MediaAttachment? media;
 final  List<Activity> _activities;
@override@JsonKey() List<Activity> get activities {
  if (_activities is EqualUnmodifiableListView) return _activities;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_activities);
}

 final  List<Habit> _habits;
@override@JsonKey() List<Habit> get habits {
  if (_habits is EqualUnmodifiableListView) return _habits;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_habits);
}

 final  List<UserTrackingModule> _trackingModules;
@override@JsonKey() List<UserTrackingModule> get trackingModules {
  if (_trackingModules is EqualUnmodifiableListView) return _trackingModules;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_trackingModules);
}


/// Create a copy of ImprovProgram
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ImprovProgramCopyWith<_ImprovProgram> get copyWith => __$ImprovProgramCopyWithImpl<_ImprovProgram>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$ImprovProgramToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ImprovProgram&&(identical(other.id, id) || other.id == id)&&(identical(other.price, price) || other.price == price)&&(identical(other.categoryId, categoryId) || other.categoryId == categoryId)&&(identical(other.name, name) || other.name == name)&&(identical(other.level, level) || other.level == level)&&(identical(other.catalogStatus, catalogStatus) || other.catalogStatus == catalogStatus)&&(identical(other.executionStatus, executionStatus) || other.executionStatus == executionStatus)&&(identical(other.initiationDate, initiationDate) || other.initiationDate == initiationDate)&&(identical(other.finalDate, finalDate) || other.finalDate == finalDate)&&(identical(other.mainGoal, mainGoal) || other.mainGoal == mainGoal)&&const DeepCollectionEquality().equals(other.intermediateGoals, _intermediateGoals)&&(identical(other.media, media) || other.media == media)&&const DeepCollectionEquality().equals(other.activities, _activities)&&const DeepCollectionEquality().equals(other.habits, _habits)&&const DeepCollectionEquality().equals(other.trackingModules, _trackingModules));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,price,categoryId,name,level,catalogStatus,executionStatus,initiationDate,finalDate,mainGoal,const DeepCollectionEquality().hash(_intermediateGoals),media,const DeepCollectionEquality().hash(_activities),const DeepCollectionEquality().hash(_habits),const DeepCollectionEquality().hash(_trackingModules));
}

@override
String toString() {
    return 'ImprovProgram(id: $id, price: $price, categoryId: $categoryId, name: $name, level: $level, catalogStatus: $catalogStatus, executionStatus: $executionStatus, initiationDate: $initiationDate, finalDate: $finalDate, mainGoal: $mainGoal, intermediateGoals: $intermediateGoals, media: $media, activities: $activities, habits: $habits, trackingModules: $trackingModules)';
}


}

/// @nodoc
abstract mixin class _$ImprovProgramCopyWith<$Res> implements $ImprovProgramCopyWith<$Res> {
  factory _$ImprovProgramCopyWith(_ImprovProgram value, $Res Function(_ImprovProgram) _then) = __$ImprovProgramCopyWithImpl;
@override @useResult
$Res call({
 int id, double price, int categoryId, String name, String level,@JsonKey(name: 'status') CatalogStatus catalogStatus,@JsonKey(name: 'execution_status') ExecutionStatus? executionStatus, DateTime? initiationDate, DateTime? finalDate, String mainGoal, List<String> intermediateGoals, MediaAttachment? media, List<Activity> activities, List<Habit> habits, List<UserTrackingModule> trackingModules
});


@override $MediaAttachmentCopyWith<$Res>? get media;

}
/// @nodoc
class __$ImprovProgramCopyWithImpl<$Res>
    implements _$ImprovProgramCopyWith<$Res> {
  __$ImprovProgramCopyWithImpl(this._self, this._then);

  final _ImprovProgram _self;
  final $Res Function(_ImprovProgram) _then;

/// Create a copy of ImprovProgram
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? price = null,Object? categoryId = null,Object? name = null,Object? level = null,Object? catalogStatus = null,Object? executionStatus = freezed,Object? initiationDate = freezed,Object? finalDate = freezed,Object? mainGoal = null,Object? intermediateGoals = null,Object? media = freezed,Object? activities = null,Object? habits = null,Object? trackingModules = null,}) {
  return _then(_ImprovProgram(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,categoryId: null == categoryId ? _self.categoryId : categoryId // ignore: cast_nullable_to_non_nullable
as int,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,level: null == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as String,catalogStatus: null == catalogStatus ? _self.catalogStatus : catalogStatus // ignore: cast_nullable_to_non_nullable
as CatalogStatus,executionStatus: freezed == executionStatus ? _self.executionStatus : executionStatus // ignore: cast_nullable_to_non_nullable
as ExecutionStatus?,initiationDate: freezed == initiationDate ? _self.initiationDate : initiationDate // ignore: cast_nullable_to_non_nullable
as DateTime?,finalDate: freezed == finalDate ? _self.finalDate : finalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,mainGoal: null == mainGoal ? _self.mainGoal : mainGoal // ignore: cast_nullable_to_non_nullable
as String,intermediateGoals: null == intermediateGoals ? _self._intermediateGoals : intermediateGoals // ignore: cast_nullable_to_non_nullable
as List<String>,media: freezed == media ? _self.media : media // ignore: cast_nullable_to_non_nullable
as MediaAttachment?,activities: null == activities ? _self._activities : activities // ignore: cast_nullable_to_non_nullable
as List<Activity>,habits: null == habits ? _self._habits : habits // ignore: cast_nullable_to_non_nullable
as List<Habit>,trackingModules: null == trackingModules ? _self._trackingModules : trackingModules // ignore: cast_nullable_to_non_nullable
as List<UserTrackingModule>,
  ));
}

/// Create a copy of ImprovProgram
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
