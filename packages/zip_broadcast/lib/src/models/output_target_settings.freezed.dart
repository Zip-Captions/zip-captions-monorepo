// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'output_target_settings.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$OutputTargetSettings {

/// Whether on-screen caption rendering is active.
 bool get onScreenEnabled;/// Whether OBS WebSocket output is active.
 bool get obsEnabled;/// Whether the browser source server is active.
 bool get browserSourceEnabled;/// Whether the caption overlay window is active.
 bool get overlayEnabled;/// HTTP port for the browser source server. Valid range: 1024–65535.
 int get browserSourcePort;/// Selected external display id (`output.externalDisplayId`). `null` means
/// the primary display. A value no longer present in the display list is
/// kept as-is — it is the id the waiting state waits for (BR-U8-07, D-4).
 String? get externalDisplayId;/// Where the caption block sits in the external display surface
/// (`output.externalDisplayCaptionPosition`, B-8).
 CaptionPosition get externalDisplayCaptionPosition;
/// Create a copy of OutputTargetSettings
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$OutputTargetSettingsCopyWith<OutputTargetSettings> get copyWith => _$OutputTargetSettingsCopyWithImpl<OutputTargetSettings>(this as OutputTargetSettings, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as OutputTargetSettings;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is OutputTargetSettings&&(identical(other.onScreenEnabled, _this.onScreenEnabled) || other.onScreenEnabled == _this.onScreenEnabled)&&(identical(other.obsEnabled, _this.obsEnabled) || other.obsEnabled == _this.obsEnabled)&&(identical(other.browserSourceEnabled, _this.browserSourceEnabled) || other.browserSourceEnabled == _this.browserSourceEnabled)&&(identical(other.overlayEnabled, _this.overlayEnabled) || other.overlayEnabled == _this.overlayEnabled)&&(identical(other.browserSourcePort, _this.browserSourcePort) || other.browserSourcePort == _this.browserSourcePort)&&(identical(other.externalDisplayId, _this.externalDisplayId) || other.externalDisplayId == _this.externalDisplayId)&&(identical(other.externalDisplayCaptionPosition, _this.externalDisplayCaptionPosition) || other.externalDisplayCaptionPosition == _this.externalDisplayCaptionPosition));
}


@override
int get hashCode {
  final _this = this as OutputTargetSettings;
  return Object.hash(runtimeType,_this.onScreenEnabled,_this.obsEnabled,_this.browserSourceEnabled,_this.overlayEnabled,_this.browserSourcePort,_this.externalDisplayId,_this.externalDisplayCaptionPosition);
}

@override
String toString() {
  final _this = this as OutputTargetSettings;
  return 'OutputTargetSettings(onScreenEnabled: ${_this.onScreenEnabled}, obsEnabled: ${_this.obsEnabled}, browserSourceEnabled: ${_this.browserSourceEnabled}, overlayEnabled: ${_this.overlayEnabled}, browserSourcePort: ${_this.browserSourcePort}, externalDisplayId: ${_this.externalDisplayId}, externalDisplayCaptionPosition: ${_this.externalDisplayCaptionPosition})';
}


}

/// @nodoc
abstract mixin class $OutputTargetSettingsCopyWith<$Res>  {
  factory $OutputTargetSettingsCopyWith(OutputTargetSettings value, $Res Function(OutputTargetSettings) _then) = _$OutputTargetSettingsCopyWithImpl;
@useResult
$Res call({
 bool onScreenEnabled, bool obsEnabled, bool browserSourceEnabled, bool overlayEnabled, int browserSourcePort, String? externalDisplayId, CaptionPosition externalDisplayCaptionPosition
});




}
/// @nodoc
class _$OutputTargetSettingsCopyWithImpl<$Res>
    implements $OutputTargetSettingsCopyWith<$Res> {
  _$OutputTargetSettingsCopyWithImpl(this._self, this._then);

  final OutputTargetSettings _self;
  final $Res Function(OutputTargetSettings) _then;

/// Create a copy of OutputTargetSettings
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? onScreenEnabled = null,Object? obsEnabled = null,Object? browserSourceEnabled = null,Object? overlayEnabled = null,Object? browserSourcePort = null,Object? externalDisplayId = freezed,Object? externalDisplayCaptionPosition = null,}) {
  return _then(OutputTargetSettings(
onScreenEnabled: null == onScreenEnabled ? _self.onScreenEnabled : onScreenEnabled // ignore: cast_nullable_to_non_nullable
as bool,obsEnabled: null == obsEnabled ? _self.obsEnabled : obsEnabled // ignore: cast_nullable_to_non_nullable
as bool,browserSourceEnabled: null == browserSourceEnabled ? _self.browserSourceEnabled : browserSourceEnabled // ignore: cast_nullable_to_non_nullable
as bool,overlayEnabled: null == overlayEnabled ? _self.overlayEnabled : overlayEnabled // ignore: cast_nullable_to_non_nullable
as bool,browserSourcePort: null == browserSourcePort ? _self.browserSourcePort : browserSourcePort // ignore: cast_nullable_to_non_nullable
as int,externalDisplayId: freezed == externalDisplayId ? _self.externalDisplayId : externalDisplayId // ignore: cast_nullable_to_non_nullable
as String?,externalDisplayCaptionPosition: null == externalDisplayCaptionPosition ? _self.externalDisplayCaptionPosition : externalDisplayCaptionPosition // ignore: cast_nullable_to_non_nullable
as CaptionPosition,
  ));
}

}


