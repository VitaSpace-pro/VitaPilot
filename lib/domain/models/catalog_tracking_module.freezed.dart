// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'catalog_tracking_module.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CatalogTrackingModule {

 int get id;@JsonKey(name: 'module_type') String get moduleType;@JsonKey(name: 'catalog_status') CatalogStatus get catalogStatus; double get price;@JsonKey(name: 'thumbnail_url') String? get thumbnailUrl;@JsonKey(name: 'translated_name') String get translatedName;@JsonKey(name: 'translated_description') String get translatedDescription;
/// Create a copy of CatalogTrackingModule
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CatalogTrackingModuleCopyWith<CatalogTrackingModule> get copyWith => _$CatalogTrackingModuleCopyWithImpl<CatalogTrackingModule>(this as CatalogTrackingModule, _$identity);

  /// Serializes this CatalogTrackingModule to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as CatalogTrackingModule;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CatalogTrackingModule&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.moduleType, _this.moduleType) || other.moduleType == _this.moduleType)&&(identical(other.catalogStatus, _this.catalogStatus) || other.catalogStatus == _this.catalogStatus)&&(identical(other.price, _this.price) || other.price == _this.price)&&(identical(other.thumbnailUrl, _this.thumbnailUrl) || other.thumbnailUrl == _this.thumbnailUrl)&&(identical(other.translatedName, _this.translatedName) || other.translatedName == _this.translatedName)&&(identical(other.translatedDescription, _this.translatedDescription) || other.translatedDescription == _this.translatedDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as CatalogTrackingModule;
  return Object.hash(runtimeType,_this.id,_this.moduleType,_this.catalogStatus,_this.price,_this.thumbnailUrl,_this.translatedName,_this.translatedDescription);
}

@override
String toString() {
  final _this = this as CatalogTrackingModule;
  return 'CatalogTrackingModule(id: ${_this.id}, moduleType: ${_this.moduleType}, catalogStatus: ${_this.catalogStatus}, price: ${_this.price}, thumbnailUrl: ${_this.thumbnailUrl}, translatedName: ${_this.translatedName}, translatedDescription: ${_this.translatedDescription})';
}


}

