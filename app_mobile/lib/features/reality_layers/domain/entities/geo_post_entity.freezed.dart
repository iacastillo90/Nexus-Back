// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'geo_post_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$GeoPostEntity {

/// ID único del post.
 String get id;/// ID del autor.
 String get authorId;/// Nombre del autor.
 String get authorName;/// Avatar del autor.
 String? get authorAvatar;/// Contenido del mensaje.
 String get content;/// Multimedia adjunta.
 List<String>? get mediaUrls;/// Capa de realidad a la que pertenece.
 String get realityLayer;/// Latitud geográfica.
 double get latitude;/// Longitud geográfica.
 double get longitude;/// Nombre legible del lugar (Reverse Geocoding).
 String? get locationName;/// Huella de autenticidad del contenido, si fue verificado.
 String? get contentDNA;/// Fecha de creación.
 DateTime get createdAt;/// Likes.
 int get likeCount;/// Comentarios.
 int get commentCount;/// Si el usuario le dio like.
 bool get isLiked;/// Distancia calculada desde el usuario (en km).
 double? get distance;
/// Create a copy of GeoPostEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$GeoPostEntityCopyWith<GeoPostEntity> get copyWith => _$GeoPostEntityCopyWithImpl<GeoPostEntity>(this as GeoPostEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as GeoPostEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is GeoPostEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.authorId, _this.authorId) || other.authorId == _this.authorId)&&(identical(other.authorName, _this.authorName) || other.authorName == _this.authorName)&&(identical(other.authorAvatar, _this.authorAvatar) || other.authorAvatar == _this.authorAvatar)&&(identical(other.content, _this.content) || other.content == _this.content)&&const DeepCollectionEquality().equals(other.mediaUrls, _this.mediaUrls)&&(identical(other.realityLayer, _this.realityLayer) || other.realityLayer == _this.realityLayer)&&(identical(other.latitude, _this.latitude) || other.latitude == _this.latitude)&&(identical(other.longitude, _this.longitude) || other.longitude == _this.longitude)&&(identical(other.locationName, _this.locationName) || other.locationName == _this.locationName)&&(identical(other.contentDNA, _this.contentDNA) || other.contentDNA == _this.contentDNA)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.commentCount, _this.commentCount) || other.commentCount == _this.commentCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked)&&(identical(other.distance, _this.distance) || other.distance == _this.distance));
}


@override
int get hashCode {
  final _this = this as GeoPostEntity;
  return Object.hash(runtimeType,_this.id,_this.authorId,_this.authorName,_this.authorAvatar,_this.content,const DeepCollectionEquality().hash(_this.mediaUrls),_this.realityLayer,_this.latitude,_this.longitude,_this.locationName,_this.contentDNA,_this.createdAt,_this.likeCount,_this.commentCount,_this.isLiked,_this.distance);
}

@override
String toString() {
  final _this = this as GeoPostEntity;
  return 'GeoPostEntity(id: ${_this.id}, authorId: ${_this.authorId}, authorName: ${_this.authorName}, authorAvatar: ${_this.authorAvatar}, content: ${_this.content}, mediaUrls: ${_this.mediaUrls}, realityLayer: ${_this.realityLayer}, latitude: ${_this.latitude}, longitude: ${_this.longitude}, locationName: ${_this.locationName}, contentDNA: ${_this.contentDNA}, createdAt: ${_this.createdAt}, likeCount: ${_this.likeCount}, commentCount: ${_this.commentCount}, isLiked: ${_this.isLiked}, distance: ${_this.distance})';
}


}

