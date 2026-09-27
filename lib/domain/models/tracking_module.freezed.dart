// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'tracking_module.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
TrackingModule _$TrackingModuleFromJson(
  Map<String, dynamic> json
) {
        switch (json['module_type']) {
                  case 'BasicTrackingModule':
          return BasicTrackingModule.fromJson(
            json
          );
                case 'AdditionalTrackingModule':
          return AdditionalTrackingModule.fromJson(
            json
          );
                case 'SelfAssessment':
          return SelfAssessment.fromJson(
            json
          );
                case 'SmartDeviceTrackModule':
          return SmartDeviceTrackModule.fromJson(
            json
          );
                case 'MedicalDeviceTrackModule':
          return MedicalDeviceTrackModule.fromJson(
            json
          );
        
          default:
            throw CheckedFromJsonException(
  json,
  'module_type',
  'TrackingModule',
  'Invalid union type "${json['module_type']}"!'
);
        }
      
}

/// @nodoc
mixin _$TrackingModule {

 int get id; int? get improvPathId; int? get improvProgramId; int? get fitnessProgramId; String get name; String get description; bool get isActive;
/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TrackingModuleCopyWith<TrackingModule> get copyWith => _$TrackingModuleCopyWithImpl<TrackingModule>(this as TrackingModule, _$identity);

  /// Serializes this TrackingModule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TrackingModule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TrackingModule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.improvPathId, _this.improvPathId) || other.improvPathId == _this.improvPathId)&&(identical(other.improvProgramId, _this.improvProgramId) || other.improvProgramId == _this.improvProgramId)&&(identical(other.fitnessProgramId, _this.fitnessProgramId) || other.fitnessProgramId == _this.fitnessProgramId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TrackingModule;
  return Object.hash(runtimeType,_this.id,_this.improvPathId,_this.improvProgramId,_this.fitnessProgramId,_this.name,_this.description,_this.isActive);
}

@override
String toString() {
  final _this = this as TrackingModule;
  return 'TrackingModule(id: ${_this.id}, improvPathId: ${_this.improvPathId}, improvProgramId: ${_this.improvProgramId}, fitnessProgramId: ${_this.fitnessProgramId}, name: ${_this.name}, description: ${_this.description}, isActive: ${_this.isActive})';
}


}

