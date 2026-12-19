// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'user_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$UserModel {

/// ID único (UUID).
 String get id;/// Nombre de usuario único.
 String get username;/// Correo electrónico.
 String get email;/// Nombre real (opcional).
 String? get firstName;/// Apellido real (opcional).
 String? get lastName;/// Si la cuenta está activa.
 bool get isActive;/// Si el email/identidad está verificada.
 bool get isVerified;/// Si tiene activado el asistente Echo.
 bool get echoEnabled;/// Plan de suscripción ('free', 'premium').
 String get echoPlan;/// Configuración del gemelo digital.
 Map<String, dynamic>? get echoConfig;/// Foto de perfil.
 String? get avatarUrl;/// Rol ('user' o 'admin').
 String get role;/// false si los términos cambiaron desde que los aceptó: hay que pedirlos de nuevo.
 bool get termsAccepted;/// Versión vigente de los términos, la que se envía al aceptarlos.
 String? get termsVersionCurrent;/// Puntos de karma.
 int get karmaPoints;/// Fecha de creación.
 DateTime get createdAt;/// Fecha de última actualización.
 DateTime? get updatedAt;
/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$UserModelCopyWith<UserModel> get copyWith => _$UserModelCopyWithImpl<UserModel>(this as UserModel, _$identity);

  /// Serializes this UserModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as UserModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UserModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.username, _this.username) || other.username == _this.username)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.firstName, _this.firstName) || other.firstName == _this.firstName)&&(identical(other.lastName, _this.lastName) || other.lastName == _this.lastName)&&(identical(other.isActive, _this.isActive) || other.isActive == _this.isActive)&&(identical(other.isVerified, _this.isVerified) || other.isVerified == _this.isVerified)&&(identical(other.echoEnabled, _this.echoEnabled) || other.echoEnabled == _this.echoEnabled)&&(identical(other.echoPlan, _this.echoPlan) || other.echoPlan == _this.echoPlan)&&const DeepCollectionEquality().equals(other.echoConfig, _this.echoConfig)&&(identical(other.avatarUrl, _this.avatarUrl) || other.avatarUrl == _this.avatarUrl)&&(identical(other.role, _this.role) || other.role == _this.role)&&(identical(other.termsAccepted, _this.termsAccepted) || other.termsAccepted == _this.termsAccepted)&&(identical(other.termsVersionCurrent, _this.termsVersionCurrent) || other.termsVersionCurrent == _this.termsVersionCurrent)&&(identical(other.karmaPoints, _this.karmaPoints) || other.karmaPoints == _this.karmaPoints)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.updatedAt, _this.updatedAt) || other.updatedAt == _this.updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as UserModel;
  return Object.hash(runtimeType,_this.id,_this.username,_this.email,_this.firstName,_this.lastName,_this.isActive,_this.isVerified,_this.echoEnabled,_this.echoPlan,const DeepCollectionEquality().hash(_this.echoConfig),_this.avatarUrl,_this.role,_this.termsAccepted,_this.termsVersionCurrent,_this.karmaPoints,_this.createdAt,_this.updatedAt);
}

@override
String toString() {
  final _this = this as UserModel;
  return 'UserModel(id: ${_this.id}, username: ${_this.username}, email: ${_this.email}, firstName: ${_this.firstName}, lastName: ${_this.lastName}, isActive: ${_this.isActive}, isVerified: ${_this.isVerified}, echoEnabled: ${_this.echoEnabled}, echoPlan: ${_this.echoPlan}, echoConfig: ${_this.echoConfig}, avatarUrl: ${_this.avatarUrl}, role: ${_this.role}, termsAccepted: ${_this.termsAccepted}, termsVersionCurrent: ${_this.termsVersionCurrent}, karmaPoints: ${_this.karmaPoints}, createdAt: ${_this.createdAt}, updatedAt: ${_this.updatedAt})';
}


}

