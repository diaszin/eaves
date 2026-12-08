// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phq_response.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhqResponse {

 int get questionId; int get answerId;
/// Create a copy of PhqResponse
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhqResponseCopyWith<PhqResponse> get copyWith => _$PhqResponseCopyWithImpl<PhqResponse>(this as PhqResponse, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhqResponse;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhqResponse&&(identical(other.questionId, _this.questionId) || other.questionId == _this.questionId)&&(identical(other.answerId, _this.answerId) || other.answerId == _this.answerId));
}


@override
int get hashCode {
  final _this = this as PhqResponse;
  return Object.hash(runtimeType,_this.questionId,_this.answerId);
}

@override
String toString() {
  final _this = this as PhqResponse;
  return 'PhqResponse(questionId: ${_this.questionId}, answerId: ${_this.answerId})';
}


}

/// @nodoc
abstract mixin class $PhqResponseCopyWith<$Res>  {
  factory $PhqResponseCopyWith(PhqResponse value, $Res Function(PhqResponse) _then) = _$PhqResponseCopyWithImpl;
@useResult
$Res call({
 int questionId, int answerId
});




}
/// @nodoc
class _$PhqResponseCopyWithImpl<$Res>
    implements $PhqResponseCopyWith<$Res> {
  _$PhqResponseCopyWithImpl(this._self, this._then);

  final PhqResponse _self;
  final $Res Function(PhqResponse) _then;

/// Create a copy of PhqResponse
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? questionId = null,Object? answerId = null,}) {
  return _then(PhqResponse(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as int,answerId: null == answerId ? _self.answerId : answerId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PhqResponse].
extension PhqResponsePatterns on PhqResponse {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhqResponse value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhqResponse() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhqResponse value)  $default,){
final _that = this;
switch (_that) {
case _PhqResponse():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhqResponse value)?  $default,){
final _that = this;
switch (_that) {
case _PhqResponse() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int questionId,  int answerId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhqResponse() when $default != null:
return $default(_that.questionId,_that.answerId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int questionId,  int answerId)  $default,) {final _that = this;
switch (_that) {
case _PhqResponse():
return $default(_that.questionId,_that.answerId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int questionId,  int answerId)?  $default,) {final _that = this;
switch (_that) {
case _PhqResponse() when $default != null:
return $default(_that.questionId,_that.answerId);case _:
  return null;

}
}

}

/// @nodoc


class _PhqResponse implements PhqResponse {
  const _PhqResponse({required this.questionId, required this.answerId});
  

@override final  int questionId;
@override final  int answerId;

/// Create a copy of PhqResponse
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhqResponseCopyWith<_PhqResponse> get copyWith => __$PhqResponseCopyWithImpl<_PhqResponse>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhqResponse&&(identical(other.questionId, questionId) || other.questionId == questionId)&&(identical(other.answerId, answerId) || other.answerId == answerId));
}


@override
int get hashCode {
    return Object.hash(runtimeType,questionId,answerId);
}

@override
String toString() {
    return 'PhqResponse(questionId: $questionId, answerId: $answerId)';
}


}

/// @nodoc
abstract mixin class _$PhqResponseCopyWith<$Res> implements $PhqResponseCopyWith<$Res> {
  factory _$PhqResponseCopyWith(_PhqResponse value, $Res Function(_PhqResponse) _then) = __$PhqResponseCopyWithImpl;
@override @useResult
$Res call({
 int questionId, int answerId
});




}
/// @nodoc
class __$PhqResponseCopyWithImpl<$Res>
    implements _$PhqResponseCopyWith<$Res> {
  __$PhqResponseCopyWithImpl(this._self, this._then);

  final _PhqResponse _self;
  final $Res Function(_PhqResponse) _then;

/// Create a copy of PhqResponse
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? questionId = null,Object? answerId = null,}) {
  return _then(_PhqResponse(
questionId: null == questionId ? _self.questionId : questionId // ignore: cast_nullable_to_non_nullable
as int,answerId: null == answerId ? _self.answerId : answerId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
