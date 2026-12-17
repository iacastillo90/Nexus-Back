// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verification_result_entity.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$VerificationResultEntity {

/// ID del contenido analizado.
 String get contentId;/// Hash único del contenido (Content DNA).
 String get contentDNA;/// Estado final del análisis.
 VerificationStatus get status;/// Puntuación de autenticidad (0-100).
/// 100 = Totalmente original.
 double get authenticityScore;/// Fecha de verificación.
 DateTime get verifiedAt;/// Autor original detectado (si es un repost).
 String? get originalAuthor;/// Fuente original (URL/Plataforma).
 String? get originalSource;/// Fecha de publicación original.
 DateTime? get originalDate;/// Lista de alteraciones detectadas (ej: "Face swap", "Audio noise").
 List<String> get modifications;
/// Create a copy of VerificationResultEntity
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationResultEntityCopyWith<VerificationResultEntity> get copyWith => _$VerificationResultEntityCopyWithImpl<VerificationResultEntity>(this as VerificationResultEntity, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as VerificationResultEntity;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationResultEntity&&(identical(other.contentId, _this.contentId) || other.contentId == _this.contentId)&&(identical(other.contentDNA, _this.contentDNA) || other.contentDNA == _this.contentDNA)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.authenticityScore, _this.authenticityScore) || other.authenticityScore == _this.authenticityScore)&&(identical(other.verifiedAt, _this.verifiedAt) || other.verifiedAt == _this.verifiedAt)&&(identical(other.originalAuthor, _this.originalAuthor) || other.originalAuthor == _this.originalAuthor)&&(identical(other.originalSource, _this.originalSource) || other.originalSource == _this.originalSource)&&(identical(other.originalDate, _this.originalDate) || other.originalDate == _this.originalDate)&&const DeepCollectionEquality().equals(other.modifications, _this.modifications));
}


@override
int get hashCode {
  final _this = this as VerificationResultEntity;
  return Object.hash(runtimeType,_this.contentId,_this.contentDNA,_this.status,_this.authenticityScore,_this.verifiedAt,_this.originalAuthor,_this.originalSource,_this.originalDate,const DeepCollectionEquality().hash(_this.modifications));
}

@override
String toString() {
  final _this = this as VerificationResultEntity;
  return 'VerificationResultEntity(contentId: ${_this.contentId}, contentDNA: ${_this.contentDNA}, status: ${_this.status}, authenticityScore: ${_this.authenticityScore}, verifiedAt: ${_this.verifiedAt}, originalAuthor: ${_this.originalAuthor}, originalSource: ${_this.originalSource}, originalDate: ${_this.originalDate}, modifications: ${_this.modifications})';
}


}

