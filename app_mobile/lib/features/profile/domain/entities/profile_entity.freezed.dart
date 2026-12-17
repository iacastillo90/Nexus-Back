// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileEntity {

/// ID del usuario.
 String get id;/// Handle único (@username).
 String get username;/// Email (puede estar ofuscado si no es el propio usuario).
 String? get email; String? get firstName; String? get lastName;/// URL del avatar.
 String? get avatar;/// URL de la imagen de portada.
 String? get coverImage;/// Biografía corta.
 String? get bio;/// Ubicación (Ciudad, País).
 String? get location;/// Enlace externo.
 String? get website;/// Cantidad de seguidores.
 int get followersCount;/// Cantidad de seguidos.
 int get followingCount;/// Cantidad de publicaciones.
 int get postsCount;/// Puntuación detallada de Karma.
 KarmaEntity get karma;/// Lista de insignias ganadas.
 List<BadgeEntity>? get badges;/// Fecha de registro.
 DateTime get createdAt;/// Indica si el usuario actual sigue a este perfil.
 bool? get isFollowing;/// Indica si es un usuario Premium.
 bool? get isPremium;
/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileEntityCopyWith<ProfileEntity> get copyWith => _$ProfileEntityCopyWithImpl<ProfileEntity>(this as ProfileEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ProfileEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.coverImage, _this.coverImage) || other.coverImage == _this.coverImage)&&(identical(other.bio, _this.bio) || other.bio == _this.bio)&&(identical(other.location, _this.location) || other.location == _this.location)&&(identical(other.website, _this.website) || other.website == _this.website)&&(identical(other.followersCount, _this.followersCount) || other.followersCount == _this.followersCount)&&(identical(other.followingCount, _this.followingCount) || other.followingCount == _this.followingCount)&&(identical(other.postsCount, _this.postsCount) || other.postsCount == _this.postsCount)&&(identical(other.karma, _this.karma) || other.karma == _this.karma)&&const DeepCollectionEquality().equals(other.badges, _this.badges)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.isFollowing, _this.isFollowing) || other.isFollowing == _this.isFollowing)&&(identical(other.isPremium, _this.isPremium) || other.isPremium == _this.isPremium));
}


@override
int get hashCode {
  final _this = this as ProfileEntity;
  return Object.hash(runtimeType,_this.id,_this.username,_this.email,_this.firstName,_this.lastName,_this.avatar,_this.coverImage,_this.bio,_this.location,_this.website,_this.followersCount,_this.followingCount,_this.postsCount,_this.karma,const DeepCollectionEquality().hash(_this.badges),_this.createdAt,_this.isFollowing,_this.isPremium);
}

@override
String toString() {
  final _this = this as ProfileEntity;
  return 'ProfileEntity(id: ${_this.id}, username: ${_this.username}, email: ${_this.email}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, avatar: ${_this.avatar}, coverImage: ${_this.coverImage}, bio: ${_this.bio}, location: ${_this.location}, website: ${_this.website}, followersCount: ${_this.followersCount}, followingCount: ${_this.followingCount}, postsCount: ${_this.postsCount}, karma: ${_this.karma}, badges: ${_this.badges}, createdAt: ${_this.createdAt}, isFollowing: ${_this.isFollowing}, isPremium: ${_this.isPremium})';
}


}

