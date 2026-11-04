// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_tracking_module.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserTrackingModule {

@JsonKey(name: 'tracking_module_id') int get trackingModuleId;@JsonKey(name: 'module_type') String get moduleType;@JsonKey(name: 'translated_name') String get translatedName;@JsonKey(name: 'translated_description') String get translatedDescription;@JsonKey(name: 'execution_status') ExecutionStatus get executionStatus;@JsonKey(name: 'user_device_id') String? get userDeviceId;@JsonKey(name: 'user_device_type') String? get userDeviceType;@JsonKey(name: 'acquisition_type') String get acquisitionType;@JsonKey(name: 'linked_program_id') int? get linkedProgramId;@JsonKey(name: 'linked_program_type') String? get linkedProgramType;
/// Create a copy of UserTrackingModule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserTrackingModuleCopyWith<UserTrackingModule> get copyWith => _$UserTrackingModuleCopyWithImpl<UserTrackingModule>(this as UserTrackingModule, _$identity);

  /// Serializes this UserTrackingModule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserTrackingModule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserTrackingModule&&(identical(other.trackingModuleId, _this.trackingModuleId) || other.trackingModuleId == _this.trackingModuleId)&&(identical(other.moduleType, _this.moduleType) || other.moduleType == _this.moduleType)&&(identical(other.translatedName, _this.translatedName) || other.translatedName == _this.translatedName)&&(identical(other.translatedDescription, _this.translatedDescription) || other.translatedDescription == _this.translatedDescription)&&(identical(other.executionStatus, _this.executionStatus) || other.executionStatus == _this.executionStatus)&&(identical(other.userDeviceId, _this.userDeviceId) || other.userDeviceId == _this.userDeviceId)&&(identical(other.userDeviceType, _this.userDeviceType) || other.userDeviceType == _this.userDeviceType)&&(identical(other.acquisitionType, _this.acquisitionType) || other.acquisitionType == _this.acquisitionType)&&(identical(other.linkedProgramId, _this.linkedProgramId) || other.linkedProgramId == _this.linkedProgramId)&&(identical(other.linkedProgramType, _this.linkedProgramType) || other.linkedProgramType == _this.linkedProgramType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserTrackingModule;
  return Object.hash(runtimeType,_this.trackingModuleId,_this.moduleType,_this.translatedName,_this.translatedDescription,_this.executionStatus,_this.userDeviceId,_this.userDeviceType,_this.acquisitionType,_this.linkedProgramId,_this.linkedProgramType);
}

@override
String toString() {
  final _this = this as UserTrackingModule;
  return 'UserTrackingModule(trackingModuleId: ${_this.trackingModuleId}, moduleType: ${_this.moduleType}, translatedName: ${_this.translatedName}, translatedDescription: ${_this.translatedDescription}, executionStatus: ${_this.executionStatus}, userDeviceId: ${_this.userDeviceId}, userDeviceType: ${_this.userDeviceType}, acquisitionType: ${_this.acquisitionType}, linkedProgramId: ${_this.linkedProgramId}, linkedProgramType: ${_this.linkedProgramType})';
}


}

