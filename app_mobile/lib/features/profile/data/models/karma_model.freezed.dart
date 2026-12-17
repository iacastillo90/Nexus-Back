// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$KarmaModel {

 int get totalScore; int get authenticityScore; int get contributionScore; int get communityScore; int get consistencyScore; String get tier; double get tierProgress; List<String> get privileges; int? get rank; int? get weeklyChange;
/// Create a copy of KarmaModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaModelCopyWith<KarmaModel> get copyWith => _$KarmaModelCopyWithImpl<KarmaModel>(this as KarmaModel, _$identity);

  /// Serializes this KarmaModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as KarmaModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaModel&&(identical(other.totalScore, _this.totalScore) || other.totalScore == _this.totalScore)&&(identical(other.authenticityScore, _this.authenticityScore) || other.authenticityScore == _this.authenticityScore)&&(identical(other.contributionScore, _this.contributionScore) || other.contributionScore == _this.contributionScore)&&(identical(other.communityScore, _this.communityScore) || other.communityScore == _this.communityScore)&&(identical(other.consistencyScore, _this.consistencyScore) || other.consistencyScore == _this.consistencyScore)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.tierProgress, _this.tierProgress) || other.tierProgress == _this.tierProgress)&&const DeepCollectionEquality().equals(other.privileges, _this.privileges)&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.weeklyChange, _this.weeklyChange) || other.weeklyChange == _this.weeklyChange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as KarmaModel;
  return Object.hash(runtimeType,_this.totalScore,_this.authenticityScore,_this.contributionScore,_this.communityScore,_this.consistencyScore,_this.tier,_this.tierProgress,const DeepCollectionEquality().hash(_this.privileges),_this.rank,_this.weeklyChange);
}

@override
String toString() {
  final _this = this as KarmaModel;
  return 'KarmaModel(totalScore: ${_this.totalScore}, authenticityScore: ${_this.authenticityScore}, contributionScore: ${_this.contributionScore}, communityScore: ${_this.communityScore}, consistencyScore: ${_this.consistencyScore}, tier: ${_this.tier}, tierProgress: ${_this.tierProgress}, privileges: ${_this.privileges}, rank: ${_this.rank}, weeklyChange: ${_this.weeklyChange})';
}


}

/// @nodoc
abstract mixin class $KarmaModelCopyWith<$Res>  {
  factory $KarmaModelCopyWith(KarmaModel value, $Res Function(KarmaModel) _then) = _$KarmaModelCopyWithImpl;
@useResult
$Res call({
 int totalScore, int authenticityScore, int contributionScore, int communityScore, int consistencyScore, String tier, double tierProgress, List<String> privileges, int? rank, int? weeklyChange
});




}
/// @nodoc
class _$KarmaModelCopyWithImpl<$Res>
    implements $KarmaModelCopyWith<$Res> {
  _$KarmaModelCopyWithImpl(this._self, this._then);

  final KarmaModel _self;
  final $Res Function(KarmaModel) _then;

/// Create a copy of KarmaModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalScore = null,Object? authenticityScore = null,Object? contributionScore = null,Object? communityScore = null,Object? consistencyScore = null,Object? tier = null,Object? tierProgress = null,Object? privileges = null,Object? rank = freezed,Object? weeklyChange = freezed,}) {
  return _then(KarmaModel(
totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,authenticityScore: null == authenticityScore ? _self.authenticityScore : authenticityScore // ignore: cast_nullable_to_non_nullable
as int,contributionScore: null == contributionScore ? _self.contributionScore : contributionScore // ignore: cast_nullable_to_non_nullable
as int,communityScore: null == communityScore ? _self.communityScore : communityScore // ignore: cast_nullable_to_non_nullable
as int,consistencyScore: null == consistencyScore ? _self.consistencyScore : consistencyScore // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,tierProgress: null == tierProgress ? _self.tierProgress : tierProgress // ignore: cast_nullable_to_non_nullable
as double,privileges: null == privileges ? _self.privileges : privileges // ignore: cast_nullable_to_non_nullable
as List<String>,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int?,weeklyChange: freezed == weeklyChange ? _self.weeklyChange : weeklyChange // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [KarmaModel].
extension KarmaModelPatterns on KarmaModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaModel value)  $default,){
final _that = this;
switch (_that) {
case _KarmaModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaModel value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int totalScore,  int authenticityScore,  int contributionScore,  int communityScore,  int consistencyScore,  String tier,  double tierProgress,  List<String> privileges,  int? rank,  int? weeklyChange)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _KarmaModel() when $default != null:
return $default(_that.totalScore,_that.authenticityScore,_that.contributionScore,_that.communityScore,_that.consistencyScore,_that.tier,_that.tierProgress,_that.privileges,_that.rank,_that.weeklyChange);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int totalScore,  int authenticityScore,  int contributionScore,  int communityScore,  int consistencyScore,  String tier,  double tierProgress,  List<String> privileges,  int? rank,  int? weeklyChange)  $default,) {final _that = this;
switch (_that) {
case _KarmaModel():
return $default(_that.totalScore,_that.authenticityScore,_that.contributionScore,_that.communityScore,_that.consistencyScore,_that.tier,_that.tierProgress,_that.privileges,_that.rank,_that.weeklyChange);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int totalScore,  int authenticityScore,  int contributionScore,  int communityScore,  int consistencyScore,  String tier,  double tierProgress,  List<String> privileges,  int? rank,  int? weeklyChange)?  $default,) {final _that = this;
switch (_that) {
case _KarmaModel() when $default != null:
return $default(_that.totalScore,_that.authenticityScore,_that.contributionScore,_that.communityScore,_that.consistencyScore,_that.tier,_that.tierProgress,_that.privileges,_that.rank,_that.weeklyChange);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _KarmaModel extends KarmaModel {
  const _KarmaModel({required this.totalScore, required this.authenticityScore, required this.contributionScore, required this.communityScore, required this.consistencyScore, required this.tier, required this.tierProgress,  List<String> privileges = const [], this.rank, this.weeklyChange}): _privileges = privileges,super._();
  factory _KarmaModel.fromJson(Map<String, dynamic> json) => _$KarmaModelFromJson(json);

@override final  int totalScore;
@override final  int authenticityScore;
@override final  int contributionScore;
@override final  int communityScore;
@override final  int consistencyScore;
@override final  String tier;
@override final  double tierProgress;
 final  List<String> _privileges;
@override@JsonKey() List<String> get privileges {
  if (_privileges is EqualUnmodifiableListView) return _privileges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_privileges);
}

@override final  int? rank;
@override final  int? weeklyChange;

/// Create a copy of KarmaModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaModelCopyWith<_KarmaModel> get copyWith => __$KarmaModelCopyWithImpl<_KarmaModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$KarmaModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaModel&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.authenticityScore, authenticityScore) || other.authenticityScore == authenticityScore)&&(identical(other.contributionScore, contributionScore) || other.contributionScore == contributionScore)&&(identical(other.communityScore, communityScore) || other.communityScore == communityScore)&&(identical(other.consistencyScore, consistencyScore) || other.consistencyScore == consistencyScore)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.tierProgress, tierProgress) || other.tierProgress == tierProgress)&&const DeepCollectionEquality().equals(other.privileges, _privileges)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.weeklyChange, weeklyChange) || other.weeklyChange == weeklyChange));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,totalScore,authenticityScore,contributionScore,communityScore,consistencyScore,tier,tierProgress,const DeepCollectionEquality().hash(_privileges),rank,weeklyChange);
}

@override
String toString() {
    return 'KarmaModel(totalScore: $totalScore, authenticityScore: $authenticityScore, contributionScore: $contributionScore, communityScore: $communityScore, consistencyScore: $consistencyScore, tier: $tier, tierProgress: $tierProgress, privileges: $privileges, rank: $rank, weeklyChange: $weeklyChange)';
}


}

