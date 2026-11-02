// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'audio_device.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$AudioDevice {

/// Platform-specific device identifier.
 String get deviceId;/// Human-readable device name for UI display.
 String get name;/// Whether this is the system default input device.
 bool get isDefault;
/// Create a copy of AudioDevice
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AudioDeviceCopyWith<AudioDevice> get copyWith => _$AudioDeviceCopyWithImpl<AudioDevice>(this as AudioDevice, _$identity);

  /// Serializes this AudioDevice to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as AudioDevice;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AudioDevice&&(identical(other.deviceId, _this.deviceId) || other.deviceId == _this.deviceId)&&(identical(other.name, _this.name) || other.name == _this.name)&&(identical(other.isDefault, _this.isDefault) || other.isDefault == _this.isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as AudioDevice;
  return Object.hash(runtimeType,_this.deviceId,_this.name,_this.isDefault);
}

@override
String toString() {
  final _this = this as AudioDevice;
  return 'AudioDevice(deviceId: ${_this.deviceId}, name: ${_this.name}, isDefault: ${_this.isDefault})';
}


}

/// @nodoc
abstract mixin class $AudioDeviceCopyWith<$Res>  {
  factory $AudioDeviceCopyWith(AudioDevice value, $Res Function(AudioDevice) _then) = _$AudioDeviceCopyWithImpl;
@useResult
$Res call({
 String deviceId, String name, bool isDefault
});




}
/// @nodoc
class _$AudioDeviceCopyWithImpl<$Res>
    implements $AudioDeviceCopyWith<$Res> {
  _$AudioDeviceCopyWithImpl(this._self, this._then);

  final AudioDevice _self;
  final $Res Function(AudioDevice) _then;

/// Create a copy of AudioDevice
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? deviceId = null,Object? name = null,Object? isDefault = null,}) {
  return _then(AudioDevice(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [AudioDevice].
extension AudioDevicePatterns on AudioDevice {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AudioDevice value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AudioDevice() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AudioDevice value)  $default,){
final _that = this;
switch (_that) {
case _AudioDevice():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AudioDevice value)?  $default,){
final _that = this;
switch (_that) {
case _AudioDevice() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String deviceId,  String name,  bool isDefault)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AudioDevice() when $default != null:
return $default(_that.deviceId,_that.name,_that.isDefault);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String deviceId,  String name,  bool isDefault)  $default,) {final _that = this;
switch (_that) {
case _AudioDevice():
return $default(_that.deviceId,_that.name,_that.isDefault);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String deviceId,  String name,  bool isDefault)?  $default,) {final _that = this;
switch (_that) {
case _AudioDevice() when $default != null:
return $default(_that.deviceId,_that.name,_that.isDefault);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _AudioDevice implements AudioDevice {
  const _AudioDevice({required this.deviceId, required this.name, this.isDefault = false});
  factory _AudioDevice.fromJson(Map<String, dynamic> json) => _$AudioDeviceFromJson(json);

/// Platform-specific device identifier.
@override final  String deviceId;
/// Human-readable device name for UI display.
@override final  String name;
/// Whether this is the system default input device.
@override@JsonKey() final  bool isDefault;

/// Create a copy of AudioDevice
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AudioDeviceCopyWith<_AudioDevice> get copyWith => __$AudioDeviceCopyWithImpl<_AudioDevice>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$AudioDeviceToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _AudioDevice&&(identical(other.deviceId, deviceId) || other.deviceId == deviceId)&&(identical(other.name, name) || other.name == name)&&(identical(other.isDefault, isDefault) || other.isDefault == isDefault));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,deviceId,name,isDefault);
}

@override
String toString() {
    return 'AudioDevice(deviceId: $deviceId, name: $name, isDefault: $isDefault)';
}


}

/// @nodoc
abstract mixin class _$AudioDeviceCopyWith<$Res> implements $AudioDeviceCopyWith<$Res> {
  factory _$AudioDeviceCopyWith(_AudioDevice value, $Res Function(_AudioDevice) _then) = __$AudioDeviceCopyWithImpl;
@override @useResult
$Res call({
 String deviceId, String name, bool isDefault
});




}
/// @nodoc
class __$AudioDeviceCopyWithImpl<$Res>
    implements _$AudioDeviceCopyWith<$Res> {
  __$AudioDeviceCopyWithImpl(this._self, this._then);

  final _AudioDevice _self;
  final $Res Function(_AudioDevice) _then;

/// Create a copy of AudioDevice
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? deviceId = null,Object? name = null,Object? isDefault = null,}) {
  return _then(_AudioDevice(
deviceId: null == deviceId ? _self.deviceId : deviceId // ignore: cast_nullable_to_non_nullable
as String,name: null == name ? _self.name : name // ignore: cast_nullable_to_non_nullable
as String,isDefault: null == isDefault ? _self.isDefault : isDefault // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
