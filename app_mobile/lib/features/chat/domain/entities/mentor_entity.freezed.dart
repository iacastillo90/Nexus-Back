// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'mentor_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MentorEntity {

/// ID único del mentor (slug: 'echo', 'dr_luma', etc.).
 String get id;/// Nombre visible del mentor.
 String get name;/// Área de especialidad (ej: "Tecnología", "Ciencia", "Seguridad").
 String get specialty;/// URL o path del avatar.
 String get avatar;/// Descripción breve del rol del mentor.
 String get description;/// Prompt de sistema que define su tono y estilo de respuesta.
 String get personality;/// Lista de temas en los que es experto.
 List<String> get expertise;/// Siempre true para IAs (siempre disponibles).
 bool get isOnline;/// Mensajes no leídos de este mentor.
 int get unreadCount;/// Último mensaje intercambiado.
 String? get lastMessage;/// Fecha del último mensaje.
 DateTime? get lastMessageTime;
/// Create a copy of MentorEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MentorEntityCopyWith<MentorEntity> get copyWith => _$MentorEntityCopyWithImpl<MentorEntity>(this as MentorEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MentorEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MentorEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.specialty, _this.specialty) || other.specialty == _this.specialty)&&(identical(other.avatar, _this.avatar) || other.avatar == _this.avatar)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.personality, _this.personality) || other.personality == _this.personality)&&const DeepCollectionEquality().equals(other.expertise, _this.expertise)&&(identical(other.isOnline, _this.isOnline) || other.isOnline == _this.isOnline)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.lastMessage, _this.lastMessage) || other.lastMessage == _this.lastMessage)&&(identical(other.lastMessageTime, _this.lastMessageTime) || other.lastMessageTime == _this.lastMessageTime));
}


@override
int get hashCode {
  final _this = this as MentorEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.specialty,_this.avatar,_this.description,_this.personality,const DeepCollectionEquality().hash(_this.expertise),_this.isOnline,_this.unreadCount,_this.lastMessage,_this.lastMessageTime);
}

@override
String toString() {
  final _this = this as MentorEntity;
  return 'MentorEntity(id: ${_this.id}, name: ${_this.name}, specialty: ${_this.specialty}, avatar: ${_this.avatar}, description: ${_this.description}, personality: ${_this.personality}, expertise: ${_this.expertise}, isOnline: ${_this.isOnline}, unreadCount: ${_this.unreadCount}, lastMessage: ${_this.lastMessage}, lastMessageTime: ${_this.lastMessageTime})';
}


}

/// @nodoc
abstract mixin class $MentorEntityCopyWith<$Res>  {
  factory $MentorEntityCopyWith(MentorEntity value, $Res Function(MentorEntity) _then) = _$MentorEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String specialty, String avatar, String description, String personality, List<String> expertise, bool isOnline, int unreadCount, String? lastMessage, DateTime? lastMessageTime
});




}
/// @nodoc
class _$MentorEntityCopyWithImpl<$Res>
    implements $MentorEntityCopyWith<$Res> {
  _$MentorEntityCopyWithImpl(this._self, this._then);

  final MentorEntity _self;
  final $Res Function(MentorEntity) _then;

/// Create a copy of MentorEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? specialty = null,Object? avatar = null,Object? description = null,Object? personality = null,Object? expertise = null,Object? isOnline = null,Object? unreadCount = null,Object? lastMessage = freezed,Object? lastMessageTime = freezed,}) {
  return _then(MentorEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,personality: null == personality ? _self.personality : personality // ignore: cast_nullable_to_non_nullable
as String,expertise: null == expertise ? _self.expertise : expertise // ignore: cast_nullable_to_non_nullable
as List<String>,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as String?,lastMessageTime: freezed == lastMessageTime ? _self.lastMessageTime : lastMessageTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [MentorEntity].
extension MentorEntityPatterns on MentorEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MentorEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MentorEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MentorEntity value)  $default,){
final _that = this;
switch (_that) {
case _MentorEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MentorEntity value)?  $default,){
final _that = this;
switch (_that) {
case _MentorEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String specialty,  String avatar,  String description,  String personality,  List<String> expertise,  bool isOnline,  int unreadCount,  String? lastMessage,  DateTime? lastMessageTime)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MentorEntity() when $default != null:
return $default(_that.id,_that.name,_that.specialty,_that.avatar,_that.description,_that.personality,_that.expertise,_that.isOnline,_that.unreadCount,_that.lastMessage,_that.lastMessageTime);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String specialty,  String avatar,  String description,  String personality,  List<String> expertise,  bool isOnline,  int unreadCount,  String? lastMessage,  DateTime? lastMessageTime)  $default,) {final _that = this;
switch (_that) {
case _MentorEntity():
return $default(_that.id,_that.name,_that.specialty,_that.avatar,_that.description,_that.personality,_that.expertise,_that.isOnline,_that.unreadCount,_that.lastMessage,_that.lastMessageTime);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String specialty,  String avatar,  String description,  String personality,  List<String> expertise,  bool isOnline,  int unreadCount,  String? lastMessage,  DateTime? lastMessageTime)?  $default,) {final _that = this;
switch (_that) {
case _MentorEntity() when $default != null:
return $default(_that.id,_that.name,_that.specialty,_that.avatar,_that.description,_that.personality,_that.expertise,_that.isOnline,_that.unreadCount,_that.lastMessage,_that.lastMessageTime);case _:
  return null;

}
}

}

