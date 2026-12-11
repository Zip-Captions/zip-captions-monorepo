// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_input_config.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioInputConfig {

/// Identifies this input; used as the STT sourceId.
 String get deviceId;/// Human-readable device name from the OS.
 String get name;/// Display label assigned by the user (e.g. "Presenter").
 String get label;/// Colour index (0–3) selecting from AudioInputVisualStyle.
 int get colorIndex;/// The microphone to open; `null` is the system default (BR6.3).
 String? get captureDeviceId;
/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioInputConfigCopyWith<AudioInputConfig> get copyWith => _$AudioInputConfigCopyWithImpl<AudioInputConfig>(this as AudioInputConfig, _$identity);

  /// Serializes this AudioInputConfig to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioInputConfig;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioInputConfig&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.label, _this.label) || other.label == _this.label)&&(identical(other.colorIndex, _this.colorIndex) || other.colorIndex == _this.colorIndex)&&(identical(other.captureDeviceId, _this.captureDeviceId) || other.captureDeviceId == _this.captureDeviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioInputConfig;
  return Object.hash(runtimeType,_this.deviceId,_this.name,_this.label,_this.colorIndex,_this.captureDeviceId);
}

@override
String toString() {
  final _this = this as AudioInputConfig;
  return 'AudioInputConfig(deviceId: ${_this.deviceId}, name: ${_this.name}, label: ${_this.label}, colorIndex: ${_this.colorIndex}, captureDeviceId: ${_this.captureDeviceId})';
}


}

/// @nodoc
abstract mixin class $AudioInputConfigCopyWith<$Res>  {
  factory $AudioInputConfigCopyWith(AudioInputConfig value, $Res Function(AudioInputConfig) _then) = _$AudioInputConfigCopyWithImpl;
@useResult
$Res call({
 String deviceId, String name, String label, int colorIndex, String? captureDeviceId
});




}
/// @nodoc
class _$AudioInputConfigCopyWithImpl<$Res>
    implements $AudioInputConfigCopyWith<$Res> {
  _$AudioInputConfigCopyWithImpl(this._self, this._then);

  final AudioInputConfig _self;
  final $Res Function(AudioInputConfig) _then;

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? name = null,Object? label = null,Object? colorIndex = null,Object? captureDeviceId = freezed,}) {
  return _then(AudioInputConfig(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,colorIndex: null == colorIndex ? _self.colorIndex : colorIndex // ignore: cast_nullable_to_non_nullable
as int,captureDeviceId: freezed == captureDeviceId ? _self.captureDeviceId : captureDeviceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioInputConfig].
extension AudioInputConfigPatterns on AudioInputConfig {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioInputConfig value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioInputConfig value)  $default,){
final _that = this;
switch (_that) {
case _AudioInputConfig():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioInputConfig value)?  $default,){
final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deviceId,  String name,  String label,  int colorIndex,  String? captureDeviceId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
return $default(_that.deviceId,_that.name,_that.label,_that.colorIndex,_that.captureDeviceId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deviceId,  String name,  String label,  int colorIndex,  String? captureDeviceId)  $default,) {final _that = this;
switch (_that) {
case _AudioInputConfig():
return $default(_that.deviceId,_that.name,_that.label,_that.colorIndex,_that.captureDeviceId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deviceId,  String name,  String label,  int colorIndex,  String? captureDeviceId)?  $default,) {final _that = this;
switch (_that) {
case _AudioInputConfig() when $default != null:
return $default(_that.deviceId,_that.name,_that.label,_that.colorIndex,_that.captureDeviceId);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioInputConfig implements AudioInputConfig {
  const _AudioInputConfig({required this.deviceId, required this.name, this.label = '', this.colorIndex = 0, this.captureDeviceId});
  factory _AudioInputConfig.fromJson(Map<String, dynamic> json) => _$AudioInputConfigFromJson(json);

/// Identifies this input; used as the STT sourceId.
@override final  String deviceId;
/// Human-readable device name from the OS.
@override final  String name;
/// Display label assigned by the user (e.g. "Presenter").
@override@JsonKey() final  String label;
/// Colour index (0–3) selecting from AudioInputVisualStyle.
@override@JsonKey() final  int colorIndex;
/// The microphone to open; `null` is the system default (BR6.3).
@override final  String? captureDeviceId;

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioInputConfigCopyWith<_AudioInputConfig> get copyWith => __$AudioInputConfigCopyWithImpl<_AudioInputConfig>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioInputConfigToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioInputConfig&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.label, label) || other.label == label)&&(identical(other.colorIndex, colorIndex) || other.colorIndex == colorIndex)&&(identical(other.captureDeviceId, captureDeviceId) || other.captureDeviceId == captureDeviceId));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,name,label,colorIndex,captureDeviceId);
}

@override
String toString() {
    return 'AudioInputConfig(deviceId: $deviceId, name: $name, label: $label, colorIndex: $colorIndex, captureDeviceId: $captureDeviceId)';
}


}

/// @nodoc
abstract mixin class _$AudioInputConfigCopyWith<$Res> implements $AudioInputConfigCopyWith<$Res> {
  factory _$AudioInputConfigCopyWith(_AudioInputConfig value, $Res Function(_AudioInputConfig) _then) = __$AudioInputConfigCopyWithImpl;
@override @useResult
$Res call({
 String deviceId, String name, String label, int colorIndex, String? captureDeviceId
});




}
/// @nodoc
class __$AudioInputConfigCopyWithImpl<$Res>
    implements _$AudioInputConfigCopyWith<$Res> {
  __$AudioInputConfigCopyWithImpl(this._self, this._then);

  final _AudioInputConfig _self;
  final $Res Function(_AudioInputConfig) _then;

/// Create a copy of AudioInputConfig
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? name = null,Object? label = null,Object? colorIndex = null,Object? captureDeviceId = freezed,}) {
  return _then(_AudioInputConfig(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,label: null == label ? _self.label : label // ignore: cast_nullable_to_non_nullable
as String,colorIndex: null == colorIndex ? _self.colorIndex : colorIndex // ignore: cast_nullable_to_non_nullable
as int,captureDeviceId: freezed == captureDeviceId ? _self.captureDeviceId : captureDeviceId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on
