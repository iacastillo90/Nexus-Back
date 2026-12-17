// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dream_contribution_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DreamContributionEntity {

/// ID único de la contribución.
 String get id;/// ID del sueño al que pertenece.
 String get dreamId;/// ID del autor.
 String get userId;/// Nombre del autor (caché).
 String get userName;/// Avatar del autor (caché).
 String? get userAvatar;/// Texto narrativo.
 String get content;/// Posición en la secuencia (1, 2, 3...).
 int get order;/// Fecha de creación.
 DateTime get createdAt;/// Contador de likes locales.
 int get likeCount;/// Si el usuario actual le dio like.
 bool get isLiked;
/// Create a copy of DreamContributionEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DreamContributionEntityCopyWith<DreamContributionEntity> get copyWith => _$DreamContributionEntityCopyWithImpl<DreamContributionEntity>(this as DreamContributionEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DreamContributionEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DreamContributionEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dreamId, _this.dreamId) || other.dreamId == _this.dreamId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.userAvatar, _this.userAvatar) || other.userAvatar == _this.userAvatar)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked));
}


@override
int get hashCode {
  final _this = this as DreamContributionEntity;
  return Object.hash(runtimeType,_this.id,_this.dreamId,_this.userId,_this.userName,_this.userAvatar,_this.content,_this.order,_this.createdAt,_this.likeCount,_this.isLiked);
}

@override
String toString() {
  final _this = this as DreamContributionEntity;
  return 'DreamContributionEntity(id: ${_this.id}, dreamId: ${_this.dreamId}, userId: ${_this.userId}, userName: ${_this.userName}, userAvatar: ${_this.userAvatar}, content: ${_this.content}, order: ${_this.order}, createdAt: ${_this.createdAt}, likeCount: ${_this.likeCount}, isLiked: ${_this.isLiked})';
}


}

/// @nodoc
abstract mixin class $DreamContributionEntityCopyWith<$Res>  {
  factory $DreamContributionEntityCopyWith(DreamContributionEntity value, $Res Function(DreamContributionEntity) _then) = _$DreamContributionEntityCopyWithImpl;
@useResult
$Res call({
 String id, String dreamId, String userId, String userName, String? userAvatar, String content, int order, DateTime createdAt, int likeCount, bool isLiked
});




}
/// @nodoc
class _$DreamContributionEntityCopyWithImpl<$Res>
    implements $DreamContributionEntityCopyWith<$Res> {
  _$DreamContributionEntityCopyWithImpl(this._self, this._then);

  final DreamContributionEntity _self;
  final $Res Function(DreamContributionEntity) _then;

/// Create a copy of DreamContributionEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dreamId = null,Object? userId = null,Object? userName = null,Object? userAvatar = freezed,Object? content = null,Object? order = null,Object? createdAt = null,Object? likeCount = null,Object? isLiked = null,}) {
  return _then(DreamContributionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dreamId: null == dreamId ? _self.dreamId : dreamId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DreamContributionEntity].
extension DreamContributionEntityPatterns on DreamContributionEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DreamContributionEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DreamContributionEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DreamContributionEntity value)  $default,){
final _that = this;
switch (_that) {
case _DreamContributionEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DreamContributionEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DreamContributionEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dreamId,  String userId,  String userName,  String? userAvatar,  String content,  int order,  DateTime createdAt,  int likeCount,  bool isLiked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DreamContributionEntity() when $default != null:
return $default(_that.id,_that.dreamId,_that.userId,_that.userName,_that.userAvatar,_that.content,_that.order,_that.createdAt,_that.likeCount,_that.isLiked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dreamId,  String userId,  String userName,  String? userAvatar,  String content,  int order,  DateTime createdAt,  int likeCount,  bool isLiked)  $default,) {final _that = this;
switch (_that) {
case _DreamContributionEntity():
return $default(_that.id,_that.dreamId,_that.userId,_that.userName,_that.userAvatar,_that.content,_that.order,_that.createdAt,_that.likeCount,_that.isLiked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dreamId,  String userId,  String userName,  String? userAvatar,  String content,  int order,  DateTime createdAt,  int likeCount,  bool isLiked)?  $default,) {final _that = this;
switch (_that) {
case _DreamContributionEntity() when $default != null:
return $default(_that.id,_that.dreamId,_that.userId,_that.userName,_that.userAvatar,_that.content,_that.order,_that.createdAt,_that.likeCount,_that.isLiked);case _:
  return null;

}
}

}

/// @nodoc


class _DreamContributionEntity extends DreamContributionEntity {
  const _DreamContributionEntity({required this.id, required this.dreamId, required this.userId, required this.userName, this.userAvatar, required this.content, required this.order, required this.createdAt, this.likeCount = 0, this.isLiked = false}): super._();
  

/// ID único de la contribución.
@override final  String id;
/// ID del sueño al que pertenece.
@override final  String dreamId;
/// ID del autor.
@override final  String userId;
/// Nombre del autor (caché).
@override final  String userName;
/// Avatar del autor (caché).
@override final  String? userAvatar;
/// Texto narrativo.
@override final  String content;
/// Posición en la secuencia (1, 2, 3...).
@override final  int order;
/// Fecha de creación.
@override final  DateTime createdAt;
/// Contador de likes locales.
@override@JsonKey() final  int likeCount;
/// Si el usuario actual le dio like.
@override@JsonKey() final  bool isLiked;

/// Create a copy of DreamContributionEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DreamContributionEntityCopyWith<_DreamContributionEntity> get copyWith => __$DreamContributionEntityCopyWithImpl<_DreamContributionEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DreamContributionEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.dreamId, dreamId) || other.dreamId == dreamId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.content, content) || other.content == content)&&(identical(other.order, order) || other.order == order)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,dreamId,userId,userName,userAvatar,content,order,createdAt,likeCount,isLiked);
}

@override
String toString() {
    return 'DreamContributionEntity(id: $id, dreamId: $dreamId, userId: $userId, userName: $userName, userAvatar: $userAvatar, content: $content, order: $order, createdAt: $createdAt, likeCount: $likeCount, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class _$DreamContributionEntityCopyWith<$Res> implements $DreamContributionEntityCopyWith<$Res> {
  factory _$DreamContributionEntityCopyWith(_DreamContributionEntity value, $Res Function(_DreamContributionEntity) _then) = __$DreamContributionEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String dreamId, String userId, String userName, String? userAvatar, String content, int order, DateTime createdAt, int likeCount, bool isLiked
});




}
/// @nodoc
class __$DreamContributionEntityCopyWithImpl<$Res>
    implements _$DreamContributionEntityCopyWith<$Res> {
  __$DreamContributionEntityCopyWithImpl(this._self, this._then);

  final _DreamContributionEntity _self;
  final $Res Function(_DreamContributionEntity) _then;

/// Create a copy of DreamContributionEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dreamId = null,Object? userId = null,Object? userName = null,Object? userAvatar = freezed,Object? content = null,Object? order = null,Object? createdAt = null,Object? likeCount = null,Object? isLiked = null,}) {
  return _then(_DreamContributionEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dreamId: null == dreamId ? _self.dreamId : dreamId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
