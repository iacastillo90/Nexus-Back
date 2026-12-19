// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$UserEntity {

/// ID único del usuario (UUID v4 generado por el Backend).
 String get id;/// Nombre de usuario único (@handle).
 String get username;/// Correo electrónico verificado.
 String get email;/// Nombre real (opcional).
 String? get firstName;/// Apellido real (opcional).
 String? get lastName;/// Indica si la cuenta está activa (no baneada/suspendida).
 bool get isActive;/// Indica si el usuario ha verificado su identidad (Blue Check).
 bool get isVerified;/// Indica si el asistente IA (Echo) está habilitado para este usuario.
 bool get echoEnabled;/// Plan de suscripción de Echo.
/// Valores: 'free' (básico), 'premium' (avanzado), 'creator' (ilimitado).
 String get echoPlan;/// Configuración del gemelo digital (Auto-Reply, Autonomy).
 Map<String, dynamic>? get echoConfig;/// Foto de perfil.
 String? get avatarUrl;/// Rol ('user' o 'admin').
 String get role;/// false si los términos cambiaron desde que los aceptó: hay que pedirlos de nuevo.
 bool get termsAccepted;/// Versión vigente de los términos, la que se envía al aceptarlos.
 String? get termsVersionCurrent;/// Puntos de karma.
 int get karmaPoints;/// Fecha de creación de la cuenta.
 DateTime get createdAt;/// Fecha de última actualización del perfil.
 DateTime? get updatedAt;
/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserEntityCopyWith<UserEntity> get copyWith => _$UserEntityCopyWithImpl<UserEntity>(this as UserEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as UserEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.echoEnabled, _this.echoEnabled) || other.echoEnabled == _this.echoEnabled)&&(identical(other.echoPlan, _this.echoPlan) || other.echoPlan == _this.echoPlan)&&const DeepCollectionEquality().equals(other.echoConfig, _this.echoConfig)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.termsAccepted, _this.termsAccepted) || other.termsAccepted == _this.termsAccepted)&&(identical(other.termsVersionCurrent, _this.termsVersionCurrent) || other.termsVersionCurrent == _this.termsVersionCurrent)&&(identical(other.karmaPoints, _this.karmaPoints) || other.karmaPoints == _this.karmaPoints)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}