/// @nodoc
abstract mixin class $UserModelCopyWith<$Res>  {
  factory $UserModelCopyWith(UserModel value, $Res Function(UserModel) _then) = _$UserModelCopyWithImpl;
@useResult
$Res call({
 String id, String username, String email, String? firstName, String? lastName, bool isActive, bool isVerified, bool echoEnabled, String echoPlan, Map<String, dynamic>? echoConfig, String? avatarUrl, String role, bool termsAccepted, String? termsVersionCurrent, int karmaPoints, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class _$UserModelCopyWithImpl<$Res>
    implements $UserModelCopyWith<$Res> {
  _$UserModelCopyWithImpl(this._self, this._then);

  final UserModel _self;
  final $Res Function(UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? username = null,Object? email = null,Object? firstName = freezed,Object? lastName = freezed,Object? isActive = null,Object? isVerified = null,Object? echoEnabled = null,Object? echoPlan = null,Object? echoConfig = freezed,Object? avatarUrl = freezed,Object? role = null,Object? termsAccepted = null,Object? termsVersionCurrent = freezed,Object? karmaPoints = null,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(UserModel(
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


/// Adds pattern-matching-related methods to [UserModel].
extension UserModelPatterns on UserModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _UserModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _UserModel value)  $default,){
final _that = this;
switch (_that) {
case _UserModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _UserModel value)?  $default,){
final _that = this;
switch (_that) {
case _UserModel() when $default != null:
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
case _UserModel() when $default != null:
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
case _UserModel():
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
case _UserModel() when $default != null:
return $default(_that.id,_that.username,_that.email,_that.firstName,_that.lastName,_that.isActive,_that.isVerified,_that.echoEnabled,_that.echoPlan,_that.echoConfig,_that.avatarUrl,_that.role,_that.termsAccepted,_that.termsVersionCurrent,_that.karmaPoints,_that.createdAt,_that.updatedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _UserModel extends UserModel {
  const _UserModel({required this.id, required this.username, required this.email, this.firstName, this.lastName, this.isActive = true, this.isVerified = false, this.echoEnabled = false, this.echoPlan = 'free',  Map<String, dynamic>? echoConfig, this.avatarUrl, this.role = 'user', this.termsAccepted = true, this.termsVersionCurrent, this.karmaPoints = 0, required this.createdAt, this.updatedAt}): _echoConfig = echoConfig,super._();
  factory _UserModel.fromJson(Map<String, dynamic> json) => _$UserModelFromJson(json);

/// ID único (UUID).
@override final  String id;
/// Nombre de usuario único.
@override final  String username;
/// Correo electrónico.
@override final  String email;
/// Nombre real (opcional).
@override final  String? firstName;
/// Apellido real (opcional).
@override final  String? lastName;
/// Si la cuenta está activa.
@override@JsonKey() final  bool isActive;
/// Si el email/identidad está verificada.
@override@JsonKey() final  bool isVerified;
/// Si tiene activado el asistente Echo.
@override@JsonKey() final  bool echoEnabled;
/// Plan de suscripción ('free', 'premium').
@override@JsonKey() final  String echoPlan;
/// Configuración del gemelo digital.
 final  Map<String, dynamic>? _echoConfig;
/// Configuración del gemelo digital.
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
/// Fecha de creación.
@override final  DateTime createdAt;
/// Fecha de última actualización.
@override final  DateTime? updatedAt;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UserModelCopyWith<_UserModel> get copyWith => __$UserModelCopyWithImpl<_UserModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$UserModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _UserModel&&(identical(other.id, id) || other.id == id)&&(identical(other.username, username) || other.username == username)&&(identical(other.email, email) || other.email == email)&&(identical(other.firstName, firstName) || other.firstName == firstName)&&(identical(other.lastName, lastName) || other.lastName == lastName)&&(identical(other.isActive, isActive) || other.isActive == isActive)&&(identical(other.isVerified, isVerified) || other.isVerified == isVerified)&&(identical(other.echoEnabled, echoEnabled) || other.echoEnabled == echoEnabled)&&(identical(other.echoPlan, echoPlan) || other.echoPlan == echoPlan)&&const DeepCollectionEquality().equals(other.echoConfig, _echoConfig)&&(identical(other.avatarUrl, avatarUrl) || other.avatarUrl == avatarUrl)&&(identical(other.role, role) || other.role == role)&&(identical(other.termsAccepted, termsAccepted) || other.termsAccepted == termsAccepted)&&(identical(other.termsVersionCurrent, termsVersionCurrent) || other.termsVersionCurrent == termsVersionCurrent)&&(identical(other.karmaPoints, karmaPoints) || other.karmaPoints == karmaPoints)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,username,email,firstName,lastName,isActive,isVerified,echoEnabled,echoPlan,const DeepCollectionEquality().hash(_echoConfig),avatarUrl,role,termsAccepted,termsVersionCurrent,karmaPoints,createdAt,updatedAt);
}

@override
String toString() {
    return 'UserModel(id: $id, username: $username, email: $email, firstName: $firstName, lastName: $lastName, isActive: $isActive, isVerified: $isVerified, echoEnabled: $echoEnabled, echoPlan: $echoPlan, echoConfig: $echoConfig, avatarUrl: $avatarUrl, role: $role, termsAccepted: $termsAccepted, termsVersionCurrent: $termsVersionCurrent, karmaPoints: $karmaPoints, createdAt: $createdAt, updatedAt: $updatedAt)';
}


}

/// @nodoc
abstract mixin class _$UserModelCopyWith<$Res> implements $UserModelCopyWith<$Res> {
  factory _$UserModelCopyWith(_UserModel value, $Res Function(_UserModel) _then) = __$UserModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String username, String email, String? firstName, String? lastName, bool isActive, bool isVerified, bool echoEnabled, String echoPlan, Map<String, dynamic>? echoConfig, String? avatarUrl, String role, bool termsAccepted, String? termsVersionCurrent, int karmaPoints, DateTime createdAt, DateTime? updatedAt
});




}
/// @nodoc
class __$UserModelCopyWithImpl<$Res>
    implements _$UserModelCopyWith<$Res> {
  __$UserModelCopyWithImpl(this._self, this._then);

  final _UserModel _self;
  final $Res Function(_UserModel) _then;

/// Create a copy of UserModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? username = null,Object? email = null,Object? firstName = freezed,Object? lastName = freezed,Object? isActive = null,Object? isVerified = null,Object? echoEnabled = null,Object? echoPlan = null,Object? echoConfig = freezed,Object? avatarUrl = freezed,Object? role = null,Object? termsAccepted = null,Object? termsVersionCurrent = freezed,Object? karmaPoints = null,Object? createdAt = null,Object? updatedAt = freezed,}) {
  return _then(_UserModel(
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
