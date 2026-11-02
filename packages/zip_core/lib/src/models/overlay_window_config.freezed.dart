// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'overlay_window_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OverlayWindowConfig {

/// Whether the window floats above other applications.
 bool get floating;/// Whether the window has a title bar, a close button and resize handles.
 bool get decorated;/// Minimum content width in logical pixels. `0` means "no minimum".
 double get minWidth;/// Minimum content height in logical pixels. `0` means "no minimum".
 double get minHeight;
/// Create a copy of OverlayWindowConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OverlayWindowConfigCopyWith<OverlayWindowConfig> get copyWith => _$OverlayWindowConfigCopyWithImpl<OverlayWindowConfig>(this as OverlayWindowConfig, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OverlayWindowConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OverlayWindowConfig&&(identical(other.floating, _this.floating) || other.floating == _this.floating)&&(identical(other.decorated, _this.decorated) || other.decorated == _this.decorated)&&(identical(other.minWidth, _this.minWidth) || other.minWidth == _this.minWidth)&&(identical(other.minHeight, _this.minHeight) || other.minHeight == _this.minHeight));
}


@override
int get hashCode {
  final _this = this as OverlayWindowConfig;
  return Object.hash(runtimeType,_this.floating,_this.decorated,_this.minWidth,_this.minHeight);
}

@override
String toString() {
  final _this = this as OverlayWindowConfig;
  return 'OverlayWindowConfig(floating: ${_this.floating}, decorated: ${_this.decorated}, minWidth: ${_this.minWidth}, minHeight: ${_this.minHeight})';
}


}

/// @nodoc
abstract mixin class $OverlayWindowConfigCopyWith<$Res>  {
  factory $OverlayWindowConfigCopyWith(OverlayWindowConfig value, $Res Function(OverlayWindowConfig) _then) = _$OverlayWindowConfigCopyWithImpl;
@useResult
$Res call({
 bool floating, bool decorated, double minWidth, double minHeight
});




}
/// @nodoc
class _$OverlayWindowConfigCopyWithImpl<$Res>
    implements $OverlayWindowConfigCopyWith<$Res> {
  _$OverlayWindowConfigCopyWithImpl(this._self, this._then);

  final OverlayWindowConfig _self;
  final $Res Function(OverlayWindowConfig) _then;

/// Create a copy of OverlayWindowConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? floating = null,Object? decorated = null,Object? minWidth = null,Object? minHeight = null,}) {
  return _then(OverlayWindowConfig(
floating: null == floating ? _self.floating : floating // ignore: cast_nullable_to_non_nullable
as bool,decorated: null == decorated ? _self.decorated : decorated // ignore: cast_nullable_to_non_nullable
as bool,minWidth: null == minWidth ? _self.minWidth : minWidth // ignore: cast_nullable_to_non_nullable
as double,minHeight: null == minHeight ? _self.minHeight : minHeight // ignore: cast_nullable_to_non_nullable
as double,
  ));
}

}


/// Adds pattern-matching-related methods to [OverlayWindowConfig].
extension OverlayWindowConfigPatterns on OverlayWindowConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OverlayWindowConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OverlayWindowConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OverlayWindowConfig value)  $default,){
final _that = this;
switch (_that) {
case _OverlayWindowConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OverlayWindowConfig value)?  $default,){
final _that = this;
switch (_that) {
case _OverlayWindowConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool floating,  bool decorated,  double minWidth,  double minHeight)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OverlayWindowConfig() when $default != null:
return $default(_that.floating,_that.decorated,_that.minWidth,_that.minHeight);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool floating,  bool decorated,  double minWidth,  double minHeight)  $default,) {final _that = this;
switch (_that) {
case _OverlayWindowConfig():
return $default(_that.floating,_that.decorated,_that.minWidth,_that.minHeight);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool floating,  bool decorated,  double minWidth,  double minHeight)?  $default,) {final _that = this;
switch (_that) {
case _OverlayWindowConfig() when $default != null:
return $default(_that.floating,_that.decorated,_that.minWidth,_that.minHeight);case _:
  return null;

}
}

}

/// @nodoc


class _OverlayWindowConfig implements OverlayWindowConfig {
  const _OverlayWindowConfig({this.floating = false, this.decorated = false, this.minWidth = 0, this.minHeight = 0});
  

/// Whether the window floats above other applications.
@override@JsonKey() final  bool floating;
/// Whether the window has a title bar, a close button and resize handles.
@override@JsonKey() final  bool decorated;
/// Minimum content width in logical pixels. `0` means "no minimum".
@override@JsonKey() final  double minWidth;
/// Minimum content height in logical pixels. `0` means "no minimum".
@override@JsonKey() final  double minHeight;

/// Create a copy of OverlayWindowConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OverlayWindowConfigCopyWith<_OverlayWindowConfig> get copyWith => __$OverlayWindowConfigCopyWithImpl<_OverlayWindowConfig>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OverlayWindowConfig&&(identical(other.floating, floating) || other.floating == floating)&&(identical(other.decorated, decorated) || other.decorated == decorated)&&(identical(other.minWidth, minWidth) || other.minWidth == minWidth)&&(identical(other.minHeight, minHeight) || other.minHeight == minHeight));
}


@override
int get hashCode {
    return Object.hash(runtimeType,floating,decorated,minWidth,minHeight);
}

@override
String toString() {
    return 'OverlayWindowConfig(floating: $floating, decorated: $decorated, minWidth: $minWidth, minHeight: $minHeight)';
}


}

/// @nodoc
abstract mixin class _$OverlayWindowConfigCopyWith<$Res> implements $OverlayWindowConfigCopyWith<$Res> {
  factory _$OverlayWindowConfigCopyWith(_OverlayWindowConfig value, $Res Function(_OverlayWindowConfig) _then) = __$OverlayWindowConfigCopyWithImpl;
@override @useResult
$Res call({
 bool floating, bool decorated, double minWidth, double minHeight
});




}
/// @nodoc
class __$OverlayWindowConfigCopyWithImpl<$Res>
    implements _$OverlayWindowConfigCopyWith<$Res> {
  __$OverlayWindowConfigCopyWithImpl(this._self, this._then);

  final _OverlayWindowConfig _self;
  final $Res Function(_OverlayWindowConfig) _then;

/// Create a copy of OverlayWindowConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? floating = null,Object? decorated = null,Object? minWidth = null,Object? minHeight = null,}) {
  return _then(_OverlayWindowConfig(
floating: null == floating ? _self.floating : floating // ignore: cast_nullable_to_non_nullable
as bool,decorated: null == decorated ? _self.decorated : decorated // ignore: cast_nullable_to_non_nullable
as bool,minWidth: null == minWidth ? _self.minWidth : minWidth // ignore: cast_nullable_to_non_nullable
as double,minHeight: null == minHeight ? _self.minHeight : minHeight // ignore: cast_nullable_to_non_nullable
as double,
  ));
}


}

// dart format on
