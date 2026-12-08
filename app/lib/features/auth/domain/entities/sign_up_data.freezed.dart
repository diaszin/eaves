// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_data.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SignUpData {

 String get fullName; String get email; String get password; DateTime get birthDate; String get document; Race get race; IncomeBracket get incomeBracket; String get emergencyPhone; String get cep;
/// Create a copy of SignUpData
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SignUpDataCopyWith<SignUpData> get copyWith => _$SignUpDataCopyWithImpl<SignUpData>(this as SignUpData, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SignUpData;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SignUpData&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName)&&(identical(other.email, _this.email) || other.email == _this.email)&&(identical(other.password, _this.password) || other.password == _this.password)&&(identical(other.birthDate, _this.birthDate) || other.birthDate == _this.birthDate)&&(identical(other.document, _this.document) || other.document == _this.document)&&(identical(other.race, _this.race) || other.race == _this.race)&&(identical(other.incomeBracket, _this.incomeBracket) || other.incomeBracket == _this.incomeBracket)&&(identical(other.emergencyPhone, _this.emergencyPhone) || other.emergencyPhone == _this.emergencyPhone)&&(identical(other.cep, _this.cep) || other.cep == _this.cep));
}


@override
int get hashCode {
  final _this = this as SignUpData;
  return Object.hash(runtimeType,_this.fullName,_this.email,_this.password,_this.birthDate,_this.document,_this.race,_this.incomeBracket,_this.emergencyPhone,_this.cep);
}

@override
String toString() {
  final _this = this as SignUpData;
  return 'SignUpData(fullName: ${_this.fullName}, email: ${_this.email}, password: ${_this.password}, birthDate: ${_this.birthDate}, document: ${_this.document}, race: ${_this.race}, incomeBracket: ${_this.incomeBracket}, emergencyPhone: ${_this.emergencyPhone}, cep: ${_this.cep})';
}


}

/// @nodoc
abstract mixin class $SignUpDataCopyWith<$Res>  {
  factory $SignUpDataCopyWith(SignUpData value, $Res Function(SignUpData) _then) = _$SignUpDataCopyWithImpl;
@useResult
$Res call({
 String fullName, String email, String password, DateTime birthDate, String document, Race race, IncomeBracket incomeBracket, String emergencyPhone, String cep
});




}
/// @nodoc
class _$SignUpDataCopyWithImpl<$Res>
    implements $SignUpDataCopyWith<$Res> {
  _$SignUpDataCopyWithImpl(this._self, this._then);

  final SignUpData _self;
  final $Res Function(SignUpData) _then;

/// Create a copy of SignUpData
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fullName = null,Object? email = null,Object? password = null,Object? birthDate = null,Object? document = null,Object? race = null,Object? incomeBracket = null,Object? emergencyPhone = null,Object? cep = null,}) {
  return _then(SignUpData(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,document: null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String,race: null == race ? _self.race : race // ignore: cast_nullable_to_non_nullable
as Race,incomeBracket: null == incomeBracket ? _self.incomeBracket : incomeBracket // ignore: cast_nullable_to_non_nullable
as IncomeBracket,emergencyPhone: null == emergencyPhone ? _self.emergencyPhone : emergencyPhone // ignore: cast_nullable_to_non_nullable
as String,cep: null == cep ? _self.cep : cep // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [SignUpData].
extension SignUpDataPatterns on SignUpData {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SignUpData value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SignUpData() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SignUpData value)  $default,){
final _that = this;
switch (_that) {
case _SignUpData():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SignUpData value)?  $default,){
final _that = this;
switch (_that) {
case _SignUpData() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String fullName,  String email,  String password,  DateTime birthDate,  String document,  Race race,  IncomeBracket incomeBracket,  String emergencyPhone,  String cep)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SignUpData() when $default != null:
return $default(_that.fullName,_that.email,_that.password,_that.birthDate,_that.document,_that.race,_that.incomeBracket,_that.emergencyPhone,_that.cep);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String fullName,  String email,  String password,  DateTime birthDate,  String document,  Race race,  IncomeBracket incomeBracket,  String emergencyPhone,  String cep)  $default,) {final _that = this;
switch (_that) {
case _SignUpData():
return $default(_that.fullName,_that.email,_that.password,_that.birthDate,_that.document,_that.race,_that.incomeBracket,_that.emergencyPhone,_that.cep);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String fullName,  String email,  String password,  DateTime birthDate,  String document,  Race race,  IncomeBracket incomeBracket,  String emergencyPhone,  String cep)?  $default,) {final _that = this;
switch (_that) {
case _SignUpData() when $default != null:
return $default(_that.fullName,_that.email,_that.password,_that.birthDate,_that.document,_that.race,_that.incomeBracket,_that.emergencyPhone,_that.cep);case _:
  return null;

}
}

}