/// @nodoc
abstract mixin class $CatalogTrackingModuleCopyWith<$Res>  {
  factory $CatalogTrackingModuleCopyWith(CatalogTrackingModule value, $Res Function(CatalogTrackingModule) _then) = _$CatalogTrackingModuleCopyWithImpl;
@useResult
$Res call({
 int id,@JsonKey(name: 'module_type') String moduleType,@JsonKey(name: 'catalog_status') CatalogStatus catalogStatus, double price,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'translated_name') String translatedName,@JsonKey(name: 'translated_description') String translatedDescription
});




}
/// @nodoc
class _$CatalogTrackingModuleCopyWithImpl<$Res>
    implements $CatalogTrackingModuleCopyWith<$Res> {
  _$CatalogTrackingModuleCopyWithImpl(this._self, this._then);

  final CatalogTrackingModule _self;
  final $Res Function(CatalogTrackingModule) _then;

/// Create a copy of CatalogTrackingModule
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? moduleType = null,Object? catalogStatus = null,Object? price = null,Object? thumbnailUrl = freezed,Object? translatedName = null,Object? translatedDescription = null,}) {
  return _then(CatalogTrackingModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,moduleType: null == moduleType ? _self.moduleType : moduleType // ignore: cast_nullable_to_non_nullable
as String,catalogStatus: null == catalogStatus ? _self.catalogStatus : catalogStatus // ignore: cast_nullable_to_non_nullable
as CatalogStatus,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,translatedName: null == translatedName ? _self.translatedName : translatedName // ignore: cast_nullable_to_non_nullable
as String,translatedDescription: null == translatedDescription ? _self.translatedDescription : translatedDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [CatalogTrackingModule].
extension CatalogTrackingModulePatterns on CatalogTrackingModule {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CatalogTrackingModule value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CatalogTrackingModule() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CatalogTrackingModule value)  $default,){
final _that = this;
switch (_that) {
case _CatalogTrackingModule():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CatalogTrackingModule value)?  $default,){
final _that = this;
switch (_that) {
case _CatalogTrackingModule() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'module_type')  String moduleType, @JsonKey(name: 'catalog_status')  CatalogStatus catalogStatus,  double price, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'translated_name')  String translatedName, @JsonKey(name: 'translated_description')  String translatedDescription)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CatalogTrackingModule() when $default != null:
return $default(_that.id,_that.moduleType,_that.catalogStatus,_that.price,_that.thumbnailUrl,_that.translatedName,_that.translatedDescription);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id, @JsonKey(name: 'module_type')  String moduleType, @JsonKey(name: 'catalog_status')  CatalogStatus catalogStatus,  double price, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'translated_name')  String translatedName, @JsonKey(name: 'translated_description')  String translatedDescription)  $default,) {final _that = this;
switch (_that) {
case _CatalogTrackingModule():
return $default(_that.id,_that.moduleType,_that.catalogStatus,_that.price,_that.thumbnailUrl,_that.translatedName,_that.translatedDescription);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id, @JsonKey(name: 'module_type')  String moduleType, @JsonKey(name: 'catalog_status')  CatalogStatus catalogStatus,  double price, @JsonKey(name: 'thumbnail_url')  String? thumbnailUrl, @JsonKey(name: 'translated_name')  String translatedName, @JsonKey(name: 'translated_description')  String translatedDescription)?  $default,) {final _that = this;
switch (_that) {
case _CatalogTrackingModule() when $default != null:
return $default(_that.id,_that.moduleType,_that.catalogStatus,_that.price,_that.thumbnailUrl,_that.translatedName,_that.translatedDescription);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CatalogTrackingModule extends CatalogTrackingModule {
  const _CatalogTrackingModule({required this.id, @JsonKey(name: 'module_type') required this.moduleType, @JsonKey(name: 'catalog_status') required this.catalogStatus, required this.price, @JsonKey(name: 'thumbnail_url') this.thumbnailUrl, @JsonKey(name: 'translated_name') required this.translatedName, @JsonKey(name: 'translated_description') required this.translatedDescription}): super._();
  factory _CatalogTrackingModule.fromJson(Map<String, dynamic> json) => _$CatalogTrackingModuleFromJson(json);

@override final  int id;
@override@JsonKey(name: 'module_type') final  String moduleType;
@override@JsonKey(name: 'catalog_status') final  CatalogStatus catalogStatus;
@override final  double price;
@override@JsonKey(name: 'thumbnail_url') final  String? thumbnailUrl;
@override@JsonKey(name: 'translated_name') final  String translatedName;
@override@JsonKey(name: 'translated_description') final  String translatedDescription;

/// Create a copy of CatalogTrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CatalogTrackingModuleCopyWith<_CatalogTrackingModule> get copyWith => __$CatalogTrackingModuleCopyWithImpl<_CatalogTrackingModule>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CatalogTrackingModuleToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CatalogTrackingModule&&(identical(other.id, id) || other.id == id)&&(identical(other.moduleType, moduleType) || other.moduleType == moduleType)&&(identical(other.catalogStatus, catalogStatus) || other.catalogStatus == catalogStatus)&&(identical(other.price, price) || other.price == price)&&(identical(other.thumbnailUrl, thumbnailUrl) || other.thumbnailUrl == thumbnailUrl)&&(identical(other.translatedName, translatedName) || other.translatedName == translatedName)&&(identical(other.translatedDescription, translatedDescription) || other.translatedDescription == translatedDescription));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,moduleType,catalogStatus,price,thumbnailUrl,translatedName,translatedDescription);
}

@override
String toString() {
    return 'CatalogTrackingModule(id: $id, moduleType: $moduleType, catalogStatus: $catalogStatus, price: $price, thumbnailUrl: $thumbnailUrl, translatedName: $translatedName, translatedDescription: $translatedDescription)';
}


}

/// @nodoc
abstract mixin class _$CatalogTrackingModuleCopyWith<$Res> implements $CatalogTrackingModuleCopyWith<$Res> {
  factory _$CatalogTrackingModuleCopyWith(_CatalogTrackingModule value, $Res Function(_CatalogTrackingModule) _then) = __$CatalogTrackingModuleCopyWithImpl;
@override @useResult
$Res call({
 int id,@JsonKey(name: 'module_type') String moduleType,@JsonKey(name: 'catalog_status') CatalogStatus catalogStatus, double price,@JsonKey(name: 'thumbnail_url') String? thumbnailUrl,@JsonKey(name: 'translated_name') String translatedName,@JsonKey(name: 'translated_description') String translatedDescription
});




}
/// @nodoc
class __$CatalogTrackingModuleCopyWithImpl<$Res>
    implements _$CatalogTrackingModuleCopyWith<$Res> {
  __$CatalogTrackingModuleCopyWithImpl(this._self, this._then);

  final _CatalogTrackingModule _self;
  final $Res Function(_CatalogTrackingModule) _then;

/// Create a copy of CatalogTrackingModule
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? moduleType = null,Object? catalogStatus = null,Object? price = null,Object? thumbnailUrl = freezed,Object? translatedName = null,Object? translatedDescription = null,}) {
  return _then(_CatalogTrackingModule(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,moduleType: null == moduleType ? _self.moduleType : moduleType // ignore: cast_nullable_to_non_nullable
as String,catalogStatus: null == catalogStatus ? _self.catalogStatus : catalogStatus // ignore: cast_nullable_to_non_nullable
as CatalogStatus,price: null == price ? _self.price : price // ignore: cast_nullable_to_non_nullable
as double,thumbnailUrl: freezed == thumbnailUrl ? _self.thumbnailUrl : thumbnailUrl // ignore: cast_nullable_to_non_nullable
as String?,translatedName: null == translatedName ? _self.translatedName : translatedName // ignore: cast_nullable_to_non_nullable
as String,translatedDescription: null == translatedDescription ? _self.translatedDescription : translatedDescription // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
