// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'verification_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$VerificationResultModel {

 String get contentId; String get contentDNA; String get status; double get authenticityScore; DateTime get verifiedAt; String? get originalAuthor; String? get originalSource; DateTime? get originalDate; List<String> get modifications;
/// Create a copy of VerificationResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$VerificationResultModelCopyWith<VerificationResultModel> get copyWith => _$VerificationResultModelCopyWithImpl<VerificationResultModel>(this as VerificationResultModel, _$identity);

  /// Serializes this VerificationResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as VerificationResultModel;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is VerificationResultModel&&(identical(other.contentId, _this.contentId) || other.contentId == _this.contentId)&&(identical(other.contentDNA, _this.contentDNA) || other.contentDNA == _this.contentDNA)&&(identical(other.status, _this.status) || other.status == _this.status)&&(identical(other.authenticityScore, _this.authenticityScore) || other.authenticityScore == _this.authenticityScore)&&(identical(other.verifiedAt, _this.verifiedAt) || other.verifiedAt == _this.verifiedAt)&&(identical(other.originalAuthor, _this.originalAuthor) || other.originalAuthor == _this.originalAuthor)&&(identical(other.originalSource, _this.originalSource) || other.originalSource == _this.originalSource)&&(identical(other.originalDate, _this.originalDate) || other.originalDate == _this.originalDate)&&const DeepCollectionEquality().equals(other.modifications, _this.modifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as VerificationResultModel;
  return Object.hash(runtimeType,_this.contentId,_this.contentDNA,_this.status,_this.authenticityScore,_this.verifiedAt,_this.originalAuthor,_this.originalSource,_this.originalDate,const DeepCollectionEquality().hash(_this.modifications));
}

@override
String toString() {
  final _this = this as VerificationResultModel;
  return 'VerificationResultModel(contentId: ${_this.contentId}, contentDNA: ${_this.contentDNA}, status: ${_this.status}, authenticityScore: ${_this.authenticityScore}, verifiedAt: ${_this.verifiedAt}, originalAuthor: ${_this.originalAuthor}, originalSource: ${_this.originalSource}, originalDate: ${_this.originalDate}, modifications: ${_this.modifications})';
}


}

/// @nodoc
abstract mixin class $VerificationResultModelCopyWith<$Res>  {
  factory $VerificationResultModelCopyWith(VerificationResultModel value, $Res Function(VerificationResultModel) _then) = _$VerificationResultModelCopyWithImpl;
@useResult
$Res call({
 String contentId, String contentDNA, String status, double authenticityScore, DateTime verifiedAt, String? originalAuthor, String? originalSource, DateTime? originalDate, List<String> modifications
});




}
/// @nodoc
class _$VerificationResultModelCopyWithImpl<$Res>
    implements $VerificationResultModelCopyWith<$Res> {
  _$VerificationResultModelCopyWithImpl(this._self, this._then);

  final VerificationResultModel _self;
  final $Res Function(VerificationResultModel) _then;

/// Create a copy of VerificationResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? contentId = null,Object? contentDNA = null,Object? status = null,Object? authenticityScore = null,Object? verifiedAt = null,Object? originalAuthor = freezed,Object? originalSource = freezed,Object? originalDate = freezed,Object? modifications = null,}) {
  return _then(VerificationResultModel(
contentId: null == contentId ? _self.contentId : contentId // ignore: cast_nullable_to_non_nullable
as String,contentDNA: null == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,authenticityScore: null == authenticityScore ? _self.authenticityScore : authenticityScore // ignore: cast_nullable_to_non_nullable
as double,verifiedAt: null == verifiedAt ? _self.verifiedAt : verifiedAt // ignore: cast_nullable_to_non_nullable
as DateTime,originalAuthor: freezed == originalAuthor ? _self.originalAuthor : originalAuthor // ignore: cast_nullable_to_non_nullable
as String?,originalSource: freezed == originalSource ? _self.originalSource : originalSource // ignore: cast_nullable_to_non_nullable
as String?,originalDate: freezed == originalDate ? _self.originalDate : originalDate // ignore: cast_nullable_to_non_nullable
as DateTime?,modifications: null == modifications ? _self.modifications : modifications // ignore: cast_nullable_to_non_nullable
as List<String>,
  ));
}

}