/// @nodoc


class _SignUpData implements SignUpData {
  const _SignUpData({required this.fullName, required this.email, required this.password, required this.birthDate, required this.document, required this.race, required this.incomeBracket, required this.emergencyPhone, required this.cep});
  

@override final  String fullName;
@override final  String email;
@override final  String password;
@override final  DateTime birthDate;
@override final  String document;
@override final  Race race;
@override final  IncomeBracket incomeBracket;
@override final  String emergencyPhone;
@override final  String cep;

/// Create a copy of SignUpData
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SignUpDataCopyWith<_SignUpData> get copyWith => __$SignUpDataCopyWithImpl<_SignUpData>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SignUpData&&(identical(other.fullName, fullName) || other.fullName == fullName)&&(identical(other.email, email) || other.email == email)&&(identical(other.password, password) || other.password == password)&&(identical(other.birthDate, birthDate) || other.birthDate == birthDate)&&(identical(other.document, document) || other.document == document)&&(identical(other.race, race) || other.race == race)&&(identical(other.incomeBracket, incomeBracket) || other.incomeBracket == incomeBracket)&&(identical(other.emergencyPhone, emergencyPhone) || other.emergencyPhone == emergencyPhone)&&(identical(other.cep, cep) || other.cep == cep));
}


@override
int get hashCode {
    return Object.hash(runtimeType,fullName,email,password,birthDate,document,race,incomeBracket,emergencyPhone,cep);
}

@override
String toString() {
    return 'SignUpData(fullName: $fullName, email: $email, password: $password, birthDate: $birthDate, document: $document, race: $race, incomeBracket: $incomeBracket, emergencyPhone: $emergencyPhone, cep: $cep)';
}


}

/// @nodoc
abstract mixin class _$SignUpDataCopyWith<$Res> implements $SignUpDataCopyWith<$Res> {
  factory _$SignUpDataCopyWith(_SignUpData value, $Res Function(_SignUpData) _then) = __$SignUpDataCopyWithImpl;
@override @useResult
$Res call({
 String fullName, String email, String password, DateTime birthDate, String document, Race race, IncomeBracket incomeBracket, String emergencyPhone, String cep
});




}
/// @nodoc
class __$SignUpDataCopyWithImpl<$Res>
    implements _$SignUpDataCopyWith<$Res> {
  __$SignUpDataCopyWithImpl(this._self, this._then);

  final _SignUpData _self;
  final $Res Function(_SignUpData) _then;

/// Create a copy of SignUpData
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fullName = null,Object? email = null,Object? password = null,Object? birthDate = null,Object? document = null,Object? race = null,Object? incomeBracket = null,Object? emergencyPhone = null,Object? cep = null,}) {
  return _then(_SignUpData(
fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,email: null == email ? _self.email : email // ignore: cast_nullable_to_non_nullable
as String,password: null == password ? _self.password : password // ignore: cast_nullable_to_non_nullable
as String,birthDate: null == birthDate ? _self.birthDate : birthDate // ignore: cast_nullable_to_non_nullable
as DateTime,document: null == document ? _self.document : document // ignore: cast_nullable_to_non_nullable
as String,race: null == race ? _self.race : race // ignore: cast_nullable_to_non_nullable
as Race,incomeBracket: null == incomeBracket ? _self.incomeBracket : incomeBracket // ignore: cast_nullable_to_non_nullable
as IncomeBracket,emergencyPhone: null == emergencyPhone ? _self.emergencyPhone : emergencyPhone // ignore: cast_nullable_to_non_nullable
as String,cep: null == cep ? _self.cep : cep // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