/// @nodoc
abstract mixin class $TrackingModuleCopyWith<$Res>  {
  factory $TrackingModuleCopyWith(TrackingModule value, $Res Function(TrackingModule) _then) = _$TrackingModuleCopyWithImpl;
@useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description, bool isActive
});




}
/// @nodoc
class _$TrackingModuleCopyWithImpl<$Res>
    implements $TrackingModuleCopyWith<$Res> {
  _$TrackingModuleCopyWithImpl(this._self, this._then);

  final TrackingModule _self;
  final $Res Function(TrackingModule) _then;

/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? isActive = null,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [TrackingModule].
extension TrackingModulePatterns on TrackingModule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( BasicTrackingModule value)?  basic,TResult Function( AdditionalTrackingModule value)?  additional,TResult Function( SelfAssessment value)?  selfAssessment,TResult Function( SmartDeviceTrackModule value)?  smartDevice,TResult Function( MedicalDeviceTrackModule value)?  medicalDevice,required TResult orElse(),}){
final _that = this;
switch (_that) {
case BasicTrackingModule() when basic != null:
return basic(_that);case AdditionalTrackingModule() when additional != null:
return additional(_that);case SelfAssessment() when selfAssessment != null:
return selfAssessment(_that);case SmartDeviceTrackModule() when smartDevice != null:
return smartDevice(_that);case MedicalDeviceTrackModule() when medicalDevice != null:
return medicalDevice(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( BasicTrackingModule value)  basic,required TResult Function( AdditionalTrackingModule value)  additional,required TResult Function( SelfAssessment value)  selfAssessment,required TResult Function( SmartDeviceTrackModule value)  smartDevice,required TResult Function( MedicalDeviceTrackModule value)  medicalDevice,}){
final _that = this;
switch (_that) {
case BasicTrackingModule():
return basic(_that);case AdditionalTrackingModule():
return additional(_that);case SelfAssessment():
return selfAssessment(_that);case SmartDeviceTrackModule():
return smartDevice(_that);case MedicalDeviceTrackModule():
return medicalDevice(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( BasicTrackingModule value)?  basic,TResult? Function( AdditionalTrackingModule value)?  additional,TResult? Function( SelfAssessment value)?  selfAssessment,TResult? Function( SmartDeviceTrackModule value)?  smartDevice,TResult? Function( MedicalDeviceTrackModule value)?  medicalDevice,}){
final _that = this;
switch (_that) {
case BasicTrackingModule() when basic != null:
return basic(_that);case AdditionalTrackingModule() when additional != null:
return additional(_that);case SelfAssessment() when selfAssessment != null:
return selfAssessment(_that);case SmartDeviceTrackModule() when smartDevice != null:
return smartDevice(_that);case MedicalDeviceTrackModule() when medicalDevice != null:
return medicalDevice(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)?  basic,TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)?  additional,TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)?  selfAssessment,TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive,  String? deviceId,  String? deviceType)?  smartDevice,TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive,  String? deviceId,  String? medicalMetricType)?  medicalDevice,required TResult orElse(),}) {final _that = this;
switch (_that) {
case BasicTrackingModule() when basic != null:
return basic(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case AdditionalTrackingModule() when additional != null:
return additional(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case SelfAssessment() when selfAssessment != null:
return selfAssessment(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case SmartDeviceTrackModule() when smartDevice != null:
return smartDevice(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive,_that.deviceId,_that.deviceType);case MedicalDeviceTrackModule() when medicalDevice != null:
return medicalDevice(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive,_that.deviceId,_that.medicalMetricType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)  basic,required TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)  additional,required TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)  selfAssessment,required TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive,  String? deviceId,  String? deviceType)  smartDevice,required TResult Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive,  String? deviceId,  String? medicalMetricType)  medicalDevice,}) {final _that = this;
switch (_that) {
case BasicTrackingModule():
return basic(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case AdditionalTrackingModule():
return additional(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case SelfAssessment():
return selfAssessment(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case SmartDeviceTrackModule():
return smartDevice(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive,_that.deviceId,_that.deviceType);case MedicalDeviceTrackModule():
return medicalDevice(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive,_that.deviceId,_that.medicalMetricType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)?  basic,TResult? Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)?  additional,TResult? Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive)?  selfAssessment,TResult? Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive,  String? deviceId,  String? deviceType)?  smartDevice,TResult? Function( int id,  int? improvPathId,  int? improvProgramId,  int? fitnessProgramId,  String name,  String description,  bool isActive,  String? deviceId,  String? medicalMetricType)?  medicalDevice,}) {final _that = this;
switch (_that) {
case BasicTrackingModule() when basic != null:
return basic(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case AdditionalTrackingModule() when additional != null:
return additional(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case SelfAssessment() when selfAssessment != null:
return selfAssessment(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive);case SmartDeviceTrackModule() when smartDevice != null:
return smartDevice(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive,_that.deviceId,_that.deviceType);case MedicalDeviceTrackModule() when medicalDevice != null:
return medicalDevice(_that.id,_that.improvPathId,_that.improvProgramId,_that.fitnessProgramId,_that.name,_that.description,_that.isActive,_that.deviceId,_that.medicalMetricType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class BasicTrackingModule implements TrackingModule {
  const BasicTrackingModule({required this.id, this.improvPathId, this.improvProgramId, this.fitnessProgramId, required this.name, required this.description, this.isActive = true,  String? $type}): $type = $type ?? 'BasicTrackingModule';
  factory BasicTrackingModule.fromJson(Map<String, dynamic> json) => _$BasicTrackingModuleFromJson(json);

@override final  int id;
@override final  int? improvPathId;
@override final  int? improvProgramId;
@override final  int? fitnessProgramId;
@override final  String name;
@override final  String description;
@override@JsonKey() final  bool isActive;

@JsonKey(name: 'module_type')
final String $type;


/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BasicTrackingModuleCopyWith<BasicTrackingModule> get copyWith => _$BasicTrackingModuleCopyWithImpl<BasicTrackingModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$BasicTrackingModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is BasicTrackingModule&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,improvProgramId,fitnessProgramId,name,description,isActive);
}

@override
String toString() {
    return 'TrackingModule.basic(id: $id, improvPathId: $improvPathId, improvProgramId: $improvProgramId, fitnessProgramId: $fitnessProgramId, name: $name, description: $description, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $BasicTrackingModuleCopyWith<$Res> implements $TrackingModuleCopyWith<$Res> {
  factory $BasicTrackingModuleCopyWith(BasicTrackingModule value, $Res Function(BasicTrackingModule) _then) = _$BasicTrackingModuleCopyWithImpl;
@override @useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description, bool isActive
});




}
/// @nodoc
class _$BasicTrackingModuleCopyWithImpl<$Res>
    implements $BasicTrackingModuleCopyWith<$Res> {
  _$BasicTrackingModuleCopyWithImpl(this._self, this._then);

  final BasicTrackingModule _self;
  final $Res Function(BasicTrackingModule) _then;

/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? isActive = null,}) {
  return _then(BasicTrackingModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class AdditionalTrackingModule implements TrackingModule {
  const AdditionalTrackingModule({required this.id, this.improvPathId, this.improvProgramId, this.fitnessProgramId, required this.name, required this.description, this.isActive = false,  String? $type}): $type = $type ?? 'AdditionalTrackingModule';
  factory AdditionalTrackingModule.fromJson(Map<String, dynamic> json) => _$AdditionalTrackingModuleFromJson(json);

@override final  int id;
@override final  int? improvPathId;
@override final  int? improvProgramId;
@override final  int? fitnessProgramId;
@override final  String name;
@override final  String description;
@override@JsonKey() final  bool isActive;

@JsonKey(name: 'module_type')
final String $type;


/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AdditionalTrackingModuleCopyWith<AdditionalTrackingModule> get copyWith => _$AdditionalTrackingModuleCopyWithImpl<AdditionalTrackingModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AdditionalTrackingModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is AdditionalTrackingModule&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,improvProgramId,fitnessProgramId,name,description,isActive);
}

@override
String toString() {
    return 'TrackingModule.additional(id: $id, improvPathId: $improvPathId, improvProgramId: $improvProgramId, fitnessProgramId: $fitnessProgramId, name: $name, description: $description, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $AdditionalTrackingModuleCopyWith<$Res> implements $TrackingModuleCopyWith<$Res> {
  factory $AdditionalTrackingModuleCopyWith(AdditionalTrackingModule value, $Res Function(AdditionalTrackingModule) _then) = _$AdditionalTrackingModuleCopyWithImpl;
@override @useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description, bool isActive
});




}
/// @nodoc
class _$AdditionalTrackingModuleCopyWithImpl<$Res>
    implements $AdditionalTrackingModuleCopyWith<$Res> {
  _$AdditionalTrackingModuleCopyWithImpl(this._self, this._then);

  final AdditionalTrackingModule _self;
  final $Res Function(AdditionalTrackingModule) _then;

/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? isActive = null,}) {
  return _then(AdditionalTrackingModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SelfAssessment implements TrackingModule {
  const SelfAssessment({required this.id, this.improvPathId, this.improvProgramId, this.fitnessProgramId, required this.name, required this.description, this.isActive = false,  String? $type}): $type = $type ?? 'SelfAssessment';
  factory SelfAssessment.fromJson(Map<String, dynamic> json) => _$SelfAssessmentFromJson(json);

@override final  int id;
@override final  int? improvPathId;
@override final  int? improvProgramId;
@override final  int? fitnessProgramId;
@override final  String name;
@override final  String description;
@override@JsonKey() final  bool isActive;

@JsonKey(name: 'module_type')
final String $type;


/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SelfAssessmentCopyWith<SelfAssessment> get copyWith => _$SelfAssessmentCopyWithImpl<SelfAssessment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SelfAssessmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SelfAssessment&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isActive, isActive) || other.isActive == isActive));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,improvProgramId,fitnessProgramId,name,description,isActive);
}