/// @nodoc
abstract mixin class $ProfileEntityCopyWith<$Res>  {
  factory $ProfileEntityCopyWith(ProfileEntity value, $Res Function(ProfileEntity) _then) = _$ProfileEntityCopyWithImpl;
@useResult
$Res call({
 String id, String username, String? email, String? firstName, String? lastName, String? avatar, String? coverImage, String? bio, String? location, String? website, int followersCount, int followingCount, int postsCount, KarmaEntity karma, List<BadgeEntity>? badges, DateTime createdAt, bool? isFollowing, bool? isPremium
});


$KarmaEntityCopyWith<$Res> get karma;

}
/// @nodoc
class _$ProfileEntityCopyWithImpl<$Res>
    implements $ProfileEntityCopyWith<$Res> {
  _$ProfileEntityCopyWithImpl(this._self, this._then);

  final ProfileEntity _self;
  final $Res Function(ProfileEntity) _then;

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? avatar = freezed,Object? coverImage = freezed,Object? bio = freezed,Object? location = freezed,Object? website = freezed,Object? followersCount = null,Object? followingCount = null,Object? postsCount = null,Object? karma = null,Object? badges = freezed,Object? createdAt = null,Object? isFollowing = freezed,Object? isPremium = freezed,}) {
  return _then(ProfileEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,coverImage: freezed == coverImage ? _self.coverImage : coverImage // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,postsCount: null == postsCount ? _self.postsCount : postsCount // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as KarmaEntity,badges: freezed == badges ? _self.badges : badges // ignore: cast_nullable_to_non_nullable
as List<BadgeEntity>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isFollowing: freezed == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool?,isPremium: freezed == isPremium ? _self.isPremium : isPremium // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KarmaEntityCopyWith<$Res> get karma {
  
  return $KarmaEntityCopyWith<$Res>(_self.karma, (value) {
    return _then(_self.copyWith(karma: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileEntity].
extension ProfileEntityPatterns on ProfileEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileEntity value)  $default,){
final _that = this;
switch (_that) {
case _ProfileEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String? email,  String? firstName,  String? lastName,  String? avatar,  String? coverImage,  String? bio,  String? location,  String? website,  int followersCount,  int followingCount,  int postsCount,  KarmaEntity karma,  List<BadgeEntity>? badges,  DateTime createdAt,  bool? isFollowing,  bool? isPremium)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileEntity() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.avatar,_that.coverImage,_that.bio,_that.location,_that.website,_that.followersCount,_that.followingCount,_that.postsCount,_that.karma,_that.badges,_that.createdAt,_that.isFollowing,_that.isPremium);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String? email,  String? firstName,  String? lastName,  String? avatar,  String? coverImage,  String? bio,  String? location,  String? website,  int followersCount,  int followingCount,  int postsCount,  KarmaEntity karma,  List<BadgeEntity>? badges,  DateTime createdAt,  bool? isFollowing,  bool? isPremium)  $default,) {final _that = this;
switch (_that) {
case _ProfileEntity():
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.avatar,_that.coverImage,_that.bio,_that.location,_that.website,_that.followersCount,_that.followingCount,_that.postsCount,_that.karma,_that.badges,_that.createdAt,_that.isFollowing,_that.isPremium);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String? email,  String? firstName,  String? lastName,  String? avatar,  String? coverImage,  String? bio,  String? location,  String? website,  int followersCount,  int followingCount,  int postsCount,  KarmaEntity karma,  List<BadgeEntity>? badges,  DateTime createdAt,  bool? isFollowing,  bool? isPremium)?  $default,) {final _that = this;
switch (_that) {
case _ProfileEntity() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.avatar,_that.coverImage,_that.bio,_that.location,_that.website,_that.followersCount,_that.followingCount,_that.postsCount,_that.karma,_that.badges,_that.createdAt,_that.isFollowing,_that.isPremium);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileEntity extends ProfileEntity {
  const _ProfileEntity({required this.id, required this.username, this.email, this.firstName, this.lastName, this.avatar, this.coverImage, this.bio, this.location, this.website, required this.followersCount, required this.followingCount, required this.postsCount, required this.karma,  List<BadgeEntity>? badges, required this.createdAt, this.isFollowing, this.isPremium}): _badges = badges,super._();
  

/// ID del usuario.
@override final  String id;
/// Handle único (@username).
@override final  String username;
/// Email (puede estar ofuscado si no es el propio usuario).
@override final  String? email;
@override final  String? firstName;
@override final  String? lastName;
/// URL del avatar.
@override final  String? avatar;
/// URL de la imagen de portada.
@override final  String? coverImage;
/// Biografía corta.
@override final  String? bio;
/// Ubicación (Ciudad, País).
@override final  String? location;
/// Enlace externo.
@override final  String? website;
/// Cantidad de seguidores.
@override final  int followersCount;
/// Cantidad de seguidos.
@override final  int followingCount;
/// Cantidad de publicaciones.
@override final  int postsCount;
/// Puntuación detallada de Karma.
@override final  KarmaEntity karma;
/// Lista de insignias ganadas.
 final  List<BadgeEntity>? _badges;
/// Lista de insignias ganadas.
@override List<BadgeEntity>? get badges {
  final value = _badges;
  if (value == null) return null;
  if (_badges is EqualUnmodifiableListView) return _badges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

/// Fecha de registro.
@override final  DateTime createdAt;
/// Indica si el usuario actual sigue a este perfil.
@override final  bool? isFollowing;
/// Indica si es un usuario Premium.
@override final  bool? isPremium;

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileEntityCopyWith<_ProfileEntity> get copyWith => __$ProfileEntityCopyWithImpl<_ProfileEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.coverImage, coverImage) || other.coverImage == coverImage)&&(identical(other.bio, bio) || other.bio == bio)&&(identical(other.location, location) || other.location == location)&&(identical(other.website, website) || other.website == website)&&(identical(other.followersCount, followersCount) || other.followersCount == followersCount)&&(identical(other.followingCount, followingCount) || other.followingCount == followingCount)&&(identical(other.postsCount, postsCount) || other.postsCount == postsCount)&&(identical(other.karma, karma) || other.karma == karma)&&const DeepCollectionEquality().equals(other.badges, _badges)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.isFollowing, isFollowing) || other.isFollowing == isFollowing)&&(identical(other.isPremium, isPremium) || other.isPremium == isPremium));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,username,email,firstName,lastName,avatar,coverImage,bio,location,website,followersCount,followingCount,postsCount,karma,const DeepCollectionEquality().hash(_badges),createdAt,isFollowing,isPremium);
}

