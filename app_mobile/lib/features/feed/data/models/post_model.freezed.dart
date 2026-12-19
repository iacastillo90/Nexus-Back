// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'post_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PostModel {

/// ID único del post.
 String get id;/// ID del autor.
 String get userId;/// Nombre de usuario del autor.
 String? get username;/// Avatar del autor.
 String? get userAvatar;/// Karma del autor (0 a 1000), para el anillo del avatar.
 int get userKarma;/// Contenido textual.
 String get content;/// URLs de archivos adjuntos.
 List<String>? get mediaUrls;/// Tipo de media ('image', 'video').
 String? get mediaType;/// Contador de likes.
 int get likesCount;/// Contador de comentarios.
 int get commentsCount;/// Contador de compartidos.
 int get sharesCount;/// Si el usuario actual dio like.
 bool get isLiked;/// Si el usuario actual guardó el post.
 bool get isBookmarked;/// Hash de verificación de contenido (Content DNA).
 String? get contentDNA;/// Capa de realidad (Tech, Art, etc.).
 String? get realityLayer;/// Quién la ve: PUBLIC, FOLLOWERS o PRIVATE.
 String get visibility;/// Metadatos flexibles.
 Map<String, dynamic>? get metadata;/// Fecha de creación.
 DateTime get createdAt;/// Fecha de actualización.
 DateTime get updatedAt;
/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PostModelCopyWith<PostModel> get copyWith => _$PostModelCopyWithImpl<PostModel>(this as PostModel, _$identity);

  /// Serializes this PostModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PostModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PostModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.userAvatar, _this.userAvatar) || other.userAvatar == _this.userAvatar)&&(identical(other.userKarma, _this.userKarma) || other.userKarma == _this.userKarma)&&(identical(other.content, _this.content) || other.content == _this.content)&&const DeepCollectionEquality().equals(other.mediaUrls, _this.mediaUrls)&&(identical(other.mediaType, _this.mediaType) || other.mediaType == _this.mediaType)&&(identical(other.likesCount, _this.likesCount) || other.likesCount == _this.likesCount)&&(identical(other.commentsCount, _this.commentsCount) || other.commentsCount == _this.commentsCount)&&(identical(other.sharesCount, _this.sharesCount) || other.sharesCount == _this.sharesCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked)&&(identical(other.isBookmarked, _this.isBookmarked) || other.isBookmarked == _this.isBookmarked)&&(identical(other.contentDNA, _this.contentDNA) || other.contentDNA == _this.contentDNA)&&(identical(other.realityLayer, _this.realityLayer) || other.realityLayer == _this.realityLayer)&&(identical(other.visibility, _this.visibility) || other.visibility == _this.visibility)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PostModel;
  return Object.hashAll([runtimeType,_this.id,_this.userId,_this.username,_this.userAvatar,_this.userKarma,_this.content,const DeepCollectionEquality().hash(_this.mediaUrls),_this.mediaType,_this.likesCount,_this.commentsCount,_this.sharesCount,_this.isLiked,_this.isBookmarked,_this.contentDNA,_this.realityLayer,_this.visibility,const DeepCollectionEquality().hash(_this.metadata),_this.createdAt,_this.updatedAt]);
}

