// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'professional.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$Professional {

 int get id; String get fullName;
/// Create a copy of Professional
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfessionalCopyWith<Professional> get copyWith => _$ProfessionalCopyWithImpl<Professional>(this as Professional, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as Professional;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is Professional&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.fullName, _this.fullName) || other.fullName == _this.fullName));
}


@override
int get hashCode {
  final _this = this as Professional;
  return Object.hash(runtimeType,_this.id,_this.fullName);
}

@override
String toString() {
  final _this = this as Professional;
  return 'Professional(id: ${_this.id}, fullName: ${_this.fullName})';
}


}

/// @nodoc
abstract mixin class $ProfessionalCopyWith<$Res>  {
  factory $ProfessionalCopyWith(Professional value, $Res Function(Professional) _then) = _$ProfessionalCopyWithImpl;
@useResult
$Res call({
 int id, String fullName
});




}
/// @nodoc
class _$ProfessionalCopyWithImpl<$Res>
    implements $ProfessionalCopyWith<$Res> {
  _$ProfessionalCopyWithImpl(this._self, this._then);

  final Professional _self;
  final $Res Function(Professional) _then;

/// Create a copy of Professional
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? fullName = null,}) {
  return _then(Professional(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}

}


/// Adds pattern-matching-related methods to [Professional].
extension ProfessionalPatterns on Professional {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _Professional value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _Professional() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _Professional value)  $default,){
final _that = this;
switch (_that) {
case _Professional():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _Professional value)?  $default,){
final _that = this;
switch (_that) {
case _Professional() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String fullName)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _Professional() when $default != null:
return $default(_that.id,_that.fullName);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String fullName)  $default,) {final _that = this;
switch (_that) {
case _Professional():
return $default(_that.id,_that.fullName);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String fullName)?  $default,) {final _that = this;
switch (_that) {
case _Professional() when $default != null:
return $default(_that.id,_that.fullName);case _:
  return null;

}
}

}

/// @nodoc


class _Professional implements Professional {
  const _Professional({required this.id, required this.fullName});
  

@override final  int id;
@override final  String fullName;

/// Create a copy of Professional
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfessionalCopyWith<_Professional> get copyWith => __$ProfessionalCopyWithImpl<_Professional>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _Professional&&(identical(other.id, id) || other.id == id)&&(identical(other.fullName, fullName) || other.fullName == fullName));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,fullName);
}

@override
String toString() {
    return 'Professional(id: $id, fullName: $fullName)';
}


}

/// @nodoc
abstract mixin class _$ProfessionalCopyWith<$Res> implements $ProfessionalCopyWith<$Res> {
  factory _$ProfessionalCopyWith(_Professional value, $Res Function(_Professional) _then) = __$ProfessionalCopyWithImpl;
@override @useResult
$Res call({
 int id, String fullName
});




}
/// @nodoc
class __$ProfessionalCopyWithImpl<$Res>
    implements _$ProfessionalCopyWith<$Res> {
  __$ProfessionalCopyWithImpl(this._self, this._then);

  final _Professional _self;
  final $Res Function(_Professional) _then;

/// Create a copy of Professional
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? fullName = null,}) {
  return _then(_Professional(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,fullName: null == fullName ? _self.fullName : fullName // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on
