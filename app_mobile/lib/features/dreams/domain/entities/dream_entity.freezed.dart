// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dream_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DreamEntity {

 String get id; String get title; String get description; String get creatorId; String get creatorName; String? get creatorAvatar; int get maxContributions; int get currentContributions; DreamStatus get status; DateTime get createdAt; DateTime? get completedAt; List<String> get tags; int get viewCount; int get likeCount; bool get isLiked;/// Historia generada por la IA a partir de los aportes.
 String? get narrative;
/// Create a copy of DreamEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DreamEntityCopyWith<DreamEntity> get copyWith => _$DreamEntityCopyWithImpl<DreamEntity>(this as DreamEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DreamEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DreamEntity&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&(identical(other.description, _this.description) || other.description == _this.description)&&(identical(other.creatorId, _this.creatorId) || other.creatorId == _this.creatorId)&&(identical(other.creatorName, _this.creatorName) || other.creatorName == _this.creatorName)&&(identical(other.creatorAvatar, _this.creatorAvatar) || other.creatorAvatar == _this.creatorAvatar)&&(identical(other.maxContributions, _this.maxContributions) || other.maxContributions == _this.maxContributions)&&(identical(other.currentContributions, _this.currentContributions) || other.currentContributions == _this.currentContributions)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.completedAt, _this.completedAt) || other.completedAt == _this.completedAt)&&const DeepCollectionEquality().equals(other.tags, _this.tags)&&(identical(other.viewCount, _this.viewCount) || other.viewCount == _this.viewCount)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked)&&(identical(other.narrative, _this.narrative) || other.narrative == _this.narrative));
}


@override
int get hashCode {
  final _this = this as DreamEntity;
  return Object.hash(runtimeType,_this.id,_this.title,_this.description,_this.creatorId,_this.creatorName,_this.creatorAvatar,_this.maxContributions,_this.currentContributions,_this.status,_this.createdAt,_this.completedAt,const DeepCollectionEquality().hash(_this.tags),_this.viewCount,_this.likeCount,_this.isLiked,_this.narrative);
}

@override
String toString() {
  final _this = this as DreamEntity;
  return 'DreamEntity(id: ${_this.id}, title: ${_this.title}, description: ${_this.description}, creatorId: ${_this.creatorId}, creatorName: ${_this.creatorName}, creatorAvatar: ${_this.creatorAvatar}, maxContributions: ${_this.maxContributions}, currentContributions: ${_this.currentContributions}, status: ${_this.status}, createdAt: ${_this.createdAt}, completedAt: ${_this.completedAt}, tags: ${_this.tags}, viewCount: ${_this.viewCount}, likeCount: ${_this.likeCount}, isLiked: ${_this.isLiked}, narrative: ${_this.narrative})';
}


}

