// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'reality_layer_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RealityLayerEntity {

/// ID único de la capa (slug: 'tech', 'art').
 String get id;/// Nombre visible.
 String get name;/// Descripción de la temática.
 String get description;/// Nombre del icono (string para mapeo).
 String get icon;/// Color base en Hex.
 String get colorHex;/// Cantidad de posts activos en esta capa.
 int get postCount;
/// Create a copy of RealityLayerEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RealityLayerEntityCopyWith<RealityLayerEntity> get copyWith => _$RealityLayerEntityCopyWithImpl<RealityLayerEntity>(this as RealityLayerEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RealityLayerEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RealityLayerEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.icon, _this.icon) || other.icon == _this.icon)&&(identical(other.colorHex, _this.colorHex) || other.colorHex == _this.colorHex)&&(identical(other.postCount, _this.postCount) || other.postCount == _this.postCount));
}


@override
int get hashCode {
  final _this = this as RealityLayerEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.icon,_this.colorHex,_this.postCount);
}

@override
String toString() {
  final _this = this as RealityLayerEntity;
  return 'RealityLayerEntity(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, icon: ${_this.icon}, colorHex: ${_this.colorHex}, postCount: ${_this.postCount})';
}


}

/// @nodoc
abstract mixin class $RealityLayerEntityCopyWith<$Res>  {
  factory $RealityLayerEntityCopyWith(RealityLayerEntity value, $Res Function(RealityLayerEntity) _then) = _$RealityLayerEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String icon, String colorHex, int postCount
});




}
/// @nodoc
class _$RealityLayerEntityCopyWithImpl<$Res>
    implements $RealityLayerEntityCopyWith<$Res> {
  _$RealityLayerEntityCopyWithImpl(this._self, this._then);

  final RealityLayerEntity _self;
  final $Res Function(RealityLayerEntity) _then;

/// Create a copy of RealityLayerEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? icon = null,Object? colorHex = null,Object? postCount = null,}) {
  return _then(RealityLayerEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,postCount: null == postCount ? _self.postCount : postCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [RealityLayerEntity].
extension RealityLayerEntityPatterns on RealityLayerEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RealityLayerEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RealityLayerEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RealityLayerEntity value)  $default,){
final _that = this;
switch (_that) {
case _RealityLayerEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RealityLayerEntity value)?  $default,){
final _that = this;
switch (_that) {
case _RealityLayerEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String icon,  String colorHex,  int postCount)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RealityLayerEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.icon,_that.colorHex,_that.postCount);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String icon,  String colorHex,  int postCount)  $default,) {final _that = this;
switch (_that) {
case _RealityLayerEntity():
return $default(_that.id,_that.name,_that.description,_that.icon,_that.colorHex,_that.postCount);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String icon,  String colorHex,  int postCount)?  $default,) {final _that = this;
switch (_that) {
case _RealityLayerEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.icon,_that.colorHex,_that.postCount);case _:
  return null;

}
}

}

/// @nodoc


class _RealityLayerEntity extends RealityLayerEntity {
  const _RealityLayerEntity({required this.id, required this.name, required this.description, required this.icon, required this.colorHex, this.postCount = 0}): super._();
  

/// ID único de la capa (slug: 'tech', 'art').
@override final  String id;
/// Nombre visible.
@override final  String name;
/// Descripción de la temática.
@override final  String description;
/// Nombre del icono (string para mapeo).
@override final  String icon;
/// Color base en Hex.
@override final  String colorHex;
/// Cantidad de posts activos en esta capa.
@override@JsonKey() final  int postCount;

/// Create a copy of RealityLayerEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RealityLayerEntityCopyWith<_RealityLayerEntity> get copyWith => __$RealityLayerEntityCopyWithImpl<_RealityLayerEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RealityLayerEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.icon, icon) || other.icon == icon)&&(identical(other.colorHex, colorHex) || other.colorHex == colorHex)&&(identical(other.postCount, postCount) || other.postCount == postCount));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,icon,colorHex,postCount);
}

@override
String toString() {
    return 'RealityLayerEntity(id: $id, name: $name, description: $description, icon: $icon, colorHex: $colorHex, postCount: $postCount)';
}


}

/// @nodoc
abstract mixin class _$RealityLayerEntityCopyWith<$Res> implements $RealityLayerEntityCopyWith<$Res> {
  factory _$RealityLayerEntityCopyWith(_RealityLayerEntity value, $Res Function(_RealityLayerEntity) _then) = __$RealityLayerEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String icon, String colorHex, int postCount
});




}
/// @nodoc
class __$RealityLayerEntityCopyWithImpl<$Res>
    implements _$RealityLayerEntityCopyWith<$Res> {
  __$RealityLayerEntityCopyWithImpl(this._self, this._then);

  final _RealityLayerEntity _self;
  final $Res Function(_RealityLayerEntity) _then;

/// Create a copy of RealityLayerEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? icon = null,Object? colorHex = null,Object? postCount = null,}) {
  return _then(_RealityLayerEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,icon: null == icon ? _self.icon : icon // ignore: cast_nullable_to_non_nullable
as String,colorHex: null == colorHex ? _self.colorHex : colorHex // ignore: cast_nullable_to_non_nullable
as String,postCount: null == postCount ? _self.postCount : postCount // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
