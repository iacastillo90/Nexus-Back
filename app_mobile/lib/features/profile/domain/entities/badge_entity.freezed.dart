// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'badge_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BadgeEntity {

/// ID único de la insignia.
 String get id;/// Nombre visible del logro.
 String get name;/// Descripción de cómo se obtuvo.
 String get description;/// URL del icono visual.
 String get iconUrl;/// Categoría del logro.
/// Valores: 'karma', 'content', 'community', 'special'.
 String get category;/// Fecha de obtención.
 DateTime get earnedAt;/// Nivel de la insignia (1=Bronce, 2=Plata, 3=Oro).
 int? get level;/// Indica si es una insignia de evento limitado o difícil de conseguir.
 bool? get isRare;
/// Create a copy of BadgeEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BadgeEntityCopyWith<BadgeEntity> get copyWith => _$BadgeEntityCopyWithImpl<BadgeEntity>(this as BadgeEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BadgeEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BadgeEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.iconUrl, _this.iconUrl) || other.iconUrl == _this.iconUrl)&&(identical(other.category, _this.category) || other.category == _this.category)&&(identical(other.earnedAt, _this.earnedAt) || other.earnedAt == _this.earnedAt)&&(identical(other.level, _this.level) || other.level == _this.level)&&(identical(other.isRare, _this.isRare) || other.isRare == _this.isRare));
}


@override
int get hashCode {
  final _this = this as BadgeEntity;
  return Object.hash(runtimeType,_this.id,_this.name,_this.description,_this.iconUrl,_this.category,_this.earnedAt,_this.level,_this.isRare);
}

@override
String toString() {
  final _this = this as BadgeEntity;
  return 'BadgeEntity(id: ${_this.id}, name: ${_this.name}, description: ${_this.description}, iconUrl: ${_this.iconUrl}, category: ${_this.category}, earnedAt: ${_this.earnedAt}, level: ${_this.level}, isRare: ${_this.isRare})';
}


}

/// @nodoc
abstract mixin class $BadgeEntityCopyWith<$Res>  {
  factory $BadgeEntityCopyWith(BadgeEntity value, $Res Function(BadgeEntity) _then) = _$BadgeEntityCopyWithImpl;
@useResult
$Res call({
 String id, String name, String description, String iconUrl, String category, DateTime earnedAt, int? level, bool? isRare
});




}
/// @nodoc
class _$BadgeEntityCopyWithImpl<$Res>
    implements $BadgeEntityCopyWith<$Res> {
  _$BadgeEntityCopyWithImpl(this._self, this._then);

  final BadgeEntity _self;
  final $Res Function(BadgeEntity) _then;

/// Create a copy of BadgeEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? name = null,Object? description = null,Object? iconUrl = null,Object? category = null,Object? earnedAt = null,Object? level = freezed,Object? isRare = freezed,}) {
  return _then(BadgeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconUrl: null == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,earnedAt: null == earnedAt ? _self.earnedAt : earnedAt // ignore: cast_nullable_to_non_nullable
as DateTime,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int?,isRare: freezed == isRare ? _self.isRare : isRare // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

}


/// Adds pattern-matching-related methods to [BadgeEntity].
extension BadgeEntityPatterns on BadgeEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BadgeEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BadgeEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BadgeEntity value)  $default,){
final _that = this;
switch (_that) {
case _BadgeEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BadgeEntity value)?  $default,){
final _that = this;
switch (_that) {
case _BadgeEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String iconUrl,  String category,  DateTime earnedAt,  int? level,  bool? isRare)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BadgeEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.iconUrl,_that.category,_that.earnedAt,_that.level,_that.isRare);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String name,  String description,  String iconUrl,  String category,  DateTime earnedAt,  int? level,  bool? isRare)  $default,) {final _that = this;
switch (_that) {
case _BadgeEntity():
return $default(_that.id,_that.name,_that.description,_that.iconUrl,_that.category,_that.earnedAt,_that.level,_that.isRare);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String name,  String description,  String iconUrl,  String category,  DateTime earnedAt,  int? level,  bool? isRare)?  $default,) {final _that = this;
switch (_that) {
case _BadgeEntity() when $default != null:
return $default(_that.id,_that.name,_that.description,_that.iconUrl,_that.category,_that.earnedAt,_that.level,_that.isRare);case _:
  return null;

}
}

}

/// @nodoc


class _BadgeEntity extends BadgeEntity {
  const _BadgeEntity({required this.id, required this.name, required this.description, required this.iconUrl, required this.category, required this.earnedAt, this.level, this.isRare}): super._();
  

/// ID único de la insignia.
@override final  String id;
/// Nombre visible del logro.
@override final  String name;
/// Descripción de cómo se obtuvo.
@override final  String description;
/// URL del icono visual.
@override final  String iconUrl;
/// Categoría del logro.
/// Valores: 'karma', 'content', 'community', 'special'.
@override final  String category;
/// Fecha de obtención.
@override final  DateTime earnedAt;
/// Nivel de la insignia (1=Bronce, 2=Plata, 3=Oro).
@override final  int? level;
/// Indica si es una insignia de evento limitado o difícil de conseguir.
@override final  bool? isRare;

/// Create a copy of BadgeEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BadgeEntityCopyWith<_BadgeEntity> get copyWith => __$BadgeEntityCopyWithImpl<_BadgeEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BadgeEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.name, name) || other.name == name)&&(identical(other.description, description) || other.description == description)&&(identical(other.iconUrl, iconUrl) || other.iconUrl == iconUrl)&&(identical(other.category, category) || other.category == category)&&(identical(other.earnedAt, earnedAt) || other.earnedAt == earnedAt)&&(identical(other.level, level) || other.level == level)&&(identical(other.isRare, isRare) || other.isRare == isRare));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,name,description,iconUrl,category,earnedAt,level,isRare);
}

@override
String toString() {
    return 'BadgeEntity(id: $id, name: $name, description: $description, iconUrl: $iconUrl, category: $category, earnedAt: $earnedAt, level: $level, isRare: $isRare)';
}


}

/// @nodoc
abstract mixin class _$BadgeEntityCopyWith<$Res> implements $BadgeEntityCopyWith<$Res> {
  factory _$BadgeEntityCopyWith(_BadgeEntity value, $Res Function(_BadgeEntity) _then) = __$BadgeEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String name, String description, String iconUrl, String category, DateTime earnedAt, int? level, bool? isRare
});




}
/// @nodoc
class __$BadgeEntityCopyWithImpl<$Res>
    implements _$BadgeEntityCopyWith<$Res> {
  __$BadgeEntityCopyWithImpl(this._self, this._then);

  final _BadgeEntity _self;
  final $Res Function(_BadgeEntity) _then;

/// Create a copy of BadgeEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? name = null,Object? description = null,Object? iconUrl = null,Object? category = null,Object? earnedAt = null,Object? level = freezed,Object? isRare = freezed,}) {
  return _then(_BadgeEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,iconUrl: null == iconUrl ? _self.iconUrl : iconUrl // ignore: cast_nullable_to_non_nullable
as String,category: null == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as String,earnedAt: null == earnedAt ? _self.earnedAt : earnedAt // ignore: cast_nullable_to_non_nullable
as DateTime,level: freezed == level ? _self.level : level // ignore: cast_nullable_to_non_nullable
as int?,isRare: freezed == isRare ? _self.isRare : isRare // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}


}

// dart format on
