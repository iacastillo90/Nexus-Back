// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PostEntity {

/// ID único de la publicación (UUID v4).
 String get id;/// ID del autor de la publicación.
 String get userId;/// Nombre de usuario del autor (caché para evitar joins costosos).
 String? get username;/// URL del avatar del autor (caché).
 String? get userAvatar;/// Karma del autor (0 a 1000), para el anillo del avatar.
 int get userKarma;/// Contenido textual de la publicación.
 String get content;/// Lista de URLs de archivos multimedia adjuntos (imágenes, videos).
 List<String>? get mediaUrls;/// Tipo de multimedia principal.
/// Valores: 'image', 'video', 'audio', o null si es solo texto.
 String? get mediaType;/// Contador total de "Me gusta".
 int get likesCount;/// Contador total de comentarios.
 int get commentsCount;/// Contador total de veces compartido.
 int get sharesCount;/// Indica si el usuario actual ha dado like a este post.
 bool get isLiked;/// Indica si el usuario actual ha guardado este post.
 bool get isBookmarked;/// 🧬 **Content DNA**
/// Hash criptográfico único que garantiza la autenticidad y origen del contenido.
/// Se usa para prevenir deepfakes y verificar la autoría.
 String? get contentDNA;/// 🌐 **Capa de Realidad**
/// Define en qué plano existe este contenido.
/// - 'physical': Fotos/Videos del mundo real.
/// - 'digital': Arte digital, capturas de pantalla, código.
/// - 'hybrid': Realidad Aumentada (AR) o contenido mixto.
 String? get realityLayer;/// Quién la ve: PUBLIC, FOLLOWERS o PRIVATE.
 String get visibility;/// Metadatos adicionales flexibles (ej: ubicación, etiquetas IA).
 Map<String, dynamic>? get metadata;/// Fecha de publicación original.
 DateTime get createdAt;/// Fecha de última edición.
 DateTime get updatedAt;
