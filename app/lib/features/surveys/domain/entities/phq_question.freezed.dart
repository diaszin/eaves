// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'phq_question.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PhqQuestion {

 int get id; String get title; List<PhqAnswer> get answers;
/// Create a copy of PhqQuestion
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhqQuestionCopyWith<PhqQuestion> get copyWith => _$PhqQuestionCopyWithImpl<PhqQuestion>(this as PhqQuestion, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhqQuestion;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhqQuestion&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.title, _this.title) || other.title == _this.title)&&const DeepCollectionEquality().equals(other.answers, _this.answers));
}


@override
int get hashCode {
  final _this = this as PhqQuestion;
  return Object.hash(runtimeType,_this.id,_this.title,const DeepCollectionEquality().hash(_this.answers));
}

@override
String toString() {
  final _this = this as PhqQuestion;
  return 'PhqQuestion(id: ${_this.id}, title: ${_this.title}, answers: ${_this.answers})';
}


}

/// @nodoc
abstract mixin class $PhqQuestionCopyWith<$Res>  {
  factory $PhqQuestionCopyWith(PhqQuestion value, $Res Function(PhqQuestion) _then) = _$PhqQuestionCopyWithImpl;
@useResult
$Res call({
 int id, String title, List<PhqAnswer> answers
});




}
/// @nodoc
class _$PhqQuestionCopyWithImpl<$Res>
    implements $PhqQuestionCopyWith<$Res> {
  _$PhqQuestionCopyWithImpl(this._self, this._then);

  final PhqQuestion _self;
  final $Res Function(PhqQuestion) _then;

/// Create a copy of PhqQuestion
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? title = null,Object? answers = null,}) {
  return _then(PhqQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<PhqAnswer>,
  ));
}

}


/// Adds pattern-matching-related methods to [PhqQuestion].
extension PhqQuestionPatterns on PhqQuestion {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhqQuestion value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhqQuestion() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhqQuestion value)  $default,){
final _that = this;
switch (_that) {
case _PhqQuestion():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhqQuestion value)?  $default,){
final _that = this;
switch (_that) {
case _PhqQuestion() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String title,  List<PhqAnswer> answers)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhqQuestion() when $default != null:
return $default(_that.id,_that.title,_that.answers);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String title,  List<PhqAnswer> answers)  $default,) {final _that = this;
switch (_that) {
case _PhqQuestion():
return $default(_that.id,_that.title,_that.answers);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String title,  List<PhqAnswer> answers)?  $default,) {final _that = this;
switch (_that) {
case _PhqQuestion() when $default != null:
return $default(_that.id,_that.title,_that.answers);case _:
  return null;

}
}

}

/// @nodoc


class _PhqQuestion implements PhqQuestion {
  const _PhqQuestion({required this.id, required this.title, required  List<PhqAnswer> answers}): _answers = answers;
  

@override final  int id;
@override final  String title;
 final  List<PhqAnswer> _answers;
@override List<PhqAnswer> get answers {
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_answers);
}


/// Create a copy of PhqQuestion
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhqQuestionCopyWith<_PhqQuestion> get copyWith => __$PhqQuestionCopyWithImpl<_PhqQuestion>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhqQuestion&&(identical(other.id, id) || other.id == id)&&(identical(other.title, title) || other.title == title)&&const DeepCollectionEquality().equals(other.answers, _answers));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,title,const DeepCollectionEquality().hash(_answers));
}

@override
String toString() {
    return 'PhqQuestion(id: $id, title: $title, answers: $answers)';
}


}

/// @nodoc
abstract mixin class _$PhqQuestionCopyWith<$Res> implements $PhqQuestionCopyWith<$Res> {
  factory _$PhqQuestionCopyWith(_PhqQuestion value, $Res Function(_PhqQuestion) _then) = __$PhqQuestionCopyWithImpl;
@override @useResult
$Res call({
 int id, String title, List<PhqAnswer> answers
});




}
/// @nodoc
class __$PhqQuestionCopyWithImpl<$Res>
    implements _$PhqQuestionCopyWith<$Res> {
  __$PhqQuestionCopyWithImpl(this._self, this._then);

  final _PhqQuestion _self;
  final $Res Function(_PhqQuestion) _then;

/// Create a copy of PhqQuestion
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? title = null,Object? answers = null,}) {
  return _then(_PhqQuestion(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,title: null == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String,answers: null == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<PhqAnswer>,
  ));
}


}

