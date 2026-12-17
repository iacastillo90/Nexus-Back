// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'conversation_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ConversationEntity {

/// ID único de la conversación (UUID v4).
 String get id;/// ID del otro participante (usuario con quien se habla).
 String get participantId;/// Nombre del participante (caché).
 String get participantName;/// Avatar del participante (caché).
 String? get participantAvatar;/// Contenido del último mensaje (para vista previa).
 String? get lastMessage;/// Fecha del último mensaje (para ordenamiento).
 DateTime? get lastMessageTime;/// Cantidad de mensajes no leídos en esta conversación.
 int get unreadCount;/// Indica si el participante está conectado actualmente.
 bool get isOnline;/// Indica si el participante está escribiendo...
 bool get isTyping;/// Fecha de última conexión del participante.
 DateTime? get lastSeen;
/// Create a copy of ConversationEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ConversationEntityCopyWith<ConversationEntity> get copyWith => _$ConversationEntityCopyWithImpl<ConversationEntity>(this as ConversationEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as ConversationEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ConversationEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.participantId, _this.participantId) || other.participantId == _this.participantId)&&(identical(other.participantName, _this.participantName) || other.participantName == _this.participantName)&&(identical(other.participantAvatar, _this.participantAvatar) || other.participantAvatar == _this.participantAvatar)&&(identical(other.lastMessage, _this.lastMessage) || other.lastMessage == _this.lastMessage)&&(identical(other.lastMessageTime, _this.lastMessageTime) || other.lastMessageTime == _this.lastMessageTime)&&(identical(other.unreadCount, _this.unreadCount) || other.unreadCount == _this.unreadCount)&&(identical(other.isOnline, _this.isOnline) || other.isOnline == _this.isOnline)&&(identical(other.isTyping, _this.isTyping) || other.isTyping == _this.isTyping)&&(identical(other.lastSeen, _this.lastSeen) || other.lastSeen == _this.lastSeen));
}


@override
int get hashCode {
  final _this = this as ConversationEntity;
  return Object.hash(runtimeType,_this.id,_this.participantId,_this.participantName,_this.participantAvatar,_this.lastMessage,_this.lastMessageTime,_this.unreadCount,_this.isOnline,_this.isTyping,_this.lastSeen);
}

@override
String toString() {
  final _this = this as ConversationEntity;
  return 'ConversationEntity(id: ${_this.id}, participantId: ${_this.participantId}, participantName: ${_this.participantName}, participantAvatar: ${_this.participantAvatar}, lastMessage: ${_this.lastMessage}, lastMessageTime: ${_this.lastMessageTime}, unreadCount: ${_this.unreadCount}, isOnline: ${_this.isOnline}, isTyping: ${_this.isTyping}, lastSeen: ${_this.lastSeen})';
}


}

/// @nodoc
abstract mixin class $ConversationEntityCopyWith<$Res>  {
  factory $ConversationEntityCopyWith(ConversationEntity value, $Res Function(ConversationEntity) _then) = _$ConversationEntityCopyWithImpl;
@useResult
$Res call({
 String id, String participantId, String participantName, String? participantAvatar, String? lastMessage, DateTime? lastMessageTime, int unreadCount, bool isOnline, bool isTyping, DateTime? lastSeen
});




}
/// @nodoc
class _$ConversationEntityCopyWithImpl<$Res>
    implements $ConversationEntityCopyWith<$Res> {
  _$ConversationEntityCopyWithImpl(this._self, this._then);

  final ConversationEntity _self;
  final $Res Function(ConversationEntity) _then;

/// Create a copy of ConversationEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? participantId = null,Object? participantName = null,Object? participantAvatar = freezed,Object? lastMessage = freezed,Object? lastMessageTime = freezed,Object? unreadCount = null,Object? isOnline = null,Object? isTyping = null,Object? lastSeen = freezed,}) {
  return _then(ConversationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String,participantName: null == participantName ? _self.participantName : participantName // ignore: cast_nullable_to_non_nullable
as String,participantAvatar: freezed == participantAvatar ? _self.participantAvatar : participantAvatar // ignore: cast_nullable_to_non_nullable
as String?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as String?,lastMessageTime: freezed == lastMessageTime ? _self.lastMessageTime : lastMessageTime // ignore: cast_nullable_to_non_nullable
as DateTime?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isTyping: null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [ConversationEntity].
extension ConversationEntityPatterns on ConversationEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ConversationEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ConversationEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ConversationEntity value)  $default,){
final _that = this;
switch (_that) {
case _ConversationEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ConversationEntity value)?  $default,){
final _that = this;
switch (_that) {
case _ConversationEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String participantId,  String participantName,  String? participantAvatar,  String? lastMessage,  DateTime? lastMessageTime,  int unreadCount,  bool isOnline,  bool isTyping,  DateTime? lastSeen)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ConversationEntity() when $default != null:
return $default(_that.id,_that.participantId,_that.participantName,_that.participantAvatar,_that.lastMessage,_that.lastMessageTime,_that.unreadCount,_that.isOnline,_that.isTyping,_that.lastSeen);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String participantId,  String participantName,  String? participantAvatar,  String? lastMessage,  DateTime? lastMessageTime,  int unreadCount,  bool isOnline,  bool isTyping,  DateTime? lastSeen)  $default,) {final _that = this;
switch (_that) {
case _ConversationEntity():
return $default(_that.id,_that.participantId,_that.participantName,_that.participantAvatar,_that.lastMessage,_that.lastMessageTime,_that.unreadCount,_that.isOnline,_that.isTyping,_that.lastSeen);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String participantId,  String participantName,  String? participantAvatar,  String? lastMessage,  DateTime? lastMessageTime,  int unreadCount,  bool isOnline,  bool isTyping,  DateTime? lastSeen)?  $default,) {final _that = this;
switch (_that) {
case _ConversationEntity() when $default != null:
return $default(_that.id,_that.participantId,_that.participantName,_that.participantAvatar,_that.lastMessage,_that.lastMessageTime,_that.unreadCount,_that.isOnline,_that.isTyping,_that.lastSeen);case _:
  return null;

}
}

}