@override
int get hashCode {
  final _this = this as UserEntity;
  return Object.hash(runtimeType,_this.id,_this.username,_this.email,_this.firstName,_this.lastName,_this.isActive,_this.isVerified,_this.echoEnabled,_this.echoPlan,const DeepCollectionEquality().hash(_this.echoConfig),_this.avatarUrl,_this.role,_this.termsAccepted,_this.termsVersionCurrent,_this.karmaPoints,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as UserEntity;
  return 'UserEntity(id: ${_this.id}, username: ${_this.username}, email: ${_this.email}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, isActive: ${_this.isActive}, isVerified: ${_this.isVerified}, echoEnabled: ${_this.echoEnabled}, echoPlan: ${_this.echoPlan}, echoConfig: ${_this.echoConfig}, avatarUrl: ${_this.avatarUrl}, role: ${_this.role}, termsAccepted: ${_this.termsAccepted}, termsVersionCurrent: ${_this.termsVersionCurrent}, karmaPoints: ${_this.karmaPoints}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UserEntityCopyWith<$Res>  {
  factory $UserEntityCopyWith(UserEntity value, $Res Function(UserEntity) _then) = _$UserEntityCopyWithImpl;
@useResult
$Res call({
 String id, String username, String email, String? firstName, String? lastName, bool isActive, bool isVerified, bool echoEnabled, String echoPlan, Map<String, dynamic>? echoConfig, String? avatarUrl, String role, bool termsAccepted, String? termsVersionCurrent, int karmaPoints, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$UserEntityCopyWithImpl<$Res>
    implements $UserEntityCopyWith<$Res> {
  _$UserEntityCopyWithImpl(this._self, this._then);

  final UserEntity _self;
  final $Res Function(UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = null,Object? firstName = freezed,Object? lastName = freezed,Object? isActive = null,Object? isVerified = null,Object? echoEnabled = null,Object? echoPlan = null,Object? echoConfig = freezed,Object? avatarUrl = freezed,Object? role = null,Object? termsAccepted = null,Object? termsVersionCurrent = freezed,Object? karmaPoints = null,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,echoEnabled: null == echoEnabled ? _self.echoEnabled : echoEnabled // ignore: cast_nullable_to_non_nullable
as bool,echoPlan: null == echoPlan ? _self.echoPlan : echoPlan // ignore: cast_nullable_to_non_nullable
as String,echoConfig: freezed == echoConfig ? _self.echoConfig : echoConfig // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsVersionCurrent: freezed == termsVersionCurrent ? _self.termsVersionCurrent : termsVersionCurrent // ignore: cast_nullable_to_non_nullable
as String?,karmaPoints: null == karmaPoints ? _self.karmaPoints : karmaPoints // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [UserEntity].
extension UserEntityPatterns on UserEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserEntity value)  $default,){
final _that = this;
switch (_that) {
case _UserEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserEntity value)?  $default,){
final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String username,  String email,  String? firstName,  String? lastName,  bool isActive,  bool isVerified,  bool echoEnabled,  String echoPlan,  Map<String, dynamic>? echoConfig,  String? avatarUrl,  String role,  bool termsAccepted,  String? termsVersionCurrent,  int karmaPoints,  DateTime createdAt,  DateTime? updatedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.isActive,_that.isVerified,_that.echoEnabled,_that.echoPlan,_that.echoConfig,_that.avatarUrl,_that.role,_that.termsAccepted,_that.termsVersionCurrent,_that.karmaPoints,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String username,  String email,  String? firstName,  String? lastName,  bool isActive,  bool isVerified,  bool echoEnabled,  String echoPlan,  Map<String, dynamic>? echoConfig,  String? avatarUrl,  String role,  bool termsAccepted,  String? termsVersionCurrent,  int karmaPoints,  DateTime createdAt,  DateTime? updatedAt)  $default,) {final _that = this;
switch (_that) {
case _UserEntity():
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.isActive,_that.isVerified,_that.echoEnabled,_that.echoPlan,_that.echoConfig,_that.avatarUrl,_that.role,_that.termsAccepted,_that.termsVersionCurrent,_that.karmaPoints,_that.createdAt,_that.updatedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String username,  String email,  String? firstName,  String? lastName,  bool isActive,  bool isVerified,  bool echoEnabled,  String echoPlan,  Map<String, dynamic>? echoConfig,  String? avatarUrl,  String role,  bool termsAccepted,  String? termsVersionCurrent,  int karmaPoints,  DateTime createdAt,  DateTime? updatedAt)?  $default,) {final _that = this;
switch (_that) {
case _UserEntity() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.isActive,_that.isVerified,_that.echoEnabled,_that.echoPlan,_that.echoConfig,_that.avatarUrl,_that.role,_that.termsAccepted,_that.termsVersionCurrent,_that.karmaPoints,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc


class _UserEntity extends UserEntity {
  const _UserEntity({required this.id, required this.username, required this.email, this.firstName, this.lastName, this.isActive = true, this.isVerified = false, this.echoEnabled = false, this.echoPlan = 'free',  Map<String, dynamic>? echoConfig, this.avatarUrl, this.role = 'user', this.termsAccepted = true, this.termsVersionCurrent, this.karmaPoints = 0, required this.createdAt, this.updatedAt}): _echoConfig = echoConfig,super._();
  

/// ID único del usuario (UUID v4 generado por el Backend).
@override final  String id;
/// Nombre de usuario único (@handle).
@override final  String username;
/// Correo electrónico verificado.
@override final  String email;
/// Nombre real (opcional).
@override final  String? firstName;
/// Apellido real (opcional).
@override final  String? lastName;
/// Indica si la cuenta está activa (no baneada/suspendida).
@override@JsonKey() final  bool isActive;
/// Indica si el usuario ha verificado su identidad (Blue Check).
@override@JsonKey() final  bool isVerified;
/// Indica si el asistente IA (Echo) está habilitado para este usuario.
@override@JsonKey() final  bool echoEnabled;
/// Plan de suscripción de Echo.
/// Valores: 'free' (básico), 'premium' (avanzado), 'creator' (ilimitado).
@override@JsonKey() final  String echoPlan;
/// Configuración del gemelo digital (Auto-Reply, Autonomy).
 final  Map<String, dynamic>? _echoConfig;
/// Configuración del gemelo digital (Auto-Reply, Autonomy).
@override Map<String, dynamic>? get echoConfig {
  final value = _echoConfig;
  if (value == null) return null;
  if (_echoConfig is EqualUnmodifiableMapView) return _echoConfig;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}

/// Foto de perfil.
@override final  String? avatarUrl;
/// Rol ('user' o 'admin').
@override@JsonKey() final  String role;
/// false si los términos cambiaron desde que los aceptó: hay que pedirlos de nuevo.
@override@JsonKey() final  bool termsAccepted;
/// Versión vigente de los términos, la que se envía al aceptarlos.
@override final  String? termsVersionCurrent;
/// Puntos de karma.
@override@JsonKey() final  int karmaPoints;
/// Fecha de creación de la cuenta.
@override final  DateTime createdAt;
/// Fecha de última actualización del perfil.
@override final  DateTime? updatedAt;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserEntityCopyWith<_UserEntity> get copyWith => __$UserEntityCopyWithImpl<_UserEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.echoEnabled, echoEnabled) || other.echoEnabled == echoEnabled)&&(identical(other.echoPlan, echoPlan) || other.echoPlan == echoPlan)&&const DeepCollectionEquality().equals(other.echoConfig, _echoConfig)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.role, role) || other.role == role)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsVersionCurrent, termsVersionCurrent) || other.termsVersionCurrent == termsVersionCurrent)&&(identical(other.karmaPoints, karmaPoints) || other.karmaPoints == karmaPoints)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,username,email,firstName,lastName,isActive,isVerified,echoEnabled,echoPlan,const DeepCollectionEquality().hash(_echoConfig),avatarUrl,role,termsAccepted,termsVersionCurrent,karmaPoints,createdAt,updatedAt);
}