/// @nodoc
abstract mixin class $UserTrackingModuleCopyWith<$Res>  {
  factory $UserTrackingModuleCopyWith(UserTrackingModule value, $Res Function(UserTrackingModule) _then) = _$UserTrackingModuleCopyWithImpl;
@useResult
$Res call({
@JsonKey(name: 'tracking_module_id') int trackingModuleId,@JsonKey(name: 'module_type') String moduleType,@JsonKey(name: 'translated_name') String translatedName,@JsonKey(name: 'translated_description') String translatedDescription,@JsonKey(name: 'execution_status') ExecutionStatus executionStatus,@JsonKey(name: 'user_device_id') String? userDeviceId,@JsonKey(name: 'user_device_type') String? userDeviceType,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'linked_program_id') int? linkedProgramId,@JsonKey(name: 'linked_program_type') String? linkedProgramType
});




}
/// @nodoc
class _$UserTrackingModuleCopyWithImpl<$Res>
    implements $UserTrackingModuleCopyWith<$Res> {
  _$UserTrackingModuleCopyWithImpl(this._self, this._then);

  final UserTrackingModule _self;
  final $Res Function(UserTrackingModule) _then;

/// Create a copy of UserTrackingModule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? trackingModuleId = null,Object? moduleType = null,Object? translatedName = null,Object? translatedDescription = null,Object? executionStatus = null,Object? userDeviceId = freezed,Object? userDeviceType = freezed,Object? acquisitionType = null,Object? linkedProgramId = freezed,Object? linkedProgramType = freezed,}) {
  return _then(UserTrackingModule(
trackingModuleId: null == trackingModuleId ? _self.trackingModuleId : trackingModuleId // ignore: cast_nullable_to_non_nullable
as int,moduleType: null == moduleType ? _self.moduleType : moduleType // ignore: cast_nullable_to_non_nullable
as String,translatedName: null == translatedName ? _self.translatedName : translatedName // ignore: cast_nullable_to_non_nullable
as String,translatedDescription: null == translatedDescription ? _self.translatedDescription : translatedDescription // ignore: cast_nullable_to_non_nullable
as String,executionStatus: null == executionStatus ? _self.executionStatus : executionStatus // ignore: cast_nullable_to_non_nullable
as ExecutionStatus,userDeviceId: freezed == userDeviceId ? _self.userDeviceId : userDeviceId // ignore: cast_nullable_to_non_nullable
as String?,userDeviceType: freezed == userDeviceType ? _self.userDeviceType : userDeviceType // ignore: cast_nullable_to_non_nullable
as String?,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,linkedProgramId: freezed == linkedProgramId ? _self.linkedProgramId : linkedProgramId // ignore: cast_nullable_to_non_nullable
as int?,linkedProgramType: freezed == linkedProgramType ? _self.linkedProgramType : linkedProgramType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserTrackingModule].
extension UserTrackingModulePatterns on UserTrackingModule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserTrackingModule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserTrackingModule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserTrackingModule value)  $default,){
final _that = this;
switch (_that) {
case _UserTrackingModule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserTrackingModule value)?  $default,){
final _that = this;
switch (_that) {
case _UserTrackingModule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function(@JsonKey(name: 'tracking_module_id')  int trackingModuleId, @JsonKey(name: 'module_type')  String moduleType, @JsonKey(name: 'translated_name')  String translatedName, @JsonKey(name: 'translated_description')  String translatedDescription, @JsonKey(name: 'execution_status')  ExecutionStatus executionStatus, @JsonKey(name: 'user_device_id')  String? userDeviceId, @JsonKey(name: 'user_device_type')  String? userDeviceType, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'linked_program_id')  int? linkedProgramId, @JsonKey(name: 'linked_program_type')  String? linkedProgramType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserTrackingModule() when $default != null:
return $default(_that.trackingModuleId,_that.moduleType,_that.translatedName,_that.translatedDescription,_that.executionStatus,_that.userDeviceId,_that.userDeviceType,_that.acquisitionType,_that.linkedProgramId,_that.linkedProgramType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function(@JsonKey(name: 'tracking_module_id')  int trackingModuleId, @JsonKey(name: 'module_type')  String moduleType, @JsonKey(name: 'translated_name')  String translatedName, @JsonKey(name: 'translated_description')  String translatedDescription, @JsonKey(name: 'execution_status')  ExecutionStatus executionStatus, @JsonKey(name: 'user_device_id')  String? userDeviceId, @JsonKey(name: 'user_device_type')  String? userDeviceType, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'linked_program_id')  int? linkedProgramId, @JsonKey(name: 'linked_program_type')  String? linkedProgramType)  $default,) {final _that = this;
switch (_that) {
case _UserTrackingModule():
return $default(_that.trackingModuleId,_that.moduleType,_that.translatedName,_that.translatedDescription,_that.executionStatus,_that.userDeviceId,_that.userDeviceType,_that.acquisitionType,_that.linkedProgramId,_that.linkedProgramType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function(@JsonKey(name: 'tracking_module_id')  int trackingModuleId, @JsonKey(name: 'module_type')  String moduleType, @JsonKey(name: 'translated_name')  String translatedName, @JsonKey(name: 'translated_description')  String translatedDescription, @JsonKey(name: 'execution_status')  ExecutionStatus executionStatus, @JsonKey(name: 'user_device_id')  String? userDeviceId, @JsonKey(name: 'user_device_type')  String? userDeviceType, @JsonKey(name: 'acquisition_type')  String acquisitionType, @JsonKey(name: 'linked_program_id')  int? linkedProgramId, @JsonKey(name: 'linked_program_type')  String? linkedProgramType)?  $default,) {final _that = this;
switch (_that) {
case _UserTrackingModule() when $default != null:
return $default(_that.trackingModuleId,_that.moduleType,_that.translatedName,_that.translatedDescription,_that.executionStatus,_that.userDeviceId,_that.userDeviceType,_that.acquisitionType,_that.linkedProgramId,_that.linkedProgramType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserTrackingModule implements UserTrackingModule {
  const _UserTrackingModule({@JsonKey(name: 'tracking_module_id') required this.trackingModuleId, @JsonKey(name: 'module_type') required this.moduleType, @JsonKey(name: 'translated_name') required this.translatedName, @JsonKey(name: 'translated_description') required this.translatedDescription, @JsonKey(name: 'execution_status') required this.executionStatus, @JsonKey(name: 'user_device_id') this.userDeviceId, @JsonKey(name: 'user_device_type') this.userDeviceType, @JsonKey(name: 'acquisition_type') this.acquisitionType = 'free_included', @JsonKey(name: 'linked_program_id') this.linkedProgramId, @JsonKey(name: 'linked_program_type') this.linkedProgramType});
  factory _UserTrackingModule.fromJson(Map<String, dynamic> json) => _$UserTrackingModuleFromJson(json);

@override@JsonKey(name: 'tracking_module_id') final  int trackingModuleId;
@override@JsonKey(name: 'module_type') final  String moduleType;
@override@JsonKey(name: 'translated_name') final  String translatedName;
@override@JsonKey(name: 'translated_description') final  String translatedDescription;
@override@JsonKey(name: 'execution_status') final  ExecutionStatus executionStatus;
@override@JsonKey(name: 'user_device_id') final  String? userDeviceId;
@override@JsonKey(name: 'user_device_type') final  String? userDeviceType;
@override@JsonKey(name: 'acquisition_type') final  String acquisitionType;
@override@JsonKey(name: 'linked_program_id') final  int? linkedProgramId;
@override@JsonKey(name: 'linked_program_type') final  String? linkedProgramType;

/// Create a copy of UserTrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserTrackingModuleCopyWith<_UserTrackingModule> get copyWith => __$UserTrackingModuleCopyWithImpl<_UserTrackingModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserTrackingModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserTrackingModule&&(identical(other.trackingModuleId, trackingModuleId) || other.trackingModuleId == trackingModuleId)&&(identical(other.moduleType, moduleType) || other.moduleType == moduleType)&&(identical(other.translatedName, translatedName) || other.translatedName == translatedName)&&(identical(other.translatedDescription, translatedDescription) || other.translatedDescription == translatedDescription)&&(identical(other.executionStatus, executionStatus) || other.executionStatus == executionStatus)&&(identical(other.userDeviceId, userDeviceId) || other.userDeviceId == userDeviceId)&&(identical(other.userDeviceType, userDeviceType) || other.userDeviceType == userDeviceType)&&(identical(other.acquisitionType, acquisitionType) || other.acquisitionType == acquisitionType)&&(identical(other.linkedProgramId, linkedProgramId) || other.linkedProgramId == linkedProgramId)&&(identical(other.linkedProgramType, linkedProgramType) || other.linkedProgramType == linkedProgramType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,trackingModuleId,moduleType,translatedName,translatedDescription,executionStatus,userDeviceId,userDeviceType,acquisitionType,linkedProgramId,linkedProgramType);
}

@override
String toString() {
    return 'UserTrackingModule(trackingModuleId: $trackingModuleId, moduleType: $moduleType, translatedName: $translatedName, translatedDescription: $translatedDescription, executionStatus: $executionStatus, userDeviceId: $userDeviceId, userDeviceType: $userDeviceType, acquisitionType: $acquisitionType, linkedProgramId: $linkedProgramId, linkedProgramType: $linkedProgramType)';
}


}

/// @nodoc
abstract mixin class _$UserTrackingModuleCopyWith<$Res> implements $UserTrackingModuleCopyWith<$Res> {
  factory _$UserTrackingModuleCopyWith(_UserTrackingModule value, $Res Function(_UserTrackingModule) _then) = __$UserTrackingModuleCopyWithImpl;
@override @useResult
$Res call({
@JsonKey(name: 'tracking_module_id') int trackingModuleId,@JsonKey(name: 'module_type') String moduleType,@JsonKey(name: 'translated_name') String translatedName,@JsonKey(name: 'translated_description') String translatedDescription,@JsonKey(name: 'execution_status') ExecutionStatus executionStatus,@JsonKey(name: 'user_device_id') String? userDeviceId,@JsonKey(name: 'user_device_type') String? userDeviceType,@JsonKey(name: 'acquisition_type') String acquisitionType,@JsonKey(name: 'linked_program_id') int? linkedProgramId,@JsonKey(name: 'linked_program_type') String? linkedProgramType
});




}
/// @nodoc
class __$UserTrackingModuleCopyWithImpl<$Res>
    implements _$UserTrackingModuleCopyWith<$Res> {
  __$UserTrackingModuleCopyWithImpl(this._self, this._then);

  final _UserTrackingModule _self;
  final $Res Function(_UserTrackingModule) _then;

/// Create a copy of UserTrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? trackingModuleId = null,Object? moduleType = null,Object? translatedName = null,Object? translatedDescription = null,Object? executionStatus = null,Object? userDeviceId = freezed,Object? userDeviceType = freezed,Object? acquisitionType = null,Object? linkedProgramId = freezed,Object? linkedProgramType = freezed,}) {
  return _then(_UserTrackingModule(
trackingModuleId: null == trackingModuleId ? _self.trackingModuleId : trackingModuleId // ignore: cast_nullable_to_non_nullable
as int,moduleType: null == moduleType ? _self.moduleType : moduleType // ignore: cast_nullable_to_non_nullable
as String,translatedName: null == translatedName ? _self.translatedName : translatedName // ignore: cast_nullable_to_non_nullable
as String,translatedDescription: null == translatedDescription ? _self.translatedDescription : translatedDescription // ignore: cast_nullable_to_non_nullable
as String,executionStatus: null == executionStatus ? _self.executionStatus : executionStatus // ignore: cast_nullable_to_non_nullable
as ExecutionStatus,userDeviceId: freezed == userDeviceId ? _self.userDeviceId : userDeviceId // ignore: cast_nullable_to_non_nullable
as String?,userDeviceType: freezed == userDeviceType ? _self.userDeviceType : userDeviceType // ignore: cast_nullable_to_non_nullable
as String?,acquisitionType: null == acquisitionType ? _self.acquisitionType : acquisitionType // ignore: cast_nullable_to_non_nullable
as String,linkedProgramId: freezed == linkedProgramId ? _self.linkedProgramId : linkedProgramId // ignore: cast_nullable_to_non_nullable
as int?,linkedProgramType: freezed == linkedProgramType ? _self.linkedProgramType : linkedProgramType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