/// @nodoc


class _ConversationEntity extends ConversationEntity {
  const _ConversationEntity({required this.id, required this.participantId, required this.participantName, this.participantAvatar, this.lastMessage, this.lastMessageTime, this.unreadCount = 0, this.isOnline = false, this.isTyping = false, this.lastSeen}): super._();
  

/// ID único de la conversación (UUID v4).
@override final  String id;
/// ID del otro participante (usuario con quien se habla).
@override final  String participantId;
/// Nombre del participante (caché).
@override final  String participantName;
/// Avatar del participante (caché).
@override final  String? participantAvatar;
/// Contenido del último mensaje (para vista previa).
@override final  String? lastMessage;
/// Fecha del último mensaje (para ordenamiento).
@override final  DateTime? lastMessageTime;
/// Cantidad de mensajes no leídos en esta conversación.
@override@JsonKey() final  int unreadCount;
/// Indica si el participante está conectado actualmente.
@override@JsonKey() final  bool isOnline;
/// Indica si el participante está escribiendo...
@override@JsonKey() final  bool isTyping;
/// Fecha de última conexión del participante.
@override final  DateTime? lastSeen;

/// Create a copy of ConversationEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ConversationEntityCopyWith<_ConversationEntity> get copyWith => __$ConversationEntityCopyWithImpl<_ConversationEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _ConversationEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.participantId, participantId) || other.participantId == participantId)&&(identical(other.participantName, participantName) || other.participantName == participantName)&&(identical(other.participantAvatar, participantAvatar) || other.participantAvatar == participantAvatar)&&(identical(other.lastMessage, lastMessage) || other.lastMessage == lastMessage)&&(identical(other.lastMessageTime, lastMessageTime) || other.lastMessageTime == lastMessageTime)&&(identical(other.unreadCount, unreadCount) || other.unreadCount == unreadCount)&&(identical(other.isOnline, isOnline) || other.isOnline == isOnline)&&(identical(other.isTyping, isTyping) || other.isTyping == isTyping)&&(identical(other.lastSeen, lastSeen) || other.lastSeen == lastSeen));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,participantId,participantName,participantAvatar,lastMessage,lastMessageTime,unreadCount,isOnline,isTyping,lastSeen);
}

@override
String toString() {
    return 'ConversationEntity(id: $id, participantId: $participantId, participantName: $participantName, participantAvatar: $participantAvatar, lastMessage: $lastMessage, lastMessageTime: $lastMessageTime, unreadCount: $unreadCount, isOnline: $isOnline, isTyping: $isTyping, lastSeen: $lastSeen)';
}


}

/// @nodoc
abstract mixin class _$ConversationEntityCopyWith<$Res> implements $ConversationEntityCopyWith<$Res> {
  factory _$ConversationEntityCopyWith(_ConversationEntity value, $Res Function(_ConversationEntity) _then) = __$ConversationEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String participantId, String participantName, String? participantAvatar, String? lastMessage, DateTime? lastMessageTime, int unreadCount, bool isOnline, bool isTyping, DateTime? lastSeen
});




}
/// @nodoc
class __$ConversationEntityCopyWithImpl<$Res>
    implements _$ConversationEntityCopyWith<$Res> {
  __$ConversationEntityCopyWithImpl(this._self, this._then);

  final _ConversationEntity _self;
  final $Res Function(_ConversationEntity) _then;

/// Create a copy of ConversationEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? participantId = null,Object? participantName = null,Object? participantAvatar = freezed,Object? lastMessage = freezed,Object? lastMessageTime = freezed,Object? unreadCount = null,Object? isOnline = null,Object? isTyping = null,Object? lastSeen = freezed,}) {
  return _then(_ConversationEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,participantId: null == participantId ? _self.participantId : participantId // ignore: cast_nullable_to_non_nullable
as String,participantName: null == participantName ? _self.participantName : participantName // ignore: cast_nullable_to_non_nullable
as String,participantAvatar: freezed == participantAvatar ? _self.participantAvatar : participantAvatar // ignore: cast_nullable_to_non_nullable
as String?,lastMessage: freezed == lastMessage ? _self.lastMessage : lastMessage // ignore: cast_nullable_to_non_nullable
as String?,lastMessageTime: freezed == lastMessageTime ? _self.lastMessageTime : lastMessageTime // ignore: cast_nullable_to_non_nullable
as DateTime?,unreadCount: null == unreadCount ? _self.unreadCount : unreadCount // ignore: cast_nullable_to_non_nullable
as int,isOnline: null == isOnline ? _self.isOnline : isOnline // ignore: cast_nullable_to_non_nullable
as bool,isTyping: null == isTyping ? _self.isTyping : isTyping // ignore: cast_nullable_to_non_nullable
as bool,lastSeen: freezed == lastSeen ? _self.lastSeen : lastSeen // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