@override
String toString() {
    return 'TrackingModule.selfAssessment(id: $id, improvPathId: $improvPathId, improvProgramId: $improvProgramId, fitnessProgramId: $fitnessProgramId, name: $name, description: $description, isActive: $isActive)';
}


}

/// @nodoc
abstract mixin class $SelfAssessmentCopyWith<$Res> implements $TrackingModuleCopyWith<$Res> {
  factory $SelfAssessmentCopyWith(SelfAssessment value, $Res Function(SelfAssessment) _then) = _$SelfAssessmentCopyWithImpl;
@override @useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description, bool isActive
});




}
/// @nodoc
class _$SelfAssessmentCopyWithImpl<$Res>
    implements $SelfAssessmentCopyWith<$Res> {
  _$SelfAssessmentCopyWithImpl(this._self, this._then);

  final SelfAssessment _self;
  final $Res Function(SelfAssessment) _then;

/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? isActive = null,}) {
  return _then(SelfAssessment(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
@JsonSerializable()

class SmartDeviceTrackModule implements TrackingModule {
  const SmartDeviceTrackModule({required this.id, this.improvPathId, this.improvProgramId, this.fitnessProgramId, required this.name, required this.description, this.isActive = false, this.deviceId, this.deviceType,  String? $type}): $type = $type ?? 'SmartDeviceTrackModule';
  factory SmartDeviceTrackModule.fromJson(Map<String, dynamic> json) => _$SmartDeviceTrackModuleFromJson(json);

@override final  int id;
@override final  int? improvPathId;
@override final  int? improvProgramId;
@override final  int? fitnessProgramId;
@override final  String name;
@override final  String description;
@override@JsonKey() final  bool isActive;
 final  String? deviceId;
 final  String? deviceType;

@JsonKey(name: 'module_type')
final String $type;


/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SmartDeviceTrackModuleCopyWith<SmartDeviceTrackModule> get copyWith => _$SmartDeviceTrackModuleCopyWithImpl<SmartDeviceTrackModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$SmartDeviceTrackModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is SmartDeviceTrackModule&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.deviceType, deviceType) || other.deviceType == deviceType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,improvProgramId,fitnessProgramId,name,description,isActive,deviceId,deviceType);
}

@override
String toString() {
    return 'TrackingModule.smartDevice(id: $id, improvPathId: $improvPathId, improvProgramId: $improvProgramId, fitnessProgramId: $fitnessProgramId, name: $name, description: $description, isActive: $isActive, deviceId: $deviceId, deviceType: $deviceType)';
}


}

