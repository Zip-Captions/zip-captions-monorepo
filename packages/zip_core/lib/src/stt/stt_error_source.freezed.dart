// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'stt_error_source.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SttEngineError {

/// What went wrong.
 SttEngineErrorKind get kind;
/// Create a copy of SttEngineError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SttEngineErrorCopyWith<SttEngineError> get copyWith => _$SttEngineErrorCopyWithImpl<SttEngineError>(this as SttEngineError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SttEngineError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SttEngineError&&(identical(other.kind, _this.kind) || other.kind == _this.kind));
}


@override
int get hashCode {
  final _this = this as SttEngineError;
  return Object.hash(runtimeType,_this.kind);
}

@override
String toString() {
  final _this = this as SttEngineError;
  return 'SttEngineError(kind: ${_this.kind})';
}


}

/// @nodoc
abstract mixin class $SttEngineErrorCopyWith<$Res>  {
  factory $SttEngineErrorCopyWith(SttEngineError value, $Res Function(SttEngineError) _then) = _$SttEngineErrorCopyWithImpl;
@useResult
$Res call({
 SttEngineErrorKind kind
});




}
/// @nodoc
class _$SttEngineErrorCopyWithImpl<$Res>
    implements $SttEngineErrorCopyWith<$Res> {
  _$SttEngineErrorCopyWithImpl(this._self, this._then);

  final SttEngineError _self;
  final $Res Function(SttEngineError) _then;

/// Create a copy of SttEngineError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? kind = null,}) {
  return _then(SttEngineError(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SttEngineErrorKind,
  ));
}

}


/// Adds pattern-matching-related methods to [SttEngineError].
extension SttEngineErrorPatterns on SttEngineError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SttEngineError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SttEngineError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SttEngineError value)  $default,){
final _that = this;
switch (_that) {
case _SttEngineError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SttEngineError value)?  $default,){
final _that = this;
switch (_that) {
case _SttEngineError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( SttEngineErrorKind kind)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SttEngineError() when $default != null:
return $default(_that.kind);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( SttEngineErrorKind kind)  $default,) {final _that = this;
switch (_that) {
case _SttEngineError():
return $default(_that.kind);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( SttEngineErrorKind kind)?  $default,) {final _that = this;
switch (_that) {
case _SttEngineError() when $default != null:
return $default(_that.kind);case _:
  return null;

}
}

}

/// @nodoc


class _SttEngineError implements SttEngineError {
  const _SttEngineError(this.kind);
  

/// What went wrong.
@override final  SttEngineErrorKind kind;

/// Create a copy of SttEngineError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SttEngineErrorCopyWith<_SttEngineError> get copyWith => __$SttEngineErrorCopyWithImpl<_SttEngineError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SttEngineError&&(identical(other.kind, kind) || other.kind == kind));
}


@override
int get hashCode {
    return Object.hash(runtimeType,kind);
}

@override
String toString() {
    return 'SttEngineError(kind: $kind)';
}


}

/// @nodoc
abstract mixin class _$SttEngineErrorCopyWith<$Res> implements $SttEngineErrorCopyWith<$Res> {
  factory _$SttEngineErrorCopyWith(_SttEngineError value, $Res Function(_SttEngineError) _then) = __$SttEngineErrorCopyWithImpl;
@override @useResult
$Res call({
 SttEngineErrorKind kind
});




}
/// @nodoc
class __$SttEngineErrorCopyWithImpl<$Res>
    implements _$SttEngineErrorCopyWith<$Res> {
  __$SttEngineErrorCopyWithImpl(this._self, this._then);

  final _SttEngineError _self;
  final $Res Function(_SttEngineError) _then;

/// Create a copy of SttEngineError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? kind = null,}) {
  return _then(_SttEngineError(
null == kind ? _self.kind : kind // ignore: cast_nullable_to_non_nullable
as SttEngineErrorKind,
  ));
}


}

// dart format on
