// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'pause_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$PauseEvent {

/// When the user paused recording.
 DateTime get pausedAt;/// When the user resumed recording; null if session was stopped while
/// paused.
 DateTime? get resumedAt;
/// Create a copy of PauseEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PauseEventCopyWith<PauseEvent> get copyWith => _$PauseEventCopyWithImpl<PauseEvent>(this as PauseEvent, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as PauseEvent;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PauseEvent&&(identical(other.pausedAt, _this.pausedAt) || other.pausedAt == _this.pausedAt)&&(identical(other.resumedAt, _this.resumedAt) || other.resumedAt == _this.resumedAt));
}


@override
int get hashCode {
  final _this = this as PauseEvent;
  return Object.hash(runtimeType,_this.pausedAt,_this.resumedAt);
}

@override
String toString() {
  final _this = this as PauseEvent;
  return 'PauseEvent(pausedAt: ${_this.pausedAt}, resumedAt: ${_this.resumedAt})';
}


}

/// @nodoc
abstract mixin class $PauseEventCopyWith<$Res>  {
  factory $PauseEventCopyWith(PauseEvent value, $Res Function(PauseEvent) _then) = _$PauseEventCopyWithImpl;
@useResult
$Res call({
 DateTime pausedAt, DateTime? resumedAt
});




}
/// @nodoc
class _$PauseEventCopyWithImpl<$Res>
    implements $PauseEventCopyWith<$Res> {
  _$PauseEventCopyWithImpl(this._self, this._then);

  final PauseEvent _self;
  final $Res Function(PauseEvent) _then;

/// Create a copy of PauseEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? pausedAt = null,Object? resumedAt = freezed,}) {
  return _then(PauseEvent(
pausedAt: null == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as DateTime,resumedAt: freezed == resumedAt ? _self.resumedAt : resumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [PauseEvent].
extension PauseEventPatterns on PauseEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PauseEvent value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PauseEvent() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PauseEvent value)  $default,){
final _that = this;
switch (_that) {
case _PauseEvent():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PauseEvent value)?  $default,){
final _that = this;
switch (_that) {
case _PauseEvent() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DateTime pausedAt,  DateTime? resumedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PauseEvent() when $default != null:
return $default(_that.pausedAt,_that.resumedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DateTime pausedAt,  DateTime? resumedAt)  $default,) {final _that = this;
switch (_that) {
case _PauseEvent():
return $default(_that.pausedAt,_that.resumedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DateTime pausedAt,  DateTime? resumedAt)?  $default,) {final _that = this;
switch (_that) {
case _PauseEvent() when $default != null:
return $default(_that.pausedAt,_that.resumedAt);case _:
  return null;

}
}

}

/// @nodoc


class _PauseEvent implements PauseEvent {
  const _PauseEvent({required this.pausedAt, this.resumedAt});
  

/// When the user paused recording.
@override final  DateTime pausedAt;
/// When the user resumed recording; null if session was stopped while
/// paused.
@override final  DateTime? resumedAt;

/// Create a copy of PauseEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PauseEventCopyWith<_PauseEvent> get copyWith => __$PauseEventCopyWithImpl<_PauseEvent>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PauseEvent&&(identical(other.pausedAt, pausedAt) || other.pausedAt == pausedAt)&&(identical(other.resumedAt, resumedAt) || other.resumedAt == resumedAt));
}


@override
int get hashCode {
    return Object.hash(runtimeType,pausedAt,resumedAt);
}

@override
String toString() {
    return 'PauseEvent(pausedAt: $pausedAt, resumedAt: $resumedAt)';
}


}

/// @nodoc
abstract mixin class _$PauseEventCopyWith<$Res> implements $PauseEventCopyWith<$Res> {
  factory _$PauseEventCopyWith(_PauseEvent value, $Res Function(_PauseEvent) _then) = __$PauseEventCopyWithImpl;
@override @useResult
$Res call({
 DateTime pausedAt, DateTime? resumedAt
});




}
/// @nodoc
class __$PauseEventCopyWithImpl<$Res>
    implements _$PauseEventCopyWith<$Res> {
  __$PauseEventCopyWithImpl(this._self, this._then);

  final _PauseEvent _self;
  final $Res Function(_PauseEvent) _then;

/// Create a copy of PauseEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? pausedAt = null,Object? resumedAt = freezed,}) {
  return _then(_PauseEvent(
pausedAt: null == pausedAt ? _self.pausedAt : pausedAt // ignore: cast_nullable_to_non_nullable
as DateTime,resumedAt: freezed == resumedAt ? _self.resumedAt : resumedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