/// @nodoc
abstract mixin class $SmartDeviceTrackModuleCopyWith<$Res> implements $TrackingModuleCopyWith<$Res> {
  factory $SmartDeviceTrackModuleCopyWith(SmartDeviceTrackModule value, $Res Function(SmartDeviceTrackModule) _then) = _$SmartDeviceTrackModuleCopyWithImpl;
@override @useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description, bool isActive, String? deviceId, String? deviceType
});




}
/// @nodoc
class _$SmartDeviceTrackModuleCopyWithImpl<$Res>
    implements $SmartDeviceTrackModuleCopyWith<$Res> {
  _$SmartDeviceTrackModuleCopyWithImpl(this._self, this._then);

  final SmartDeviceTrackModule _self;
  final $Res Function(SmartDeviceTrackModule) _then;

/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? isActive = null,Object? deviceId = freezed,Object? deviceType = freezed,}) {
  return _then(SmartDeviceTrackModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,deviceType: freezed == deviceType ? _self.deviceType : deviceType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

/// @nodoc
@JsonSerializable()

class MedicalDeviceTrackModule implements TrackingModule {
  const MedicalDeviceTrackModule({required this.id, this.improvPathId, this.improvProgramId, this.fitnessProgramId, required this.name, required this.description, this.isActive = false, this.deviceId, this.medicalMetricType,  String? $type}): $type = $type ?? 'MedicalDeviceTrackModule';
  factory MedicalDeviceTrackModule.fromJson(Map<String, dynamic> json) => _$MedicalDeviceTrackModuleFromJson(json);

@override final  int id;
@override final  int? improvPathId;
@override final  int? improvProgramId;
@override final  int? fitnessProgramId;
@override final  String name;
@override final  String description;
@override@JsonKey() final  bool isActive;
 final  String? deviceId;
 final  String? medicalMetricType;

@JsonKey(name: 'module_type')
final String $type;


/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MedicalDeviceTrackModuleCopyWith<MedicalDeviceTrackModule> get copyWith => _$MedicalDeviceTrackModuleCopyWithImpl<MedicalDeviceTrackModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$MedicalDeviceTrackModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is MedicalDeviceTrackModule&&(identical(other.id, id) || other.id == id)&&(identical(other.improvPathId, improvPathId) || other.improvPathId == improvPathId)&&(identical(other.improvProgramId, improvProgramId) || other.improvProgramId == improvProgramId)&&(identical(other.fitnessProgramId, fitnessProgramId) || other.fitnessProgramId == fitnessProgramId)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.medicalMetricType, medicalMetricType) || other.medicalMetricType == medicalMetricType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,improvPathId,improvProgramId,fitnessProgramId,name,description,isActive,deviceId,medicalMetricType);
}