/// Create a copy of PostEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostEntityCopyWith<PostEntity> get copyWith => _$PostEntityCopyWithImpl<PostEntity>(this as PostEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PostEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.userAvatar, _this.userAvatar) || other.userAvatar == _this.userAvatar)&&(identical(other.userKarma, _this.userKarma) || other.userKarma == _this.userKarma)&&(identical(other.content, _this.content) || other.content == _this.content)&&const DeepCollectionEquality().equals(other.mediaUrls, _this.mediaUrls)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.likesCount, _this.likesCount) || other.likesCount == _this.likesCount)&&(identical(other.commentsCount, _this.commentsCount) || other.commentsCount == _this.commentsCount)&&(identical(other.sharesCount, _this.sharesCount) || other.sharesCount == _this.sharesCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked)&&(identical(other.isBookmarked, _this.isBookmarked) || other.isBookmarked == _this.isBookmarked)&&(identical(other.contentDNA, _this.contentDNA) || other.contentDNA == _this.contentDNA)&&(identical(other.realityLayer, _this.realityLayer) || other.realityLayer == _this.realityLayer)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as PostEntity;
  return Object.hashAll([runtimeType,_this.id,_this.userId,_this.username,_this.userAvatar,_this.userKarma,_this.content,const DeepCollectionEquality().hash(_this.mediaUrls),_this.mediaType,_this.likesCount,_this.commentsCount,_this.sharesCount,_this.isLiked,_this.isBookmarked,_this.contentDNA,_this.realityLayer,_this.visibility,const DeepCollectionEquality().hash(_this.metadata),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as PostEntity;
  return 'PostEntity(id: ${_this.id}, userId: ${_this.userId}, username: ${_this.username}, userAvatar: ${_this.userAvatar}, userKarma: ${_this.userKarma}, content: ${_this.content}, mediaUrls: ${_this.mediaUrls}, mediaType: ${_this.mediaType}, likesCount: ${_this.likesCount}, commentsCount: ${_this.commentsCount}, sharesCount: ${_this.sharesCount}, isLiked: ${_this.isLiked}, isBookmarked: ${_this.isBookmarked}, contentDNA: ${_this.contentDNA}, realityLayer: ${_this.realityLayer}, visibility: ${_this.visibility}, metadata: ${_this.metadata}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PostEntityCopyWith<$Res>  {
  factory $PostEntityCopyWith(PostEntity value, $Res Function(PostEntity) _then) = _$PostEntityCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String? username, String? userAvatar, int userKarma, String content, List<String>? mediaUrls, String? mediaType, int likesCount, int commentsCount, int sharesCount, bool isLiked, bool isBookmarked, String? contentDNA, String? realityLayer, String visibility, Map<String, dynamic>? metadata, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$PostEntityCopyWithImpl<$Res>
    implements $PostEntityCopyWith<$Res> {
  _$PostEntityCopyWithImpl(this._self, this._then);

  final PostEntity _self;
  final $Res Function(PostEntity) _then;

/// Create a copy of PostEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? username = freezed,Object? userAvatar = freezed,Object? userKarma = null,Object? content = null,Object? mediaUrls = freezed,Object? mediaType = freezed,Object? likesCount = null,Object? commentsCount = null,Object? sharesCount = null,Object? isLiked = null,Object? isBookmarked = null,Object? contentDNA = freezed,Object? realityLayer = freezed,Object? visibility = null,Object? metadata = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(PostEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,userKarma: null == userKarma ? _self.userKarma : userKarma // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: freezed == mediaUrls ? _self.mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,sharesCount: null == sharesCount ? _self.sharesCount : sharesCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,contentDNA: freezed == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String?,realityLayer: freezed == realityLayer ? _self.realityLayer : realityLayer // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [PostEntity].
extension PostEntityPatterns on PostEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostEntity value)  $default,){
final _that = this;
switch (_that) {
case _PostEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostEntity value)?  $default,){
final _that = this;
switch (_that) {
case _PostEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String userId,  String? username,  String? userAvatar,  int userKarma,  String content,  List<String>? mediaUrls,  String? mediaType,  int likesCount,  int commentsCount,  int sharesCount,  bool isLiked,  bool isBookmarked,  String? contentDNA,  String? realityLayer,  String visibility,  Map<String, dynamic>? metadata,  DateTime createdAt,  DateTime updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PostEntity() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.userAvatar,_that.userKarma,_that.content,_that.mediaUrls,_that.mediaType,_that.likesCount,_that.commentsCount,_that.sharesCount,_that.isLiked,_that.isBookmarked,_that.contentDNA,_that.realityLayer,_that.visibility,_that.metadata,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String userId,  String? username,  String? userAvatar,  int userKarma,  String content,  List<String>? mediaUrls,  String? mediaType,  int likesCount,  int commentsCount,  int sharesCount,  bool isLiked,  bool isBookmarked,  String? contentDNA,  String? realityLayer,  String visibility,  Map<String, dynamic>? metadata,  DateTime createdAt,  DateTime updatedAt)  $default,) {final _that = this;
switch (_that) {
case _PostEntity():
return $default(_that.id,_that.userId,_that.username,_that.userAvatar,_that.userKarma,_that.content,_that.mediaUrls,_that.mediaType,_that.likesCount,_that.commentsCount,_that.sharesCount,_that.isLiked,_that.isBookmarked,_that.contentDNA,_that.realityLayer,_that.visibility,_that.metadata,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String userId,  String? username,  String? userAvatar,  int userKarma,  String content,  List<String>? mediaUrls,  String? mediaType,  int likesCount,  int commentsCount,  int sharesCount,  bool isLiked,  bool isBookmarked,  String? contentDNA,  String? realityLayer,  String visibility,  Map<String, dynamic>? metadata,  DateTime createdAt,  DateTime updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _PostEntity() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.userAvatar,_that.userKarma,_that.content,_that.mediaUrls,_that.mediaType,_that.likesCount,_that.commentsCount,_that.sharesCount,_that.isLiked,_that.isBookmarked,_that.contentDNA,_that.realityLayer,_that.visibility,_that.metadata,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _PostEntity extends PostEntity {
  const _PostEntity({required this.id, required this.userId, this.username, this.userAvatar, this.userKarma = 0, required this.content,  List<String>? mediaUrls, this.mediaType, required this.likesCount, required this.commentsCount, required this.sharesCount, required this.isLiked, required this.isBookmarked, this.contentDNA, this.realityLayer, this.visibility = 'PUBLIC',  Map<String, dynamic>? metadata, required this.createdAt, required this.updatedAt}): _mediaUrls = mediaUrls,_metadata = metadata,super._();
  

/// ID único de la publicación (UUID v4).
@override final  String id;
/// ID del autor de la publicación.
@override final  String userId;
/// Nombre de usuario del autor (caché para evitar joins costosos).
@override final  String? username;
/// URL del avatar del autor (caché).
@override final  String? userAvatar;
/// Karma del autor (0 a 1000), para el anillo del avatar.
@override@JsonKey() final  int userKarma;
/// Contenido textual de la publicación.
@override final  String content;
/// Lista de URLs de archivos multimedia adjuntos (imágenes, videos).
 final  List<String>? _mediaUrls;
/// Lista de URLs de archivos multimedia adjuntos (imágenes, videos).
@override List<String>? get mediaUrls {
  final value = _mediaUrls;
  if (value == null) return null;
  if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Tipo de multimedia principal.
/// Valores: 'image', 'video', 'audio', o null si es solo texto.
@override final  String? mediaType;
/// Contador total de "Me gusta".
@override final  int likesCount;
/// Contador total de comentarios.
@override final  int commentsCount;
/// Contador total de veces compartido.
@override final  int sharesCount;
/// Indica si el usuario actual ha dado like a este post.
@override final  bool isLiked;
/// Indica si el usuario actual ha guardado este post.
@override final  bool isBookmarked;
/// 🧬 **Content DNA**
/// Hash criptográfico único que garantiza la autenticidad y origen del contenido.
/// Se usa para prevenir deepfakes y verificar la autoría.
@override final  String? contentDNA;
/// 🌐 **Capa de Realidad**
/// Define en qué plano existe este contenido.
/// - 'physical': Fotos/Videos del mundo real.
/// - 'digital': Arte digital, capturas de pantalla, código.
/// - 'hybrid': Realidad Aumentada (AR) o contenido mixto.
@override final  String? realityLayer;
/// Quién la ve: PUBLIC, FOLLOWERS o PRIVATE.
@override@JsonKey() final  String visibility;
/// Metadatos adicionales flexibles (ej: ubicación, etiquetas IA).
 final  Map<String, dynamic>? _metadata;
/// Metadatos adicionales flexibles (ej: ubicación, etiquetas IA).
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Fecha de publicación original.
@override final  DateTime createdAt;
/// Fecha de última edición.
@override final  DateTime updatedAt;

/// Create a copy of PostEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostEntityCopyWith<_PostEntity> get copyWith => __$PostEntityCopyWithImpl<_PostEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.userKarma, userKarma) || other.userKarma == userKarma)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.mediaUrls, _mediaUrls)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.commentsCount, commentsCount) || other.commentsCount == commentsCount)&&(identical(other.sharesCount, sharesCount) || other.sharesCount == sharesCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked)&&(identical(other.contentDNA, contentDNA) || other.contentDNA == contentDNA)&&(identical(other.realityLayer, realityLayer) || other.realityLayer == realityLayer)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hashAll([runtimeType,id,userId,username,userAvatar,userKarma,content,const DeepCollectionEquality().hash(_mediaUrls),mediaType,likesCount,commentsCount,sharesCount,isLiked,isBookmarked,contentDNA,realityLayer,visibility,const DeepCollectionEquality().hash(_metadata),createdAt,updatedAt]);
}

@override
String toString() {
    return 'PostEntity(id: $id, userId: $userId, username: $username, userAvatar: $userAvatar, userKarma: $userKarma, content: $content, mediaUrls: $mediaUrls, mediaType: $mediaType, likesCount: $likesCount, commentsCount: $commentsCount, sharesCount: $sharesCount, isLiked: $isLiked, isBookmarked: $isBookmarked, contentDNA: $contentDNA, realityLayer: $realityLayer, visibility: $visibility, metadata: $metadata, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PostEntityCopyWith<$Res> implements $PostEntityCopyWith<$Res> {
  factory _$PostEntityCopyWith(_PostEntity value, $Res Function(_PostEntity) _then) = __$PostEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String? username, String? userAvatar, int userKarma, String content, List<String>? mediaUrls, String? mediaType, int likesCount, int commentsCount, int sharesCount, bool isLiked, bool isBookmarked, String? contentDNA, String? realityLayer, String visibility, Map<String, dynamic>? metadata, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$PostEntityCopyWithImpl<$Res>
    implements _$PostEntityCopyWith<$Res> {
  __$PostEntityCopyWithImpl(this._self, this._then);

  final _PostEntity _self;
  final $Res Function(_PostEntity) _then;

/// Create a copy of PostEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? username = freezed,Object? userAvatar = freezed,Object? userKarma = null,Object? content = null,Object? mediaUrls = freezed,Object? mediaType = freezed,Object? likesCount = null,Object? commentsCount = null,Object? sharesCount = null,Object? isLiked = null,Object? isBookmarked = null,Object? contentDNA = freezed,Object? realityLayer = freezed,Object? visibility = null,Object? metadata = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_PostEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,username: freezed == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String?,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,userKarma: null == userKarma ? _self.userKarma : userKarma // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,mediaUrls: freezed == mediaUrls ? _self._mediaUrls : mediaUrls // ignore: cast_nullable_to_non_nullable
as List<String>?,mediaType: freezed == mediaType ? _self.mediaType : mediaType // ignore: cast_nullable_to_non_nullable
as String?,likesCount: null == likesCount ? _self.likesCount : likesCount // ignore: cast_nullable_to_non_nullable
as int,commentsCount: null == commentsCount ? _self.commentsCount : commentsCount // ignore: cast_nullable_to_non_nullable
as int,sharesCount: null == sharesCount ? _self.sharesCount : sharesCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,isBookmarked: null == isBookmarked ? _self.isBookmarked : isBookmarked // ignore: cast_nullable_to_non_nullable
as bool,contentDNA: freezed == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String?,realityLayer: freezed == realityLayer ? _self.realityLayer : realityLayer // ignore: cast_nullable_to_non_nullable
as String?,visibility: null == visibility ? _self.visibility : visibility // ignore: cast_nullable_to_non_nullable
as String,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: null == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
