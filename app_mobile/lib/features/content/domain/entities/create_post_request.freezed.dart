// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'create_post_request.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CreatePostRequest {

 String get content; List<String>? get mediaUrls; String? get mediaType; String? get realityLayer;/// Quién la ve: PUBLIC, FOLLOWERS o PRIVATE.
 String get visibility; double? get latitude; double? get longitude; String? get locationName; Map<String, dynamic>? get metadata;
/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CreatePostRequestCopyWith<CreatePostRequest> get copyWith => _$CreatePostRequestCopyWithImpl<CreatePostRequest>(this as CreatePostRequest, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as CreatePostRequest;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CreatePostRequest&&(identical(other.content, _this.content) || other.content == _this.content)&&const DeepCollectionEquality().equals(other.mediaUrls, _this.mediaUrls)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.realityLayer, _this.realityLayer) || other.realityLayer == _this.realityLayer)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}


@override
int get hashCode {
  final _this = this as CreatePostRequest;
  return Object.hash(runtimeType,_this.content,const DeepCollectionEquality().hash(_this.mediaUrls),_this.mediaType,_this.realityLayer,_this.visibility,_this.latitude,_this.longitude,_this.locationName,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as CreatePostRequest;
  return 'CreatePostRequest(content: ${_this.content}, mediaUrls: ${_this.mediaUrls}, mediaType: ${_this.mediaType}, realityLayer: ${_this.realityLayer}, visibility: ${_this.visibility}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, locationName: ${_this.locationName}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $CreatePostRequestCopyWith<$Res>  {
  factory $CreatePostRequestCopyWith(CreatePostRequest value, $Res Function(CreatePostRequest) _then) = _$CreatePostRequestCopyWithImpl;
@useResult
$Res call({
 String content, List<String>? mediaUrls, String? mediaType, String? realityLayer, String visibility, double? latitude, double? longitude, String? locationName, Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$CreatePostRequestCopyWithImpl<$Res>
    implements $CreatePostRequestCopyWith<$Res> {
  _$CreatePostRequestCopyWithImpl(this._self, this._then);

  final CreatePostRequest _self;
  final $Res Function(CreatePostRequest) _then;

/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? content = null,Object? mediaUrls = freezed,Object? mediaType = freezed,Object? realityLayer = freezed,Object? visibility = null,Object? latitude = freezed,Object? longitude = freezed,Object? locationName = freezed,Object? metadata = freezed,}) {
  return _then(CreatePostRequest(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: freezed == mediaUrls ? _self.mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,realityLayer: freezed == realityLayer ? _self.realityLayer : realityLayer // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [CreatePostRequest].
extension CreatePostRequestPatterns on CreatePostRequest {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CreatePostRequest value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CreatePostRequest value)  $default,){
final _that = this;
switch (_that) {
case _CreatePostRequest():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CreatePostRequest value)?  $default,){
final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String content,  List<String>? mediaUrls,  String? mediaType,  String? realityLayer,  String visibility,  double? latitude,  double? longitude,  String? locationName,  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
return $default(_that.content,_that.mediaUrls,_that.mediaType,_that.realityLayer,_that.visibility,_that.latitude,_that.longitude,_that.locationName,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String content,  List<String>? mediaUrls,  String? mediaType,  String? realityLayer,  String visibility,  double? latitude,  double? longitude,  String? locationName,  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _CreatePostRequest():
return $default(_that.content,_that.mediaUrls,_that.mediaType,_that.realityLayer,_that.visibility,_that.latitude,_that.longitude,_that.locationName,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String content,  List<String>? mediaUrls,  String? mediaType,  String? realityLayer,  String visibility,  double? latitude,  double? longitude,  String? locationName,  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _CreatePostRequest() when $default != null:
return $default(_that.content,_that.mediaUrls,_that.mediaType,_that.realityLayer,_that.visibility,_that.latitude,_that.longitude,_that.locationName,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc


class _CreatePostRequest extends CreatePostRequest {
  const _CreatePostRequest({required this.content,  List<String>? mediaUrls, this.mediaType, this.realityLayer, this.visibility = 'PUBLIC', this.latitude, this.longitude, this.locationName,  Map<String, dynamic>? metadata}): _mediaUrls = mediaUrls,_metadata = metadata,super._();
  

@override final  String content;
 final  List<String>? _mediaUrls;
@override List<String>? get mediaUrls {
  final value = _mediaUrls;
  if (value == null) return null;
  if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  String? mediaType;
@override final  String? realityLayer;
/// Quién la ve: PUBLIC, FOLLOWERS o PRIVATE.
@override@JsonKey() final  String visibility;
@override final  double? latitude;
@override final  double? longitude;
@override final  String? locationName;
 final  Map<String, dynamic>? _metadata;
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CreatePostRequestCopyWith<_CreatePostRequest> get copyWith => __$CreatePostRequestCopyWithImpl<_CreatePostRequest>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _CreatePostRequest&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.mediaUrls, _mediaUrls)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.realityLayer, realityLayer) || other.realityLayer == realityLayer)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}


@override
int get hashCode {
    return Object.hash(runtimeType,content,const DeepCollectionEquality().hash(_mediaUrls),mediaType,realityLayer,visibility,latitude,longitude,locationName,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'CreatePostRequest(content: $content, mediaUrls: $mediaUrls, mediaType: $mediaType, realityLayer: $realityLayer, visibility: $visibility, latitude: $latitude, longitude: $longitude, locationName: $locationName, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$CreatePostRequestCopyWith<$Res> implements $CreatePostRequestCopyWith<$Res> {
  factory _$CreatePostRequestCopyWith(_CreatePostRequest value, $Res Function(_CreatePostRequest) _then) = __$CreatePostRequestCopyWithImpl;
@override @useResult
$Res call({
 String content, List<String>? mediaUrls, String? mediaType, String? realityLayer, String visibility, double? latitude, double? longitude, String? locationName, Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$CreatePostRequestCopyWithImpl<$Res>
    implements _$CreatePostRequestCopyWith<$Res> {
  __$CreatePostRequestCopyWithImpl(this._self, this._then);

  final _CreatePostRequest _self;
  final $Res Function(_CreatePostRequest) _then;

/// Create a copy of CreatePostRequest
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? content = null,Object? mediaUrls = freezed,Object? mediaType = freezed,Object? realityLayer = freezed,Object? visibility = null,Object? latitude = freezed,Object? longitude = freezed,Object? locationName = freezed,Object? metadata = freezed,}) {
  return _then(_CreatePostRequest(
content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: freezed == mediaUrls ? _self._mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,realityLayer: freezed == realityLayer ? _self.realityLayer : realityLayer // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,latitude: freezed == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double?,longitude: freezed == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double?,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
