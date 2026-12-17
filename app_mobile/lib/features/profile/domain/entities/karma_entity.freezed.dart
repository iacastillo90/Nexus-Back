// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'karma_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$KarmaEntity {

/// Puntuación total acumulada (0 - 1000+).
 int get totalScore;/// Puntuación por ser real y verificar identidad.
 int get authenticityScore;/// Puntuación por crear contenido de valor.
 int get contributionScore;/// Puntuación por ayudar a otros y comentar positivamente.
 int get communityScore;/// Puntuación por actividad regular.
 int get consistencyScore;/// Nivel actual.
/// Valores: 'newcomer', 'established', 'verified', 'legendary', 'suspicious'.
 String get tier;/// Progreso hacia el siguiente nivel (0.0 - 1.0).
 double get tierProgress;/// Privilegios desbloqueados basados en el Tier.
 List<String> get privileges;/// Ranking global (opcional).
 int? get rank;/// Cambio semanal en puntos (opcional).
 int? get weeklyChange;
/// Create a copy of KarmaEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$KarmaEntityCopyWith<KarmaEntity> get copyWith => _$KarmaEntityCopyWithImpl<KarmaEntity>(this as KarmaEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as KarmaEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is KarmaEntity&&(identical(other.totalScore, _this.totalScore) || other.totalScore == _this.totalScore)&&(identical(other.authenticityScore, _this.authenticityScore) || other.authenticityScore == _this.authenticityScore)&&(identical(other.contributionScore, _this.contributionScore) || other.contributionScore == _this.contributionScore)&&(identical(other.communityScore, _this.communityScore) || other.communityScore == _this.communityScore)&&(identical(other.consistencyScore, _this.consistencyScore) || other.consistencyScore == _this.consistencyScore)&&(identical(other.tier, _this.tier) || other.tier == _this.tier)&&(identical(other.tierProgress, _this.tierProgress) || other.tierProgress == _this.tierProgress)&&const DeepCollectionEquality().equals(other.privileges, _this.privileges)&&(identical(other.rank, _this.rank) || other.rank == _this.rank)&&(identical(other.weeklyChange, _this.weeklyChange) || other.weeklyChange == _this.weeklyChange));
}


@override
int get hashCode {
  final _this = this as KarmaEntity;
  return Object.hash(runtimeType,_this.totalScore,_this.authenticityScore,_this.contributionScore,_this.communityScore,_this.consistencyScore,_this.tier,_this.tierProgress,const DeepCollectionEquality().hash(_this.privileges),_this.rank,_this.weeklyChange);
}

@override
String toString() {
  final _this = this as KarmaEntity;
  return 'KarmaEntity(totalScore: ${_this.totalScore}, authenticityScore: ${_this.authenticityScore}, contributionScore: ${_this.contributionScore}, communityScore: ${_this.communityScore}, consistencyScore: ${_this.consistencyScore}, tier: ${_this.tier}, tierProgress: ${_this.tierProgress}, privileges: ${_this.privileges}, rank: ${_this.rank}, weeklyChange: ${_this.weeklyChange})';
}


}

/// @nodoc
abstract mixin class $KarmaEntityCopyWith<$Res>  {
  factory $KarmaEntityCopyWith(KarmaEntity value, $Res Function(KarmaEntity) _then) = _$KarmaEntityCopyWithImpl;
@useResult
$Res call({
 int totalScore, int authenticityScore, int contributionScore, int communityScore, int consistencyScore, String tier, double tierProgress, List<String> privileges, int? rank, int? weeklyChange
});




}
/// @nodoc
class _$KarmaEntityCopyWithImpl<$Res>
    implements $KarmaEntityCopyWith<$Res> {
  _$KarmaEntityCopyWithImpl(this._self, this._then);

  final KarmaEntity _self;
  final $Res Function(KarmaEntity) _then;

/// Create a copy of KarmaEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? totalScore = null,Object? authenticityScore = null,Object? contributionScore = null,Object? communityScore = null,Object? consistencyScore = null,Object? tier = null,Object? tierProgress = null,Object? privileges = null,Object? rank = freezed,Object? weeklyChange = freezed,}) {
  return _then(KarmaEntity(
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


/// Adds pattern-matching-related methods to [KarmaEntity].
extension KarmaEntityPatterns on KarmaEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _KarmaEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _KarmaEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _KarmaEntity value)  $default,){
final _that = this;
switch (_that) {
case _KarmaEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _KarmaEntity value)?  $default,){
final _that = this;
switch (_that) {
case _KarmaEntity() when $default != null:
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
case _KarmaEntity() when $default != null:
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
case _KarmaEntity():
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
case _KarmaEntity() when $default != null:
return $default(_that.totalScore,_that.authenticityScore,_that.contributionScore,_that.communityScore,_that.consistencyScore,_that.tier,_that.tierProgress,_that.privileges,_that.rank,_that.weeklyChange);case _:
  return null;

}
}

}

