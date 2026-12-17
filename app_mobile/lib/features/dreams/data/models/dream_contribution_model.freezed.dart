// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'dream_contribution_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DreamContributionModel {

 String get id; String get dreamId; String get userId; String get userName; String? get userAvatar; String get content; int get order; DateTime get createdAt; int get likeCount; bool get isLiked;
/// Create a copy of DreamContributionModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DreamContributionModelCopyWith<DreamContributionModel> get copyWith => _$DreamContributionModelCopyWithImpl<DreamContributionModel>(this as DreamContributionModel, _$identity);

  /// Serializes this DreamContributionModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as DreamContributionModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DreamContributionModel&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.dreamId, _this.dreamId) || other.dreamId == _this.dreamId)&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.userName, _this.userName) || other.userName == _this.userName)&&(identical(other.userAvatar, _this.userAvatar) || other.userAvatar == _this.userAvatar)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.order, _this.order) || other.order == _this.order)&&(identical(other.createdAt, _this.createdAt) || other.createdAt == _this.createdAt)&&(identical(other.likeCount, _this.likeCount) || other.likeCount == _this.likeCount)&&(identical(other.isLiked, _this.isLiked) || other.isLiked == _this.isLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as DreamContributionModel;
  return Object.hash(runtimeType,_this.id,_this.dreamId,_this.userId,_this.userName,_this.userAvatar,_this.content,_this.order,_this.createdAt,_this.likeCount,_this.isLiked);
}

@override
String toString() {
  final _this = this as DreamContributionModel;
  return 'DreamContributionModel(id: ${_this.id}, dreamId: ${_this.dreamId}, userId: ${_this.userId}, userName: ${_this.userName}, userAvatar: ${_this.userAvatar}, content: ${_this.content}, order: ${_this.order}, createdAt: ${_this.createdAt}, likeCount: ${_this.likeCount}, isLiked: ${_this.isLiked})';
}


}