/// Adds pattern-matching-related methods to [OutputTargetSettings].
extension OutputTargetSettingsPatterns on OutputTargetSettings {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _OutputTargetSettings value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _OutputTargetSettings() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _OutputTargetSettings value)  $default,){
final _that = this;
switch (_that) {
case _OutputTargetSettings():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _OutputTargetSettings value)?  $default,){
final _that = this;
switch (_that) {
case _OutputTargetSettings() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool onScreenEnabled,  bool obsEnabled,  bool browserSourceEnabled,  bool overlayEnabled,  int browserSourcePort,  String? externalDisplayId,  CaptionPosition externalDisplayCaptionPosition)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _OutputTargetSettings() when $default != null:
return $default(_that.onScreenEnabled,_that.obsEnabled,_that.browserSourceEnabled,_that.overlayEnabled,_that.browserSourcePort,_that.externalDisplayId,_that.externalDisplayCaptionPosition);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool onScreenEnabled,  bool obsEnabled,  bool browserSourceEnabled,  bool overlayEnabled,  int browserSourcePort,  String? externalDisplayId,  CaptionPosition externalDisplayCaptionPosition)  $default,) {final _that = this;
switch (_that) {
case _OutputTargetSettings():
return $default(_that.onScreenEnabled,_that.obsEnabled,_that.browserSourceEnabled,_that.overlayEnabled,_that.browserSourcePort,_that.externalDisplayId,_that.externalDisplayCaptionPosition);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool onScreenEnabled,  bool obsEnabled,  bool browserSourceEnabled,  bool overlayEnabled,  int browserSourcePort,  String? externalDisplayId,  CaptionPosition externalDisplayCaptionPosition)?  $default,) {final _that = this;
switch (_that) {
case _OutputTargetSettings() when $default != null:
return $default(_that.onScreenEnabled,_that.obsEnabled,_that.browserSourceEnabled,_that.overlayEnabled,_that.browserSourcePort,_that.externalDisplayId,_that.externalDisplayCaptionPosition);case _:
  return null;

}
}

}

/// @nodoc


