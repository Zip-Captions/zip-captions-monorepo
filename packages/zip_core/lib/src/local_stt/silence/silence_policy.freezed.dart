// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'silence_policy.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$SilencePolicy {

 bool get enabled; int get minutes; SilenceAction get action;
/// Create a copy of SilencePolicy
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$SilencePolicyCopyWith<SilencePolicy> get copyWith => _$SilencePolicyCopyWithImpl<SilencePolicy>(this as SilencePolicy, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as SilencePolicy;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is SilencePolicy&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.minutes, _this.minutes) || other.minutes == _this.minutes)&&(identical(other.action, _this.action) || other.action == _this.action));
}


@override
int get hashCode {
  final _this = this as SilencePolicy;
  return Object.hash(runtimeType,_this.enabled,_this.minutes,_this.action);
}

@override
String toString() {
  final _this = this as SilencePolicy;
  return 'SilencePolicy(enabled: ${_this.enabled}, minutes: ${_this.minutes}, action: ${_this.action})';
}


}

/// @nodoc
abstract mixin class $SilencePolicyCopyWith<$Res>  {
  factory $SilencePolicyCopyWith(SilencePolicy value, $Res Function(SilencePolicy) _then) = _$SilencePolicyCopyWithImpl;
@useResult
$Res call({
 bool enabled, int minutes, SilenceAction action
});




}
/// @nodoc
class _$SilencePolicyCopyWithImpl<$Res>
    implements $SilencePolicyCopyWith<$Res> {
  _$SilencePolicyCopyWithImpl(this._self, this._then);

  final SilencePolicy _self;
  final $Res Function(SilencePolicy) _then;

/// Create a copy of SilencePolicy
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? minutes = null,Object? action = null,}) {
  return _then(SilencePolicy(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SilenceAction,
  ));
}

}


/// Adds pattern-matching-related methods to [SilencePolicy].
extension SilencePolicyPatterns on SilencePolicy {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _SilencePolicy value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _SilencePolicy() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _SilencePolicy value)  $default,){
final _that = this;
switch (_that) {
case _SilencePolicy():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _SilencePolicy value)?  $default,){
final _that = this;
switch (_that) {
case _SilencePolicy() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  int minutes,  SilenceAction action)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _SilencePolicy() when $default != null:
return $default(_that.enabled,_that.minutes,_that.action);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  int minutes,  SilenceAction action)  $default,) {final _that = this;
switch (_that) {
case _SilencePolicy():
return $default(_that.enabled,_that.minutes,_that.action);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  int minutes,  SilenceAction action)?  $default,) {final _that = this;
switch (_that) {
case _SilencePolicy() when $default != null:
return $default(_that.enabled,_that.minutes,_that.action);case _:
  return null;

}
}

}

/// @nodoc


class _SilencePolicy extends SilencePolicy {
  const _SilencePolicy({this.enabled = true, this.minutes = 5, this.action = SilenceAction.stop}): super._();
  

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  int minutes;
@override@JsonKey() final  SilenceAction action;

/// Create a copy of SilencePolicy
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$SilencePolicyCopyWith<_SilencePolicy> get copyWith => __$SilencePolicyCopyWithImpl<_SilencePolicy>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _SilencePolicy&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.minutes, minutes) || other.minutes == minutes)&&(identical(other.action, action) || other.action == action));
}


@override
int get hashCode {
    return Object.hash(runtimeType,enabled,minutes,action);
}

@override
String toString() {
    return 'SilencePolicy(enabled: $enabled, minutes: $minutes, action: $action)';
}


}

/// @nodoc
abstract mixin class _$SilencePolicyCopyWith<$Res> implements $SilencePolicyCopyWith<$Res> {
  factory _$SilencePolicyCopyWith(_SilencePolicy value, $Res Function(_SilencePolicy) _then) = __$SilencePolicyCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, int minutes, SilenceAction action
});




}
/// @nodoc
class __$SilencePolicyCopyWithImpl<$Res>
    implements _$SilencePolicyCopyWith<$Res> {
  __$SilencePolicyCopyWithImpl(this._self, this._then);

  final _SilencePolicy _self;
  final $Res Function(_SilencePolicy) _then;

/// Create a copy of SilencePolicy
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? minutes = null,Object? action = null,}) {
  return _then(_SilencePolicy(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,minutes: null == minutes ? _self.minutes : minutes // ignore: cast_nullable_to_non_nullable
as int,action: null == action ? _self.action : action // ignore: cast_nullable_to_non_nullable
as SilenceAction,
  ));
}


}

// dart format on