/// @nodoc
abstract mixin class $DreamContributionModelCopyWith<$Res>  {
  factory $DreamContributionModelCopyWith(DreamContributionModel value, $Res Function(DreamContributionModel) _then) = _$DreamContributionModelCopyWithImpl;
@useResult
$Res call({
 String id, String dreamId, String userId, String userName, String? userAvatar, String content, int order, DateTime createdAt, int likeCount, bool isLiked
});




}
/// @nodoc
class _$DreamContributionModelCopyWithImpl<$Res>
    implements $DreamContributionModelCopyWith<$Res> {
  _$DreamContributionModelCopyWithImpl(this._self, this._then);

  final DreamContributionModel _self;
  final $Res Function(DreamContributionModel) _then;

/// Create a copy of DreamContributionModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? dreamId = null,Object? userId = null,Object? userName = null,Object? userAvatar = freezed,Object? content = null,Object? order = null,Object? createdAt = null,Object? likeCount = null,Object? isLiked = null,}) {
  return _then(DreamContributionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dreamId: null == dreamId ? _self.dreamId : dreamId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DreamContributionModel].
extension DreamContributionModelPatterns on DreamContributionModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DreamContributionModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DreamContributionModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DreamContributionModel value)  $default,){
final _that = this;
switch (_that) {
case _DreamContributionModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DreamContributionModel value)?  $default,){
final _that = this;
switch (_that) {
case _DreamContributionModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String dreamId,  String userId,  String userName,  String? userAvatar,  String content,  int order,  DateTime createdAt,  int likeCount,  bool isLiked)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DreamContributionModel() when $default != null:
return $default(_that.id,_that.dreamId,_that.userId,_that.userName,_that.userAvatar,_that.content,_that.order,_that.createdAt,_that.likeCount,_that.isLiked);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String dreamId,  String userId,  String userName,  String? userAvatar,  String content,  int order,  DateTime createdAt,  int likeCount,  bool isLiked)  $default,) {final _that = this;
switch (_that) {
case _DreamContributionModel():
return $default(_that.id,_that.dreamId,_that.userId,_that.userName,_that.userAvatar,_that.content,_that.order,_that.createdAt,_that.likeCount,_that.isLiked);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String dreamId,  String userId,  String userName,  String? userAvatar,  String content,  int order,  DateTime createdAt,  int likeCount,  bool isLiked)?  $default,) {final _that = this;
switch (_that) {
case _DreamContributionModel() when $default != null:
return $default(_that.id,_that.dreamId,_that.userId,_that.userName,_that.userAvatar,_that.content,_that.order,_that.createdAt,_that.likeCount,_that.isLiked);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DreamContributionModel extends DreamContributionModel {
  const _DreamContributionModel({required this.id, required this.dreamId, required this.userId, this.userName = '', this.userAvatar, required this.content, required this.order, required this.createdAt, this.likeCount = 0, this.isLiked = false}): super._();
  factory _DreamContributionModel.fromJson(Map<String, dynamic> json) => _$DreamContributionModelFromJson(json);

@override final  String id;
@override final  String dreamId;
@override final  String userId;
@override@JsonKey() final  String userName;
@override final  String? userAvatar;
@override final  String content;
@override final  int order;
@override final  DateTime createdAt;
@override@JsonKey() final  int likeCount;
@override@JsonKey() final  bool isLiked;

/// Create a copy of DreamContributionModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DreamContributionModelCopyWith<_DreamContributionModel> get copyWith => __$DreamContributionModelCopyWithImpl<_DreamContributionModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DreamContributionModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DreamContributionModel&&(identical(other.id, id) || other.id == id)&&(identical(other.dreamId, dreamId) || other.dreamId == dreamId)&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.userName, userName) || other.userName == userName)&&(identical(other.userAvatar, userAvatar) || other.userAvatar == userAvatar)&&(identical(other.content, content) || other.content == content)&&(identical(other.order, order) || other.order == order)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.likeCount, likeCount) || other.likeCount == likeCount)&&(identical(other.isLiked, isLiked) || other.isLiked == isLiked));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,id,dreamId,userId,userName,userAvatar,content,order,createdAt,likeCount,isLiked);
}

@override
String toString() {
    return 'DreamContributionModel(id: $id, dreamId: $dreamId, userId: $userId, userName: $userName, userAvatar: $userAvatar, content: $content, order: $order, createdAt: $createdAt, likeCount: $likeCount, isLiked: $isLiked)';
}


}

/// @nodoc
abstract mixin class _$DreamContributionModelCopyWith<$Res> implements $DreamContributionModelCopyWith<$Res> {
  factory _$DreamContributionModelCopyWith(_DreamContributionModel value, $Res Function(_DreamContributionModel) _then) = __$DreamContributionModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String dreamId, String userId, String userName, String? userAvatar, String content, int order, DateTime createdAt, int likeCount, bool isLiked
});




}
/// @nodoc
class __$DreamContributionModelCopyWithImpl<$Res>
    implements _$DreamContributionModelCopyWith<$Res> {
  __$DreamContributionModelCopyWithImpl(this._self, this._then);

  final _DreamContributionModel _self;
  final $Res Function(_DreamContributionModel) _then;

/// Create a copy of DreamContributionModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? dreamId = null,Object? userId = null,Object? userName = null,Object? userAvatar = freezed,Object? content = null,Object? order = null,Object? createdAt = null,Object? likeCount = null,Object? isLiked = null,}) {
  return _then(_DreamContributionModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,dreamId: null == dreamId ? _self.dreamId : dreamId // ignore: cast_nullable_to_non_nullable
as String,userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,userName: null == userName ? _self.userName : userName // ignore: cast_nullable_to_non_nullable
as String,userAvatar: freezed == userAvatar ? _self.userAvatar : userAvatar // ignore: cast_nullable_to_non_nullable
as String?,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,order: null == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as int,createdAt: null == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime,likeCount: null == likeCount ? _self.likeCount : likeCount // ignore: cast_nullable_to_non_nullable
as int,isLiked: null == isLiked ? _self.isLiked : isLiked // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