class _OutputTargetSettings implements OutputTargetSettings {
  const _OutputTargetSettings({this.onScreenEnabled = true, this.obsEnabled = false, this.browserSourceEnabled = false, this.overlayEnabled = false, this.browserSourcePort = 8080, this.externalDisplayId, this.externalDisplayCaptionPosition = CaptionPosition.bottom});
  

/// Whether on-screen caption rendering is active.
@override@JsonKey() final  bool onScreenEnabled;
/// Whether OBS WebSocket output is active.
@override@JsonKey() final  bool obsEnabled;
/// Whether the browser source server is active.
@override@JsonKey() final  bool browserSourceEnabled;
/// Whether the caption overlay window is active.
@override@JsonKey() final  bool overlayEnabled;
/// HTTP port for the browser source server. Valid range: 1024–65535.
@override@JsonKey() final  int browserSourcePort;
/// Selected external display id (`output.externalDisplayId`). `null` means
/// the primary display. A value no longer present in the display list is
/// kept as-is — it is the id the waiting state waits for (BR-U8-07, D-4).
@override final  String? externalDisplayId;
/// Where the caption block sits in the external display surface
/// (`output.externalDisplayCaptionPosition`, B-8).
@override@JsonKey() final  CaptionPosition externalDisplayCaptionPosition;

/// Create a copy of OutputTargetSettings
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$OutputTargetSettingsCopyWith<_OutputTargetSettings> get copyWith => __$OutputTargetSettingsCopyWithImpl<_OutputTargetSettings>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _OutputTargetSettings&&(identical(other.onScreenEnabled, onScreenEnabled) || other.onScreenEnabled == onScreenEnabled)&&(identical(other.obsEnabled, obsEnabled) || other.obsEnabled == obsEnabled)&&(identical(other.browserSourceEnabled, browserSourceEnabled) || other.browserSourceEnabled == browserSourceEnabled)&&(identical(other.overlayEnabled, overlayEnabled) || other.overlayEnabled == overlayEnabled)&&(identical(other.browserSourcePort, browserSourcePort) || other.browserSourcePort == browserSourcePort)&&(identical(other.externalDisplayId, externalDisplayId) || other.externalDisplayId == externalDisplayId)&&(identical(other.externalDisplayCaptionPosition, externalDisplayCaptionPosition) || other.externalDisplayCaptionPosition == externalDisplayCaptionPosition));
}


@override
int get hashCode {
    return Object.hash(runtimeType,onScreenEnabled,obsEnabled,browserSourceEnabled,overlayEnabled,browserSourcePort,externalDisplayId,externalDisplayCaptionPosition);
}

@override
String toString() {
    return 'OutputTargetSettings(onScreenEnabled: $onScreenEnabled, obsEnabled: $obsEnabled, browserSourceEnabled: $browserSourceEnabled, overlayEnabled: $overlayEnabled, browserSourcePort: $browserSourcePort, externalDisplayId: $externalDisplayId, externalDisplayCaptionPosition: $externalDisplayCaptionPosition)';
}


}

/// @nodoc
abstract mixin class _$OutputTargetSettingsCopyWith<$Res> implements $OutputTargetSettingsCopyWith<$Res> {
  factory _$OutputTargetSettingsCopyWith(_OutputTargetSettings value, $Res Function(_OutputTargetSettings) _then) = __$OutputTargetSettingsCopyWithImpl;
@override @useResult
$Res call({
 bool onScreenEnabled, bool obsEnabled, bool browserSourceEnabled, bool overlayEnabled, int browserSourcePort, String? externalDisplayId, CaptionPosition externalDisplayCaptionPosition
});




}
/// @nodoc
class __$OutputTargetSettingsCopyWithImpl<$Res>
    implements _$OutputTargetSettingsCopyWith<$Res> {
  __$OutputTargetSettingsCopyWithImpl(this._self, this._then);

  final _OutputTargetSettings _self;
  final $Res Function(_OutputTargetSettings) _then;

/// Create a copy of OutputTargetSettings
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? onScreenEnabled = null,Object? obsEnabled = null,Object? browserSourceEnabled = null,Object? overlayEnabled = null,Object? browserSourcePort = null,Object? externalDisplayId = freezed,Object? externalDisplayCaptionPosition = null,}) {
  return _then(_OutputTargetSettings(
onScreenEnabled: null == onScreenEnabled ? _self.onScreenEnabled : onScreenEnabled // ignore: cast_nullable_to_non_nullable
as bool,obsEnabled: null == obsEnabled ? _self.obsEnabled : obsEnabled // ignore: cast_nullable_to_non_nullable
as bool,browserSourceEnabled: null == browserSourceEnabled ? _self.browserSourceEnabled : browserSourceEnabled // ignore: cast_nullable_to_non_nullable
as bool,overlayEnabled: null == overlayEnabled ? _self.overlayEnabled : overlayEnabled // ignore: cast_nullable_to_non_nullable
as bool,browserSourcePort: null == browserSourcePort ? _self.browserSourcePort : browserSourcePort // ignore: cast_nullable_to_non_nullable
as int,externalDisplayId: freezed == externalDisplayId ? _self.externalDisplayId : externalDisplayId // ignore: cast_nullable_to_non_nullable
as String?,externalDisplayCaptionPosition: null == externalDisplayCaptionPosition ? _self.externalDisplayCaptionPosition : externalDisplayCaptionPosition // ignore: cast_nullable_to_non_nullable
as CaptionPosition,
  ));
}


}

// dart format on