/// @nodoc
mixin _$PhqAnswer {

 int get id; String get content; int get score;
/// Create a copy of PhqAnswer
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PhqAnswerCopyWith<PhqAnswer> get copyWith => _$PhqAnswerCopyWithImpl<PhqAnswer>(this as PhqAnswer, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PhqAnswer;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PhqAnswer&&(identical(other.id, _this.id) || other.id == _this.id)&&(identical(other.content, _this.content) || other.content == _this.content)&&(identical(other.score, _this.score) || other.score == _this.score));
}


@override
int get hashCode {
  final _this = this as PhqAnswer;
  return Object.hash(runtimeType,_this.id,_this.content,_this.score);
}

@override
String toString() {
  final _this = this as PhqAnswer;
  return 'PhqAnswer(id: ${_this.id}, content: ${_this.content}, score: ${_this.score})';
}


}

/// @nodoc
abstract mixin class $PhqAnswerCopyWith<$Res>  {
  factory $PhqAnswerCopyWith(PhqAnswer value, $Res Function(PhqAnswer) _then) = _$PhqAnswerCopyWithImpl;
@useResult
$Res call({
 int id, String content, int score
});




}
/// @nodoc
class _$PhqAnswerCopyWithImpl<$Res>
    implements $PhqAnswerCopyWith<$Res> {
  _$PhqAnswerCopyWithImpl(this._self, this._then);

  final PhqAnswer _self;
  final $Res Function(PhqAnswer) _then;

/// Create a copy of PhqAnswer
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? content = null,Object? score = null,}) {
  return _then(PhqAnswer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,
  ));
}

}


/// Adds pattern-matching-related methods to [PhqAnswer].
extension PhqAnswerPatterns on PhqAnswer {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PhqAnswer value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PhqAnswer() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PhqAnswer value)  $default,){
final _that = this;
switch (_that) {
case _PhqAnswer():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PhqAnswer value)?  $default,){
final _that = this;
switch (_that) {
case _PhqAnswer() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int id,  String content,  int score)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PhqAnswer() when $default != null:
return $default(_that.id,_that.content,_that.score);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int id,  String content,  int score)  $default,) {final _that = this;
switch (_that) {
case _PhqAnswer():
return $default(_that.id,_that.content,_that.score);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int id,  String content,  int score)?  $default,) {final _that = this;
switch (_that) {
case _PhqAnswer() when $default != null:
return $default(_that.id,_that.content,_that.score);case _:
  return null;

}
}

}

/// @nodoc


class _PhqAnswer implements PhqAnswer {
  const _PhqAnswer({required this.id, required this.content, required this.score});
  

@override final  int id;
@override final  String content;
@override final  int score;

/// Create a copy of PhqAnswer
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PhqAnswerCopyWith<_PhqAnswer> get copyWith => __$PhqAnswerCopyWithImpl<_PhqAnswer>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PhqAnswer&&(identical(other.id, id) || other.id == id)&&(identical(other.content, content) || other.content == content)&&(identical(other.score, score) || other.score == score));
}


@override
int get hashCode {
    return Object.hash(runtimeType,id,content,score);
}

@override
String toString() {
    return 'PhqAnswer(id: $id, content: $content, score: $score)';
}


}

/// @nodoc
abstract mixin class _$PhqAnswerCopyWith<$Res> implements $PhqAnswerCopyWith<$Res> {
  factory _$PhqAnswerCopyWith(_PhqAnswer value, $Res Function(_PhqAnswer) _then) = __$PhqAnswerCopyWithImpl;
@override @useResult
$Res call({
 int id, String content, int score
});




}
/// @nodoc
class __$PhqAnswerCopyWithImpl<$Res>
    implements _$PhqAnswerCopyWith<$Res> {
  __$PhqAnswerCopyWithImpl(this._self, this._then);

  final _PhqAnswer _self;
  final $Res Function(_PhqAnswer) _then;

/// Create a copy of PhqAnswer
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? content = null,Object? score = null,}) {
  return _then(_PhqAnswer(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as int,content: null == content ? _self.content : content // ignore: cast_nullable_to_non_nullable
as String,score: null == score ? _self.score : score // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

// dart format on