/// @nodoc


class _MentorEntity extends MentorEntity {
  const _MentorEntity({required this.id, required this.name, required this.specialty, required this.avatar, required this.description, required this.personality,  List<String> expertise = const [], this.isOnline = true, this.unreadCount = 0, this.lastMessage, this.lastMessageTime}): _expertise = expertise,super._();
  

/// ID único del mentor (slug: 'echo', 'dr_luma', etc.).
@override final  String id;
/// Nombre visible del mentor.
@override final  String name;
/// Área de especialidad (ej: "Tecnología", "Ciencia", "Seguridad").
@override final  String specialty;
/// URL o path del avatar.
@override final  String avatar;
/// Descripción breve del rol del mentor.
@override final  String description;
/// Prompt de sistema que define su tono y estilo de respuesta.
@override final  String personality;
/// Lista de temas en los que es experto.
 final  List<String> _expertise;
/// Lista de temas en los que es experto.
@override@JsonKey() List<String> get expertise {
  if (_expertise is EqualUnmodifiableListView) return _expertise;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_expertise);
}

/// Siempre true para IAs (siempre disponibles).
@override@JsonKey() final  bool isOnline;
/// Mensajes no leídos de este mentor.
@override@JsonKey() final  int unreadCount;
/// Último mensaje intercambiado.
@override final  String? lastMessage;
/// Fecha del último mensaje.
@override final  DateTime? lastMessageTime;

/// Create a copy of MentorEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MentorEntityCopyWith<_MentorEntity> get copyWith => __$MentorEntityCopyWithImpl<_MentorEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MentorEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.specialty, specialty) || other.specialty == specialty)&&(identical(other.avatar, avatar) || other.avatar == avatar)&&(identical(other.description, description) || other.description == description)&&(identical(other.personality, personality) || other.personality == personality)&&const DeepCollectionEquality().equals(other.expertise, _expertise)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.lastMessageTime, lastMessageTime) || other.lastMessageTime == lastMessageTime));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,specialty,avatar,description,personality,const DeepCollectionEquality().hash(_expertise),isOnline,unreadCount,lastMessage,lastMessageTime);
}

@override
String toString() {
    return 'MentorEntity(id: $id, name: $name, specialty: $specialty, avatar: $avatar, description: $description, personality: $personality, expertise: $expertise, isOnline: $isOnline, unreadCount: $unreadCount, lastMessage: $lastMessage, lastMessageTime: $lastMessageTime)';
}


}

/// @nodoc
abstract mixin class _$MentorEntityCopyWith<$Res> implements $MentorEntityCopyWith<$Res> {
  factory _$MentorEntityCopyWith(_MentorEntity value, $Res Function(_MentorEntity) _then) = __$MentorEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String specialty, String avatar, String description, String personality, List<String> expertise, bool isOnline, int unreadCount, String? lastMessage, DateTime? lastMessageTime
});




}
/// @nodoc
class __$MentorEntityCopyWithImpl<$Res>
    implements _$MentorEntityCopyWith<$Res> {
  __$MentorEntityCopyWithImpl(this._self, this._then);

  final _MentorEntity _self;
  final $Res Function(_MentorEntity) _then;

/// Create a copy of MentorEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? specialty = null,Object? avatar = null,Object? description = null,Object? personality = null,Object? expertise = null,Object? isOnline = null,Object? unreadCount = null,Object? lastMessage = freezed,Object? lastMessageTime = freezed,}) {
  return _then(_MentorEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,specialty: null == specialty ? _self.specialty : specialty // ignore: cast_nullable_to_non_nullable
as String,avatar: null == avatar ? _self.avatar : avatar // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,personality: null == personality ? _self.personality : personality // ignore: cast_nullable_to_non_nullable
as String,expertise: null == expertise ? _self._expertise : expertise // ignore: cast_nullable_to_non_nullable
as List<String>,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as String?,lastMessageTime: freezed == lastMessageTime ? _self.lastMessageTime : lastMessageTime // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