@override
String toString() {
    return 'UserEntity(id: $id, username: $username, email: $email, firstName: $firstName, lastName: $lastName, isActive: $isActive, isVerified: $isVerified, echoEnabled: $echoEnabled, echoPlan: $echoPlan, echoConfig: $echoConfig, avatarUrl: $avatarUrl, role: $role, termsAccepted: $termsAccepted, termsVersionCurrent: $termsVersionCurrent, karmaPoints: $karmaPoints, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserEntityCopyWith<$Res> implements $UserEntityCopyWith<$Res> {
  factory _$UserEntityCopyWith(_UserEntity value, $Res Function(_UserEntity) _then) = __$UserEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String email, String? firstName, String? lastName, bool isActive, bool isVerified, bool echoEnabled, String echoPlan, Map<String, dynamic>? echoConfig, String? avatarUrl, String role, bool termsAccepted, String? termsVersionCurrent, int karmaPoints, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$UserEntityCopyWithImpl<$Res>
    implements _$UserEntityCopyWith<$Res> {
  __$UserEntityCopyWithImpl(this._self, this._then);

  final _UserEntity _self;
  final $Res Function(_UserEntity) _then;

/// Create a copy of UserEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = null,Object? firstName = freezed,Object? lastName = freezed,Object? isActive = null,Object? isVerified = null,Object? echoEnabled = null,Object? echoPlan = null,Object? echoConfig = freezed,Object? avatarUrl = freezed,Object? role = null,Object? termsAccepted = null,Object? termsVersionCurrent = freezed,Object? karmaPoints = null,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_UserEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,username: null == username ? _self.username : username // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,firstName: freezed == firstName ? _self.firstName : firstName // ignore: cast_nullable_to_non_nullable
as String?,lastName: freezed == lastName ? _self.lastName : lastName // ignore: cast_nullable_to_non_nullable
as String?,isActive: null == isActive ? _self.isActive : isActive // ignore: cast_nullable_to_non_nullable
as bool,isVerified: null == isVerified ? _self.isVerified : isVerified // ignore: cast_nullable_to_non_nullable
as bool,echoEnabled: null == echoEnabled ? _self.echoEnabled : echoEnabled // ignore: cast_nullable_to_non_nullable
as bool,echoPlan: null == echoPlan ? _self.echoPlan : echoPlan // ignore: cast_nullable_to_non_nullable
as String,echoConfig: freezed == echoConfig ? _self._echoConfig : echoConfig // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,avatarUrl: freezed == avatarUrl ? _self.avatarUrl : avatarUrl // ignore: cast_nullable_to_non_nullable
as String?,role: null == role ? _self.role : role // ignore: cast_nullable_to_non_nullable
as String,termsAccepted: null == termsAccepted ? _self.termsAccepted : termsAccepted // ignore: cast_nullable_to_non_nullable
as bool,termsVersionCurrent: freezed == termsVersionCurrent ? _self.termsVersionCurrent : termsVersionCurrent // ignore: cast_nullable_to_non_nullable
as String?,karmaPoints: null == karmaPoints ? _self.karmaPoints : karmaPoints // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