@override
String toString() {
  final _this = this as PostModel;
  return 'PostModel(id: ${_this.id}, userId: ${_this.userId}, username: ${_this.username}, userAvatar: ${_this.userAvatar}, userKarma: ${_this.userKarma}, content: ${_this.content}, mediaUrls: ${_this.mediaUrls}, mediaType: ${_this.mediaType}, likesCount: ${_this.likesCount}, commentsCount: ${_this.commentsCount}, sharesCount: ${_this.sharesCount}, isLiked: ${_this.isLiked}, isBookmarked: ${_this.isBookmarked}, contentDNA: ${_this.contentDNA}, realityLayer: ${_this.realityLayer}, visibility: ${_this.visibility}, metadata: ${_this.metadata}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $PostModelCopyWith<$Res>  {
  factory $PostModelCopyWith(PostModel value, $Res Function(PostModel) _then) = _$PostModelCopyWithImpl;
@useResult
$Res call({
 String id, String userId, String? username, String? userAvatar, int userKarma, String content, List<String>? mediaUrls, String? mediaType, int likesCount, int commentsCount, int sharesCount, bool isLiked, bool isBookmarked, String? contentDNA, String? realityLayer, String visibility, Map<String, dynamic>? metadata, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class _$PostModelCopyWithImpl<$Res>
    implements $PostModelCopyWith<$Res> {
  _$PostModelCopyWithImpl(this._self, this._then);

  final PostModel _self;
  final $Res Function(PostModel) _then;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? userId = null,Object? username = freezed,Object? userAvatar = freezed,Object? userKarma = null,Object? content = null,Object? mediaUrls = freezed,Object? mediaType = freezed,Object? likesCount = null,Object? commentsCount = null,Object? sharesCount = null,Object? isLiked = null,Object? isBookmarked = null,Object? contentDNA = freezed,Object? realityLayer = freezed,Object? visibility = null,Object? metadata = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(PostModel(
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


/// Adds pattern-matching-related methods to [PostModel].
extension PostModelPatterns on PostModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PostModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PostModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PostModel value)  $default,){
final _that = this;
switch (_that) {
case _PostModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PostModel value)?  $default,){
final _that = this;
switch (_that) {
case _PostModel() when $default != null:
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
case _PostModel() when $default != null:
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
case _PostModel():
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
case _PostModel() when $default != null:
return $default(_that.id,_that.userId,_that.username,_that.userAvatar,_that.userKarma,_that.content,_that.mediaUrls,_that.mediaType,_that.likesCount,_that.commentsCount,_that.sharesCount,_that.isLiked,_that.isBookmarked,_that.contentDNA,_that.realityLayer,_that.visibility,_that.metadata,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PostModel extends PostModel {
  const _PostModel({required this.id, required this.userId, this.username, this.userAvatar, this.userKarma = 0, required this.content,  List<String>? mediaUrls, this.mediaType, this.likesCount = 0, this.commentsCount = 0, this.sharesCount = 0, this.isLiked = false, this.isBookmarked = false, this.contentDNA, this.realityLayer, this.visibility = 'PUBLIC',  Map<String, dynamic>? metadata, required this.createdAt, required this.updatedAt}): _mediaUrls = mediaUrls,_metadata = metadata,super._();
  factory _PostModel.fromJson(Map<String, dynamic> json) => _$PostModelFromJson(json);

/// ID único del post.
@override final  String id;
/// ID del autor.
@override final  String userId;
/// Nombre de usuario del autor.
@override final  String? username;
/// Avatar del autor.
@override final  String? userAvatar;
/// Karma del autor (0 a 1000), para el anillo del avatar.
@override@JsonKey() final  int userKarma;
/// Contenido textual.
@override final  String content;
/// URLs de archivos adjuntos.
 final  List<String>? _mediaUrls;
/// URLs de archivos adjuntos.
@override List<String>? get mediaUrls {
  final value = _mediaUrls;
  if (value == null) return null;
  if (_mediaUrls is EqualUnmodifiableListView) return _mediaUrls;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Tipo de media ('image', 'video').
@override final  String? mediaType;
/// Contador de likes.
@override@JsonKey() final  int likesCount;
/// Contador de comentarios.
@override@JsonKey() final  int commentsCount;
/// Contador de compartidos.
@override@JsonKey() final  int sharesCount;
/// Si el usuario actual dio like.
@override@JsonKey() final  bool isLiked;
/// Si el usuario actual guardó el post.
@override@JsonKey() final  bool isBookmarked;
/// Hash de verificación de contenido (Content DNA).
@override final  String? contentDNA;
/// Capa de realidad (Tech, Art, etc.).
@override final  String? realityLayer;
/// Quién la ve: PUBLIC, FOLLOWERS o PRIVATE.
@override@JsonKey() final  String visibility;
/// Metadatos flexibles.
 final  Map<String, dynamic>? _metadata;
/// Metadatos flexibles.
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Fecha de creación.
@override final  DateTime createdAt;
/// Fecha de actualización.
@override final  DateTime updatedAt;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PostModelCopyWith<_PostModel> get copyWith => __$PostModelCopyWithImpl<_PostModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PostModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PostModel&&(identical(other.id, id) || other.id == id)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.username, username) || other.username == username)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.userKarma, userKarma) || other.userKarma == userKarma)&&(identical(other.content, content) || other.content == content)&&const DeepCollectionEquality().equals(other.mediaUrls, _mediaUrls)&&(identical(other.mediaType, mediaType) || other.mediaType == mediaType)&&(identical(other.likesCount, likesCount) || other.likesCount == likesCount)&&(identical(other.commentsCount, commentsCount) || other.commentsCount == commentsCount)&&(identical(other.sharesCount, sharesCount) || other.sharesCount == sharesCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.isBookmarked, isBookmarked) || other.isBookmarked == isBookmarked)&&(identical(other.contentDNA, contentDNA) || other.contentDNA == contentDNA)&&(identical(other.realityLayer, realityLayer) || other.realityLayer == realityLayer)&&(identical(other.visibility, visibility) || other.visibility == visibility)&&const DeepCollectionEquality().equals(other.metadata, _metadata)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hashAll([runtimeType,id,userId,username,userAvatar,userKarma,content,const DeepCollectionEquality().hash(_mediaUrls),mediaType,likesCount,commentsCount,sharesCount,isLiked,isBookmarked,contentDNA,realityLayer,visibility,const DeepCollectionEquality().hash(_metadata),createdAt,updatedAt]);
}

@override
String toString() {
    return 'PostModel(id: $id, userId: $userId, username: $username, userAvatar: $userAvatar, userKarma: $userKarma, content: $content, mediaUrls: $mediaUrls, mediaType: $mediaType, likesCount: $likesCount, commentsCount: $commentsCount, sharesCount: $sharesCount, isLiked: $isLiked, isBookmarked: $isBookmarked, contentDNA: $contentDNA, realityLayer: $realityLayer, visibility: $visibility, metadata: $metadata, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$PostModelCopyWith<$Res> implements $PostModelCopyWith<$Res> {
  factory _$PostModelCopyWith(_PostModel value, $Res Function(_PostModel) _then) = __$PostModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String userId, String? username, String? userAvatar, int userKarma, String content, List<String>? mediaUrls, String? mediaType, int likesCount, int commentsCount, int sharesCount, bool isLiked, bool isBookmarked, String? contentDNA, String? realityLayer, String visibility, Map<String, dynamic>? metadata, DateTime createdAt, DateTime updatedAt
});




}
/// @nodoc
class __$PostModelCopyWithImpl<$Res>
    implements _$PostModelCopyWith<$Res> {
  __$PostModelCopyWithImpl(this._self, this._then);

  final _PostModel _self;
  final $Res Function(_PostModel) _then;

/// Create a copy of PostModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? userId = null,Object? username = freezed,Object? userAvatar = freezed,Object? userKarma = null,Object? content = null,Object? mediaUrls = freezed,Object? mediaType = freezed,Object? likesCount = null,Object? commentsCount = null,Object? sharesCount = null,Object? isLiked = null,Object? isBookmarked = null,Object? contentDNA = freezed,Object? realityLayer = freezed,Object? visibility = null,Object? metadata = freezed,Object? createdAt = null,Object? updatedAt = null,}) {
  return _then(_PostModel(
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
