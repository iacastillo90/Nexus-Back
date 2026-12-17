// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'search_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SearchResultEntity {

/// ID del objeto encontrado (User ID, Post ID, Tag Name).
 String get id;/// Tipo de entidad (User, Post, Tag).
 SearchResultType get type;/// Título principal (Username, Post Title, Hashtag).
 String get title;/// Subtítulo descriptivo (Bio, Snippet, Count).
 String get subtitle;/// URL de imagen asociada (Avatar, Thumbnail).
 String? get imageUrl;/// Datos extra específicos del tipo (followers, likes, etc.).
 Map<String, dynamic>? get metadata;
/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SearchResultEntityCopyWith<SearchResultEntity> get copyWith => _$SearchResultEntityCopyWithImpl<SearchResultEntity>(this as SearchResultEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SearchResultEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SearchResultEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.type, _this.type) || other.type == _this.type)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.subtitle, _this.subtitle) || other.subtitle == _this.subtitle)&&(identical(other.imageUrl, _this.imageUrl) || other.imageUrl == _this.imageUrl)&&const DeepCollectionEquality().equals(other.metadata, _this.metadata));
}


@override
int get hashCode {
  final _this = this as SearchResultEntity;
  return Object.hash(runtimeType,_this.id,_this.type,_this.title,_this.subtitle,_this.imageUrl,const DeepCollectionEquality().hash(_this.metadata));
}

@override
String toString() {
  final _this = this as SearchResultEntity;
  return 'SearchResultEntity(id: ${_this.id}, type: ${_this.type}, title: ${_this.title}, subtitle: ${_this.subtitle}, imageUrl: ${_this.imageUrl}, metadata: ${_this.metadata})';
}


}

/// @nodoc
abstract mixin class $SearchResultEntityCopyWith<$Res>  {
  factory $SearchResultEntityCopyWith(SearchResultEntity value, $Res Function(SearchResultEntity) _then) = _$SearchResultEntityCopyWithImpl;
@useResult
$Res call({
 String id, SearchResultType type, String title, String subtitle, String? imageUrl, Map<String, dynamic>? metadata
});




}
/// @nodoc
class _$SearchResultEntityCopyWithImpl<$Res>
    implements $SearchResultEntityCopyWith<$Res> {
  _$SearchResultEntityCopyWithImpl(this._self, this._then);

  final SearchResultEntity _self;
  final $Res Function(SearchResultEntity) _then;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? type = null,Object? title = null,Object? subtitle = null,Object? imageUrl = freezed,Object? metadata = freezed,}) {
  return _then(SearchResultEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SearchResultType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self.metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}

}


/// Adds pattern-matching-related methods to [SearchResultEntity].
extension SearchResultEntityPatterns on SearchResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SearchResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SearchResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _SearchResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SearchResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  SearchResultType type,  String title,  String subtitle,  String? imageUrl,  Map<String, dynamic>? metadata)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.subtitle,_that.imageUrl,_that.metadata);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  SearchResultType type,  String title,  String subtitle,  String? imageUrl,  Map<String, dynamic>? metadata)  $default,) {final _that = this;
switch (_that) {
case _SearchResultEntity():
return $default(_that.id,_that.type,_that.title,_that.subtitle,_that.imageUrl,_that.metadata);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  SearchResultType type,  String title,  String subtitle,  String? imageUrl,  Map<String, dynamic>? metadata)?  $default,) {final _that = this;
switch (_that) {
case _SearchResultEntity() when $default != null:
return $default(_that.id,_that.type,_that.title,_that.subtitle,_that.imageUrl,_that.metadata);case _:
  return null;

}
}

}

/// @nodoc


class _SearchResultEntity extends SearchResultEntity {
  const _SearchResultEntity({required this.id, required this.type, required this.title, required this.subtitle, this.imageUrl,  Map<String, dynamic>? metadata}): _metadata = metadata,super._();
  

/// ID del objeto encontrado (User ID, Post ID, Tag Name).
@override final  String id;
/// Tipo de entidad (User, Post, Tag).
@override final  SearchResultType type;
/// Título principal (Username, Post Title, Hashtag).
@override final  String title;
/// Subtítulo descriptivo (Bio, Snippet, Count).
@override final  String subtitle;
/// URL de imagen asociada (Avatar, Thumbnail).
@override final  String? imageUrl;
/// Datos extra específicos del tipo (followers, likes, etc.).
 final  Map<String, dynamic>? _metadata;
/// Datos extra específicos del tipo (followers, likes, etc.).
@override Map<String, dynamic>? get metadata {
  final value = _metadata;
  if (value == null) return null;
  if (_metadata is EqualUnmodifiableMapView) return _metadata;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}


/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SearchResultEntityCopyWith<_SearchResultEntity> get copyWith => __$SearchResultEntityCopyWithImpl<_SearchResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SearchResultEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.type, type) || other.type == type)&&(identical(other.title, title) || other.title == title)&&(identical(other.subtitle, subtitle) || other.subtitle == subtitle)&&(identical(other.imageUrl, imageUrl) || other.imageUrl == imageUrl)&&const DeepCollectionEquality().equals(other.metadata, _metadata));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,type,title,subtitle,imageUrl,const DeepCollectionEquality().hash(_metadata));
}

@override
String toString() {
    return 'SearchResultEntity(id: $id, type: $type, title: $title, subtitle: $subtitle, imageUrl: $imageUrl, metadata: $metadata)';
}


}

/// @nodoc
abstract mixin class _$SearchResultEntityCopyWith<$Res> implements $SearchResultEntityCopyWith<$Res> {
  factory _$SearchResultEntityCopyWith(_SearchResultEntity value, $Res Function(_SearchResultEntity) _then) = __$SearchResultEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, SearchResultType type, String title, String subtitle, String? imageUrl, Map<String, dynamic>? metadata
});




}
/// @nodoc
class __$SearchResultEntityCopyWithImpl<$Res>
    implements _$SearchResultEntityCopyWith<$Res> {
  __$SearchResultEntityCopyWithImpl(this._self, this._then);

  final _SearchResultEntity _self;
  final $Res Function(_SearchResultEntity) _then;

/// Create a copy of SearchResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? type = null,Object? title = null,Object? subtitle = null,Object? imageUrl = freezed,Object? metadata = freezed,}) {
  return _then(_SearchResultEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as SearchResultType,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,subtitle: null == subtitle ? _self.subtitle : subtitle // ignore: cast_nullable_to_non_nullable
as String,imageUrl: freezed == imageUrl ? _self.imageUrl : imageUrl // ignore: cast_nullable_to_non_nullable
as String?,metadata: freezed == metadata ? _self._metadata : metadata // ignore: cast_nullable_to_non_nullable
as Map<String, dynamic>?,
  ));
}


}

// dart format on