/// Adds pattern-matching-related methods to [VerificationResultModel].
extension VerificationResultModelPatterns on VerificationResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _VerificationResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _VerificationResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _VerificationResultModel value)  $default,){
final _that = this;
switch (_that) {
case _VerificationResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _VerificationResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _VerificationResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String contentId,  String contentDNA,  String status,  double authenticityScore,  DateTime verifiedAt,  String? originalAuthor,  String? originalSource,  DateTime? originalDate,  List<String> modifications)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _VerificationResultModel() when $default != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String contentId,  String contentDNA,  String status,  double authenticityScore,  DateTime verifiedAt,  String? originalAuthor,  String? originalSource,  DateTime? originalDate,  List<String> modifications)  $default,) {final _that = this;
switch (_that) {
case _VerificationResultModel():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String contentId,  String contentDNA,  String status,  double authenticityScore,  DateTime verifiedAt,  String? originalAuthor,  String? originalSource,  DateTime? originalDate,  List<String> modifications)?  $default,) {final _that = this;
switch (_that) {
case _VerificationResultModel() when $default != null:
return $default(_that.contentId,_that.contentDNA,_that.status,_that.authenticityScore,_that.verifiedAt,_that.originalAuthor,_that.originalSource,_that.originalDate,_that.modifications);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _VerificationResultModel extends VerificationResultModel {
  const _VerificationResultModel({required this.contentId, required this.contentDNA, required this.status, required this.authenticityScore, required this.verifiedAt, this.originalAuthor, this.originalSource, this.originalDate,  List<String> modifications = const []}): _modifications = modifications,super._();
  factory _VerificationResultModel.fromJson(Map<String, dynamic> json) => _$VerificationResultModelFromJson(json);

@override final  String contentId;
@override final  String contentDNA;
@override final  String status;
@override final  double authenticityScore;
@override final  DateTime verifiedAt;
@override final  String? originalAuthor;
@override final  String? originalSource;
@override final  DateTime? originalDate;
 final  List<String> _modifications;
@override@JsonKey() List<String> get modifications {
  if (_modifications is EqualUnmodifiableListView) return _modifications;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_modifications);
}


/// Create a copy of VerificationResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$VerificationResultModelCopyWith<_VerificationResultModel> get copyWith => __$VerificationResultModelCopyWithImpl<_VerificationResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$VerificationResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _VerificationResultModel&&(identical(other.contentId, contentId) || other.contentId == contentId)&&(identical(other.contentDNA, contentDNA) || other.contentDNA == contentDNA)&&(identical(other.status, status) || other.status == status)&&(identical(other.authenticityScore, authenticityScore) || other.authenticityScore == authenticityScore)&&(identical(other.verifiedAt, verifiedAt) || other.verifiedAt == verifiedAt)&&(identical(other.originalAuthor, originalAuthor) || other.originalAuthor == originalAuthor)&&(identical(other.originalSource, originalSource) || other.originalSource == originalSource)&&(identical(other.originalDate, originalDate) || other.originalDate == originalDate)&&const DeepCollectionEquality().equals(other.modifications, _modifications));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,contentId,contentDNA,status,authenticityScore,verifiedAt,originalAuthor,originalSource,originalDate,const DeepCollectionEquality().hash(_modifications));
}

@override
String toString() {
    return 'VerificationResultModel(contentId: $contentId, contentDNA: $contentDNA, status: $status, authenticityScore: $authenticityScore, verifiedAt: $verifiedAt, originalAuthor: $originalAuthor, originalSource: $originalSource, originalDate: $originalDate, modifications: $modifications)';
}


}

/// @nodoc
abstract mixin class _$VerificationResultModelCopyWith<$Res> implements $VerificationResultModelCopyWith<$Res> {
  factory _$VerificationResultModelCopyWith(_VerificationResultModel value, $Res Function(_VerificationResultModel) _then) = __$VerificationResultModelCopyWithImpl;
@override @useResult
$Res call({
 String contentId, String contentDNA, String status, double authenticityScore, DateTime verifiedAt, String? originalAuthor, String? originalSource, DateTime? originalDate, List<String> modifications
});




}
/// @nodoc
class __$VerificationResultModelCopyWithImpl<$Res>
    implements _$VerificationResultModelCopyWith<$Res> {
  __$VerificationResultModelCopyWithImpl(this._self, this._then);

  final _VerificationResultModel _self;
  final $Res Function(_VerificationResultModel) _then;

/// Create a copy of VerificationResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? contentId = null,Object? contentDNA = null,Object? status = null,Object? authenticityScore = null,Object? verifiedAt = null,Object? originalAuthor = freezed,Object? originalSource = freezed,Object? originalDate = freezed,Object? modifications = null,}) {
  return _then(_VerificationResultModel(
contentId: null == contentId ? _self.contentId : contentId // ignore: cast_nullable_to_non_nullable
as String,contentDNA: null == contentDNA ? _self.contentDNA : contentDNA // ignore: cast_nullable_to_non_nullable
as String,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as String,authenticityScore: null == authenticityScore ? _self.authenticityScore : authenticityScore // ignore: cast_nullable_to_non_nullable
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
