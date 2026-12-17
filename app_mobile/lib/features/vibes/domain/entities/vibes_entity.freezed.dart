// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vibes_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VibesEntity {

/// ID del usuario analizado.
 String get userId;/// Puntuación general de vibra (0-100).
/// Altas puntuaciones indican positividad/energía.
 double get vibeScore;/// Mapa de emociones detectadas y su intensidad (0.0 - 1.0).
/// Keys: 'joy', 'anger', 'sadness', 'fear', 'surprise'.
 Map<String, double> get emotions;/// Fecha del análisis.
 DateTime get timestamp;
/// Create a copy of VibesEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VibesEntityCopyWith<VibesEntity> get copyWith => _$VibesEntityCopyWithImpl<VibesEntity>(this as VibesEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VibesEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VibesEntity&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.vibeScore, _this.vibeScore) || other.vibeScore == _this.vibeScore)&&const DeepCollectionEquality().equals(other.emotions, _this.emotions)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as VibesEntity;
  return Object.hash(runtimeType,_this.userId,_this.vibeScore,const DeepCollectionEquality().hash(_this.emotions),_this.timestamp);
}

@override
String toString() {
  final _this = this as VibesEntity;
  return 'VibesEntity(userId: ${_this.userId}, vibeScore: ${_this.vibeScore}, emotions: ${_this.emotions}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $VibesEntityCopyWith<$Res>  {
  factory $VibesEntityCopyWith(VibesEntity value, $Res Function(VibesEntity) _then) = _$VibesEntityCopyWithImpl;
@useResult
$Res call({
 String userId, double vibeScore, Map<String, double> emotions, DateTime timestamp
});




}
/// @nodoc
class _$VibesEntityCopyWithImpl<$Res>
    implements $VibesEntityCopyWith<$Res> {
  _$VibesEntityCopyWithImpl(this._self, this._then);

  final VibesEntity _self;
  final $Res Function(VibesEntity) _then;

/// Create a copy of VibesEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? vibeScore = null,Object? emotions = null,Object? timestamp = null,}) {
  return _then(VibesEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,vibeScore: null == vibeScore ? _self.vibeScore : vibeScore // ignore: cast_nullable_to_non_nullable
as double,emotions: null == emotions ? _self.emotions : emotions // ignore: cast_nullable_to_non_nullable
as Map<String, double>,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VibesEntity].
extension VibesEntityPatterns on VibesEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VibesEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VibesEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VibesEntity value)  $default,){
final _that = this;
switch (_that) {
case _VibesEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VibesEntity value)?  $default,){
final _that = this;
switch (_that) {
case _VibesEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String userId,  double vibeScore,  Map<String, double> emotions,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VibesEntity() when $default != null:
return $default(_that.userId,_that.vibeScore,_that.emotions,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String userId,  double vibeScore,  Map<String, double> emotions,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _VibesEntity():
return $default(_that.userId,_that.vibeScore,_that.emotions,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String userId,  double vibeScore,  Map<String, double> emotions,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _VibesEntity() when $default != null:
return $default(_that.userId,_that.vibeScore,_that.emotions,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _VibesEntity extends VibesEntity {
  const _VibesEntity({required this.userId, required this.vibeScore, required  Map<String, double> emotions, required this.timestamp}): _emotions = emotions,super._();
  

/// ID del usuario analizado.
@override final  String userId;
/// Puntuación general de vibra (0-100).
/// Altas puntuaciones indican positividad/energía.
@override final  double vibeScore;
/// Mapa de emociones detectadas y su intensidad (0.0 - 1.0).
/// Keys: 'joy', 'anger', 'sadness', 'fear', 'surprise'.
 final  Map<String, double> _emotions;
/// Mapa de emociones detectadas y su intensidad (0.0 - 1.0).
/// Keys: 'joy', 'anger', 'sadness', 'fear', 'surprise'.
@override Map<String, double> get emotions {
  if (_emotions is EqualUnmodifiableMapView) return _emotions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_emotions);
}

/// Fecha del análisis.
@override final  DateTime timestamp;

/// Create a copy of VibesEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VibesEntityCopyWith<_VibesEntity> get copyWith => __$VibesEntityCopyWithImpl<_VibesEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VibesEntity&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.vibeScore, vibeScore) || other.vibeScore == vibeScore)&&const DeepCollectionEquality().equals(other.emotions, _emotions)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,userId,vibeScore,const DeepCollectionEquality().hash(_emotions),timestamp);
}

@override
String toString() {
    return 'VibesEntity(userId: $userId, vibeScore: $vibeScore, emotions: $emotions, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$VibesEntityCopyWith<$Res> implements $VibesEntityCopyWith<$Res> {
  factory _$VibesEntityCopyWith(_VibesEntity value, $Res Function(_VibesEntity) _then) = __$VibesEntityCopyWithImpl;
@override @useResult
$Res call({
 String userId, double vibeScore, Map<String, double> emotions, DateTime timestamp
});




}
/// @nodoc
class __$VibesEntityCopyWithImpl<$Res>
    implements _$VibesEntityCopyWith<$Res> {
  __$VibesEntityCopyWithImpl(this._self, this._then);

  final _VibesEntity _self;
  final $Res Function(_VibesEntity) _then;

/// Create a copy of VibesEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? vibeScore = null,Object? emotions = null,Object? timestamp = null,}) {
  return _then(_VibesEntity(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,vibeScore: null == vibeScore ? _self.vibeScore : vibeScore // ignore: cast_nullable_to_non_nullable
as double,emotions: null == emotions ? _self._emotions : emotions // ignore: cast_nullable_to_non_nullable
as Map<String, double>,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