/// @nodoc
abstract mixin class $GeoPostEntityCopyWith<$Res>  {
  factory $GeoPostEntityCopyWith(GeoPostEntity value, $Res Function(GeoPostEntity) _then) = _$GeoPostEntityCopyWithImpl;
@useResult
$Res call({
 String id, String authorId, String authorName, String? authorAvatar, String content, List<String>? mediaUrls, String realityLayer, double latitude, double longitude, String? locationName, String? contentDNA, DateTime createdAt, int likeCount, int commentCount, bool isLiked, double? distance
});




}
/// @nodoc
class _$GeoPostEntityCopyWithImpl<$Res>
    implements $GeoPostEntityCopyWith<$Res> {
  _$GeoPostEntityCopyWithImpl(this._self, this._then);

  final GeoPostEntity _self;
  final $Res Function(GeoPostEntity) _then;

/// Create a copy of GeoPostEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? authorId = null,Object? authorName = null,Object? authorAvatar = freezed,Object? content = null,Object? mediaUrls = freezed,Object? realityLayer = null,Object? latitude = null,Object? longitude = null,Object? locationName = freezed,Object? contentDNA = freezed,Object? createdAt = null,Object? likeCount = null,Object? commentCount = null,Object? isLiked = null,Object? distance = freezed,}) {
  return _then(GeoPostEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,authorAvatar: freezed == authorAvatar ? _self.authorAvatar : authorAvatar // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: freezed == mediaUrls ? _self.mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,realityLayer: null == realityLayer ? _self.realityLayer : realityLayer // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,contentDNA: freezed == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,distance: freezed == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}

}


/// Adds pattern-matching-related methods to [GeoPostEntity].
extension GeoPostEntityPatterns on GeoPostEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _GeoPostEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _GeoPostEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _GeoPostEntity value)  $default,){
final _that = this;
switch (_that) {
case _GeoPostEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _GeoPostEntity value)?  $default,){
final _that = this;
switch (_that) {
case _GeoPostEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String authorId,  String authorName,  String? authorAvatar,  String content,  List<String>? mediaUrls,  String realityLayer,  double latitude,  double longitude,  String? locationName,  String? contentDNA,  DateTime createdAt,  int likeCount,  int commentCount,  bool isLiked,  double? distance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _GeoPostEntity() when $default != null:
return $default(_that.id,_that.authorId,_that.authorName,_that.authorAvatar,_that.content,_that.mediaUrls,_that.realityLayer,_that.latitude,_that.longitude,_that.locationName,_that.contentDNA,_that.createdAt,_that.likeCount,_that.commentCount,_that.isLiked,_that.distance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String authorId,  String authorName,  String? authorAvatar,  String content,  List<String>? mediaUrls,  String realityLayer,  double latitude,  double longitude,  String? locationName,  String? contentDNA,  DateTime createdAt,  int likeCount,  int commentCount,  bool isLiked,  double? distance)  $default,) {final _that = this;
switch (_that) {
case _GeoPostEntity():
return $default(_that.id,_that.authorId,_that.authorName,_that.authorAvatar,_that.content,_that.mediaUrls,_that.realityLayer,_that.latitude,_that.longitude,_that.locationName,_that.contentDNA,_that.createdAt,_that.likeCount,_that.commentCount,_that.isLiked,_that.distance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String authorId,  String authorName,  String? authorAvatar,  String content,  List<String>? mediaUrls,  String realityLayer,  double latitude,  double longitude,  String? locationName,  String? contentDNA,  DateTime createdAt,  int likeCount,  int commentCount,  bool isLiked,  double? distance)?  $default,) {final _that = this;
switch (_that) {
case _GeoPostEntity() when $default != null:
return $default(_that.id,_that.authorId,_that.authorName,_that.authorAvatar,_that.content,_that.mediaUrls,_that.realityLayer,_that.latitude,_that.longitude,_that.locationName,_that.contentDNA,_that.createdAt,_that.likeCount,_that.commentCount,_that.isLiked,_that.distance);case _:
  return null;

}
}

}

/// @nodoc


class _GeoPostEntity extends GeoPostEntity {
  const _GeoPostEntity({required this.id, required this.authorId, required this.authorName, this.authorAvatar, required this.content,  List<String>? mediaUrls, required this.realityLayer, required this.latitude, required this.longitude, this.locationName, this.contentDNA, required this.createdAt, this.likeCount = 0, this.commentCount = 0, this.isLiked = false, this.distance}): _mediaUrls = mediaUrls,super._();
  

/// ID único del post.
@override final  String id;
/// ID del autor.
@override final  String authorId;
/// Nombre del autor.
@override final  String authorName;
/// Avatar del autor.
@override final  String? authorAvatar;
/// Contenido del mensaje.
@override final  String content;
/// Multimedia adjunta.
 final  List<String>? _mediaUrls;
/// Multimedia adjunta.
@override List<String>? get mediaUrls {
  final value = _mediaUrls;
  if (value == null) return null;
  if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Capa de realidad a la que pertenece.
@override final  String realityLayer;
/// Latitud geográfica.
@override final  double latitude;
/// Longitud geográfica.
@override final  double longitude;
/// Nombre legible del lugar (Reverse Geocoding).
@override final  String? locationName;
/// Huella de autenticidad del contenido, si fue verificado.
@override final  String? contentDNA;
/// Fecha de creación.
@override final  DateTime createdAt;
/// Likes.
@override@JsonKey() final  int likeCount;
/// Comentarios.
@override@JsonKey() final  int commentCount;
/// Si el usuario le dio like.
@override@JsonKey() final  bool isLiked;
/// Distancia calculada desde el usuario (en km).
@override final  double? distance;

/// Create a copy of GeoPostEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$GeoPostEntityCopyWith<_GeoPostEntity> get copyWith => __$GeoPostEntityCopyWithImpl<_GeoPostEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _GeoPostEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.authorId, authorId) || other.authorId == authorId)&&(identical(other.authorName, authorName) || other.authorName == authorName)&&(identical(other.authorAvatar, authorAvatar) || other.authorAvatar == authorAvatar)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.mediaUrls, _mediaUrls)&&(identical(other.realityLayer, realityLayer) || other.realityLayer == realityLayer)&&(identical(other.latitude, latitude) || other.latitude == latitude)&&(identical(other.longitude, longitude) || other.longitude == longitude)&&(identical(other.locationName, locationName) || other.locationName == locationName)&&(identical(other.contentDNA, contentDNA) || other.contentDNA == contentDNA)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.commentCount, commentCount) || other.commentCount == commentCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.distance, distance) || other.distance == distance));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,authorId,authorName,authorAvatar,content,const DeepCollectionEquality().hash(_mediaUrls),realityLayer,latitude,longitude,locationName,contentDNA,createdAt,likeCount,commentCount,isLiked,distance);
}

@override
String toString() {
    return 'GeoPostEntity(id: $id, authorId: $authorId, authorName: $authorName, authorAvatar: $authorAvatar, content: $content, mediaUrls: $mediaUrls, realityLayer: $realityLayer, latitude: $latitude, longitude: $longitude, locationName: $locationName, contentDNA: $contentDNA, createdAt: $createdAt, likeCount: $likeCount, commentCount: $commentCount, isLiked: $isLiked, distance: $distance)';
}


}

/// @nodoc
abstract mixin class _$GeoPostEntityCopyWith<$Res> implements $GeoPostEntityCopyWith<$Res> {
  factory _$GeoPostEntityCopyWith(_GeoPostEntity value, $Res Function(_GeoPostEntity) _then) = __$GeoPostEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String authorId, String authorName, String? authorAvatar, String content, List<String>? mediaUrls, String realityLayer, double latitude, double longitude, String? locationName, String? contentDNA, DateTime createdAt, int likeCount, int commentCount, bool isLiked, double? distance
});




}
/// @nodoc
class __$GeoPostEntityCopyWithImpl<$Res>
    implements _$GeoPostEntityCopyWith<$Res> {
  __$GeoPostEntityCopyWithImpl(this._self, this._then);

  final _GeoPostEntity _self;
  final $Res Function(_GeoPostEntity) _then;

/// Create a copy of GeoPostEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? authorId = null,Object? authorName = null,Object? authorAvatar = freezed,Object? content = null,Object? mediaUrls = freezed,Object? realityLayer = null,Object? latitude = null,Object? longitude = null,Object? locationName = freezed,Object? contentDNA = freezed,Object? createdAt = null,Object? likeCount = null,Object? commentCount = null,Object? isLiked = null,Object? distance = freezed,}) {
  return _then(_GeoPostEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,authorId: null == authorId ? _self.authorId : authorId // ignore: cast_nullable_to_non_nullable
as String,authorName: null == authorName ? _self.authorName : authorName // ignore: cast_nullable_to_non_nullable
as String,authorAvatar: freezed == authorAvatar ? _self.authorAvatar : authorAvatar // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: freezed == mediaUrls ? _self._mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,realityLayer: null == realityLayer ? _self.realityLayer : realityLayer // ignore: cast_nullable_to_non_nullable
as String,latitude: null == latitude ? _self.latitude : latitude // ignore: cast_nullable_to_non_nullable
as double,longitude: null == longitude ? _self.longitude : longitude // ignore: cast_nullable_to_non_nullable
as double,locationName: freezed == locationName ? _self.locationName : locationName // ignore: cast_nullable_to_non_nullable
as String?,contentDNA: freezed == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,commentCount: null == commentCount ? _self.commentCount : commentCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,distance: freezed == distance ? _self.distance : distance // ignore: cast_nullable_to_non_nullable
as double?,
  ));
}


}

// dart format on
