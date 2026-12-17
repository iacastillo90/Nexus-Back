// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'vibes_dashboard_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VibesDashboardModel {

 String get userId; double get vibeScore; Map<String, double> get emotions; DateTime get timestamp;
/// Create a copy of VibesDashboardModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VibesDashboardModelCopyWith<VibesDashboardModel> get copyWith => _$VibesDashboardModelCopyWithImpl<VibesDashboardModel>(this as VibesDashboardModel, _$identity);

  /// Serializes this VibesDashboardModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VibesDashboardModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VibesDashboardModel&&(identical(other.userId, _this.userId) || other.userId == _this.userId)&&(identical(other.vibeScore, _this.vibeScore) || other.vibeScore == _this.vibeScore)&&const DeepCollectionEquality().equals(other.emotions, _this.emotions)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VibesDashboardModel;
  return Object.hash(runtimeType,_this.userId,_this.vibeScore,const DeepCollectionEquality().hash(_this.emotions),_this.timestamp);
}

@override
String toString() {
  final _this = this as VibesDashboardModel;
  return 'VibesDashboardModel(userId: ${_this.userId}, vibeScore: ${_this.vibeScore}, emotions: ${_this.emotions}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $VibesDashboardModelCopyWith<$Res>  {
  factory $VibesDashboardModelCopyWith(VibesDashboardModel value, $Res Function(VibesDashboardModel) _then) = _$VibesDashboardModelCopyWithImpl;
@useResult
$Res call({
 String userId, double vibeScore, Map<String, double> emotions, DateTime timestamp
});




}
/// @nodoc
class _$VibesDashboardModelCopyWithImpl<$Res>
    implements $VibesDashboardModelCopyWith<$Res> {
  _$VibesDashboardModelCopyWithImpl(this._self, this._then);

  final VibesDashboardModel _self;
  final $Res Function(VibesDashboardModel) _then;

/// Create a copy of VibesDashboardModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? userId = null,Object? vibeScore = null,Object? emotions = null,Object? timestamp = null,}) {
  return _then(VibesDashboardModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,vibeScore: null == vibeScore ? _self.vibeScore : vibeScore // ignore: cast_nullable_to_non_nullable
as double,emotions: null == emotions ? _self.emotions : emotions // ignore: cast_nullable_to_non_nullable
as Map<String, double>,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [VibesDashboardModel].
extension VibesDashboardModelPatterns on VibesDashboardModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VibesDashboardModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VibesDashboardModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VibesDashboardModel value)  $default,){
final _that = this;
switch (_that) {
case _VibesDashboardModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VibesDashboardModel value)?  $default,){
final _that = this;
switch (_that) {
case _VibesDashboardModel() when $default != null:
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
case _VibesDashboardModel() when $default != null:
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
case _VibesDashboardModel():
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
case _VibesDashboardModel() when $default != null:
return $default(_that.userId,_that.vibeScore,_that.emotions,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VibesDashboardModel extends VibesDashboardModel {
  const _VibesDashboardModel({required this.userId, required this.vibeScore, required  Map<String, double> emotions, required this.timestamp}): _emotions = emotions,super._();
  factory _VibesDashboardModel.fromJson(Map<String, dynamic> json) => _$VibesDashboardModelFromJson(json);

@override final  String userId;
@override final  double vibeScore;
 final  Map<String, double> _emotions;
@override Map<String, double> get emotions {
  if (_emotions is EqualUnmodifiableMapView) return _emotions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_emotions);
}

@override final  DateTime timestamp;

/// Create a copy of VibesDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VibesDashboardModelCopyWith<_VibesDashboardModel> get copyWith => __$VibesDashboardModelCopyWithImpl<_VibesDashboardModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VibesDashboardModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VibesDashboardModel&&(identical(other.userId, userId) || other.userId == userId)&&(identical(other.vibeScore, vibeScore) || other.vibeScore == vibeScore)&&const DeepCollectionEquality().equals(other.emotions, _emotions)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,userId,vibeScore,const DeepCollectionEquality().hash(_emotions),timestamp);
}

@override
String toString() {
    return 'VibesDashboardModel(userId: $userId, vibeScore: $vibeScore, emotions: $emotions, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$VibesDashboardModelCopyWith<$Res> implements $VibesDashboardModelCopyWith<$Res> {
  factory _$VibesDashboardModelCopyWith(_VibesDashboardModel value, $Res Function(_VibesDashboardModel) _then) = __$VibesDashboardModelCopyWithImpl;
@override @useResult
$Res call({
 String userId, double vibeScore, Map<String, double> emotions, DateTime timestamp
});




}
/// @nodoc
class __$VibesDashboardModelCopyWithImpl<$Res>
    implements _$VibesDashboardModelCopyWith<$Res> {
  __$VibesDashboardModelCopyWithImpl(this._self, this._then);

  final _VibesDashboardModel _self;
  final $Res Function(_VibesDashboardModel) _then;

/// Create a copy of VibesDashboardModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? userId = null,Object? vibeScore = null,Object? emotions = null,Object? timestamp = null,}) {
  return _then(_VibesDashboardModel(
userId: null == userId ? _self.userId : userId // ignore: cast_nullable_to_non_nullable
as String,vibeScore: null == vibeScore ? _self.vibeScore : vibeScore // ignore: cast_nullable_to_non_nullable
as double,emotions: null == emotions ? _self._emotions : emotions // ignore: cast_nullable_to_non_nullable
as Map<String, double>,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