/// @nodoc
abstract mixin class _$KarmaModelCopyWith<$Res> implements $KarmaModelCopyWith<$Res> {
  factory _$KarmaModelCopyWith(_KarmaModel value, $Res Function(_KarmaModel) _then) = __$KarmaModelCopyWithImpl;
@override @useResult
$Res call({
 int totalScore, int authenticityScore, int contributionScore, int communityScore, int consistencyScore, String tier, double tierProgress, List<String> privileges, int? rank, int? weeklyChange
});




}
/// @nodoc
class __$KarmaModelCopyWithImpl<$Res>
    implements _$KarmaModelCopyWith<$Res> {
  __$KarmaModelCopyWithImpl(this._self, this._then);

  final _KarmaModel _self;
  final $Res Function(_KarmaModel) _then;

/// Create a copy of KarmaModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalScore = null,Object? authenticityScore = null,Object? contributionScore = null,Object? communityScore = null,Object? consistencyScore = null,Object? tier = null,Object? tierProgress = null,Object? privileges = null,Object? rank = freezed,Object? weeklyChange = freezed,}) {
  return _then(_KarmaModel(
totalScore: null == totalScore ? _self.totalScore : totalScore // ignore: cast_nullable_to_non_nullable
as int,authenticityScore: null == authenticityScore ? _self.authenticityScore : authenticityScore // ignore: cast_nullable_to_non_nullable
as int,contributionScore: null == contributionScore ? _self.contributionScore : contributionScore // ignore: cast_nullable_to_non_nullable
as int,communityScore: null == communityScore ? _self.communityScore : communityScore // ignore: cast_nullable_to_non_nullable
as int,consistencyScore: null == consistencyScore ? _self.consistencyScore : consistencyScore // ignore: cast_nullable_to_non_nullable
as int,tier: null == tier ? _self.tier : tier // ignore: cast_nullable_to_non_nullable
as String,tierProgress: null == tierProgress ? _self.tierProgress : tierProgress // ignore: cast_nullable_to_non_nullable
as double,privileges: null == privileges ? _self._privileges : privileges // ignore: cast_nullable_to_non_nullable
as List<String>,rank: freezed == rank ? _self.rank : rank // ignore: cast_nullable_to_non_nullable
as int?,weeklyChange: freezed == weeklyChange ? _self.weeklyChange : weeklyChange // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