/// @nodoc
abstract mixin class $DreamEntityCopyWith<$Res>  {
  factory $DreamEntityCopyWith(DreamEntity value, $Res Function(DreamEntity) _then) = _$DreamEntityCopyWithImpl;
@useResult
$Res call({
 String id, String title, String description, String creatorId, String creatorName, String? creatorAvatar, int maxContributions, int currentContributions, DreamStatus status, DateTime createdAt, DateTime? completedAt, List<String> tags, int viewCount, int likeCount, bool isLiked, String? narrative
});




}
/// @nodoc
class _$DreamEntityCopyWithImpl<$Res>
    implements $DreamEntityCopyWith<$Res> {
  _$DreamEntityCopyWithImpl(this._self, this._then);

  final DreamEntity _self;
  final $Res Function(DreamEntity) _then;

/// Create a copy of DreamEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? description = null,Object? creatorId = null,Object? creatorName = null,Object? creatorAvatar = freezed,Object? maxContributions = null,Object? currentContributions = null,Object? status = null,Object? createdAt = null,Object? completedAt = freezed,Object? tags = null,Object? viewCount = null,Object? likeCount = null,Object? isLiked = null,Object? narrative = freezed,}) {
  return _then(DreamEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as String,creatorName: null == creatorName ? _self.creatorName : creatorName // ignore: cast_nullable_to_non_nullable
as String,creatorAvatar: freezed == creatorAvatar ? _self.creatorAvatar : creatorAvatar // ignore: cast_nullable_to_non_nullable
as String?,maxContributions: null == maxContributions ? _self.maxContributions : maxContributions // ignore: cast_nullable_to_non_nullable
as int,currentContributions: null == currentContributions ? _self.currentContributions : currentContributions // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DreamStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,tags: null == tags ? _self.tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,narrative: freezed == narrative ? _self.narrative : narrative // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [DreamEntity].
extension DreamEntityPatterns on DreamEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DreamEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DreamEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DreamEntity value)  $default,){
final _that = this;
switch (_that) {
case _DreamEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DreamEntity value)?  $default,){
final _that = this;
switch (_that) {
case _DreamEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String creatorId,  String creatorName,  String? creatorAvatar,  int maxContributions,  int currentContributions,  DreamStatus status,  DateTime createdAt,  DateTime? completedAt,  List<String> tags,  int viewCount,  int likeCount,  bool isLiked,  String? narrative)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DreamEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.creatorId,_that.creatorName,_that.creatorAvatar,_that.maxContributions,_that.currentContributions,_that.status,_that.createdAt,_that.completedAt,_that.tags,_that.viewCount,_that.likeCount,_that.isLiked,_that.narrative);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String title,  String description,  String creatorId,  String creatorName,  String? creatorAvatar,  int maxContributions,  int currentContributions,  DreamStatus status,  DateTime createdAt,  DateTime? completedAt,  List<String> tags,  int viewCount,  int likeCount,  bool isLiked,  String? narrative)  $default,) {final _that = this;
switch (_that) {
case _DreamEntity():
return $default(_that.id,_that.title,_that.description,_that.creatorId,_that.creatorName,_that.creatorAvatar,_that.maxContributions,_that.currentContributions,_that.status,_that.createdAt,_that.completedAt,_that.tags,_that.viewCount,_that.likeCount,_that.isLiked,_that.narrative);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String title,  String description,  String creatorId,  String creatorName,  String? creatorAvatar,  int maxContributions,  int currentContributions,  DreamStatus status,  DateTime createdAt,  DateTime? completedAt,  List<String> tags,  int viewCount,  int likeCount,  bool isLiked,  String? narrative)?  $default,) {final _that = this;
switch (_that) {
case _DreamEntity() when $default != null:
return $default(_that.id,_that.title,_that.description,_that.creatorId,_that.creatorName,_that.creatorAvatar,_that.maxContributions,_that.currentContributions,_that.status,_that.createdAt,_that.completedAt,_that.tags,_that.viewCount,_that.likeCount,_that.isLiked,_that.narrative);case _:
  return null;

}
}

}

/// @nodoc


class _DreamEntity extends DreamEntity {
  const _DreamEntity({required this.id, required this.title, required this.description, required this.creatorId, required this.creatorName, this.creatorAvatar, required this.maxContributions, required this.currentContributions, required this.status, required this.createdAt, this.completedAt,  List<String> tags = const [], this.viewCount = 0, this.likeCount = 0, this.isLiked = false, this.narrative}): _tags = tags,super._();
  

@override final  String id;
@override final  String title;
@override final  String description;
@override final  String creatorId;
@override final  String creatorName;
@override final  String? creatorAvatar;
@override final  int maxContributions;
@override final  int currentContributions;
@override final  DreamStatus status;
@override final  DateTime createdAt;
@override final  DateTime? completedAt;
 final  List<String> _tags;
@override@JsonKey() List<String> get tags {
  if (_tags is EqualUnmodifiableListView) return _tags;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_tags);
}

@override@JsonKey() final  int viewCount;
@override@JsonKey() final  int likeCount;
@override@JsonKey() final  bool isLiked;
/// Historia generada por la IA a partir de los aportes.
@override final  String? narrative;