/// @nodoc


class _KarmaEntity extends KarmaEntity {
  const _KarmaEntity({required this.totalScore, required this.authenticityScore, required this.contributionScore, required this.communityScore, required this.consistencyScore, required this.tier, required this.tierProgress, required  List<String> privileges, this.rank, this.weeklyChange}): _privileges = privileges,super._();
  

/// Puntuación total acumulada (0 - 1000+).
@override final  int totalScore;
/// Puntuación por ser real y verificar identidad.
@override final  int authenticityScore;
/// Puntuación por crear contenido de valor.
@override final  int contributionScore;
/// Puntuación por ayudar a otros y comentar positivamente.
@override final  int communityScore;
/// Puntuación por actividad regular.
@override final  int consistencyScore;
/// Nivel actual.
/// Valores: 'newcomer', 'established', 'verified', 'legendary', 'suspicious'.
@override final  String tier;
/// Progreso hacia el siguiente nivel (0.0 - 1.0).
@override final  double tierProgress;
/// Privilegios desbloqueados basados en el Tier.
 final  List<String> _privileges;
/// Privilegios desbloqueados basados en el Tier.
@override List<String> get privileges {
  if (_privileges is EqualUnmodifiableListView) return _privileges;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_privileges);
}

/// Ranking global (opcional).
@override final  int? rank;
/// Cambio semanal en puntos (opcional).
@override final  int? weeklyChange;

/// Create a copy of KarmaEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$KarmaEntityCopyWith<_KarmaEntity> get copyWith => __$KarmaEntityCopyWithImpl<_KarmaEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _KarmaEntity&&(identical(other.totalScore, totalScore) || other.totalScore == totalScore)&&(identical(other.authenticityScore, authenticityScore) || other.authenticityScore == authenticityScore)&&(identical(other.contributionScore, contributionScore) || other.contributionScore == contributionScore)&&(identical(other.communityScore, communityScore) || other.communityScore == communityScore)&&(identical(other.consistencyScore, consistencyScore) || other.consistencyScore == consistencyScore)&&(identical(other.tier, tier) || other.tier == tier)&&(identical(other.tierProgress, tierProgress) || other.tierProgress == tierProgress)&&const DeepCollectionEquality().equals(other.privileges, _privileges)&&(identical(other.rank, rank) || other.rank == rank)&&(identical(other.weeklyChange, weeklyChange) || other.weeklyChange == weeklyChange));
}


@override
int get hashCode {
    return Object.hash(runtimeType,totalScore,authenticityScore,contributionScore,communityScore,consistencyScore,tier,tierProgress,const DeepCollectionEquality().hash(_privileges),rank,weeklyChange);
}

@override
String toString() {
    return 'KarmaEntity(totalScore: $totalScore, authenticityScore: $authenticityScore, contributionScore: $contributionScore, communityScore: $communityScore, consistencyScore: $consistencyScore, tier: $tier, tierProgress: $tierProgress, privileges: $privileges, rank: $rank, weeklyChange: $weeklyChange)';
}


}

/// @nodoc
abstract mixin class _$KarmaEntityCopyWith<$Res> implements $KarmaEntityCopyWith<$Res> {
  factory _$KarmaEntityCopyWith(_KarmaEntity value, $Res Function(_KarmaEntity) _then) = __$KarmaEntityCopyWithImpl;
@override @useResult
$Res call({
 int totalScore, int authenticityScore, int contributionScore, int communityScore, int consistencyScore, String tier, double tierProgress, List<String> privileges, int? rank, int? weeklyChange
});




}
/// @nodoc
class __$KarmaEntityCopyWithImpl<$Res>
    implements _$KarmaEntityCopyWith<$Res> {
  __$KarmaEntityCopyWithImpl(this._self, this._then);

  final _KarmaEntity _self;
  final $Res Function(_KarmaEntity) _then;

/// Create a copy of KarmaEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? totalScore = null,Object? authenticityScore = null,Object? contributionScore = null,Object? communityScore = null,Object? consistencyScore = null,Object? tier = null,Object? tierProgress = null,Object? privileges = null,Object? rank = freezed,Object? weeklyChange = freezed,}) {
  return _then(_KarmaEntity(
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
