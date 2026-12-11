// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'device_profile.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$DeviceProfile {

 DevicePlatform get platform; CpuArchitecture get architecture; String? get osVersion; int? get physicalMemoryBytes;
/// Create a copy of DeviceProfile
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DeviceProfileCopyWith<DeviceProfile> get copyWith => _$DeviceProfileCopyWithImpl<DeviceProfile>(this as DeviceProfile, _$identity);



@override
bool operator ==(Object other) {
  final _this = this as DeviceProfile;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DeviceProfile&&(identical(other.platform, _this.platform) || other.platform == _this.platform)&&(identical(other.architecture, _this.architecture) || other.architecture == _this.architecture)&&(identical(other.osVersion, _this.osVersion) || other.osVersion == _this.osVersion)&&(identical(other.physicalMemoryBytes, _this.physicalMemoryBytes) || other.physicalMemoryBytes == _this.physicalMemoryBytes));
}


@override
int get hashCode {
  final _this = this as DeviceProfile;
  return Object.hash(runtimeType,_this.platform,_this.architecture,_this.osVersion,_this.physicalMemoryBytes);
}

@override
String toString() {
  final _this = this as DeviceProfile;
  return 'DeviceProfile(platform: ${_this.platform}, architecture: ${_this.architecture}, osVersion: ${_this.osVersion}, physicalMemoryBytes: ${_this.physicalMemoryBytes})';
}


}

/// @nodoc
abstract mixin class $DeviceProfileCopyWith<$Res>  {
  factory $DeviceProfileCopyWith(DeviceProfile value, $Res Function(DeviceProfile) _then) = _$DeviceProfileCopyWithImpl;
@useResult
$Res call({
 DevicePlatform platform, CpuArchitecture architecture, String? osVersion, int? physicalMemoryBytes
});




}
/// @nodoc
class _$DeviceProfileCopyWithImpl<$Res>
    implements $DeviceProfileCopyWith<$Res> {
  _$DeviceProfileCopyWithImpl(this._self, this._then);

  final DeviceProfile _self;
  final $Res Function(DeviceProfile) _then;

/// Create a copy of DeviceProfile
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? platform = null,Object? architecture = null,Object? osVersion = freezed,Object? physicalMemoryBytes = freezed,}) {
  return _then(DeviceProfile(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as DevicePlatform,architecture: null == architecture ? _self.architecture : architecture // ignore: cast_nullable_to_non_nullable
as CpuArchitecture,osVersion: freezed == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String?,physicalMemoryBytes: freezed == physicalMemoryBytes ? _self.physicalMemoryBytes : physicalMemoryBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}

}


/// Adds pattern-matching-related methods to [DeviceProfile].
extension DeviceProfilePatterns on DeviceProfile {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DeviceProfile value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DeviceProfile() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DeviceProfile value)  $default,){
final _that = this;
switch (_that) {
case _DeviceProfile():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DeviceProfile value)?  $default,){
final _that = this;
switch (_that) {
case _DeviceProfile() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( DevicePlatform platform,  CpuArchitecture architecture,  String? osVersion,  int? physicalMemoryBytes)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DeviceProfile() when $default != null:
return $default(_that.platform,_that.architecture,_that.osVersion,_that.physicalMemoryBytes);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( DevicePlatform platform,  CpuArchitecture architecture,  String? osVersion,  int? physicalMemoryBytes)  $default,) {final _that = this;
switch (_that) {
case _DeviceProfile():
return $default(_that.platform,_that.architecture,_that.osVersion,_that.physicalMemoryBytes);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( DevicePlatform platform,  CpuArchitecture architecture,  String? osVersion,  int? physicalMemoryBytes)?  $default,) {final _that = this;
switch (_that) {
case _DeviceProfile() when $default != null:
return $default(_that.platform,_that.architecture,_that.osVersion,_that.physicalMemoryBytes);case _:
  return null;

}
}

}

/// @nodoc


class _DeviceProfile extends DeviceProfile {
  const _DeviceProfile({required this.platform, required this.architecture, this.osVersion, this.physicalMemoryBytes}): super._();
  

@override final  DevicePlatform platform;
@override final  CpuArchitecture architecture;
@override final  String? osVersion;
@override final  int? physicalMemoryBytes;

/// Create a copy of DeviceProfile
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DeviceProfileCopyWith<_DeviceProfile> get copyWith => __$DeviceProfileCopyWithImpl<_DeviceProfile>(this, _$identity);



@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _DeviceProfile&&(identical(other.platform, platform) || other.platform == platform)&&(identical(other.architecture, architecture) || other.architecture == architecture)&&(identical(other.osVersion, osVersion) || other.osVersion == osVersion)&&(identical(other.physicalMemoryBytes, physicalMemoryBytes) || other.physicalMemoryBytes == physicalMemoryBytes));
}


@override
int get hashCode {
    return Object.hash(runtimeType,platform,architecture,osVersion,physicalMemoryBytes);
}

@override
String toString() {
    return 'DeviceProfile(platform: $platform, architecture: $architecture, osVersion: $osVersion, physicalMemoryBytes: $physicalMemoryBytes)';
}


}

/// @nodoc
abstract mixin class _$DeviceProfileCopyWith<$Res> implements $DeviceProfileCopyWith<$Res> {
  factory _$DeviceProfileCopyWith(_DeviceProfile value, $Res Function(_DeviceProfile) _then) = __$DeviceProfileCopyWithImpl;
@override @useResult
$Res call({
 DevicePlatform platform, CpuArchitecture architecture, String? osVersion, int? physicalMemoryBytes
});




}
/// @nodoc
class __$DeviceProfileCopyWithImpl<$Res>
    implements _$DeviceProfileCopyWith<$Res> {
  __$DeviceProfileCopyWithImpl(this._self, this._then);

  final _DeviceProfile _self;
  final $Res Function(_DeviceProfile) _then;

/// Create a copy of DeviceProfile
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? platform = null,Object? architecture = null,Object? osVersion = freezed,Object? physicalMemoryBytes = freezed,}) {
  return _then(_DeviceProfile(
platform: null == platform ? _self.platform : platform // ignore: cast_nullable_to_non_nullable
as DevicePlatform,architecture: null == architecture ? _self.architecture : architecture // ignore: cast_nullable_to_non_nullable
as CpuArchitecture,osVersion: freezed == osVersion ? _self.osVersion : osVersion // ignore: cast_nullable_to_non_nullable
as String?,physicalMemoryBytes: freezed == physicalMemoryBytes ? _self.physicalMemoryBytes : physicalMemoryBytes // ignore: cast_nullable_to_non_nullable
as int?,
  ));
}


}

// dart format on
