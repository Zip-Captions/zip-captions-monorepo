// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'broadcast_limits.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$BroadcastLimits {

/// Maximum concurrent viewers.
 int get maxViewers;/// Not currently consumed by `ViewerAdmission` — reserved for a future
/// presence-adjacent liveness check.
 Duration get presenceTimeout;/// How long a disconnected viewer's slot is reserved for reclaim before
/// being released to a new viewer (`business-rules.md` Rule 6).
 Duration get reconnectWindow;
/// Create a copy of BroadcastLimits
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$BroadcastLimitsCopyWith<BroadcastLimits> get copyWith => _$BroadcastLimitsCopyWithImpl<BroadcastLimits>(this as BroadcastLimits, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as BroadcastLimits;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is BroadcastLimits&&(identical(other.maxViewers, _this.maxViewers) || other.maxViewers == _this.maxViewers)&&(identical(other.presenceTimeout, _this.presenceTimeout) || other.presenceTimeout == _this.presenceTimeout)&&(identical(other.reconnectWindow, _this.reconnectWindow) || other.reconnectWindow == _this.reconnectWindow));
}


@override
int get hashCode {
  final _this = this as BroadcastLimits;
  return Object.hash(runtimeType,_this.maxViewers,_this.presenceTimeout,_this.reconnectWindow);
}

@override
String toString() {
  final _this = this as BroadcastLimits;
  return 'BroadcastLimits(maxViewers: ${_this.maxViewers}, presenceTimeout: ${_this.presenceTimeout}, reconnectWindow: ${_this.reconnectWindow})';
}


}

/// @nodoc
abstract mixin class $BroadcastLimitsCopyWith<$Res>  {
  factory $BroadcastLimitsCopyWith(BroadcastLimits value, $Res Function(BroadcastLimits) _then) = _$BroadcastLimitsCopyWithImpl;
@useResult
$Res call({
 int maxViewers, Duration presenceTimeout, Duration reconnectWindow
});




}
/// @nodoc
class _$BroadcastLimitsCopyWithImpl<$Res>
    implements $BroadcastLimitsCopyWith<$Res> {
  _$BroadcastLimitsCopyWithImpl(this._self, this._then);

  final BroadcastLimits _self;
  final $Res Function(BroadcastLimits) _then;

/// Create a copy of BroadcastLimits
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? maxViewers = null,Object? presenceTimeout = null,Object? reconnectWindow = null,}) {
  return _then(BroadcastLimits(
maxViewers: null == maxViewers ? _self.maxViewers : maxViewers // ignore: cast_nullable_to_non_nullable
as int,presenceTimeout: null == presenceTimeout ? _self.presenceTimeout : presenceTimeout // ignore: cast_nullable_to_non_nullable
as Duration,reconnectWindow: null == reconnectWindow ? _self.reconnectWindow : reconnectWindow // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}

}


/// Adds pattern-matching-related methods to [BroadcastLimits].
extension BroadcastLimitsPatterns on BroadcastLimits {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _BroadcastLimits value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _BroadcastLimits() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _BroadcastLimits value)  $default,){
final _that = this;
switch (_that) {
case _BroadcastLimits():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _BroadcastLimits value)?  $default,){
final _that = this;
switch (_that) {
case _BroadcastLimits() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( int maxViewers,  Duration presenceTimeout,  Duration reconnectWindow)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _BroadcastLimits() when $default != null:
return $default(_that.maxViewers,_that.presenceTimeout,_that.reconnectWindow);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( int maxViewers,  Duration presenceTimeout,  Duration reconnectWindow)  $default,) {final _that = this;
switch (_that) {
case _BroadcastLimits():
return $default(_that.maxViewers,_that.presenceTimeout,_that.reconnectWindow);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( int maxViewers,  Duration presenceTimeout,  Duration reconnectWindow)?  $default,) {final _that = this;
switch (_that) {
case _BroadcastLimits() when $default != null:
return $default(_that.maxViewers,_that.presenceTimeout,_that.reconnectWindow);case _:
  return null;

}
}

}

/// @nodoc


class _BroadcastLimits implements BroadcastLimits {
  const _BroadcastLimits({required this.maxViewers, required this.presenceTimeout, required this.reconnectWindow});
  

/// Maximum concurrent viewers.
@override final  int maxViewers;
/// Not currently consumed by `ViewerAdmission` — reserved for a future
/// presence-adjacent liveness check.
@override final  Duration presenceTimeout;
/// How long a disconnected viewer's slot is reserved for reclaim before
/// being released to a new viewer (`business-rules.md` Rule 6).
@override final  Duration reconnectWindow;

/// Create a copy of BroadcastLimits
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$BroadcastLimitsCopyWith<_BroadcastLimits> get copyWith => __$BroadcastLimitsCopyWithImpl<_BroadcastLimits>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _BroadcastLimits&&(identical(other.maxViewers, maxViewers) || other.maxViewers == maxViewers)&&(identical(other.presenceTimeout, presenceTimeout) || other.presenceTimeout == presenceTimeout)&&(identical(other.reconnectWindow, reconnectWindow) || other.reconnectWindow == reconnectWindow));
}


@override
int get hashCode {
    return Object.hash(runtimeType,maxViewers,presenceTimeout,reconnectWindow);
}

@override
String toString() {
    return 'BroadcastLimits(maxViewers: $maxViewers, presenceTimeout: $presenceTimeout, reconnectWindow: $reconnectWindow)';
}


}

/// @nodoc
abstract mixin class _$BroadcastLimitsCopyWith<$Res> implements $BroadcastLimitsCopyWith<$Res> {
  factory _$BroadcastLimitsCopyWith(_BroadcastLimits value, $Res Function(_BroadcastLimits) _then) = __$BroadcastLimitsCopyWithImpl;
@override @useResult
$Res call({
 int maxViewers, Duration presenceTimeout, Duration reconnectWindow
});




}
/// @nodoc
class __$BroadcastLimitsCopyWithImpl<$Res>
    implements _$BroadcastLimitsCopyWith<$Res> {
  __$BroadcastLimitsCopyWithImpl(this._self, this._then);

  final _BroadcastLimits _self;
  final $Res Function(_BroadcastLimits) _then;

/// Create a copy of BroadcastLimits
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? maxViewers = null,Object? presenceTimeout = null,Object? reconnectWindow = null,}) {
  return _then(_BroadcastLimits(
maxViewers: null == maxViewers ? _self.maxViewers : maxViewers // ignore: cast_nullable_to_non_nullable
as int,presenceTimeout: null == presenceTimeout ? _self.presenceTimeout : presenceTimeout // ignore: cast_nullable_to_non_nullable
as Duration,reconnectWindow: null == reconnectWindow ? _self.reconnectWindow : reconnectWindow // ignore: cast_nullable_to_non_nullable
as Duration,
  ));
}


}

// dart format on
