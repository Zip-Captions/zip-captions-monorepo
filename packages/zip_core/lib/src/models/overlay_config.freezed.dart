// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overlay_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OverlayConfig {

/// Which intent the window serves; carries the resolved display id.
 OverlayWindowMode get mode;/// Where the caption text sits inside the surface (top/bottom).
 OverlayPosition get position;/// The pop-out's toggle label, localized by the app that opens it.
///
/// `zip_core` has no ARB (FD BLM §7 shape change 1), so the app passes its
/// copy through the launch payload; the default is the shipped English
/// wording. The external display ignores it: it renders no toggle.
 String? get popOutToggleLabel;/// Shipped Phase 1 field. **Never applied:** the external display renders
/// an opaque surface (B-8, BR-U8-26).
 double get opacity;
/// Create a copy of OverlayConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverlayConfigCopyWith<OverlayConfig> get copyWith => _$OverlayConfigCopyWithImpl<OverlayConfig>(this as OverlayConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OverlayConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverlayConfig&&(identical(other.mode, _this.mode) || other.mode == _this.mode)&&(identical(other.position, _this.position) || other.position == _this.position)&&(identical(other.popOutToggleLabel, _this.popOutToggleLabel) || other.popOutToggleLabel == _this.popOutToggleLabel)&&(identical(other.opacity, _this.opacity) || other.opacity == _this.opacity));
}


@override
int get hashCode {
  final _this = this as OverlayConfig;
  return Object.hash(runtimeType,_this.mode,_this.position,_this.popOutToggleLabel,_this.opacity);
}

@override
String toString() {
  final _this = this as OverlayConfig;
  return 'OverlayConfig(mode: ${_this.mode}, position: ${_this.position}, popOutToggleLabel: ${_this.popOutToggleLabel}, opacity: ${_this.opacity})';
}


}

/// @nodoc
abstract mixin class $OverlayConfigCopyWith<$Res>  {
  factory $OverlayConfigCopyWith(OverlayConfig value, $Res Function(OverlayConfig) _then) = _$OverlayConfigCopyWithImpl;
@useResult
$Res call({
 OverlayWindowMode mode, OverlayPosition position, String? popOutToggleLabel, double opacity
});




}
/// @nodoc
class _$OverlayConfigCopyWithImpl<$Res>
    implements $OverlayConfigCopyWith<$Res> {
  _$OverlayConfigCopyWithImpl(this._self, this._then);

  final OverlayConfig _self;
  final $Res Function(OverlayConfig) _then;

/// Create a copy of OverlayConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? mode = null,Object? position = null,Object? popOutToggleLabel = freezed,Object? opacity = null,}) {
  return _then(OverlayConfig(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as OverlayWindowMode,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as OverlayPosition,popOutToggleLabel: freezed == popOutToggleLabel ? _self.popOutToggleLabel : popOutToggleLabel // ignore: cast_nullable_to_non_nullable
as String?,opacity: null == opacity ? _self.opacity : opacity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OverlayConfig].
extension OverlayConfigPatterns on OverlayConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverlayConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverlayConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverlayConfig value)  $default,){
final _that = this;
switch (_that) {
case _OverlayConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverlayConfig value)?  $default,){
final _that = this;
switch (_that) {
case _OverlayConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( OverlayWindowMode mode,  OverlayPosition position,  String? popOutToggleLabel,  double opacity)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverlayConfig() when $default != null:
return $default(_that.mode,_that.position,_that.popOutToggleLabel,_that.opacity);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( OverlayWindowMode mode,  OverlayPosition position,  String? popOutToggleLabel,  double opacity)  $default,) {final _that = this;
switch (_that) {
case _OverlayConfig():
return $default(_that.mode,_that.position,_that.popOutToggleLabel,_that.opacity);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( OverlayWindowMode mode,  OverlayPosition position,  String? popOutToggleLabel,  double opacity)?  $default,) {final _that = this;
switch (_that) {
case _OverlayConfig() when $default != null:
return $default(_that.mode,_that.position,_that.popOutToggleLabel,_that.opacity);case _:
  return null;

}
}

}

/// @nodoc


class _OverlayConfig implements OverlayConfig {
  const _OverlayConfig({this.mode = const ExternalDisplayMode(), this.position = const OverlayPositionBottom(), this.popOutToggleLabel, this.opacity = 0.9});
  

/// Which intent the window serves; carries the resolved display id.
@override@JsonKey() final  OverlayWindowMode mode;
/// Where the caption text sits inside the surface (top/bottom).
@override@JsonKey() final  OverlayPosition position;
/// The pop-out's toggle label, localized by the app that opens it.
///
/// `zip_core` has no ARB (FD BLM §7 shape change 1), so the app passes its
/// copy through the launch payload; the default is the shipped English
/// wording. The external display ignores it: it renders no toggle.
@override final  String? popOutToggleLabel;
/// Shipped Phase 1 field. **Never applied:** the external display renders
/// an opaque surface (B-8, BR-U8-26).
@override@JsonKey() final  double opacity;

/// Create a copy of OverlayConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverlayConfigCopyWith<_OverlayConfig> get copyWith => __$OverlayConfigCopyWithImpl<_OverlayConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverlayConfig&&(identical(other.mode, mode) || other.mode == mode)&&(identical(other.position, position) || other.position == position)&&(identical(other.popOutToggleLabel, popOutToggleLabel) || other.popOutToggleLabel == popOutToggleLabel)&&(identical(other.opacity, opacity) || other.opacity == opacity));
}


@override
int get hashCode {
    return Object.hash(runtimeType,mode,position,popOutToggleLabel,opacity);
}

@override
String toString() {
    return 'OverlayConfig(mode: $mode, position: $position, popOutToggleLabel: $popOutToggleLabel, opacity: $opacity)';
}


}

/// @nodoc
abstract mixin class _$OverlayConfigCopyWith<$Res> implements $OverlayConfigCopyWith<$Res> {
  factory _$OverlayConfigCopyWith(_OverlayConfig value, $Res Function(_OverlayConfig) _then) = __$OverlayConfigCopyWithImpl;
@override @useResult
$Res call({
 OverlayWindowMode mode, OverlayPosition position, String? popOutToggleLabel, double opacity
});




}
/// @nodoc
class __$OverlayConfigCopyWithImpl<$Res>
    implements _$OverlayConfigCopyWith<$Res> {
  __$OverlayConfigCopyWithImpl(this._self, this._then);

  final _OverlayConfig _self;
  final $Res Function(_OverlayConfig) _then;

/// Create a copy of OverlayConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? mode = null,Object? position = null,Object? popOutToggleLabel = freezed,Object? opacity = null,}) {
  return _then(_OverlayConfig(
mode: null == mode ? _self.mode : mode // ignore: cast_nullable_to_non_nullable
as OverlayWindowMode,position: null == position ? _self.position : position // ignore: cast_nullable_to_non_nullable
as OverlayPosition,popOutToggleLabel: freezed == popOutToggleLabel ? _self.popOutToggleLabel : popOutToggleLabel // ignore: cast_nullable_to_non_nullable
as String?,opacity: null == opacity ? _self.opacity : opacity // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