@override
String toString() {
    return 'TrackingModule.medicalDevice(id: $id, improvPathId: $improvPathId, improvProgramId: $improvProgramId, fitnessProgramId: $fitnessProgramId, name: $name, description: $description, isActive: $isActive, deviceId: $deviceId, medicalMetricType: $medicalMetricType)';
}


}

/// @nodoc
abstract mixin class $MedicalDeviceTrackModuleCopyWith<$Res> implements $TrackingModuleCopyWith<$Res> {
  factory $MedicalDeviceTrackModuleCopyWith(MedicalDeviceTrackModule value, $Res Function(MedicalDeviceTrackModule) _then) = _$MedicalDeviceTrackModuleCopyWithImpl;
@override @useResult
$Res call({
 int id, int? improvPathId, int? improvProgramId, int? fitnessProgramId, String name, String description, bool isActive, String? deviceId, String? medicalMetricType
});




}
/// @nodoc
class _$MedicalDeviceTrackModuleCopyWithImpl<$Res>
    implements $MedicalDeviceTrackModuleCopyWith<$Res> {
  _$MedicalDeviceTrackModuleCopyWithImpl(this._self, this._then);

  final MedicalDeviceTrackModule _self;
  final $Res Function(MedicalDeviceTrackModule) _then;

/// Create a copy of TrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? improvPathId = freezed,Object? improvProgramId = freezed,Object? fitnessProgramId = freezed,Object? name = null,Object? description = null,Object? isActive = null,Object? deviceId = freezed,Object? medicalMetricType = freezed,}) {
  return _then(MedicalDeviceTrackModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,improvPathId: freezed == improvPathId ? _self.improvPathId : improvPathId // ignore: cast_nullable_to_non_nullable
as int?,improvProgramId: freezed == improvProgramId ? _self.improvProgramId : improvProgramId // ignore: cast_nullable_to_non_nullable
as int?,fitnessProgramId: freezed == fitnessProgramId ? _self.fitnessProgramId : fitnessProgramId // ignore: cast_nullable_to_non_nullable
as int?,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,deviceId: freezed == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String?,medicalMetricType: freezed == medicalMetricType ? _self.medicalMetricType : medicalMetricType // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