/// Create a copy of DreamEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DreamEntityCopyWith<_DreamEntity> get copyWith => __$DreamEntityCopyWithImpl<_DreamEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DreamEntity&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&(identical(other.description, description) || other.description == description)&&(identical(other.creatorId, creatorId) || other.creatorId == creatorId)&&(identical(other.creatorName, creatorName) || other.creatorName == creatorName)&&(identical(other.creatorAvatar, creatorAvatar) || other.creatorAvatar == creatorAvatar)&&(identical(other.maxContributions, maxContributions) || other.maxContributions == maxContributions)&&(identical(other.currentContributions, currentContributions) || other.currentContributions == currentContributions)&&(identical(other.status, status) || other.status == status)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.completedAt, completedAt) || other.completedAt == completedAt)&&const DeepCollectionEquality().equals(other.tags, _tags)&&(identical(other.viewCount, viewCount) || other.viewCount == viewCount)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked)&&(identical(other.narrative, narrative) || other.narrative == narrative));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,description,creatorId,creatorName,creatorAvatar,maxContributions,currentContributions,status,createdAt,completedAt,const DeepCollectionEquality().hash(_tags),viewCount,likeCount,isLiked,narrative);
}

@override
String toString() {
    return 'DreamEntity(id: $id, title: $title, description: $description, creatorId: $creatorId, creatorName: $creatorName, creatorAvatar: $creatorAvatar, maxContributions: $maxContributions, currentContributions: $currentContributions, status: $status, createdAt: $createdAt, completedAt: $completedAt, tags: $tags, viewCount: $viewCount, likeCount: $likeCount, isLiked: $isLiked, narrative: $narrative)';
}


}

/// @nodoc
abstract mixin class _$DreamEntityCopyWith<$Res> implements $DreamEntityCopyWith<$Res> {
  factory _$DreamEntityCopyWith(_DreamEntity value, $Res Function(_DreamEntity) _then) = __$DreamEntityCopyWithImpl;
@override @useResult
$Res call({
 String id, String title, String description, String creatorId, String creatorName, String? creatorAvatar, int maxContributions, int currentContributions, DreamStatus status, DateTime createdAt, DateTime? completedAt, List<String> tags, int viewCount, int likeCount, bool isLiked, String? narrative
});




}
/// @nodoc
class __$DreamEntityCopyWithImpl<$Res>
    implements _$DreamEntityCopyWith<$Res> {
  __$DreamEntityCopyWithImpl(this._self, this._then);

  final _DreamEntity _self;
  final $Res Function(_DreamEntity) _then;

/// Create a copy of DreamEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? description = null,Object? creatorId = null,Object? creatorName = null,Object? creatorAvatar = freezed,Object? maxContributions = null,Object? currentContributions = null,Object? status = null,Object? createdAt = null,Object? completedAt = freezed,Object? tags = null,Object? viewCount = null,Object? likeCount = null,Object? isLiked = null,Object? narrative = freezed,}) {
  return _then(_DreamEntity(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,description: null == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String,creatorId: null == creatorId ? _self.creatorId : creatorId // ignore: cast_nullable_to_non_nullable
as String,creatorName: null == creatorName ? _self.creatorName : creatorName // ignore: cast_nullable_to_non_nullable
as String,creatorAvatar: freezed == creatorAvatar ? _self.creatorAvatar : creatorAvatar // ignore: cast_nullable_to_non_nullable
as String?,maxContributions: null == maxContributions ? _self.maxContributions : maxContributions // ignore: cast_nullable_to_non_nullable
as int,currentContributions: null == currentContributions ? _self.currentContributions : currentContributions // ignore: cast_nullable_to_non_nullable
as int,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as DreamStatus,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,completedAt: freezed == completedAt ? _self.completedAt : completedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,tags: null == tags ? _self._tags : tags // ignore: cast_nullable_to_non_nullable
as List<String>,viewCount: null == viewCount ? _self.viewCount : viewCount // ignore: cast_nullable_to_non_nullable
as int,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,narrative: freezed == narrative ? _self.narrative : narrative // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
