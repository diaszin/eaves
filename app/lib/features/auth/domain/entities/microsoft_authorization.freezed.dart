// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'microsoft_authorization.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$MicrosoftAuthorization {

 String get code; String get codeVerifier; String get redirectUri;
/// Create a copy of MicrosoftAuthorization
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$MicrosoftAuthorizationCopyWith<MicrosoftAuthorization> get copyWith => _$MicrosoftAuthorizationCopyWithImpl<MicrosoftAuthorization>(this as MicrosoftAuthorization, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as MicrosoftAuthorization;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is MicrosoftAuthorization&&(identical(other.code, _this.code) || other.code == _this.code)&&(identical(other.codeVerifier, _this.codeVerifier) || other.codeVerifier == _this.codeVerifier)&&(identical(other.redirectUri, _this.redirectUri) || other.redirectUri == _this.redirectUri));
}


@override
int get hashCode {
  final _this = this as MicrosoftAuthorization;
  return Object.hash(runtimeType,_this.code,_this.codeVerifier,_this.redirectUri);
}

@override
String toString() {
  final _this = this as MicrosoftAuthorization;
  return 'MicrosoftAuthorization(code: ${_this.code}, codeVerifier: ${_this.codeVerifier}, redirectUri: ${_this.redirectUri})';
}


}

/// @nodoc
abstract mixin class $MicrosoftAuthorizationCopyWith<$Res>  {
  factory $MicrosoftAuthorizationCopyWith(MicrosoftAuthorization value, $Res Function(MicrosoftAuthorization) _then) = _$MicrosoftAuthorizationCopyWithImpl;
@useResult
$Res call({
 String code, String codeVerifier, String redirectUri
});




}
/// @nodoc
class _$MicrosoftAuthorizationCopyWithImpl<$Res>
    implements $MicrosoftAuthorizationCopyWith<$Res> {
  _$MicrosoftAuthorizationCopyWithImpl(this._self, this._then);

  final MicrosoftAuthorization _self;
  final $Res Function(MicrosoftAuthorization) _then;

/// Create a copy of MicrosoftAuthorization
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? code = null,Object? codeVerifier = null,Object? redirectUri = null,}) {
  return _then(MicrosoftAuthorization(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,codeVerifier: null == codeVerifier ? _self.codeVerifier : codeVerifier // ignore: cast_nullable_to_non_nullable
as String,redirectUri: null == redirectUri ? _self.redirectUri : redirectUri // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [MicrosoftAuthorization].
extension MicrosoftAuthorizationPatterns on MicrosoftAuthorization {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _MicrosoftAuthorization value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _MicrosoftAuthorization() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _MicrosoftAuthorization value)  $default,){
final _that = this;
switch (_that) {
case _MicrosoftAuthorization():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _MicrosoftAuthorization value)?  $default,){
final _that = this;
switch (_that) {
case _MicrosoftAuthorization() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String code,  String codeVerifier,  String redirectUri)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _MicrosoftAuthorization() when $default != null:
return $default(_that.code,_that.codeVerifier,_that.redirectUri);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String code,  String codeVerifier,  String redirectUri)  $default,) {final _that = this;
switch (_that) {
case _MicrosoftAuthorization():
return $default(_that.code,_that.codeVerifier,_that.redirectUri);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String code,  String codeVerifier,  String redirectUri)?  $default,) {final _that = this;
switch (_that) {
case _MicrosoftAuthorization() when $default != null:
return $default(_that.code,_that.codeVerifier,_that.redirectUri);case _:
  return null;

}
}

}

/// @nodoc


class _MicrosoftAuthorization implements MicrosoftAuthorization {
  const _MicrosoftAuthorization({required this.code, required this.codeVerifier, required this.redirectUri});
  

@override final  String code;
@override final  String codeVerifier;
@override final  String redirectUri;

/// Create a copy of MicrosoftAuthorization
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$MicrosoftAuthorizationCopyWith<_MicrosoftAuthorization> get copyWith => __$MicrosoftAuthorizationCopyWithImpl<_MicrosoftAuthorization>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _MicrosoftAuthorization&&(identical(other.code, code) || other.code == code)&&(identical(other.codeVerifier, codeVerifier) || other.codeVerifier == codeVerifier)&&(identical(other.redirectUri, redirectUri) || other.redirectUri == redirectUri));
}


@override
int get hashCode {
    return Object.hash(runtimeType,code,codeVerifier,redirectUri);
}

@override
String toString() {
    return 'MicrosoftAuthorization(code: $code, codeVerifier: $codeVerifier, redirectUri: $redirectUri)';
}


}

/// @nodoc
abstract mixin class _$MicrosoftAuthorizationCopyWith<$Res> implements $MicrosoftAuthorizationCopyWith<$Res> {
  factory _$MicrosoftAuthorizationCopyWith(_MicrosoftAuthorization value, $Res Function(_MicrosoftAuthorization) _then) = __$MicrosoftAuthorizationCopyWithImpl;
@override @useResult
$Res call({
 String code, String codeVerifier, String redirectUri
});




}
/// @nodoc
class __$MicrosoftAuthorizationCopyWithImpl<$Res>
    implements _$MicrosoftAuthorizationCopyWith<$Res> {
  __$MicrosoftAuthorizationCopyWithImpl(this._self, this._then);

  final _MicrosoftAuthorization _self;
  final $Res Function(_MicrosoftAuthorization) _then;

/// Create a copy of MicrosoftAuthorization
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? code = null,Object? codeVerifier = null,Object? redirectUri = null,}) {
  return _then(_MicrosoftAuthorization(
code: null == code ? _self.code : code // ignore: cast_nullable_to_non_nullable
as String,codeVerifier: null == codeVerifier ? _self.codeVerifier : codeVerifier // ignore: cast_nullable_to_non_nullable
as String,redirectUri: null == redirectUri ? _self.redirectUri : redirectUri // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
