// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'wake_lock_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$WakeLockSettings {

/// Whether the screen should stay on during captioning.
 bool get enabled;/// Whether to release the wake lock when the session is paused.
 bool get releaseOnPause;
/// Create a copy of WakeLockSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$WakeLockSettingsCopyWith<WakeLockSettings> get copyWith => _$WakeLockSettingsCopyWithImpl<WakeLockSettings>(this as WakeLockSettings, _$identity);

  /// Serializes this WakeLockSettings to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as WakeLockSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is WakeLockSettings&&(identical(other.enabled, _this.enabled) || other.enabled == _this.enabled)&&(identical(other.releaseOnPause, _this.releaseOnPause) || other.releaseOnPause == _this.releaseOnPause));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as WakeLockSettings;
  return Object.hash(runtimeType,_this.enabled,_this.releaseOnPause);
}

@override
String toString() {
  final _this = this as WakeLockSettings;
  return 'WakeLockSettings(enabled: ${_this.enabled}, releaseOnPause: ${_this.releaseOnPause})';
}


}

/// @nodoc
abstract mixin class $WakeLockSettingsCopyWith<$Res>  {
  factory $WakeLockSettingsCopyWith(WakeLockSettings value, $Res Function(WakeLockSettings) _then) = _$WakeLockSettingsCopyWithImpl;
@useResult
$Res call({
 bool enabled, bool releaseOnPause
});




}
/// @nodoc
class _$WakeLockSettingsCopyWithImpl<$Res>
    implements $WakeLockSettingsCopyWith<$Res> {
  _$WakeLockSettingsCopyWithImpl(this._self, this._then);

  final WakeLockSettings _self;
  final $Res Function(WakeLockSettings) _then;

/// Create a copy of WakeLockSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? releaseOnPause = null,}) {
  return _then(WakeLockSettings(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,releaseOnPause: null == releaseOnPause ? _self.releaseOnPause : releaseOnPause // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [WakeLockSettings].
extension WakeLockSettingsPatterns on WakeLockSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _WakeLockSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _WakeLockSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _WakeLockSettings value)  $default,){
final _that = this;
switch (_that) {
case _WakeLockSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _WakeLockSettings value)?  $default,){
final _that = this;
switch (_that) {
case _WakeLockSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  bool releaseOnPause)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _WakeLockSettings() when $default != null:
return $default(_that.enabled,_that.releaseOnPause);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  bool releaseOnPause)  $default,) {final _that = this;
switch (_that) {
case _WakeLockSettings():
return $default(_that.enabled,_that.releaseOnPause);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  bool releaseOnPause)?  $default,) {final _that = this;
switch (_that) {
case _WakeLockSettings() when $default != null:
return $default(_that.enabled,_that.releaseOnPause);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _WakeLockSettings implements WakeLockSettings {
  const _WakeLockSettings({this.enabled = true, this.releaseOnPause = true});
  factory _WakeLockSettings.fromJson(Map<String, dynamic> json) => _$WakeLockSettingsFromJson(json);

/// Whether the screen should stay on during captioning.
@override@JsonKey() final  bool enabled;
/// Whether to release the wake lock when the session is paused.
@override@JsonKey() final  bool releaseOnPause;

/// Create a copy of WakeLockSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$WakeLockSettingsCopyWith<_WakeLockSettings> get copyWith => __$WakeLockSettingsCopyWithImpl<_WakeLockSettings>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$WakeLockSettingsToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _WakeLockSettings&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.releaseOnPause, releaseOnPause) || other.releaseOnPause == releaseOnPause));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,enabled,releaseOnPause);
}

@override
String toString() {
    return 'WakeLockSettings(enabled: $enabled, releaseOnPause: $releaseOnPause)';
}


}

/// @nodoc
abstract mixin class _$WakeLockSettingsCopyWith<$Res> implements $WakeLockSettingsCopyWith<$Res> {
  factory _$WakeLockSettingsCopyWith(_WakeLockSettings value, $Res Function(_WakeLockSettings) _then) = __$WakeLockSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, bool releaseOnPause
});




}
/// @nodoc
class __$WakeLockSettingsCopyWithImpl<$Res>
    implements _$WakeLockSettingsCopyWith<$Res> {
  __$WakeLockSettingsCopyWithImpl(this._self, this._then);

  final _WakeLockSettings _self;
  final $Res Function(_WakeLockSettings) _then;

/// Create a copy of WakeLockSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? releaseOnPause = null,}) {
  return _then(_WakeLockSettings(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,releaseOnPause: null == releaseOnPause ? _self.releaseOnPause : releaseOnPause // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
