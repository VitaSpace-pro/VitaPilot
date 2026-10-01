// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'localized_media_attachment.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$LocalizedMediaAttachment {

 MediaType get type; Map<String, String> get urls; Map<String, String>? get thumbnailUrls;
/// Create a copy of LocalizedMediaAttachment
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$LocalizedMediaAttachmentCopyWith<LocalizedMediaAttachment> get copyWith => _$LocalizedMediaAttachmentCopyWithImpl<LocalizedMediaAttachment>(this as LocalizedMediaAttachment, _$identity);

  /// Serializes this LocalizedMediaAttachment to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as LocalizedMediaAttachment;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LocalizedMediaAttachment&&(identical(other.type, _this.type) || other.type == _this.type)&&const DeepCollectionEquality().equals(other.urls, _this.urls)&&const DeepCollectionEquality().equals(other.thumbnailUrls, _this.thumbnailUrls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as LocalizedMediaAttachment;
  return Object.hash(runtimeType,_this.type,const DeepCollectionEquality().hash(_this.urls),const DeepCollectionEquality().hash(_this.thumbnailUrls));
}

@override
String toString() {
  final _this = this as LocalizedMediaAttachment;
  return 'LocalizedMediaAttachment(type: ${_this.type}, urls: ${_this.urls}, thumbnailUrls: ${_this.thumbnailUrls})';
}


}

/// @nodoc
abstract mixin class $LocalizedMediaAttachmentCopyWith<$Res>  {
  factory $LocalizedMediaAttachmentCopyWith(LocalizedMediaAttachment value, $Res Function(LocalizedMediaAttachment) _then) = _$LocalizedMediaAttachmentCopyWithImpl;
@useResult
$Res call({
 MediaType type, Map<String, String> urls, Map<String, String>? thumbnailUrls
});




}
/// @nodoc
class _$LocalizedMediaAttachmentCopyWithImpl<$Res>
    implements $LocalizedMediaAttachmentCopyWith<$Res> {
  _$LocalizedMediaAttachmentCopyWithImpl(this._self, this._then);

  final LocalizedMediaAttachment _self;
  final $Res Function(LocalizedMediaAttachment) _then;

/// Create a copy of LocalizedMediaAttachment
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? type = null,Object? urls = null,Object? thumbnailUrls = freezed,}) {
  return _then(LocalizedMediaAttachment(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,urls: null == urls ? _self.urls : urls // ignore: cast_nullable_to_non_nullable
as Map<String, String>,thumbnailUrls: freezed == thumbnailUrls ? _self.thumbnailUrls : thumbnailUrls // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}

}


/// Adds pattern-matching-related methods to [LocalizedMediaAttachment].
extension LocalizedMediaAttachmentPatterns on LocalizedMediaAttachment {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _LocalizedMediaAttachment value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LocalizedMediaAttachment() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _LocalizedMediaAttachment value)  $default,){
final _that = this;
switch (_that) {
case _LocalizedMediaAttachment():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _LocalizedMediaAttachment value)?  $default,){
final _that = this;
switch (_that) {
case _LocalizedMediaAttachment() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( MediaType type,  Map<String, String> urls,  Map<String, String>? thumbnailUrls)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _LocalizedMediaAttachment() when $default != null:
return $default(_that.type,_that.urls,_that.thumbnailUrls);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( MediaType type,  Map<String, String> urls,  Map<String, String>? thumbnailUrls)  $default,) {final _that = this;
switch (_that) {
case _LocalizedMediaAttachment():
return $default(_that.type,_that.urls,_that.thumbnailUrls);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( MediaType type,  Map<String, String> urls,  Map<String, String>? thumbnailUrls)?  $default,) {final _that = this;
switch (_that) {
case _LocalizedMediaAttachment() when $default != null:
return $default(_that.type,_that.urls,_that.thumbnailUrls);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _LocalizedMediaAttachment extends LocalizedMediaAttachment {
  const _LocalizedMediaAttachment({required this.type, required  Map<String, String> urls,  Map<String, String>? thumbnailUrls}): _urls = urls,_thumbnailUrls = thumbnailUrls,super._();
  factory _LocalizedMediaAttachment.fromJson(Map<String, dynamic> json) => _$LocalizedMediaAttachmentFromJson(json);

@override final  MediaType type;
 final  Map<String, String> _urls;
@override Map<String, String> get urls {
  if (_urls is EqualUnmodifiableMapView) return _urls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_urls);
}

 final  Map<String, String>? _thumbnailUrls;
@override Map<String, String>? get thumbnailUrls {
  final value = _thumbnailUrls;
  if (value == null) return null;
  if (_thumbnailUrls is EqualUnmodifiableMapView) return _thumbnailUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of LocalizedMediaAttachment
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LocalizedMediaAttachmentCopyWith<_LocalizedMediaAttachment> get copyWith => __$LocalizedMediaAttachmentCopyWithImpl<_LocalizedMediaAttachment>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$LocalizedMediaAttachmentToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _LocalizedMediaAttachment&&(identical(other.type, type) || other.type == type)&&const DeepCollectionEquality().equals(other.urls, _urls)&&const DeepCollectionEquality().equals(other.thumbnailUrls, _thumbnailUrls));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,type,const DeepCollectionEquality().hash(_urls),const DeepCollectionEquality().hash(_thumbnailUrls));
}

@override
String toString() {
    return 'LocalizedMediaAttachment(type: $type, urls: $urls, thumbnailUrls: $thumbnailUrls)';
}


}

/// @nodoc
abstract mixin class _$LocalizedMediaAttachmentCopyWith<$Res> implements $LocalizedMediaAttachmentCopyWith<$Res> {
  factory _$LocalizedMediaAttachmentCopyWith(_LocalizedMediaAttachment value, $Res Function(_LocalizedMediaAttachment) _then) = __$LocalizedMediaAttachmentCopyWithImpl;
@override @useResult
$Res call({
 MediaType type, Map<String, String> urls, Map<String, String>? thumbnailUrls
});




}
/// @nodoc
class __$LocalizedMediaAttachmentCopyWithImpl<$Res>
    implements _$LocalizedMediaAttachmentCopyWith<$Res> {
  __$LocalizedMediaAttachmentCopyWithImpl(this._self, this._then);

  final _LocalizedMediaAttachment _self;
  final $Res Function(_LocalizedMediaAttachment) _then;

/// Create a copy of LocalizedMediaAttachment
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? type = null,Object? urls = null,Object? thumbnailUrls = freezed,}) {
  return _then(_LocalizedMediaAttachment(
type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as MediaType,urls: null == urls ? _self._urls : urls // ignore: cast_nullable_to_non_nullable
as Map<String, String>,thumbnailUrls: freezed == thumbnailUrls ? _self._thumbnailUrls : thumbnailUrls // ignore: cast_nullable_to_non_nullable
as Map<String, String>?,
  ));
}


}

// dart format on
