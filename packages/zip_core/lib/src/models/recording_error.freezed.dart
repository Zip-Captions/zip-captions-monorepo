// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'recording_error.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$RecordingError {

/// Human-readable error description (never contains transcript text).
 String get message;/// Whether this error halts recording or is transient.
 RecordingErrorSeverity get severity;/// When the error occurred.
 DateTime get timestamp;
/// Create a copy of RecordingError
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$RecordingErrorCopyWith<RecordingError> get copyWith => _$RecordingErrorCopyWithImpl<RecordingError>(this as RecordingError, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as RecordingError;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RecordingError&&(identical(other.message, _this.message) || other.message == _this.message)&&(identical(other.severity, _this.severity) || other.severity == _this.severity)&&(identical(other.timestamp, _this.timestamp) || other.timestamp == _this.timestamp));
}


@override
int get hashCode {
  final _this = this as RecordingError;
  return Object.hash(runtimeType,_this.message,_this.severity,_this.timestamp);
}

@override
String toString() {
  final _this = this as RecordingError;
  return 'RecordingError(message: ${_this.message}, severity: ${_this.severity}, timestamp: ${_this.timestamp})';
}


}

/// @nodoc
abstract mixin class $RecordingErrorCopyWith<$Res>  {
  factory $RecordingErrorCopyWith(RecordingError value, $Res Function(RecordingError) _then) = _$RecordingErrorCopyWithImpl;
@useResult
$Res call({
 String message, RecordingErrorSeverity severity, DateTime timestamp
});




}
/// @nodoc
class _$RecordingErrorCopyWithImpl<$Res>
    implements $RecordingErrorCopyWith<$Res> {
  _$RecordingErrorCopyWithImpl(this._self, this._then);

  final RecordingError _self;
  final $Res Function(RecordingError) _then;

/// Create a copy of RecordingError
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? message = null,Object? severity = null,Object? timestamp = null,}) {
  return _then(RecordingError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as RecordingErrorSeverity,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}

}


/// Adds pattern-matching-related methods to [RecordingError].
extension RecordingErrorPatterns on RecordingError {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _RecordingError value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RecordingError() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _RecordingError value)  $default,){
final _that = this;
switch (_that) {
case _RecordingError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _RecordingError value)?  $default,){
final _that = this;
switch (_that) {
case _RecordingError() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String message,  RecordingErrorSeverity severity,  DateTime timestamp)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _RecordingError() when $default != null:
return $default(_that.message,_that.severity,_that.timestamp);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String message,  RecordingErrorSeverity severity,  DateTime timestamp)  $default,) {final _that = this;
switch (_that) {
case _RecordingError():
return $default(_that.message,_that.severity,_that.timestamp);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String message,  RecordingErrorSeverity severity,  DateTime timestamp)?  $default,) {final _that = this;
switch (_that) {
case _RecordingError() when $default != null:
return $default(_that.message,_that.severity,_that.timestamp);case _:
  return null;

}
}

}

/// @nodoc


class _RecordingError implements RecordingError {
  const _RecordingError({required this.message, required this.severity, required this.timestamp});
  

/// Human-readable error description (never contains transcript text).
@override final  String message;
/// Whether this error halts recording or is transient.
@override final  RecordingErrorSeverity severity;
/// When the error occurred.
@override final  DateTime timestamp;

/// Create a copy of RecordingError
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RecordingErrorCopyWith<_RecordingError> get copyWith => __$RecordingErrorCopyWithImpl<_RecordingError>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _RecordingError&&(identical(other.message, message) || other.message == message)&&(identical(other.severity, severity) || other.severity == severity)&&(identical(other.timestamp, timestamp) || other.timestamp == timestamp));
}


@override
int get hashCode {
    return Object.hash(runtimeType,message,severity,timestamp);
}

@override
String toString() {
    return 'RecordingError(message: $message, severity: $severity, timestamp: $timestamp)';
}


}

/// @nodoc
abstract mixin class _$RecordingErrorCopyWith<$Res> implements $RecordingErrorCopyWith<$Res> {
  factory _$RecordingErrorCopyWith(_RecordingError value, $Res Function(_RecordingError) _then) = __$RecordingErrorCopyWithImpl;
@override @useResult
$Res call({
 String message, RecordingErrorSeverity severity, DateTime timestamp
});




}
/// @nodoc
class __$RecordingErrorCopyWithImpl<$Res>
    implements _$RecordingErrorCopyWith<$Res> {
  __$RecordingErrorCopyWithImpl(this._self, this._then);

  final _RecordingError _self;
  final $Res Function(_RecordingError) _then;

/// Create a copy of RecordingError
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? message = null,Object? severity = null,Object? timestamp = null,}) {
  return _then(_RecordingError(
message: null == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String,severity: null == severity ? _self.severity : severity // ignore: cast_nullable_to_non_nullable
as RecordingErrorSeverity,timestamp: null == timestamp ? _self.timestamp : timestamp // ignore: cast_nullable_to_non_nullable
as DateTime,
  ));
}


}

// dart format on
