// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'transcript_session.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$TranscriptSession {

/// Primary key (UUID).
 String get sessionId;/// Session start time (UTC).
 DateTime get date;/// Session duration in milliseconds.
 int get durationMs;/// Number of committed final segments.
 int get segmentCount;/// Auto-derived display title; null until the first final segment arrives.
 String? get title;
/// Create a copy of TranscriptSession
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$TranscriptSessionCopyWith<TranscriptSession> get copyWith => _$TranscriptSessionCopyWithImpl<TranscriptSession>(this as TranscriptSession, _$identity);

  /// Serializes this TranscriptSession to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as TranscriptSession;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is TranscriptSession&&(identical(other.sessionId, _this.sessionId) || other.sessionId == _this.sessionId)&&(identical(other.date, _this.date) || other.date == _this.date)&&(identical(other.durationMs, _this.durationMs) || other.durationMs == _this.durationMs)&&(identical(other.segmentCount, _this.segmentCount) || other.segmentCount == _this.segmentCount)&&(identical(other.title, _this.title) || other.title == _this.title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as TranscriptSession;
  return Object.hash(runtimeType,_this.sessionId,_this.date,_this.durationMs,_this.segmentCount,_this.title);
}

@override
String toString() {
  final _this = this as TranscriptSession;
  return 'TranscriptSession(sessionId: ${_this.sessionId}, date: ${_this.date}, durationMs: ${_this.durationMs}, segmentCount: ${_this.segmentCount}, title: ${_this.title})';
}


}

/// @nodoc
abstract mixin class $TranscriptSessionCopyWith<$Res>  {
  factory $TranscriptSessionCopyWith(TranscriptSession value, $Res Function(TranscriptSession) _then) = _$TranscriptSessionCopyWithImpl;
@useResult
$Res call({
 String sessionId, DateTime date, int durationMs, int segmentCount, String? title
});




}
/// @nodoc
class _$TranscriptSessionCopyWithImpl<$Res>
    implements $TranscriptSessionCopyWith<$Res> {
  _$TranscriptSessionCopyWithImpl(this._self, this._then);

  final TranscriptSession _self;
  final $Res Function(TranscriptSession) _then;

/// Create a copy of TranscriptSession
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? sessionId = null,Object? date = null,Object? durationMs = null,Object? segmentCount = null,Object? title = freezed,}) {
  return _then(TranscriptSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,segmentCount: null == segmentCount ? _self.segmentCount : segmentCount // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [TranscriptSession].
extension TranscriptSessionPatterns on TranscriptSession {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _TranscriptSession value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _TranscriptSession() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _TranscriptSession value)  $default,){
final _that = this;
switch (_that) {
case _TranscriptSession():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _TranscriptSession value)?  $default,){
final _that = this;
switch (_that) {
case _TranscriptSession() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String sessionId,  DateTime date,  int durationMs,  int segmentCount,  String? title)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _TranscriptSession() when $default != null:
return $default(_that.sessionId,_that.date,_that.durationMs,_that.segmentCount,_that.title);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String sessionId,  DateTime date,  int durationMs,  int segmentCount,  String? title)  $default,) {final _that = this;
switch (_that) {
case _TranscriptSession():
return $default(_that.sessionId,_that.date,_that.durationMs,_that.segmentCount,_that.title);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String sessionId,  DateTime date,  int durationMs,  int segmentCount,  String? title)?  $default,) {final _that = this;
switch (_that) {
case _TranscriptSession() when $default != null:
return $default(_that.sessionId,_that.date,_that.durationMs,_that.segmentCount,_that.title);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _TranscriptSession implements TranscriptSession {
  const _TranscriptSession({required this.sessionId, required this.date, required this.durationMs, required this.segmentCount, this.title});
  factory _TranscriptSession.fromJson(Map<String, dynamic> json) => _$TranscriptSessionFromJson(json);

/// Primary key (UUID).
@override final  String sessionId;
/// Session start time (UTC).
@override final  DateTime date;
/// Session duration in milliseconds.
@override final  int durationMs;
/// Number of committed final segments.
@override final  int segmentCount;
/// Auto-derived display title; null until the first final segment arrives.
@override final  String? title;

/// Create a copy of TranscriptSession
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$TranscriptSessionCopyWith<_TranscriptSession> get copyWith => __$TranscriptSessionCopyWithImpl<_TranscriptSession>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$TranscriptSessionToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _TranscriptSession&&(identical(other.sessionId, sessionId) || other.sessionId == sessionId)&&(identical(other.date, date) || other.date == date)&&(identical(other.durationMs, durationMs) || other.durationMs == durationMs)&&(identical(other.segmentCount, segmentCount) || other.segmentCount == segmentCount)&&(identical(other.title, title) || other.title == title));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,sessionId,date,durationMs,segmentCount,title);
}

@override
String toString() {
    return 'TranscriptSession(sessionId: $sessionId, date: $date, durationMs: $durationMs, segmentCount: $segmentCount, title: $title)';
}


}

/// @nodoc
abstract mixin class _$TranscriptSessionCopyWith<$Res> implements $TranscriptSessionCopyWith<$Res> {
  factory _$TranscriptSessionCopyWith(_TranscriptSession value, $Res Function(_TranscriptSession) _then) = __$TranscriptSessionCopyWithImpl;
@override @useResult
$Res call({
 String sessionId, DateTime date, int durationMs, int segmentCount, String? title
});




}
/// @nodoc
class __$TranscriptSessionCopyWithImpl<$Res>
    implements _$TranscriptSessionCopyWith<$Res> {
  __$TranscriptSessionCopyWithImpl(this._self, this._then);

  final _TranscriptSession _self;
  final $Res Function(_TranscriptSession) _then;

/// Create a copy of TranscriptSession
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? sessionId = null,Object? date = null,Object? durationMs = null,Object? segmentCount = null,Object? title = freezed,}) {
  return _then(_TranscriptSession(
sessionId: null == sessionId ? _self.sessionId : sessionId // ignore: cast_nullable_to_non_nullable
as String,date: null == date ? _self.date : date // ignore: cast_nullable_to_non_nullable
as DateTime,durationMs: null == durationMs ? _self.durationMs : durationMs // ignore: cast_nullable_to_non_nullable
as int,segmentCount: null == segmentCount ? _self.segmentCount : segmentCount // ignore: cast_nullable_to_non_nullable
as int,title: freezed == title ? _self.title : title // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