/// @nodoc
abstract mixin class $VerificationResultEntityCopyWith<$Res>  {
  factory $VerificationResultEntityCopyWith(VerificationResultEntity value, $Res Function(VerificationResultEntity) _then) = _$VerificationResultEntityCopyWithImpl;
@useResult
$Res call({
 String contentId, String contentDNA, VerificationStatus status, double authenticityScore, DateTime verifiedAt, String? originalAuthor, String? originalSource, DateTime? originalDate, List<String> modifications
});




}
/// @nodoc
class _$VerificationResultEntityCopyWithImpl<$Res>
    implements $VerificationResultEntityCopyWith<$Res> {
  _$VerificationResultEntityCopyWithImpl(this._self, this._then);

  final VerificationResultEntity _self;
  final $Res Function(VerificationResultEntity) _then;

/// Create a copy of VerificationResultEntity
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contentId = null,Object? contentDNA = null,Object? status = null,Object? authenticityScore = null,Object? verifiedAt = null,Object? originalAuthor = freezed,Object? originalSource = freezed,Object? originalDate = freezed,Object? modifications = null,}) {
  return _then(VerificationResultEntity(
contentId: null == contentId ? _self.contentId : contentId // ignore: cast_nullable_to_non_nullable
as String,contentDNA: null == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,authenticityScore: null == authenticityScore ? _self.authenticityScore : authenticityScore // ignore: cast_nullable_to_non_nullable
as double,verifiedAt: null == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime,originalAuthor: freezed == originalAuthor ? _self.originalAuthor : originalAuthor // ignore: cast_nullable_to_non_nullable
as String?,originalSource: freezed == originalSource ? _self.originalSource : originalSource // ignore: cast_nullable_to_non_nullable
as String?,originalDate: freezed == originalDate ? _self.originalDate : originalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,modifications: null == modifications ? _self.modifications : modifications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [VerificationResultEntity].
extension VerificationResultEntityPatterns on VerificationResultEntity {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationResultEntity value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationResultEntity() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationResultEntity value)  $default,){
final _that = this;
switch (_that) {
case _VerificationResultEntity():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationResultEntity value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationResultEntity() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String contentId,  String contentDNA,  VerificationStatus status,  double authenticityScore,  DateTime verifiedAt,  String? originalAuthor,  String? originalSource,  DateTime? originalDate,  List<String> modifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerificationResultEntity() when $default != null:
return $default(_that.contentId,_that.contentDNA,_that.status,_that.authenticityScore,_that.verifiedAt,_that.originalAuthor,_that.originalSource,_that.originalDate,_that.modifications);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String contentId,  String contentDNA,  VerificationStatus status,  double authenticityScore,  DateTime verifiedAt,  String? originalAuthor,  String? originalSource,  DateTime? originalDate,  List<String> modifications)  $default,) {final _that = this;
switch (_that) {
case _VerificationResultEntity():
return $default(_that.contentId,_that.contentDNA,_that.status,_that.authenticityScore,_that.verifiedAt,_that.originalAuthor,_that.originalSource,_that.originalDate,_that.modifications);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String contentId,  String contentDNA,  VerificationStatus status,  double authenticityScore,  DateTime verifiedAt,  String? originalAuthor,  String? originalSource,  DateTime? originalDate,  List<String> modifications)?  $default,) {final _that = this;
switch (_that) {
case _VerificationResultEntity() when $default != null:
return $default(_that.contentId,_that.contentDNA,_that.status,_that.authenticityScore,_that.verifiedAt,_that.originalAuthor,_that.originalSource,_that.originalDate,_that.modifications);case _:
  return null;

}
}

}

/// @nodoc


class _VerificationResultEntity extends VerificationResultEntity {
  const _VerificationResultEntity({required this.contentId, required this.contentDNA, required this.status, required this.authenticityScore, required this.verifiedAt, this.originalAuthor, this.originalSource, this.originalDate,  List<String> modifications = const []}): _modifications = modifications,super._();
  

/// ID del contenido analizado.
@override final  String contentId;
/// Hash único del contenido (Content DNA).
@override final  String contentDNA;
/// Estado final del análisis.
@override final  VerificationStatus status;
/// Puntuación de autenticidad (0-100).
/// 100 = Totalmente original.
@override final  double authenticityScore;
/// Fecha de verificación.
@override final  DateTime verifiedAt;
/// Autor original detectado (si es un repost).
@override final  String? originalAuthor;
/// Fuente original (URL/Plataforma).
@override final  String? originalSource;
/// Fecha de publicación original.
@override final  DateTime? originalDate;
/// Lista de alteraciones detectadas (ej: "Face swap", "Audio noise").
 final  List<String> _modifications;
/// Lista de alteraciones detectadas (ej: "Face swap", "Audio noise").
@override@JsonKey() List<String> get modifications {
  if (_modifications is EqualUnmodifiableListView) return _modifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modifications);
}


/// Create a copy of VerificationResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationResultEntityCopyWith<_VerificationResultEntity> get copyWith => __$VerificationResultEntityCopyWithImpl<_VerificationResultEntity>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationResultEntity&&(identical(other.contentId, contentId) || other.contentId == contentId)&&(identical(other.contentDNA, contentDNA) || other.contentDNA == contentDNA)&&(identical(other.status, status) || other.status == status)&&(identical(other.authenticityScore, authenticityScore) || other.authenticityScore == authenticityScore)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.originalAuthor, originalAuthor) || other.originalAuthor == originalAuthor)&&(identical(other.originalSource, originalSource) || other.originalSource == originalSource)&&(identical(other.originalDate, originalDate) || other.originalDate == originalDate)&&const DeepCollectionEquality().equals(other.modifications, _modifications));
}


@override
int get hashCode {
    return Object.hash(runtimeType,contentId,contentDNA,status,authenticityScore,verifiedAt,originalAuthor,originalSource,originalDate,const DeepCollectionEquality().hash(_modifications));
}

@override
String toString() {
    return 'VerificationResultEntity(contentId: $contentId, contentDNA: $contentDNA, status: $status, authenticityScore: $authenticityScore, verifiedAt: $verifiedAt, originalAuthor: $originalAuthor, originalSource: $originalSource, originalDate: $originalDate, modifications: $modifications)';
}


}

/// @nodoc
abstract mixin class _$VerificationResultEntityCopyWith<$Res> implements $VerificationResultEntityCopyWith<$Res> {
  factory _$VerificationResultEntityCopyWith(_VerificationResultEntity value, $Res Function(_VerificationResultEntity) _then) = __$VerificationResultEntityCopyWithImpl;
@override @useResult
$Res call({
 String contentId, String contentDNA, VerificationStatus status, double authenticityScore, DateTime verifiedAt, String? originalAuthor, String? originalSource, DateTime? originalDate, List<String> modifications
});




}
/// @nodoc
class __$VerificationResultEntityCopyWithImpl<$Res>
    implements _$VerificationResultEntityCopyWith<$Res> {
  __$VerificationResultEntityCopyWithImpl(this._self, this._then);

  final _VerificationResultEntity _self;
  final $Res Function(_VerificationResultEntity) _then;

/// Create a copy of VerificationResultEntity
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contentId = null,Object? contentDNA = null,Object? status = null,Object? authenticityScore = null,Object? verifiedAt = null,Object? originalAuthor = freezed,Object? originalSource = freezed,Object? originalDate = freezed,Object? modifications = null,}) {
  return _then(_VerificationResultEntity(
contentId: null == contentId ? _self.contentId : contentId // ignore: cast_nullable_to_non_nullable
as String,contentDNA: null == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as VerificationStatus,authenticityScore: null == authenticityScore ? _self.authenticityScore : authenticityScore // ignore: cast_nullable_to_non_nullable
as double,verifiedAt: null == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime,originalAuthor: freezed == originalAuthor ? _self.originalAuthor : originalAuthor // ignore: cast_nullable_to_non_nullable
as String?,originalSource: freezed == originalSource ? _self.originalSource : originalSource // ignore: cast_nullable_to_non_nullable
as String?,originalDate: freezed == originalDate ? _self.originalDate : originalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,modifications: null == modifications ? _self._modifications : modifications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}


}

// dart format on