@override
String toString() {
    return 'ProfileEntity(id: $id, username: $username, email: $email, firstName: $firstName, lastName: $lastName, avatar: $avatar, coverImage: $coverImage, bio: $bio, location: $location, website: $website, followersCount: $followersCount, followingCount: $followingCount, postsCount: $postsCount, karma: $karma, badges: $badges, createdAt: $createdAt, isFollowing: $isFollowing, isPremium: $isPremium)';
}


}

/// @nodoc
abstract mixin class _$ProfileEntityCopyWith<$Res> implements $ProfileEntityCopyWith<$Res> {
  factory _$ProfileEntityCopyWith(_ProfileEntity value, $Res Function(_ProfileEntity) _then) = __$ProfileEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String? email, String? firstName, String? lastName, String? avatar, String? coverImage, String? bio, String? location, String? website, int followersCount, int followingCount, int postsCount, KarmaEntity karma, List<BadgeEntity>? badges, DateTime createdAt, bool? isFollowing, bool? isPremium
});


@override $KarmaEntityCopyWith<$Res> get karma;

}
/// @nodoc
class __$ProfileEntityCopyWithImpl<$Res>
    implements _$ProfileEntityCopyWith<$Res> {
  __$ProfileEntityCopyWithImpl(this._self, this._then);

  final _ProfileEntity _self;
  final $Res Function(_ProfileEntity) _then;

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = freezed,Object? firstName = freezed,Object? lastName = freezed,Object? avatar = freezed,Object? coverImage = freezed,Object? bio = freezed,Object? location = freezed,Object? website = freezed,Object? followersCount = null,Object? followingCount = null,Object? postsCount = null,Object? karma = null,Object? badges = freezed,Object? createdAt = null,Object? isFollowing = freezed,Object? isPremium = freezed,}) {
  return _then(_ProfileEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: freezed == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String?,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,avatar: freezed == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String?,coverImage: freezed == coverImage ? _self.coverImage : coverImage // ignore: cast_nullable_to_non_nullable
as String?,bio: freezed == bio ? _self.bio : bio // ignore: cast_nullable_to_non_nullable
as String?,location: freezed == location ? _self.location : location // ignore: cast_nullable_to_non_nullable
as String?,website: freezed == website ? _self.website : website // ignore: cast_nullable_to_non_nullable
as String?,followersCount: null == followersCount ? _self.followersCount : followersCount // ignore: cast_nullable_to_non_nullable
as int,followingCount: null == followingCount ? _self.followingCount : followingCount // ignore: cast_nullable_to_non_nullable
as int,postsCount: null == postsCount ? _self.postsCount : postsCount // ignore: cast_nullable_to_non_nullable
as int,karma: null == karma ? _self.karma : karma // ignore: cast_nullable_to_non_nullable
as KarmaEntity,badges: freezed == badges ? _self._badges : badges // ignore: cast_nullable_to_non_nullable
as List<BadgeEntity>?,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,isFollowing: freezed == isFollowing ? _self.isFollowing : isFollowing // ignore: cast_nullable_to_non_nullable
as bool?,isPremium: freezed == isPremium ? _self.isPremium : isPremium // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of ProfileEntity
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$KarmaEntityCopyWith<$Res> get karma {
  
  return $KarmaEntityCopyWith<$Res>(_self.karma, (value) {
    return _then(_self.copyWith(karma: value));
  });
}
}

// dart format on
